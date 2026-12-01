import { expect } from "chai";
import { ethers } from "hardhat";

describe("ParticipantBadge", () => {
  it("expires after six months without recorded activity", async () => {
    const [admin, member] = await ethers.getSigners();
    const Badge = await ethers.getContractFactory("ParticipantBadge");
    const badge = await Badge.deploy(admin.address);
    await badge.issue(member.address);
    const id = await badge.tokenOf(member.address);
    expect(await badge.isActive(id)).to.equal(true);
    await ethers.provider.send("evm_increaseTime", [180 * 24 * 60 * 60]);
    await ethers.provider.send("evm_mine", []);
    expect(await badge.isActive(id)).to.equal(false);
  });

  it("cannot be transferred or approved", async () => {
    const [admin, member, other] = await ethers.getSigners();
    const Badge = await ethers.getContractFactory("ParticipantBadge");
    const badge = await Badge.deploy(admin.address);
    await badge.issue(member.address);
    const id = await badge.tokenOf(member.address);
    await expect(badge.connect(member).transferFrom(member.address, other.address, id)).to.be.revertedWithCustomError(badge, "Soulbound");
    await expect(badge.connect(member).approve(other.address, id)).to.be.revertedWithCustomError(badge, "Soulbound");
  });
});
