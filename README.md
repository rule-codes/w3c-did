# w3c-did

Use this package when you read, check or write a decentralized identifier, such as `did:plc:ewvi7nxzyoun6zhxrhs64oiz`.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/w3c-did", branch: "main")`
- `.product(name: "W3C DID", package: "w3c-did")`
- `.product(name: "W3C DID JSON", package: "w3c-did")`, which needs `traits: ["JSON"]` on the `.package` line
- `.product(name: "W3C DID Form", package: "w3c-did")`, which needs `traits: ["Form"]`

## Products

- `W3C DID` (library)
- `W3C DID JSON` (library), each identifier as a JSON string
- `W3C DID Form` (library), each identifier as a form value

## Traits

- `JSON`
- `Form`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Editions

[Decentralized Identifiers (DIDs) v1.0](https://www.w3.org/TR/did-core/), W3C Recommendation of 19 July 2022. A DID is read by the syntax of its section 3.1, which states no longest DID. A DID URL, with a path, query or fragment, is not read.

## Interface

### W3C_DID

- `W3C.DID` (struct)
- `W3C.DID.Error` (enum)
