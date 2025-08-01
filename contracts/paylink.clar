;; PayLink Protocol - Seamless Crypto Payment Infrastructure
;;
;; Title: PayLink Protocol - Next-Generation Payment Request System
;;
;; Summary: 
;; Revolutionary payment infrastructure that transforms how digital transactions
;; are initiated and completed. PayLink creates secure, time-bound payment
;; requests with automatic settlement capabilities, bridging the gap between
;; traditional payment flows and decentralized finance.
;;
;; Description:
;; PayLink Protocol introduces a sophisticated payment request ecosystem built
;; on Stacks blockchain technology. By leveraging sBTC's stability and Bitcoin's
;; security, the protocol enables merchants, service providers, and individuals
;; to generate smart payment links with embedded business logic. Each PayLink
;; contains configurable parameters including amount, expiration windows, and
;; contextual metadata, while maintaining complete transparency and auditability.
;; The system eliminates payment friction through automated fulfillment tracking,
;; comprehensive state management, and real-time settlement verification.
;;
;; Core Capabilities:
;; - Generate time-sensitive payment requests with smart expiration
;; - Automated sBTC-based settlement with instant confirmation
;; - Multi-state lifecycle management (active, completed, expired, voided)
;; - Advanced indexing for creator and beneficiary tracking
;; - Real-time event broadcasting for integration workflows
;; - Built-in fraud prevention and double-spend protection
;; - Comprehensive analytics and payment history

;; ERROR DEFINITIONS

(define-constant ERR-TAG-EXISTS u100)
(define-constant ERR-NOT-PENDING u101)
(define-constant ERR-INSUFFICIENT-FUNDS u102)
(define-constant ERR-NOT-FOUND u103)
(define-constant ERR-UNAUTHORIZED u104)
(define-constant ERR-EXPIRED u105)
(define-constant ERR-INVALID-AMOUNT u106)
(define-constant ERR-EMPTY-MEMO u107)
(define-constant ERR-MAX-EXPIRATION-EXCEEDED u108)
(define-constant ERR-INVALID-RECIPIENT u109)
(define-constant ERR-SELF-PAYMENT u110)

;; STATE CONSTANTS

(define-constant STATE-PENDING "pending")
(define-constant STATE-PAID "paid")
(define-constant STATE-EXPIRED "expired")
(define-constant STATE-CANCELED "canceled")

;; PROTOCOL CONFIGURATION

;; sBTC token contract reference (mainnet deployment)
(define-constant SBTC-CONTRACT 'ST1F7QA2MDF17S807EPA36TSS8AMEFY4KA9TVGWXT.sbtc-token)

;; Protocol administrator
(define-constant CONTRACT-DEPLOYER tx-sender)

;; Maximum payment request validity (30 days in blocks)
(define-constant MAX-EXPIRATION-BLOCKS u4320)

;; User indexing limit for performance optimization
(define-constant MAX-TAGS-PER-USER u100)

;; Minimum payment threshold (0.00001 sBTC)
(define-constant MIN-PAYMENT-AMOUNT u1000)

;; DATA STRUCTURES

;; Primary payment request storage
(define-map payment-tags
  { id: uint }
  {
    creator: principal,
    recipient: principal,
    amount: uint,
    created-at: uint,
    expires-at: uint,
    memo: (optional (string-ascii 256)),
    state: (string-ascii 16),
    payment-tx: (optional (buff 32)),
    payment-block: (optional uint),
  }
)

;; Creator-based indexing for efficient queries
(define-map creator-index
  { creator: principal }
  {
    tag-ids: (list 100 uint),
    count: uint,
  }
)

;; Recipient-based indexing for efficient queries
(define-map recipient-index
  { recipient: principal }
  {
    tag-ids: (list 100 uint),
    count: uint,
  }
)