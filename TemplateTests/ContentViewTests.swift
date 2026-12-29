import Testing

@testable import Template

struct ContentViewTests {
    @Test func greetsTheWorld() {
        #expect(ContentView().greeting == "Hello, World!")
    }
}
