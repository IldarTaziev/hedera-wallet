const hre=require('hardhat');
async function main(){const c=await hre.ethers.deployContract('Wallet');await c.waitForDeployment();const address=await c.getAddress();console.log('Contract:',address);require('fs').writeFileSync('.env.local',`VITE_CONTRACT_ADDRESS=${address}\n`);}
main().catch(e=>{console.error(e);process.exitCode=1;});
