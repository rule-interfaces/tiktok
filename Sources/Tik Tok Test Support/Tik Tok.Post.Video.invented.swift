public import Tik_Tok

extension `Tik Tok`.Post.Video {
    public static func invented(size: Cardinal) -> Self {
        Self(
            info: Info(title: "A lantern. #law", privacy: .creator, as: .invented),
            source: .file(size: size, part: Cardinal(UInt(10 * 1_048_576)))
        )
    }
}
