
## Significant Changes

### Significant Changes from Public Comment (1.0.0-comment)

- First release for Trial Implementation.
- Assigned the final transaction numbers, replacing the placeholders used in the public comment release:

| Transaction | Public comment | Trial Implementation |
|-------------|----------------|----------------------|
| [Submit PKI Material with DID](ITI-131.html) | ITI-YY1 | ITI-131 |
| [Retrieve Trust List with DID](ITI-132.html) | ITI-YY2 | ITI-132 |
| [Generate VHL](ITI-133.html) | ITI-YY3 | ITI-133 |
| [Provide VHL](ITI-134.html) | ITI-YY4 | ITI-134 |
| [Retrieve Manifest](ITI-135.html) | ITI-YY5 | ITI-135 |
{: .grid}

- Assigned Volume 1 section number 1:58, replacing the placeholder 1:XX.
- Aligned the actor and transaction definitions with those accepted by the IHE Domain Coordination Committee, and listed them in [Changes to Other IHE Specifications](other.html).


## Issues

### Submit an Issue
IHE welcomes [New Issues](https://github.com/IHE/ITI.VHL/issues/new/choose) from the GitHub community.
For those without GitHub access, issues may be submitted to the [ITI Public Comment form](https://www.ihe.net/ITI_Public_Comments/).

As issues are submitted they will be managed at [ITI.VHL GitHub Issues](https://github.com/IHE/ITI.VHL/issues), where discussion and workarounds may be found. These issues, when critical, will be processed using the normal [IHE Change Proposal](https://wiki.ihe.net/index.php/Category:CPs) management and balloting.
It is important to note that as soon as a Change Proposal is approved, it carries the same weight as a published Implementation Guide (i.e., it is testable at an [IHE Connectathon](https://www.ihe.net/participate/connectathon/) from the time it is approved, even if it will not be integrated until a later date).

### Open Issues

- ToDo_001: Should we introduce a Trust Network Participant (TNP) actor that does the retrieve and publish of keys and then make the VHL Sharer and VHL Receiver grouped actor with the TNP?

- ToDo_004: Some of the language has the QR code as synonymous with the VHL. Should be careful in Vol 1 that QR is only an example of a type of a VHL that is used for low-bandwidth/contactless/access. Other access mechanisms, such as Bluetooth or NFC, modalities are used in the future for the providing of a VHL by a VHL Holder to a VHL Receiver.

- ToDo_007: ITI-135 Retrieve Manifest Message Semantics alignment with SHL — The current message semantics in ITI-135 (Section 2:3.135.4.1.2) may diverge from the SMART Health Links retrieve manifest specification. Liaise with the SHL team to identify gaps and request updates to the [SHL Manifest logical model](http://hl7.org/fhir/uv/smart-health-cards-and-links/STU1/links-specification.html#smart-health-link-manifest-file)

### Closed Issues

- ToDo_002: Can we use the same transaction to retrieve a single doc VHL as well as retrieve the docs in a folder VHL?
  - **Resolution:** The specification defines a _include option in the ITI-135 transaction that supports both single document and folder-based VHL retrieval using the same transaction.

- ToDo_003: Do we want to talk about the general notion of a health link, and then both the verifiable and shared health links?  The SHL model has a different trust network assumption (no pre-coordination of sharer and receiver) so it may be cumbersome to take on in the first pass as the workflow is different?
  - **Resolution:** The current scope focuses exclusively on Verifiable Health Links (VHL), deferring SMART Health Links (SHL) to a future revision due to the differing trust network assumptions and workflow complexity. This approach allows the specification to establish a solid foundation for pre-coordinated trust models before addressing the more open trust model of SHL.

- ToDo_005: Should we specify an API mechanism for the Publish PKI Material transaction?  It may be enough to treat them as Content Creator/Consumer pairs where the content is the location of a trustlist (as a DID).
  - **Resolution:** The specification treats the Publish PKI Material transaction as a Content Creator/Consumer interaction where the published content is a DID-referenced trustlist, rather than defining a separate API mechanism. This approach leverages existing IHE content sharing patterns and avoids introducing unnecessary complexity for PKI material distribution.

- ToDo_006: ITI-135 Receiver Authentication for Sharer using Embedded JWS/VC as an option.
  - **Resolution:** Addressed by the addition of the **Sign Manifest Request Option (Verifiable Credential)** in ITI-135 (Section 2:3.135.4.1.6). In this option the VHL Receiver self-issues a JSON-LD LDP-VC (W3C Verifiable Credentials Data Model v2) whose `credentialSubject` contains the manifest decoded from the QR code. An embedded `DataIntegrityProof` is computed with the VHL Receiver's key from the trust network. The signed VC is sent directly as the HTTP POST body (`Content-Type: application/vc`) with the FHIR search parameters carried inside the credential at `credentialSubject.id`. The VHL Sharer verifies `proof.proofValue` using the receiver's public key retrieved from the trust network. The option is also reflected in the Actor Options table (Volume 1 Section 58.2.3), the sequence diagram (ITI-135.plantuml), and the test plan (testplan.md).

- GitHub [#39](https://github.com/IHE/ITI.VHL/issues/39): Not clear how to carry PKI based key materials in ITI-131 — the transaction addressed only self-generated key pairs, while the GDHCN use case has participating jurisdictions submitting Certificate Authority-issued material (Signing Certificate Authority and Document Signer Certificates) with a certificate chain.
  - **Resolution:** Addressed at the content level, consistent with the resolution of ToDo_005 (no API mechanism is defined; the transactions constrain the content of the DID Document). ITI-131 Trigger Events now describe two paths for obtaining key material, self-generated and Certificate Authority-issued, and state that a participant enrolled under a Signing Certificate Authority does not generate its own trust network signing key. Message Semantics now specify that a certificate chain is carried in the `x5c` member of the `publicKeyJwk` (RFC 7517 §4.7), leaf certificate first, and include a worked example carrying a chain. Trust Anchor Expected Actions now include validating the chain to a recognized certificate authority, checking revocation status, and confirming that the certificate subject corresponds to the authenticated submitting participant. ITI-132 Expected Actions require the same chain validation by the recipient before a key is used, and state that a key is not trusted merely by appearing in a trust list. The policies governing that validation — recognized authorities, path construction, permitted algorithms, and revocation distribution — remain delegated to the governing trust framework, so no certificate policy is introduced into this profile.

- ToDo_008: ITI-135 — clarify document retrieval transaction and document encryption convention.
  - **Resolution:** ITI-135 now explicitly binds binary document retrieval to the IHE MHD **Retrieve Document [ITI-68]** transaction, which governs that exchange, and aligns document encryption with the SMART Health Links convention: each binary is a JWE Compact Serialization using `alg=dir` and `enc=A256GCM` with the 32-byte SHL `key` carried in the SHL payload (generated in ITI-133, decoded in ITI-134). Two response examples were added (with and without the Include DocumentReference Option), and `Required Actor Groupings` in Volume 1 now requires VHL Sharer ↔ MHD Document Responder and VHL Receiver ↔ MHD Document Consumer groupings. See ITI-135 sections 2:3.135.4.2.4 (Document Content Retrieval) and 2:3.135.4.2.5 (Document Encryption).

