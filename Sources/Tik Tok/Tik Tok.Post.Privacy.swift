public import JSON

extension `Tik Tok`.Post {
    @frozen public struct Privacy: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension `Tik Tok`.Post.Privacy {
    public static var everyone: Self { Self(rawValue: "PUBLIC_TO_EVERYONE") }

    public static var friends: Self { Self(rawValue: "MUTUAL_FOLLOW_FRIENDS") }

    public static var followers: Self { Self(rawValue: "FOLLOWER_OF_CREATOR") }

    public static var creator: Self { Self(rawValue: "SELF_ONLY") }
}

extension `Tik Tok`.Post.Privacy: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension `Tik Tok`.Post.Privacy: JSON.Coded {}
