import Coder_Macros
public import JSON
public import JSON_Macros
import Product_Macro

extension `Tik Tok`.Post.Video {
    @Memberwise
    @Coded
    @frozen public struct Info: JSON.Coded, Hashable {
        public var title: String
        @Named("privacy_level")
        public var privacy: TikTok.Post.Privacy
        @Named("disable_comment")
        public var uncommented: Bool
        @Named("disable_duet")
        public var unduetted: Bool
        @Named("disable_stitch")
        public var unstitched: Bool
    }
}

extension `Tik Tok`.Post.Video.Info {
    public init(title: String, privacy: TikTok.Post.Privacy, as creator: TikTok.Post.Creator) {
        self.init(
            title: title,
            privacy: privacy,
            uncommented: creator.uncommented,
            unduetted: creator.unduetted,
            unstitched: creator.unstitched
        )
    }
}
