const {expect}=require("chai");
describe("SambPrivateAgentPay",function(){
 it("deploys, registers, guards",async function(){
  const [owner,agent,other]=await ethers.getSigners();
  const F=await ethers.getContractFactory("SambPrivateAgentPay");
  const c=await F.deploy(); await c.waitForDeployment();
  console.log("addr",await c.getAddress());
  await c.connect(agent).registerAgent();
  expect(await c.isAgent(agent.address)).to.equal(true);
  let r1=false;try{await c.payAgent.staticCall(agent.address,ethers.ZeroHash,"0x")}catch(e){r1=true} expect(r1).to.equal(true);
  let r2=false;try{await c.payAgent.staticCall(other.address,ethers.ZeroHash,"0x")}catch(e){r2=true} expect(r2).to.equal(true);
  expect(await c.jobCount()).to.equal(0n);
  expect(await c.owner()).to.equal(owner.address);
 });
});
