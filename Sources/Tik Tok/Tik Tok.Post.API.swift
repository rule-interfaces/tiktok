public import HTTP
public import HTTP_Router_Interface
public import Interface

extension `Tik Tok`.Post {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var publish: TikTok.Post.Publish { get }
        }
    }
}

extension `Tik Tok`.Post.API: HTTP.Interface {}
