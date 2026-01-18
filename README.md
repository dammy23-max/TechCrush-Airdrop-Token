# TechCrush Airdrop Token

This project provides a simple and efficient way to airdrop ERC20 tokens to a list of recipients. It includes an ERC20 token contract (`TechCrushToken.sol`) and an `Airdrop` contract (`Airdrop.sol`) to handle the distribution.

## Contracts

### TechCrushToken.sol

A standard ERC20 token with the following features:
- Name: TechCrush Airdrop Token
- Symbol: TCT
- Initial Supply: 1,000,000 tokens minted to the deployer.

### Airdrop.sol

This contract is responsible for distributing the `TechCrushToken` to multiple addresses.
- **Owner-only airdrops:** Only the owner of the contract can initiate an airdrop.
- **Batch transfers:** Airdrops are performed in a single transaction to a list of addresses and corresponding amounts.
- **Withdraw functionality:** The owner can withdraw any remaining tokens from the contract.

## Getting Started

### Prerequisites

[Foundry](https://getfoundry.sh/) is required to build and test this project.

**macOS / Linux**

Open your terminal and run the following command:
```bash
curl -L https://foundry.paradigm.xyz | bash
```
This will download `foundryup`. Then install Foundry by running:
```bash
foundryup
```

**Windows**

Foundry is best used on Windows through the Windows Subsystem for Linux (WSL).

1.  **Install WSL**:
    Open PowerShell as an administrator and run:
    ```powershell
    wsl --install
    ```
    Follow the on-screen instructions and reboot if prompted.

2.  **Install Foundry in WSL**:
    Open your Linux terminal (e.g., Ubuntu) and run:
    ```bash
    curl -L https://foundry.paradigm.xyz | bash
    foundryup
    ```

**Verification**

To verify Foundry is installed correctly, open a new terminal and run:
```bash
forge --version
```

### Installation

1.  Clone the repository:
    ```shell
    git clone https://github.com/dammy23-max/TechCrush-Airdrop-Token.git
    cd TechCrush-Airdrop-Token
    ```
2.  Install dependencies:
    ```shell
    forge install
    ```

### Build

Compile the contracts:
```shell
forge build
```

### Test

Run the tests to ensure everything is working as expected:
```shell
forge test
```

## Deployment and Usage

### 1. Deploy TechCrushToken

Deploy the `TechCrushToken` contract. The deployer will receive the initial supply of 1,000,000 tokens.

```shell
forge script script/Deploy.s.sol:Deploy --rpc-url <your_rpc_url> --private-key <your_private_key> --broadcast
```

Take note of the deployed `TechCrushToken` address.

### 2. Deploy Airdrop

Deploy the `Airdrop` contract, providing the `TechCrushToken` address as a constructor argument.

Update the `Deploy.s.sol` script with the `TechCrushToken` address and run the deployment script again.

Alternatively, you can deploy using `forge create`:
```shell
forge create src/Airdrop.sol:Airdrop --constructor-args <TechCrushToken_address> --rpc-url <your_rpc_url> --private-key <your_private_key>
```
Take note of the deployed `Airdrop` contract address.

### 3. Fund the Airdrop Contract

Transfer the desired amount of `TechCrushToken` to the `Airdrop` contract address. For example, to transfer 100,000 tokens:

```shell
cast send <TechCrushToken_address> "transfer(address,uint256)" <Airdrop_contract_address> 100000e18 --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### 4. Perform an Airdrop

To perform an airdrop, the owner of the `Airdrop` contract needs to call the `airdrop` function with two arrays:
- `_addresses`: A list of recipient addresses.
- `_amounts`: A list of token amounts to be sent to the corresponding recipients.

Example using `cast`:
```shell
cast send <Airdrop_contract_address> "airdrop(address[],uint256[])" "["<address1>", "<address2>"]" "[<amount1>, <amount2>]" --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### 5. Withdraw Remaining Tokens

The owner can withdraw any remaining tokens from the `Airdrop` contract:
```shell
cast send <Airdrop_contract_address> "withdraw()" --rpc-url <your_rpc_url> --private-key <your_private_key>
```

## Foundry Documentation

For more information on Foundry, please refer to the [Foundry Book](https://book.getfoundry.sh/).