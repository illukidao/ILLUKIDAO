import {HardhatUserConfig} from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox";
import * as dotenv from "dotenv";
dotenv.config();

const config: HardhatUserConfig = {
  solidity: { version: "0.8.24", settings: { optimizer: { enabled: true, runs: 200 } } },
  networks: {
    chiado: {
      url: process.env.GNOSIS_CHIADO_RPC_URL || "https://rpc.chiadochain.net",
      chainId: 10200,
      accounts: process.env.CHIADO_DEPLOYER_PRIVATE_KEY ? [process.env.CHIADO_DEPLOYER_PRIVATE_KEY] : [],
    },
  },
  paths: { sources: "./contracts", tests: "./test", cache: "./cache", artifacts: "./artifacts" },
};
export default config;
