// ╔══════════════════════════════════════════════════════════════════════════════╗
// ║  ITI VHL – Test Plans                                                        ║
// ║                                                                              ║
// ║  Unit test plans (one per actor):                                            ║
// ║    TestPlan-TrustAnchor   – responder role in ITI-131 and ITI-132           ║
// ║    TestPlan-VHLSharer     – initiator in 131/132, responder in 133/135      ║
// ║    TestPlan-VHLReceiver   – initiator in 131/132/135, responder in 134      ║
// ║                                                                              ║
// ║  Integration test plans:                                                     ║
// ║    TestPlan-TrustEstablishment – 131 + 132 cross-actor trust workflow        ║
// ║    TestPlan-QRCodeFlow         – 133 + 134 + 135 QR code pipeline           ║
// ║                                                                              ║
// ║  Atomic feature file pattern per transaction (4 files per transaction):      ║
// ║    ITI-nnn-{name}-message.feature    – message semantics (shared)           ║
// ║    ITI-nnn-{name}-initiator.feature  – initiator expected actions           ║
// ║    ITI-nnn-{name}-responder.feature  – responder expected actions           ║
// ║    ITI-nnn-{name}-security.feature   – security considerations (shared)     ║
// ║                                                                              ║
// ║  Feature files live under input/tests/features/                              ║
// ╚══════════════════════════════════════════════════════════════════════════════╝

// ╔══════════════════════════════════════════════════════════════════════════════╗
// ║  TEMPORARILY DISABLED — DO NOT DELETE                                        ║
// ║                                                                              ║
// ║  Everything below is commented out so the ci-build on build.fhir.org can     ║
// ║  complete. TestPlan is an R5-and-later resource and this IG is published     ║
// ║  at fhirVersion 4.0.1 (sushi-config.yaml). The build.fhir.org publisher      ║
// ║  (6.0.0-snapshot1) aborts while parsing the generated resources with:        ║
// ║                                                                              ║
// ║      Error parsing .../TestPlan-TestPlan-QRCodeFlow:                         ║
// ║      The resource TestPlan cannot be converted from R5 to RN                 ║
// ║                                                                              ║
// ║  The locally cached publisher (2.2.11) passes these through, so the failure  ║
// ║  appears only in the ci-build.                                               ║
// ║                                                                              ║
// ║  RESTORE by deleting the /* on the next line and the */ at end of file,      ║
// ║  once the publisher handles TestPlan in an R4 IG, or once this IG moves to   ║
// ║  a FHIR version that carries TestPlan natively. Restore at the same time:    ║
// ║    - the Unit Test Procedure links in input/pagecontent/testplan.md          ║
// ║    - the banner at the top of that page                                      ║
// ╚══════════════════════════════════════════════════════════════════════════════╝

/*

Alias: $gherkin = urn:ietf:bcp:13  // IANA media-type registry used as language system

// ─────────────────────────────────────────────────────────────────────────────
// Trust Anchor
//   ITI-131  Submit PKI Material with DID    – Responder role
//   ITI-132  Retrieve Trust List with DID    – Responder role
// ─────────────────────────────────────────────────────────────────────────────

Instance:   TestPlan-TrustAnchor
InstanceOf: TestPlan
Title:      "Test Plan – Trust Anchor"
Usage:      #definition
* url         = "https://profiles.ihe.net/ITI/VHL/TestPlan/TestPlan-TrustAnchor"
* name        = "TestPlan_TrustAnchor"
* status      = #active
* description = """
Unit test plan for the **Trust Anchor** actor of the IHE ITI Verifiable Health Links (VHL) profile.

Scope: validates all behaviour expected of a Trust Anchor as described in ITI-131 (responder)
and ITI-132 (responder). Each test suite (testCase) corresponds to one transaction and exercises
three atomic feature files: message semantics (shared), responder expected actions, and security
considerations.
"""
* scope[+] = Reference(TrustAnchor)


// ── Suite 1 : ITI-131  Submit PKI Material with DID (Responder) ──────────────

* testCase[+].sequence = 1
* testCase[=].testRun[+].narrative = """
**ITI-131 Message Semantics** – Verifies the DID Document message format that the Trust Anchor
must validate: mandatory @context / id / verificationMethod fields, verification method structure,
a verificationMethod array carrying more than one entry with each validated independently,
public key format (JWK/RFC 7517), private key exclusion, accepted cryptographic suites, key
strength (P-256+), and HTTP PUT / Content-Type requirements.
Source: section 2:3.131.4.1.2 (Message Semantics).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-131-submit-pki-material-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-131 Trust Anchor Expected Actions** – Verifies structural and cryptographic validation,
identity authentication and authorisation, cataloguing, rejection criteria, revocation and
update support, and correct HTTP response codes (201 / 400 / 401 / 403 / 422).
Source: sections 2:3.131.4.1.3 (Responder) and 2:3.131.4.2 (Response Message).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-131-submit-pki-material-responder.feature"

* testCase[=].testRun[+].narrative = """
**ITI-131 Security Considerations** – Verifies §2:3.131.5 requirements: DID Document integrity
(signed submissions), key material security (private key exclusion, minimum strength), identity
verification (TLS, authentication mechanisms), DID Document validation (approved algorithms,
usage arrays), and revocation distribution controls.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-131-submit-pki-material-security.feature"


// ── Suite 2 : ITI-132  Retrieve Trust List with DID (Responder) ──────────────

* testCase[+].sequence = 2
* testCase[=].testRun[+].narrative = """
**ITI-132 Message Semantics** – Verifies the request message options (single-DID GET,
bulk GET, mCSD query, URL encoding, optional query parameters) and response message
formats (single DID Document, collection, mCSD searchset Bundle, returned DID Document
content requirements).
Source: section 2:3.132.4 (Request and Response Messages).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-132-retrieve-trust-list-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-132 Trust Anchor Expected Actions** – Verifies active-document-only filtering (no
revoked/expired DID Documents), authentication and authorisation enforcement (401/403),
404 handling for unknown DIDs, and optional response signing.
Source: sections 2:3.132.4.2 (Response Message) and 2:3.132.5 (Security Considerations).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-132-retrieve-trust-list-responder.feature"

* testCase[=].testRun[+].narrative = """
**ITI-132 Security Considerations** – Verifies TLS enforcement, response integrity
verification, access control restrictions, and revocation propagation requirements.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-132-retrieve-trust-list-security.feature"


// ─────────────────────────────────────────────────────────────────────────────
// VHL Sharer
//   ITI-131  Submit PKI Material with DID    – Initiator role
//   ITI-132  Retrieve Trust List with DID    – Initiator role
//   ITI-133  Generate VHL                    – Responder role
//   ITI-135  Retrieve Manifest               – Responder role
// ─────────────────────────────────────────────────────────────────────────────

Instance:   TestPlan-VHLSharer
InstanceOf: TestPlan
Title:      "Test Plan – VHL Sharer"
Usage:      #definition
* url         = "https://profiles.ihe.net/ITI/VHL/TestPlan/TestPlan-VHLSharer"
* name        = "TestPlan_VHLSharer"
* status      = #active
* description = """
Unit test plan for the **VHL Sharer** actor of the IHE ITI Verifiable Health Links (VHL) profile.

Scope: validates all behaviour expected of a VHL Sharer across its four transactions:
submitting its own PKI material (ITI-131 initiator), retrieving the trust list to obtain peer
keys (ITI-132 initiator), generating VHLs on demand (ITI-133 responder), and serving document
manifests to authorised VHL Receivers (ITI-135 responder). Each test suite corresponds to one
transaction and exercises three atomic feature files.
"""
* scope[+] = Reference(VHLSharer)


// ── Suite 1 : ITI-131  Submit PKI Material with DID (Initiator) ──────────────

* testCase[+].sequence = 1
* testCase[=].testRun[+].narrative = """
**ITI-131 Message Semantics** – Shared message format file (same as Trust Anchor suite 1).
Verifies the DID Document structure the VHL Sharer must construct.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-131-submit-pki-material-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-131 VHL Sharer Initiator Expected Actions** – Verifies key pair generation, submission
pathways (direct HTTP PUT, indirect publication, offline), provenance metadata, response
handling (201/400/401/403/422), and secure private key retention.
Source: sections 2:3.131.4.1.2 (Message Semantics) and 2:3.131.4.1.3 (Initiator Expected Actions).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-131-submit-pki-material-initiator.feature"

* testCase[=].testRun[+].narrative = """
**ITI-131 Security Considerations** – Shared security file (same as Trust Anchor suite 1).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-131-submit-pki-material-security.feature"


// ── Suite 2 : ITI-132  Retrieve Trust List with DID (Initiator) ──────────────

* testCase[+].sequence = 2
* testCase[=].testRun[+].narrative = """
**ITI-132 Message Semantics** – Shared message format file.
Verifies the request/response format for the trust list retrieval.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-132-retrieve-trust-list-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-132 VHL Sharer Initiator Expected Actions** – Verifies that the VHL Sharer correctly
constructs retrieval requests, sends them over TLS, validates and caches returned DID Documents,
maps verification methods, tracks expiry, handles revocation notifications, and processes
error responses (401/403/404).
Source: sections 2:3.132.4.1 (Request Message) and 2:3.132.4.2.3 (Initiator Expected Actions).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-132-retrieve-trust-list-initiator.feature"

* testCase[=].testRun[+].narrative = """
**ITI-132 Security Considerations** – Shared security file.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-132-retrieve-trust-list-security.feature"


// ── Suite 3 : ITI-133  Generate VHL (Responder) ───────────────────────────────

* testCase[+].sequence = 3
* testCase[=].testRun[+].narrative = """
**ITI-133 Message Semantics** – Verifies the $generate-vhl request parameter definitions
(sourceIdentifier, exp, flag, label, passcode) and the response format
(HTTP 200, FHIR Parameters, Binary qrcode, HC1: prefix).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-133-generate-vhl-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-133 VHL Sharer Responder Expected Actions** – Verifies the complete VHL generation
pipeline: passcode hashing (bcrypt/Argon2/PBKDF2), folder ID (256-bit entropy) and 32-byte
encryption key generation, VHL payload construction (url/key/flag/v), mandatory manifest URL
parameters, HCERT/CWT encoding (COSE signing → ZLIB → Base45 → HC1: prefix), QR code
generation (ISO/IEC 18004:2015 Alphanumeric mode Q), and error OperationOutcome responses.
Source: sections 2:3.133.4.1.3 (Responder Expected Actions) and 2:3.133.4.2 (Response Message).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-133-generate-vhl-responder.feature"

* testCase[=].testRun[+].narrative = """
**ITI-133 Security Considerations** – Verifies HTTPS enforcement, passcode security
(no plaintext storage, no embedding in QR code), key entropy requirements, and PHI exclusion.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-133-generate-vhl-security.feature"


// ── Suite 4 : ITI-135  Retrieve Manifest (Responder) ─────────────────────────

* testCase[+].sequence = 4
* testCase[=].testRun[+].narrative = """
**ITI-135 Message Semantics** – Verifies request format (HTTP POST /List/_search,
Content-Type, Accept, FHIR search parameters, SHL parameters, HTTP Message Signature
headers) and response format (searchset Bundle structure, search.mode, error codes).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-135-retrieve-manifest-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-135 VHL Sharer Responder Expected Actions** – Verifies HTTP Message Signature
verification (keyid lookup, RFC 9421 signature base, Content-Digest), Sign Manifest Request Option (OAuth with SSRAA)
token validation, VHL authorisation (folder ID, expiry, revocation, passcode hash comparison),
FHIR search execution (_include support), Bundle construction, error codes (400/401/403/404/429/500),
rate limiting, and audit logging.
Source: sections 2:3.135.4.1.3 (Expected Actions), 2:3.135.4.2 (Response Message),
and 2:3.135.5 (Security Considerations).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-135-retrieve-manifest-responder.feature"

* testCase[=].testRun[+].narrative = """
**ITI-135 Security Considerations** – Verifies TLS requirements, replay prevention (signature
timestamp freshness, OAuth jti uniqueness), passcode timing-attack protection, trust list
enforcement, and audit logging (no plaintext passcode in logs).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-135-retrieve-manifest-security.feature"


// ─────────────────────────────────────────────────────────────────────────────
// VHL Receiver
//   ITI-131  Submit PKI Material with DID    – Initiator role
//   ITI-132  Retrieve Trust List with DID    – Initiator role
//   ITI-134  Provide VHL                     – Responder role
//   ITI-135  Retrieve Manifest               – Initiator role
// ─────────────────────────────────────────────────────────────────────────────

Instance:   TestPlan-VHLReceiver
InstanceOf: TestPlan
Title:      "Test Plan – VHL Receiver"
Usage:      #definition
* url         = "https://profiles.ihe.net/ITI/VHL/TestPlan/TestPlan-VHLReceiver"
* name        = "TestPlan_VHLReceiver"
* status      = #active
* description = """
Unit test plan for the **VHL Receiver** actor of the IHE ITI Verifiable Health Links (VHL) profile.

Scope: validates all behaviour expected of a VHL Receiver across its four transactions:
submitting its own PKI material (ITI-131 initiator), retrieving the trust list (ITI-132
initiator), decoding and validating a VHL QR code (ITI-134 responder), and requesting the
document manifest (ITI-135 initiator). Each test suite exercises three atomic feature files.
"""
* scope[+] = Reference(VHLReceiver)


// ── Suite 1 : ITI-131  Submit PKI Material with DID (Initiator) ──────────────

* testCase[+].sequence = 1
* testCase[=].testRun[+].narrative = """
**ITI-131 Message Semantics** – Shared message format file.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-131-submit-pki-material-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-131 VHL Receiver Initiator Expected Actions** – The VHL Receiver shares the same
initiator requirements as the VHL Sharer: key pair generation, submission pathway, provenance
metadata, response handling, and private key retention.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-131-submit-pki-material-initiator.feature"

* testCase[=].testRun[+].narrative = """
**ITI-131 Security Considerations** – Shared security file.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-131-submit-pki-material-security.feature"


// ── Suite 2 : ITI-132  Retrieve Trust List with DID (Initiator) ──────────────

* testCase[+].sequence = 2
* testCase[=].testRun[+].narrative = """
**ITI-132 Message Semantics** – Shared message format file.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-132-retrieve-trust-list-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-132 VHL Receiver Initiator Expected Actions** – Verifies that the VHL Receiver correctly
constructs retrieval requests, validates and caches returned DID Documents, maps public keys to
intended uses, tracks expiry, handles revocation notifications, and processes error responses.
Source: sections 2:3.132.4.1, 2:3.132.4.2.3, and 2:3.132.5.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-132-retrieve-trust-list-initiator.feature"

* testCase[=].testRun[+].narrative = """
**ITI-132 Security Considerations** – Shared security file.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-132-retrieve-trust-list-security.feature"


// ── Suite 3 : ITI-134  Provide VHL (Responder / Decoder) ─────────────────────

* testCase[+].sequence = 3
* testCase[=].testRun[+].narrative = """
**ITI-134 Message Semantics** – Verifies the VHL QR code message format: ISO/IEC 18004:2015
Alphanumeric mode, HC1: prefix, Base45 encoding, ZLIB/DEFLATE compression, CWT structure
(protected header: alg/kid, claims: exp/iat/hcert), and VHL payload fields (url/key/flag/exp).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-134-provide-vhl-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-134 VHL Receiver Responder Expected Actions** – Verifies the complete nine-step decode
pipeline: QR scanning (ISO/IEC 18004:2015), HC1: verification, Base45 decoding, ZLIB
decompression, CWT parsing (RFC 8392), COSE signature verification (RFC 8152) using the
trust list, CWT claims validation (exp/iat), hcert extraction (claim key -260 / 5), and VHL
payload validation (url/key/flag/exp). Also covers post-decoding actions, all decode failure
rejections, and optional acknowledgment.
Source: sections 2:3.134.4.1.3 (Expected Actions) and 2:3.134.5 (Security).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-134-provide-vhl-responder.feature"

* testCase[=].testRun[+].narrative = """
**ITI-134 Security Considerations** – Verifies signature verification requirements, trust list
enforcement, expiry enforcement, PHI exclusion from the QR payload, and acknowledgment safety.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-134-provide-vhl-security.feature"


// ── Suite 4 : ITI-135  Retrieve Manifest (Initiator) ─────────────────────────

* testCase[+].sequence = 4
* testCase[=].testRun[+].narrative = """
**ITI-135 Message Semantics** – Shared message format file.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-135-retrieve-manifest-message.feature"

* testCase[=].testRun[+].narrative = """
**ITI-135 VHL Receiver Initiator Expected Actions** – Verifies request construction (HTTP POST
/List/_search), HTTP Message Signature creation (Content-Digest, Signature-Input with keyid/alg/created,
Signature), Sign Manifest Request Option (OAuth with SSRAA) (client_credentials, private_key_jwt, required scopes, Bearer
header, token caching), TLS requirements, and Bundle response processing (match/include search.mode,
individual DocumentReference retrieval fallback).
Source: sections 2:3.135.4.1 (Request Message) and 2:3.135.5.2 (HTTP Message Signatures).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-135-retrieve-manifest-initiator.feature"

* testCase[=].testRun[+].narrative = """
**ITI-135 Security Considerations** – Shared security file.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "ITI-135-retrieve-manifest-security.feature"


// ─────────────────────────────────────────────────────────────────────────────
// Integration: Trust Establishment
//   Actors: VHL Sharer + Trust Anchor + VHL Receiver
//   Transactions: ITI-131 + ITI-132
// ─────────────────────────────────────────────────────────────────────────────

Instance:   TestPlan-TrustEstablishment
InstanceOf: TestPlan
Title:      "Integration Test Plan – Trust Establishment"
Usage:      #definition
* url         = "https://profiles.ihe.net/ITI/VHL/TestPlan/TestPlan-TrustEstablishment"
* name        = "TestPlan_TrustEstablishment"
* status      = #active
* description = """
Integration test plan for the **Trust Establishment** workflow of the IHE ITI Verifiable Health
Links (VHL) profile.

Scope: validates multi-actor, cross-transaction scenarios that span ITI-131 (Submit PKI Material)
and ITI-132 (Retrieve Trust List) and cannot be covered by unit tests. Tests verify that a DID
Document submitted in 131 is subsequently retrievable via 132 in the same session, that both
the VHL Sharer and VHL Receiver can retrieve peer keys, that a full round-trip signature
verification succeeds, and that revocation propagates correctly across actors.

Actors exercised: VHL Sharer, Trust Anchor, VHL Receiver.
"""
* scope[+] = Reference(VHLSharer)
* scope[+] = Reference(TrustAnchor)
* scope[+] = Reference(VHLReceiver)


// ── Suite 1 : Cross-actor Trust Establishment (131 + 132) ────────────────────

* testCase[+].sequence = 1
* testCase[=].testRun[+].narrative = """
Execute all scenarios in the Gherkin integration feature file
`integration-trust-establishment.feature`.

Scenario groups:
- **Group A – PKI Submission (131):** VHL Sharer and VHL Receiver each submit a DID Document;
  Trust Anchor validates and catalogs both.
- **Group B – Trust Retrieval by VHL Receiver (132):** VHL Receiver retrieves the newly
  registered VHL Sharer DID Document and all active DID Documents.
- **Group C – Trust Retrieval by VHL Sharer (132):** VHL Sharer retrieves its own DID Document
  and the VHL Receiver's DID Document to prepare for manifest authentication.
- **Group D – Round-trip Verification:** Verifies that the VHL Receiver can successfully verify
  a VHL Sharer signature using the public key retrieved in Group B/C; verifies rejection of
  signatures from unknown DIDs.
- **Group E – Revocation Propagation:** Verifies that a revoked DID Document is no longer
  returned by the Trust Anchor, and that the VHL Receiver's cache is invalidated.

These scenarios require shared state across ITI-131 and ITI-132 (e.g., a DID submitted in
131 must be retrievable in 132 in the same test execution).
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "integration-trust-establishment.feature"


// ─────────────────────────────────────────────────────────────────────────────
// Integration: QR Code Flow
//   Actors: VHL Holder + VHL Sharer + VHL Receiver (+ Trust Anchor via cached trust list)
//   Transactions: ITI-133 + ITI-134 + ITI-135
// ─────────────────────────────────────────────────────────────────────────────

Instance:   TestPlan-QRCodeFlow
InstanceOf: TestPlan
Title:      "Integration Test Plan – QR Code Generation and Validation Flow"
Usage:      #definition
* url         = "https://profiles.ihe.net/ITI/VHL/TestPlan/TestPlan-QRCodeFlow"
* name        = "TestPlan_QRCodeFlow"
* status      = #active
* description = """
Integration test plan for the **QR Code Generation and Validation Flow** of the IHE ITI
Verifiable Health Links (VHL) profile.

Scope: validates multi-actor, cross-transaction scenarios that span ITI-133 (Generate VHL),
ITI-134 (Provide VHL), and ITI-135 (Retrieve Manifest). Tests verify that the QR code
generated in 133 can be decoded in 134, that the decoded VHL payload's manifest URL is used
correctly in 135, and that the full end-to-end pipeline including passcode handling, signature
verification, and VHL authorization succeeds.

Actors exercised: VHL Holder, VHL Sharer, VHL Receiver.
"""
* scope[+] = Reference(VHLHolder)
* scope[+] = Reference(VHLSharer)
* scope[+] = Reference(VHLReceiver)


// ── Suite 1 : QR Code Pipeline (133 + 134 + 135) ────────────────────────────

* testCase[+].sequence = 1
* testCase[=].testRun[+].narrative = """
Execute all scenarios in the Gherkin integration feature file
`integration-qrcode-flow.feature`.

Scenario groups:
- **Group A – VHL Generation (133):** VHL Holder requests VHL; VHL Sharer generates a valid
  HCERT-signed QR code; VHL payload URL is verifiable; passcode is retained by VHL Holder.
- **Group B – QR Presentation and Decoding (134):** VHL Receiver decodes the QR code
  generated in Group A using the trust list; COSE signature verified; decoded manifest URL
  matches the 135 endpoint; passcode is obtained from VHL Holder when P flag is present.
- **Group C – Manifest Retrieval (135):** VHL Receiver uses the decoded folder ID and URL
  to send an authenticated HTTP POST; VHL Sharer verifies the receiver's signature using the
  trust list; correct passcode results in HTTP 200 Bundle; incorrect passcode results in 401 with remaining attempt count.
- **Group D – Full End-to-End:** Complete flow from 133 generation through 134 decode to 135
  manifest retrieval succeeds; passcode-protected variant succeeds end-to-end.
- **Group E – Expired and Revoked VHL Rejection:** VHL Receiver rejects an expired QR code at
  134 without proceeding to 135; VHL Sharer returns 403 for a revoked VHL at 135.

These scenarios require pipeline state: the QR code from 133 feeds 134, and the decoded
payload from 134 feeds 135.
"""
* testCase[=].testRun[=].script.language.coding.system = "urn:ietf:bcp:13"
* testCase[=].testRun[=].script.language.coding.code   = #text/x-gherkin
* testCase[=].testRun[=].script.language.text          = "Gherkin"
* testCase[=].testRun[=].script.sourceString = "integration-qrcode-flow.feature"

*/
