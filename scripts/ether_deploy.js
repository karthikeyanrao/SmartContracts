import { network } from "hardhat";

async function main() {

    const { ethers } = await network.create();

    const myToken = await ethers.deployContract("contracts/erc20.sol:ercTest");

    await myToken.waitForDeployment();

    console.log(
        "Contract deployed to:",
        await myToken.getAddress()
    );
}

main().catch((error) => {
    console.error(error);
    process.exitCode = 1;
});