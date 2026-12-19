public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension `Tik Tok`.Post {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            func creator() async throws(TikTok.Failure) -> TikTok.Post.Creator

            func start(_ video: TikTok.Post.Video) async throws(TikTok.Failure) -> TikTok.Post.Upload

            func status(_ id: TikTok.Post.ID) async throws(TikTok.Failure) -> TikTok.Post.Status
        }
    }
}

extension `Tik Tok`.Post.Publish: HTTP.Interface {}

extension `Tik Tok`.Post.Publish.Creator.Input: JSON.Coded {}

extension `Tik Tok`.Post.Publish.Start.Input: JSON.Coded {}

extension `Tik Tok`.Post.Publish.Status.Input: JSON.Coded {}
