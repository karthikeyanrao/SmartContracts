import "dotenv/config";
import { defineConfig, configVariable } from "hardhat/config";
import hardhatEthers from "@nomicfoundation/hardhat-ethers";
import hardhatVerify from "@nomicfoundation/hardhat-verify";

export default defineConfig({
    plugins: [hardhatEthers, hardhatVerify],

    solidity: "0.8.27",

    networks: {
        sepolia: {
            type: "http",
            url: configVariable("SEPOLIA_RPC_URL"),
            accounts: [configVariable("PRIVATE_KEY")]
        }
    },
    etherscan: {
        apiKey: {
            sepolia: process.env.ETHERSCAN_API_KEY,
        }
    }
});
