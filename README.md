# w3c-did

An independent implementation of W3C DID. Not affiliated with, endorsed by or certified by the W3C.

W3C Decentralized Identifiers (DIDs) v1.0: a DID as a checked type.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-did", branch: "main")`
- `.product(name: "W3C DID", package: "w3c-did")`
- `.product(name: "W3C DID JSON", package: "w3c-did")`, which needs `traits: ["JSON"]` on the `.package` line
- `.product(name: "W3C DID Form", package: "w3c-did")`, which needs `traits: ["Form"]` on the `.package` line

## Products

- `W3C DID` (library)
- `W3C DID JSON` (library)
- `W3C DID Form` (library)

## Traits

- `JSON`
- `Form`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### W3C_DID

- `W3C.DID` (struct)
- `W3C.DID.Error` (enum)

## Left out

- Everything of [Decentralized Identifiers (DIDs) v1.0](https://www.w3.org/TR/did-core/), W3C Recommendation of 19 July 2022, but the DID, read by the syntax of its section 3.1, which states no longest DID. A DID URL, with a path, query or fragment, is not read.
