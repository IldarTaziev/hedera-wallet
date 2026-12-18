require('dotenv').config();
require('@nomicfoundation/hardhat-ethers');
module.exports={solidity:{version:'0.8.24',settings:{evmVersion:'paris'}},networks:{hedera:{url:'https://testnet.hashio.io/api',chainId:296,accounts:process.env.PRIVATE_KEY?[process.env.PRIVATE_KEY]:[]}}};
