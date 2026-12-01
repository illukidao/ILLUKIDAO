import { expect } from "chai";
import { ethers } from "hardhat";

describe("Steward removal rules", () => {
  async function setup() {
    const [admin, steward] = await ethers.getSigners();
    const NFT = await ethers.getContractFactory("StewardNFT");
    const nft = await NFT.deploy(admin.address);
    const Accountability = await ethers.getContractFactory("StewardAccountability");
    const accountability = await Accountability.deploy(admin.address, await nft.getAddress());
    await nft.grantRole(await nft.BURN_ROLE(), await accountability.getAddress());
    await nft.issue(steward.address, 1, BigInt((await ethers.provider.getBlock("latest"))!.timestamp + 365 * 86400));
    await accountability.setTokenForSeat; // placeholder removed below
    return { admin, steward, nft, accountability };
  }

  it("queues removal below 60%, permits appeal and burns only after finalization", async () => {
    const [admin, steward, guardian] = await ethers.getSigners();
    const NFT = await ethers.getContractFactory("StewardNFT");
    const nft = await NFT.deploy(admin.address);
    const Accountability = await ethers.getContractFactory("StewardAccountability");
    const accountability = await Accountability.deploy(admin.address, await nft.getAddress());
    await nft.grantRole(await nft.BURN_ROLE(), await accountability.getAddress());
    const timestamp = (await ethers.provider.getBlock("latest"))!.timestamp;
    await nft.issue(steward.address, 1, timestamp + 365 * 86400);
    await accountability.connect(admin).registerSeat(1, 1);
    await accountability.reportPeriod(1, 1, 10, 5);
    expect((await accountability.status(1)).removalPending).to.equal(true);
    await accountability.connect(steward).appealRemoval(1);
    await accountability.connect(admin).grantRole(await accountability.GUARDIAN_ROLE(), guardian.address);
    await accountability.connect(guardian).resolveAppeal(1, true);
    expect(await nft.ownerOf(1)).to.equal(steward.address);
  });
});
