#if (os(macOS) || os(Linux)) && !DEBUG
    import Ably_Control
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AblyControlContracts.API.Accounts.Apps.List.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Accounts.Apps.List.route) }
            Self.record("AblyControlContracts.API.Accounts.Apps.Create.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Accounts.Apps.Create.route) }
            Self.record("AblyControlContracts.API.Accounts.Stats.List.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Accounts.Stats.List.route) }
            Self.record("AblyControlContracts.API.Apps.Keys.List.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Keys.List.route) }
            Self.record("AblyControlContracts.API.Apps.Keys.Create.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Keys.Create.route) }
            Self.record("AblyControlContracts.API.Apps.Keys.Update.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Keys.Update.route) }
            Self.record("AblyControlContracts.API.Apps.Keys.Revoke.route", expected: 4) { Benchmark.consume(AblyControlContracts.API.Apps.Keys.Revoke.route) }
            Self.record("AblyControlContracts.API.Apps.Namespaces.List.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Namespaces.List.route) }
            Self.record("AblyControlContracts.API.Apps.Namespaces.Create.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Namespaces.Create.route) }
            Self.record("AblyControlContracts.API.Apps.Namespaces.Update.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Namespaces.Update.route) }
            Self.record("AblyControlContracts.API.Apps.Namespaces.Delete.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Namespaces.Delete.route) }
            Self.record("AblyControlContracts.API.Apps.Queues.List.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Queues.List.route) }
            Self.record("AblyControlContracts.API.Apps.Queues.Create.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Queues.Create.route) }
            Self.record("AblyControlContracts.API.Apps.Queues.Delete.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Queues.Delete.route) }
            Self.record("AblyControlContracts.API.Apps.Rules.List.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Rules.List.route) }
            Self.record("AblyControlContracts.API.Apps.Rules.Create.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Rules.Create.route) }
            Self.record("AblyControlContracts.API.Apps.Rules.Get.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Rules.Get.route) }
            Self.record("AblyControlContracts.API.Apps.Rules.Update.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Rules.Update.route) }
            Self.record("AblyControlContracts.API.Apps.Rules.Delete.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Rules.Delete.route) }
            Self.record("AblyControlContracts.API.Apps.Stats.List.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Stats.List.route) }
            Self.record("AblyControlContracts.API.Apps.Update.route", expected: 2) { Benchmark.consume(AblyControlContracts.API.Apps.Update.route) }
            Self.record("AblyControlContracts.API.Apps.Delete.route", expected: 2) { Benchmark.consume(AblyControlContracts.API.Apps.Delete.route) }
            Self.record("AblyControlContracts.API.Apps.Pkcs12.route", expected: 3) { Benchmark.consume(AblyControlContracts.API.Apps.Pkcs12.route) }
            Self.record("AblyControlContracts.API.Me.Get.route", expected: 2) { Benchmark.consume(AblyControlContracts.API.Me.Get.route) }
        }
    }
#endif
