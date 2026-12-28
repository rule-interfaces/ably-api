#if (os(macOS) || os(Linux)) && !DEBUG
    import Ably
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AblyContracts.API.Channels.Object.GetChannelIdQuery.route", expected: 3) { Benchmark.consume(AblyContracts.API.Channels.Object.GetChannelIdQuery.route) }
            Self.record("AblyContracts.API.Channels.Object.Publish.route", expected: 3) { Benchmark.consume(AblyContracts.API.Channels.Object.Publish.route) }
            Self.record("AblyContracts.API.Channels.Object.GetChannelIdObjectId.route", expected: 3) { Benchmark.consume(AblyContracts.API.Channels.Object.GetChannelIdObjectId.route) }
            Self.record("AblyContracts.API.Chat.Rooms.Messages.Reactions.Create.route", expected: 5) { Benchmark.consume(AblyContracts.API.Chat.Rooms.Messages.Reactions.Create.route) }
            Self.record("AblyContracts.API.Chat.Rooms.Messages.Reactions.Delete.route", expected: 5) { Benchmark.consume(AblyContracts.API.Chat.Rooms.Messages.Reactions.Delete.route) }
            Self.record("AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Get.route", expected: 5) { Benchmark.consume(AblyContracts.API.Chat.Rooms.Messages.ClientReactions.Get.route) }
            Self.record("AblyContracts.API.Chat.Rooms.Messages.List.route", expected: 4) { Benchmark.consume(AblyContracts.API.Chat.Rooms.Messages.List.route) }
            Self.record("AblyContracts.API.Chat.Rooms.Messages.Create.route", expected: 4) { Benchmark.consume(AblyContracts.API.Chat.Rooms.Messages.Create.route) }
            Self.record("AblyContracts.API.Chat.Rooms.Messages.Get.route", expected: 4) { Benchmark.consume(AblyContracts.API.Chat.Rooms.Messages.Get.route) }
            Self.record("AblyContracts.API.Chat.Rooms.Messages.Replace.route", expected: 4) { Benchmark.consume(AblyContracts.API.Chat.Rooms.Messages.Replace.route) }
            Self.record("AblyContracts.API.Chat.Rooms.Messages.Delete.route", expected: 5) { Benchmark.consume(AblyContracts.API.Chat.Rooms.Messages.Delete.route) }
            Self.record("AblyContracts.API.Chat.Rooms.Occupancy.Get.route", expected: 4) { Benchmark.consume(AblyContracts.API.Chat.Rooms.Occupancy.Get.route) }
        }
    }
#endif
