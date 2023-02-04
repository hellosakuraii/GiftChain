const hre = require('hardhat');
async function main() {
  const RedPacket = await hre.ethers.getContractFactory('RedPacket');
  const red = await RedPacket.deploy(); await red.deployed(); console.log('RedPacket:', red.address);
  const Tip = await hre.ethers.getContractFactory('Tip');
  const tip = await Tip.deploy(); await tip.deployed(); console.log('Tip:', tip.address);
}
main().catch((e)=>{ console.error(e); process.exit(1); });
