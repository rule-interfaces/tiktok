import Coder_Macros
public import Form
public import Form_Macros
import Product_Macro

extension `Tik Tok`.OAuth {
    @Memberwise
    @Form
    @frozen public struct Consent: Form.Coded, Hashable {
        @Named("client_key")
        public var key: String
        @Named("response_type")
        public var response: String
        public var scope: String
        @Named("redirect_uri")
        public var redirect: IETF.RFC.`3986`.URI
        public var state: String
    }
}

extension `Tik Tok`.OAuth.Consent {
    public init(app: TikTok.App, scopes: [String], redirect: IETF.RFC.`3986`.URI, state: String) {
        self.init(key: app.key, response: "code", scope: scopes.joined(separator: ","), redirect: redirect, state: state)
    }

    public static var origin: String { "https://www.tiktok.com/v2/auth/authorize/" }

    public func address() throws(Form.Error) -> IETF.RFC.`3986`.URI {
        IETF.RFC.`3986`.URI(unchecked: Self.origin + "?" + (try Self.fields.text(self)))
    }
}
