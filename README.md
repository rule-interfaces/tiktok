# tiktok

TikTok's API v2 as one typed interface: each call is one value, printed as a request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/tiktok", branch: "main")`
- `.product(name: "Tik Tok", package: "tiktok")`
- `.product(name: "Tik Tok HTTP Client", package: "tiktok")`
- `.product(name: "Tik Tok Test Support", package: "tiktok")`

## Products

- `Tik Tok` (library)
- `Tik Tok HTTP Client` (library)
- `Tik Tok Test Support` (library)

## Traits

- `HTTPClient`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Tik_Tok

- `Tik Tok` (enum)
- `Tik Tok.API` (struct)
- `Tik Tok.API.Interface` (protocol)
- `Tik Tok.App` (struct)
- `Tik Tok.Data` (typealias)
- `Tik Tok.Error` (struct)
- `Tik Tok.Error.Envelope` (struct)
- `Tik Tok.Error.Grant` (struct)
- `Tik Tok.Failure` (enum)
- `Tik Tok.Failure.Refusal` (struct)
- `Tik Tok.Failure.Refusal.Body` (typealias)
- `Tik Tok.Failure.Refusal.Buffer` (typealias)
- `Tik Tok.Failure.Refusal.Failure` (typealias)
- `Tik Tok.Failure.Refusal.Input` (typealias)
- `Tik Tok.Failure.Refusal.Output` (typealias)
- `Tik Tok.OAuth` (enum)
- `Tik Tok.OAuth.API` (struct)
- `Tik Tok.OAuth.API.Interface` (protocol)
- `Tik Tok.OAuth.Consent` (struct)
- `Tik Tok.OAuth.Grant` (struct)
- `Tik Tok.OAuth.Grant.Kind` (enum)
- `Tik Tok.OAuth.Token` (struct)
- `Tik Tok.Post` (enum)
- `Tik Tok.Post.API` (struct)
- `Tik Tok.Post.API.Interface` (protocol)
- `Tik Tok.Post.Creator` (struct)
- `Tik Tok.Post.ID` (struct)
- `Tik Tok.Post.Privacy` (struct)
- `Tik Tok.Post.Publish` (struct)
- `Tik Tok.Post.Publish.Interface` (protocol)
- `Tik Tok.Post.Status` (struct)
- `Tik Tok.Post.Status.State` (struct)
- `Tik Tok.Post.Upload` (struct)
- `Tik Tok.Post.Video` (struct)
- `Tik Tok.Post.Video.Info` (struct)
- `Tik Tok.Post.Video.Source` (struct)
- `Tik Tok.Upload` (struct)
- `Tik Tok.Upload.Bytes` (struct)
- `Tik Tok.Upload.Bytes.Body` (typealias)
- `Tik Tok.Upload.Bytes.Buffer` (typealias)
- `Tik Tok.Upload.Bytes.Failure` (typealias)
- `Tik Tok.Upload.Bytes.Input` (typealias)
- `Tik Tok.Upload.Bytes.Output` (typealias)
- `Tik Tok.Upload.Interface` (protocol)
- `Tik Tok.Upload.Range` (struct)
- `Tik Tok.Upload.Receipt` (enum)
- `Tik Tok.Upload.Receipt.Reply` (struct)
- `Tik Tok.Upload.Receipt.Reply.Body` (typealias)
- `Tik Tok.Upload.Receipt.Reply.Buffer` (typealias)
- `Tik Tok.Upload.Receipt.Reply.Failure` (typealias)
- `Tik Tok.Upload.Receipt.Reply.Input` (typealias)
- `Tik Tok.Upload.Receipt.Reply.Output` (typealias)
- `TikTok` (typealias)

### Tik_Tok_Test_Support

- `Tik Tok.API.Laws` (enum)

## Operations

### `Tik Tok.OAuth.API`

- `token(_:)`: `POST /`

### `Tik Tok.Post.Publish`

- `creator()`: `POST /`
- `start(_:)`: `POST /`
- `status(_:)`: `POST /`

### `Tik Tok.Upload`

- `send(_:range:type:to:)`: `PUT {address}`

## Laws

- `` `Tik Tok`.API.Laws.answers(_:_:at:as:) ``
- `` `Tik Tok`.API.Laws.reads(_:) ``
