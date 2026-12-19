public import Form
public import JSON

extension `Tik Tok`.OAuth.Grant {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case code = "authorization_code"
        case refresh = "refresh_token"
    }
}

extension `Tik Tok`.OAuth.Grant.Kind: JSON.Coded, Form.Coded {}
