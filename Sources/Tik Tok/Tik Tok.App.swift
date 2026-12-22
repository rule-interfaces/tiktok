extension `Tik Tok` {
    @frozen public struct App: Hashable {
        public var key: String
        public var secret: String

        public init(key: String, secret: String) {
            self.key = key
            self.secret = secret
        }
    }
}
