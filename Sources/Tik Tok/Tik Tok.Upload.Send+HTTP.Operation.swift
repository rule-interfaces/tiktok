import Coder
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110

extension `Tik Tok`.Upload.Send: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Content<HTTP.Router.Request, TikTok.Upload.Bytes>(TikTok.Upload.Bytes())
        HTTP.Header.Field<HTTP.Router.Request, TikTok.Upload.Range>(.contentRange)
        HTTP.Header.Field<HTTP.Router.Request, Swift.String>(.contentType).map(
            to: { text throws(HTTP.Router.Error) -> IETF.RFC.`9110`.MediaType in
                do throws(IETF.RFC.`9110`.MediaType.Error) {
                    return try IETF.RFC.`9110`.MediaType(text)
                } catch {
                    throw .malformed
                }
            },
            from: { type throws(HTTP.Router.Error) -> Swift.String in type.description }
        )
        HTTP.Target.Value()
    }
}
