# PayLink Protocol

> **Next-Generation Payment Request System for the Stacks Blockchain**

Revolutionary payment infrastructure that transforms how digital transactions are initiated and completed. PayLink creates secure, time-bound payment requests with automatic settlement capabilities, bridging the gap between traditional payment flows and decentralized finance.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Clarity](https://img.shields.io/badge/Language-Clarity-blue.svg)](https://clarity-lang.org/)
[![Stacks](https://img.shields.io/badge/Blockchain-Stacks-orange.svg)](https://stacks.co/)

## 🌟 Features

- **Time-Sensitive Payment Requests** - Generate smart payment links with configurable expiration windows
- **Automated sBTC Settlement** - Instant confirmation with Bitcoin-backed security
- **Multi-State Lifecycle Management** - Track payments through pending, paid, expired, and canceled states
- **Advanced Indexing System** - Efficient creator and beneficiary tracking for performance optimization
- **Real-Time Event Broadcasting** - Comprehensive event system for integration workflows
- **Built-in Security** - Fraud prevention, double-spend protection, and authorization controls
- **Analytics & Metrics** - Comprehensive payment history and protocol statistics

## 🏗️ System Overview

PayLink Protocol introduces a sophisticated payment request ecosystem built on Stacks blockchain technology. By leveraging sBTC's stability and Bitcoin's security, the protocol enables merchants, service providers, and individuals to generate smart payment links with embedded business logic.

### Core Components

```text
┌─────────────────────────────────────────────────────────────┐
│                    PayLink Protocol                         │
├─────────────────────────────────────────────────────────────┤
│  Payment Request Management  │  State Management Engine     │
│  • Creation & Validation     │  • Lifecycle Tracking        │
│  • Expiration Handling       │  • Event Broadcasting        │
│  • Cancellation Logic        │  • Status Transitions        │
├─────────────────────────────────────────────────────────────┤
│  Indexing & Analytics       │  Security & Authorization     │
│  • Creator/Recipient Maps    │  • Access Controls           │
│  • Performance Optimization  │  • Fraud Prevention          │
│  • Protocol Metrics          │  • Emergency Pause           │
├─────────────────────────────────────────────────────────────┤
│                 sBTC Integration Layer                      │
│              (Stacks Bitcoin Integration)                   │
└─────────────────────────────────────────────────────────────┘
```

## 🏛️ Contract Architecture

### Data Structures

#### Primary Storage Maps

- **`payment-tags`** - Core payment request storage with complete lifecycle data
- **`creator-index`** - Creator-based indexing for efficient query performance
- **`recipient-index`** - Recipient-based indexing for targeted lookups
- **`contract-stats`** - Protocol analytics and performance metrics

#### State Variables

- **`tag-counter`** - Global payment request identifier counter
- **`contract-paused`** - Emergency protocol pause state

### Function Categories

#### Public Transaction Functions

- `create-payment-tag` - Initialize new payment requests
- `fulfill-payment-tag` - Execute payment settlement
- `cancel-payment-tag` - Creator-authorized cancellation
- `expire-payment-tag` - Mark expired requests
- `toggle-contract-pause` - Emergency protocol control

#### Read-Only Query Functions

- `get-payment-tag` - Retrieve specific payment details
- `get-creator-tags` - Query creator's payment history
- `get-recipient-tags` - Query recipient's incoming payments
- `can-expire-tag` - Validate expiration eligibility
- `get-contract-stats` - Protocol analytics access

## 🔄 Data Flow

### Payment Request Lifecycle

```mermaid
graph TD
    A[Creator Initiates Payment Request] --> B[Validation & Creation]
    B --> C[PENDING State]
    C --> D{Payment Action}
    D -->|Fulfilled| E[sBTC Transfer]
    D -->|Canceled| F[CANCELED State]
    D -->|Expired| G[EXPIRED State]
    E --> H[PAID State]
    
    C --> I{Expiration Check}
    I -->|Not Expired| C
    I -->|Expired| G
    
    F --> J[Event Broadcast]
    G --> J
    H --> J
    J --> K[Analytics Update]
```

### Transaction Flow

1. **Request Creation**
   - Input validation (amount, expiration, recipient)
   - State initialization with PENDING status
   - Index registration for creator and recipient
   - Event broadcasting for integration systems

2. **Payment Fulfillment**
   - Authorization and state verification
   - sBTC token transfer execution
   - State transition to PAID
   - Analytics metrics update

3. **Request Management**
   - Creator cancellation capabilities
   - Automatic expiration handling
   - Real-time status tracking

## 🚀 Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Stacks development environment
- Node.js 16+ - For testing and deployment scripts
- Stacks CLI - For blockchain interaction

### Installation

```bash
# Clone the repository
git clone https://github.com/akan-uduak/paylink.git
cd paylink

# Install dependencies
npm install

# Run contract checks
clarinet check
```

### Testing

```bash
# Run the test suite
npm test

# Or use Clarinet directly
clarinet test
```

## 📋 Usage Examples

### Creating a Payment Request

```clarity
;; Create a payment request for 1000 sBTC (0.001 sBTC)
;; Valid for 144 blocks (~24 hours)
(contract-call? .paylink create-payment-tag
  'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM  ;; recipient
  u1000000                                      ;; amount (1000000 = 0.001 sBTC)
  u144                                          ;; expires in 144 blocks
  (some "Invoice #12345 - Web Development")     ;; memo
)
```

### Fulfilling a Payment

```clarity
;; Pay a specific payment request
(contract-call? .paylink fulfill-payment-tag u1)
```

### Querying Payment History

```clarity
;; Get all payment requests created by a user
(contract-call? .paylink get-creator-tags tx-sender)

;; Get specific payment details
(contract-call? .paylink get-payment-tag u1)
```

## 🔧 Configuration

### Protocol Constants

- **Maximum Expiration**: 4,320 blocks (~30 days)
- **Minimum Payment**: 1,000 units (0.00001 sBTC)
- **Index Limit**: 100 tags per user for performance
- **sBTC Contract**: Configurable for different networks

### Network Deployment

The contract includes environment-specific configurations in the `settings/` directory:

- `Devnet.toml` - Local development configuration
- `Testnet.toml` - Testnet deployment settings
- `Mainnet.toml` - Production mainnet configuration

## 🛡️ Security Features

### Access Controls

- Creator-only cancellation rights
- Deployer-exclusive pause functionality
- Self-payment prevention

### Validation Layer

- Input sanitization and bounds checking
- State transition verification
- Expiration enforcement

### Emergency Procedures

- Protocol pause capability for critical situations
- State recovery mechanisms
- Comprehensive audit trails

## 📊 Analytics & Monitoring

The protocol provides comprehensive analytics through the `contract-stats` system:

- **tags-created** - Total payment requests generated
- **tags-fulfilled** - Successfully completed payments
- **tags-canceled** - Creator-canceled requests
- **tags-expired** - Automatically expired requests

### Event Broadcasting

All state changes emit structured events for external monitoring:

```clarity
{
  event: "payment-tag-created",
  tag-id: u1,
  creator: 'ST1...',
  recipient: 'ST2...',
  amount: u1000000,
  expires-at: u1000,
  memo: (some "Description")
}
```

## 🤝 Contributing

We welcome contributions to the PayLink Protocol! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details on:

- Code style and standards
- Testing requirements
- Pull request process
- Security disclosure procedures

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
