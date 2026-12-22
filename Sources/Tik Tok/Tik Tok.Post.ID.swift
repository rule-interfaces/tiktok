public import JSON

extension `Tik Tok`.Post {
    @frozen public struct ID: RawRepresentable, Hashable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension `Tik Tok`.Post.ID: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension `Tik Tok`.Post.ID: JSON.Coded {}
