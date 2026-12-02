import { expect } from "chai";
import { ethers } from "hardhat";
import { time } from "@nomicfoundation/hardhat-toolbox/network-helpers";

describe("Steward removal rules", () => {
  async function setup() {
    const [admin, steward, guardian] = await ethers.getSigners();
    const NFT = await ethers.getContractFactory("StewardNFT");
    const nft = await NFT.deploy(admin.address);

    const Accountability = await ethers.getContractFactory("StewardAccountability");
    const accountability = await Accountability.deploy(admin.address, await nft.getAddress());

    await nft.grantRole(await nft.BURN_ROLE(), await accountability.getAddress());

    const timestamp = await time.latest();
    await nft.issue(
      steward.address,
      1,
      BigInt(timestamp + 365 * 86400),
    );

    const tokenId = await nft.tokenForSeat(1);
    await (await nft.getAddress(), accountability);

    return { admin, steward, guardian, nft, accountability, tokenId };
  }

  it("queues removal below 60%, permits appeal, and burns only after finalization", async () => {
    const { admin, steward, guardian, nft, accountability } = await setup();

    await accountability.reportPeriod(1, 1, 10, 5);

    const initialStatus = await accountability.status(1);
    expect(initialStatus.removalPending).to.equal(true);
    expect(initialStatus.removalReason).to.equal(1);

    await accountability.connect(steward).appealRemoval(1);

    await accountability.connect(admin).grantRole(
      await accountability.GUARDIAN_ROLE(),
      guardian.address,
    );
    await accountability.connect(guardian).resolveAppeal(1, true);

    expect(await nft.ownerOf(1)).to.equal(steward.address);

    await expect(
      accountability.finalizeRemoval(1),
    ).to.be.revertedWithCustomError(accountability, "NoPendingRemoval");
  });

  it("keeps the seat until the appeal window expires and finalization occurs", async () => {
    const { steward, nft, accountability } = await setup();

    await accountability.reportPeriod(1, 1, 10, 5);

    await expect(accountability.finalizeRemoval(1)).to.be.revertedWithCustomError(
      accountability,
      "AppealStillOpen",
    );

    await time.increase(7 * 86400 + 1);
    await accountability.finalizeRemoval(1);

    expect(await nft.ownerOf(1)).to.equal(ethers.ZeroAddress);
    expect(await nft.tokenForSeat(1)).to.equal(0n);
  });
});
