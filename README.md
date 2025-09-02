# ImpactChain 🌍

## Decentralized Social Impact Platform on Stacks Blockchain

[![Clarity Version](https://img.shields.io/badge/Clarity-v3-blue)](https://docs.stacks.co/clarity)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Tests](https://img.shields.io/badge/Tests-Vitest-green)](https://vitest.dev/)

## 🎯 Overview

ImpactChain is a revolutionary blockchain-native ecosystem that bridges donors with verified causes through cryptographic accountability, real-time impact metrics, and trustless fund management protocols built on Bitcoin's security foundation.

The platform redefines social impact by eliminating traditional intermediaries through smart contract automation and immutable transparency. Donors gain unprecedented visibility into fund utilization while beneficiaries access global funding pools with milestone-based disbursement. Every transaction is cryptographically verified, creating an incorruptible chain of social good that scales from grassroots initiatives to enterprise-level humanitarian efforts.

## 🚀 Key Features

### 🔐 Trustless Transparency

- **Immutable Audit Trail**: Every donation and fund utilization is permanently recorded on the blockchain
- **Real-time Visibility**: Donors can track exactly how their contributions are being used  
- **Cryptographic Verification**: All transactions are mathematically provable and tamper-proof

### 👥 Hierarchical Access Control

- **Role-based Permissions**: Admin, Moderator, and Beneficiary roles with specific capabilities
- **Secure Governance**: Multi-layered authorization prevents unauthorized access
- **Self-Sovereign Identity**: Users maintain control over their participation

### 💰 Milestone-based Fund Management

- **Progressive Disbursement**: Funds are released based on verified milestones
- **Automated Validation**: Smart contracts ensure compliance before fund release
- **Performance Tracking**: Comprehensive metrics for impact measurement

### 🌐 Global Accessibility

- **Borderless Donations**: Accept contributions from anywhere in the world
- **No Intermediaries**: Direct peer-to-peer value transfer
- **Low Fees**: Minimal transaction costs compared to traditional payment processors

## 🏗️ Architecture

### Smart Contract Structure

```text
ImpactChain Contract
├── Access Control System
│   ├── Role Management (Admin/Moderator/Beneficiary)
│   └── Permission Validation
├── Beneficiary Registry
│   ├── Registration & Verification
│   └── Profile Management
├── Donation Engine
│   ├── Secure Fund Transfer
│   └── Transaction Recording
└── Utilization Oversight
    ├── Milestone Tracking
    └── Fund Approval System
```

### Data Models

#### Beneficiaries

```clarity
{
  name: (string-utf8 50),
  description: (string-utf8 255),
  target-amount: uint,
  received-amount: uint,
  status: (string-ascii 20)
}
```

#### Donations

```clarity
{
  donor: principal,
  beneficiary-id: uint,
  amount: uint,
  timestamp: uint
}
```

#### Utilization Milestones

```clarity
{
  beneficiary-id: uint,
  milestone: uint,
  description: (string-utf8 255),
  amount: uint,
  status: (string-ascii 20)
}
```

## 🛠️ Technical Stack

- **Blockchain**: Stacks (Bitcoin Layer 2)
- **Smart Contract Language**: Clarity v3
- **Testing Framework**: Vitest with Clarinet SDK
- **Development Tools**: Clarinet CLI
- **Package Manager**: npm

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- [Node.js](https://nodejs.org/) (v16 or higher)
- [Clarinet](https://docs.hiro.so/clarinet) (v2.0 or higher)
- [Git](https://git-scm.com/)

## 🚀 Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/bolajiu/impact-chain.git
cd impact-chain
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Run Tests

```bash
# Run all tests
npm test

# Run tests with coverage report
npm run test:report

# Watch mode for development
npm run test:watch
```

### 4. Check Contract Syntax

```bash
clarinet check
```

### 5. Deploy to Devnet

```bash
clarinet deploy --devnet
```

## 📖 API Reference

### Public Functions

#### Access Control

##### `set-role`

Assigns a role to a user (Owner only).

```clarity
(set-role (user principal) (new-role uint))
```

**Parameters:**

- `user`: Principal address to assign role to
- `new-role`: Role level (1=Admin, 2=Moderator, 3=Beneficiary)

**Returns:** `(response bool uint)`

##### `remove-role`

Revokes user permissions (Owner only).

```clarity
(remove-role (user principal))
```

#### Beneficiary Management

##### `register-beneficiary`

Registers a new charity beneficiary (Moderator+ access).

```clarity
(register-beneficiary 
  (name (string-utf8 50))
  (description (string-utf8 255))
  (target-amount uint))
```

**Parameters:**

- `name`: Beneficiary name (max 50 characters)
- `description`: Detailed description (max 255 characters)  
- `target-amount`: Funding goal in microSTX

**Returns:** `(response uint uint)` - Beneficiary ID on success

#### Donation Processing

##### `donate`

Processes a secure donation with automatic tracking.

```clarity
(donate (beneficiary-id uint) (amount uint))
```

**Parameters:**

- `beneficiary-id`: Target beneficiary identifier
- `amount`: Donation amount in microSTX

**Returns:** `(response bool uint)`

#### Fund Utilization

##### `add-utilization`

Creates a new fund utilization milestone (Admin only).

```clarity
(add-utilization 
  (beneficiary-id uint)
  (description (string-utf8 255))
  (amount uint))
```

##### `approve-utilization`

Approves fund utilization with balance verification (Admin only).

```clarity
(approve-utilization (beneficiary-id uint) (milestone uint))
```

### Read-Only Functions

#### `get-beneficiary`

Retrieves complete beneficiary profile by ID.

```clarity
(get-beneficiary (id uint))
```

#### `get-donation-by-id`

Retrieves donation record with transaction details.

```clarity
(get-donation-by-id (donation-id uint))
```

#### `get-utilization-by-id`

Retrieves utilization milestone details.

```clarity
(get-utilization-by-id (utilization-id uint))
```

## 🧪 Testing

The project includes comprehensive test coverage using Vitest and Clarinet SDK:

```bash
# Run specific test file
npx vitest tests/impact-chain.test.ts

# Generate coverage report
npm run test:report

# Interactive watch mode
npm run test:watch
```

### Test Categories

- **Unit Tests**: Individual function testing
- **Integration Tests**: End-to-end workflow validation
- **Security Tests**: Access control and permission validation
- **Error Handling**: Edge case and failure scenario testing

## 🔒 Security Considerations

### Access Control

- Role-based permission system prevents unauthorized actions
- Owner cannot assign roles to themselves (prevents privilege escalation)
- Users cannot remove their own roles (prevents self-lockout)

### Fund Safety

- All donations are held in the contract until milestone approval
- Utilization amounts are validated against available balances
- Immutable transaction records prevent tampering

### Input Validation

- All string inputs are length-validated
- Numeric inputs must be positive values
- Beneficiary existence is verified before operations

## 🚀 Deployment

### Devnet Deployment

1. Configure your Clarinet.toml settings
2. Deploy to devnet:

```bash
clarinet deploy --devnet
```

### Testnet Deployment

1. Update settings/Testnet.toml with your configuration
2. Deploy to testnet:

```bash
clarinet deploy --testnet
```

### Mainnet Deployment

1. Update settings/Mainnet.toml with production configuration
2. Deploy to mainnet:

```bash
clarinet deploy --mainnet
```

## 📊 Usage Examples

### Register a Beneficiary

```javascript
import { Cl } from "@stacks/transactions";

// Register new beneficiary (requires Moderator role)
const registerCall = Cl.contractCall({
  contractAddress: "SP2ZQXXXXXXXXXXXXXXXXXXXXXXXX",
  contractName: "impact-chain",
  functionName: "register-beneficiary",
  functionArgs: [
    Cl.stringUtf8("Global Education Initiative"),
    Cl.stringUtf8("Providing quality education to underserved communities worldwide"),
    Cl.uint(1000000000) // 1000 STX target
  ]
});
```

### Make a Donation

```javascript
// Donate to beneficiary ID 1
const donateCall = Cl.contractCall({
  contractAddress: "SP2ZQXXXXXXXXXXXXXXXXXXXXXXXX", 
  contractName: "impact-chain",
  functionName: "donate",
  functionArgs: [
    Cl.uint(1), // beneficiary ID
    Cl.uint(50000000) // 50 STX donation
  ]
});
```

### Track Fund Utilization

```javascript
// Add utilization milestone (Admin only)
const utilizationCall = Cl.contractCall({
  contractAddress: "SP2ZQXXXXXXXXXXXXXXXXXXXXXXXX",
  contractName: "impact-chain", 
  functionName: "add-utilization",
  functionArgs: [
    Cl.uint(1), // beneficiary ID
    Cl.stringUtf8("Purchase educational materials for 100 students"),
    Cl.uint(25000000) // 25 STX utilization
  ]
});
```

## 🤝 Contributing

We welcome contributions to ImpactChain! Please follow these steps:

1. **Fork the Repository**
2. **Create a Feature Branch**

   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **Make Your Changes**
4. **Add Tests** for any new functionality
5. **Run the Test Suite**

   ```bash
   npm test
   ```

6. **Commit Your Changes**

   ```bash
   git commit -m 'Add amazing feature'
   ```

7. **Push to Your Branch**

   ```bash
   git push origin feature/amazing-feature
   ```

8. **Open a Pull Request**

### Development Guidelines

- Follow Clarity best practices and conventions
- Maintain comprehensive test coverage (>90%)
- Include clear documentation for new features
- Ensure all tests pass before submitting PR
- Use descriptive commit messages

## 📝 Error Codes

| Code | Constant | Description |
|------|----------|-------------|
| 100 | ERR-NOT-AUTHORIZED | Insufficient permissions for operation |
| 101 | ERR-ALREADY-REGISTERED | Entity already exists in system |
| 102 | ERR-NOT-FOUND | Requested resource not found |
| 103 | ERR-INSUFFICIENT-FUNDS | Insufficient balance for operation |
| 104 | ERR-BENEFICIARY-NOT-FOUND | Beneficiary ID does not exist |
| 105 | ERR-UTILIZATION-NOT-FOUND | Utilization milestone not found |
| 106 | ERR-INVALID-INPUT | Invalid input parameters provided |

## 🗺️ Roadmap

### Phase 1: Core Platform ✅

- [x] Smart contract development
- [x] Basic donation functionality
- [x] Role-based access control
- [x] Milestone tracking system

### Phase 2: Enhanced Features 🚧

- [ ] Multi-token support (beyond STX)
- [ ] Automated milestone verification
- [ ] Impact metrics calculation
- [ ] Reputation system for beneficiaries

### Phase 3: Ecosystem Expansion 📋

- [ ] Mobile application
- [ ] Web dashboard
- [ ] API integrations
- [ ] Third-party audit tools

### Phase 4: Advanced Analytics 📋

- [ ] AI-powered impact prediction
- [ ] Fraud detection algorithms
- [ ] Cross-chain interoperability
- [ ] Governance token implementation

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙋‍♂️ Support

### Documentation

- [Stacks Documentation](https://docs.stacks.co/)
- [Clarity Language Reference](https://docs.stacks.co/clarity)
- [Clarinet Documentation](https://docs.hiro.so/clarinet)
