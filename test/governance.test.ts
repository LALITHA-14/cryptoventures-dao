import { ethers } from "hardhat";
import { expect } from "chai";

describe("Governance", function () {

  it("Should create proposal", async function () {

    const Governance = await ethers.getContractFactory("DAOGovernance");

    const governance = await Governance.deploy();

    await governance.waitForDeployment();

    const [owner] = await ethers.getSigners();

    await governance.propose(
      owner.address,
      ethers.parseEther("1"),
      "Investment Proposal"
    );

    const proposal = await governance.proposals(1);

    expect(proposal.id).to.equal(1);
    expect(proposal.proposer).to.equal(owner.address);

  });

});