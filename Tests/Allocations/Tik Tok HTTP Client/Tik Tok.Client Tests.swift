#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import Testing
    import Tik_Tok
    import Tik_Tok_HTTP_Client

    extension Allocations {
        @Test func `the client over another holds its two allocations`() {
            let base = HTTP.Client(send: { _ in fatalError("no request is sent") })
            Self.record("`Tik Tok`.client(over:)", expected: 2) { Benchmark.consume(`Tik Tok`.client(over: base)) }
        }

        @Test func `the client with a token holds its five allocations`() {
            let base = HTTP.Client(send: { _ in fatalError("no request is sent") })
            Self.record("`Tik Tok`.client(token:over:)", expected: 5) {
                do {
                    Benchmark.consume(try `Tik Tok`.client(token: "token", over: base))
                } catch {
                    Issue.record("the counted call threw")
                }
            }
        }
    }
#endif
