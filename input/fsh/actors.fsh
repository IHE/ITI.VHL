Instance: TrustAnchor
InstanceOf: ActorDefinition
Usage: #definition
* name = "TrustAnchor"
* title = "Trust Anchor"
* description = "A system that maintains and publishes the trust list for a VHL trust network. It accepts PKI material submitted by VHL Sharers and VHL Receivers as Decentralized Identifiers (DIDs) Documents and makes it available to participants, so that they can verify VHL signatures and authenticate one another."
* status = $pubStatus#active
* publisher = "IHE"
* type = $actorType#system
* capabilities[+] = Canonical(IHE.VHL.TrustAnchor)

Instance: VHLHolder
InstanceOf: ActorDefinition
Usage: #definition
* name = "VHLHolder"
* title = "VHL Holder"
* description = "An entity that requests a Verifiable Health Link (VHL) from a VHL Sharer, holds it, and presents it to a VHL Receiver of the patient's choosing."
* status = $pubStatus#active
* publisher = "IHE"
* type = $actorType#person

Instance: VHLReceiver
InstanceOf: ActorDefinition
Usage: #definition
* name = "VHLReceiver"
* title = "VHL Receiver"
* description = "A system that scans a Verifiable Health Link (VHL) from a VHL Holder, verifies it against the trust list, and uses it to retrieve a document manifest from a VHL Sharer."
* status = $pubStatus#active
* publisher = "IHE"
* type = $actorType#system
* capabilities[+] = Canonical(VHLReceiverCapabilityStatement)

Instance: VHLSharer
InstanceOf: ActorDefinition
Usage: #definition
* name = "VHLSharer"
* title = "VHL Sharer"
* description = "A system that generates a Verifiable Health Link (VHL) at the request of a VHL Holder, and that returns the manifest of the documents a VHL designates when a VHL Receiver presents it."
* status = $pubStatus#active
* publisher = "IHE"
* type = $actorType#system
* capabilities[+] = Canonical(VHLSharerCapabilityStatement)
