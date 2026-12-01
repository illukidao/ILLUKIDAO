import { expect } from "chai";
import { ethers } from "hardhat";

describe("Voting thresholds", () => {
  it("requires 96 participants for ordinary quorum and more yes than no", async () => {
    const thresholds = await ethers.getContractFactory("ThresholdHarness");
    const harness = await thresholds.deploy();
    expect(await harness.quorum(95, false)).to.equal(false);
    expect(await harness.quorum(96, false)).to.equal(true);
    expect(await harness.passes(48, 47, 1, false)).to.equal(true);
    expect(await harness.passes(47, 48, 1, false)).to.equal(false);
  });

  it("requires 120 participation and 120 affirmative votes for high-stakes decisions", async () => {
    const Factory = await ethers.getContractFactory("ThresholdHarness");
    const harness = await Factory.deploy();
    expect(await harness.quorum(119, true)).to.equal(false);
    expect(await harness.quorum(120, true)).to.equal(true);
    expect(await harness.passes(119, 1, 0, true)).to.equal(false);
    expect(await harness.passes(120, 0, 0, true)).to.equal(true);
  });
});
