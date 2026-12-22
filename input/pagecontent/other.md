<div markdown="1" class="stu-note">
This section modifies other IHE profiles or the General Introduction appendices and is not a part of the VHL Profile. The content here will be incorporated into the target narrative at a future time, usually when the VHL Profile goes normative.
</div>

## IHE Technical Frameworks General Introduction Appendix A: Actors

|------------------------------------------------|
| Editor, add the following new or modified actors to the [IHE Technical Frameworks General Introduction Appendix A](https://profiles.ihe.net/GeneralIntro/ch-A.html): |
{:.grid .bg-info}

| Actor                         | Definition                                                                                |
| ----------------------------- | ------------------------------------------------------------------------------------------|
| Trust Anchor | A system that maintains and publishes the trust list for a VHL trust network. It accepts PKI material submitted by VHL Sharers and VHL Receivers as Decentralized Identifiers (DIDs) Documents and makes it available to participants, so that they can verify VHL signatures and authenticate one another. |
| VHL Holder | An entity that requests a Verifiable Health Link (VHL) from a VHL Sharer, holds it, and presents it to a VHL Receiver of the patient's choosing. |
| VHL Receiver | A system that scans a Verifiable Health Link (VHL) from a VHL Holder, verifies it against the trust list, and uses it to retrieve a document manifest from a VHL Sharer. |
| VHL Sharer | A system that generates a Verifiable Health Link (VHL) at the request of a VHL Holder, and that returns the manifest of the documents a VHL designates when a VHL Receiver presents it. |
{:.grid .table-striped}



## IHE Technical Frameworks General Introduction Appendix B: Transactions

|------------------------------------------------|
| Editor, add the following new or modified transactions to the [IHE Technical Frameworks General Introduction Appendix B](https://profiles.ihe.net/GeneralIntro/ch-B.html): |
{:.grid .bg-info}


| Transaction                    | Definition                                                                              |
| ------------------------------ | --------------------------------------------------------------------------------------- |
| Submit PKI Material with DID [ITI-131] | Submit PKI material to a Trust Anchor as a Decentralized Identifiers (DIDs) Document. |
| Retrieve Trust List with DID [ITI-132] | Retrieve the trust list from a Trust Anchor, obtaining the Decentralized Identifiers (DIDs) Documents that carry the PKI material of the other participants in the trust network. |
| Generate VHL [ITI-133] | Request generation of a Verifiable Health Link (VHL) over a set of health document/documents, returned as a QR code or, where the VC Enveloped VHL Option is supported, as a signed Verifiable Credential. |
| Provide VHL [ITI-134] | A VHL Holder presents a VHL to a VHL Receiver, by displaying or printing the QR code for scanning or, where the VC Enveloped VHL Option is supported, by conveying it as a signed Verifiable Credential. |
| Retrieve Manifest [ITI-135] | A VHL Receiver retrieves a document manifest from a VHL Sharer using a previously verified VHL as authorization. |
{:.grid .table-striped}

## IHE Technical Frameworks General Introduction Appendix D: Glossary

|------------------------------------------------|
| Editor, add the following new or modified terms to the [IHE Technical Frameworks General Introduction Appendix D](https://profiles.ihe.net/GeneralIntro/ch-D.html): |
{:.grid .bg-info}

| Term                         | Definition                                                    | Acronyms/Abbreviations | Synonyms    |
| ---------------------------- | --------------------------------------------------------------| -----------------------| ------------|
| Trust Network | A federated community of organizations that have agreed to mutually recognize each other's digital identities and credentials. Participation is governed by a legal or policy framework (a Trust Framework) that defines eligibility criteria, obligations, and rules of engagement. Technically, a trust network is anchored by one or more Trust Anchors — root CA certificates or DID-based keys — whose public keys are published in a shared Trust List. A new participant joins by obtaining an X.509 certificate or DID issued or endorsed by the trust network operator, and having that credential published in the Trust List. Relying parties then verify a participant's identity by confirming that their certificate or key chains to a recognized Trust Anchor in the Trust List. | | Federated Trust Community; Trust Community |
| Trust List | A list, published and signed by a Trust Anchor (or the trust network operator), of the PKI material — public keys, X.509 certificates, or DID Documents — of the participants recognized by a Trust Network, together with the usage each key is authorized for. Relying parties retrieve the Trust List to verify signatures and authenticate other participants. Because withdrawn or revoked key material is removed from subsequent versions, recipients verify the Trust List's signature against the Trust Anchor key established at onboarding, check its freshness, and do not accept a version older than one already held. | | Trust Registry; Trusted List |
{:.grid .table-striped}



