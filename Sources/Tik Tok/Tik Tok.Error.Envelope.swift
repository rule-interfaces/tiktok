import Coder_Macros
public import JSON
public import JSON_Macros

extension `Tik Tok`.Error {
    @Coded(nulls: .omitted)
    @frozen public struct Envelope: JSON.Coded, Hashable, Sendable {
        public var error: TikTok.Error

        public init(error: TikTok.Error) {
            self.error = error
        }
    }
}
