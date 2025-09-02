;; Title: ImpactChain - Decentralized Social Impact Platform
;;
;; Summary: Revolutionary blockchain-native ecosystem that bridges donors with 
;; verified causes through cryptographic accountability, real-time impact 
;; metrics, and trustless fund management protocols built on Bitcoin's 
;; security foundation.
;;
;; Description: ImpactChain redefines social impact by eliminating traditional 
;; intermediaries through smart contract automation and immutable transparency. 
;; Donors gain unprecedented visibility into fund utilization while beneficiaries 
;; access global funding pools with milestone-based disbursement. Every transaction 
;; is cryptographically verified, creating an incorruptible chain of social good 
;; that scales from grassroots initiatives to enterprise-level humanitarian efforts

;; CONTRACT GOVERNANCE & OWNERSHIP
(define-data-var contract-owner principal tx-sender)
;; ERROR CONSTANT
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-ALREADY-REGISTERED (err u101))
(define-constant ERR-NOT-FOUND (err u102))
(define-constant ERR-INSUFFICIENT-FUNDS (err u103))
(define-constant ERR-BENEFICIARY-NOT-FOUND (err u104))
(define-constant ERR-UTILIZATION-NOT-FOUND (err u105))
(define-constant ERR-INVALID-INPUT (err u106))
;; ROLE DEFINITIONS - HIERARCHICAL ACCESS CONTRO
(define-constant ROLE-ADMIN u1)
(define-constant ROLE-MODERATOR u2)
(define-constant ROLE-BENEFICIARY u3)
;; DATA STRUCTURES & STORAGE MAP

;; Role mapping for hierarchical access control
(define-map roles
  { user: principal }
  { role: uint }
)

;; Comprehensive beneficiary registry with funding metrics
(define-map beneficiaries
  { id: uint }
  {
    name: (string-utf8 50),
    description: (string-utf8 255),
    target-amount: uint,
    received-amount: uint,
    status: (string-ascii 20),
  }
)

;; Immutable donation ledger with complete audit trail
(define-map donations
  { id: uint }
  {
    donor: principal,
    beneficiary-id: uint,
    amount: uint,
    timestamp: uint,
  }
)

;; Milestone-based fund utilization tracking system
(define-map utilization
  { id: uint }
  {
    beneficiary-id: uint,
    milestone: uint,
    description: (string-utf8 255),
    amount: uint,
    status: (string-ascii 20),
  }
)
;; GLOBAL STATE VARIABLE
(define-data-var beneficiary-count uint u0)
(define-data-var donation-count uint u0)
(define-data-var utilization-count uint u0)
;; PRIVATE UTILITY FUNCTION

;; Validates user authorization against required permission level
(define-private (is-authorized
    (user principal)
    (required-role uint)
  )
  (let ((role-data (default-to { role: u0 } (map-get? roles { user: user }))))
    (>= (get role role-data) required-role)
  )
)

;; Retrieves the latest milestone number for beneficiary tracking
(define-private (get-last-milestone (beneficiary-id uint))
  (var-get utilization-count)
)