import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension `Tik Tok`.Post {
    @Memberwise
    @Coded(nulls: .omitted)
    @frozen public struct Creator: JSON.Coded, Hashable {
        @Named("creator_username")
        public var username: String
        @Named("creator_nickname")
        @Absent("")
        public var nickname: String
        @Named("privacy_level_options")
        @Absent([])
        public var privacy: [TikTok.Post.Privacy]
        @Named("comment_disabled")
        @Absent(false)
        public var uncommented: Bool
        @Named("duet_disabled")
        @Absent(false)
        public var unduetted: Bool
        @Named("stitch_disabled")
        @Absent(false)
        public var unstitched: Bool
        @Named("max_video_post_duration_sec")
        public var duration: Cardinal?
    }
}

extension `Tik Tok`.Post.Creator {
    public var address: IETF.RFC.`3986`.URI {
        IETF.RFC.`3986`.URI(unchecked: "https://www.tiktok.com/@" + username)
    }

    public func address(of post: Int64) -> IETF.RFC.`3986`.URI {
        IETF.RFC.`3986`.URI(unchecked: "https://www.tiktok.com/@" + username + "/video/" + String(post))
    }
}
