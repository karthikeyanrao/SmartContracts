import Web3 from "web3";
import fs from "fs";
import dotenv from "dotenv";

dotenv.config();

// Create web3 connection
const web3 = new Web3(
    process.env.SEPOLIA_RPC_URL
);

// Create wallet from private key
const account =
    web3.eth.accounts.privateKeyToAccount(
        process.env.PRIVATE_KEY
    );

// Add wallet to web3
web3.eth.accounts.wallet.add(account);

// Read compiled artifact
const artifact = JSON.parse(
    fs.readFileSync(
        "./artifacts/contracts/openzeppelin/erc20.sol/ercTest.json"
    )
);

// Extract ABI and bytecode
const abi = artifact.abi;
const bytecode = artifact.bytecode;

async function main() {

    // Create contract object
    const contract =
        new web3.eth.Contract(abi);

    console.log("Deploying contract...");

    // Deploy contract
    const deployedContract =
        await contract.deploy({
            data: bytecode
        }).send({
            from: account.address,
            gas: 3000000
        });

    console.log(
        "Contract deployed to:",
        deployedContract.options.address
    );
}

main().catch(console.error);