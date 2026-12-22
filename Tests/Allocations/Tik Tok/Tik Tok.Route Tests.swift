#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP_Router_Interface
    import Testing
    import Tik_Tok

    extension Allocations {
        @Test func `the token route holds its two allocations`() {
            Self.record("`Tik Tok`.OAuth.API.Token.route", expected: 2) { Benchmark.consume(`Tik Tok`.OAuth.API.Token.route) }
        }

        @Test func `the creator route holds its two allocations`() {
            Self.record("`Tik Tok`.Post.Publish.Creator.route", expected: 2) { Benchmark.consume(`Tik Tok`.Post.Publish.Creator.route) }
        }

        @Test func `the start route holds its two allocations`() {
            Self.record("`Tik Tok`.Post.Publish.Start.route", expected: 2) { Benchmark.consume(`Tik Tok`.Post.Publish.Start.route) }
        }

        @Test func `the status route holds its two allocations`() {
            Self.record("`Tik Tok`.Post.Publish.Status.route", expected: 2) { Benchmark.consume(`Tik Tok`.Post.Publish.Status.route) }
        }

        @Test func `the send route holds its one allocation`() {
            Self.record("`Tik Tok`.Upload.Send.route", expected: 1) { Benchmark.consume(`Tik Tok`.Upload.Send.route) }
        }
    }
#endif
