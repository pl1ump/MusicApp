import XCTest
@testable import MucisApp

final class ITunesServiceTests: XCTestCase {
    override func setUp() {
        super.setUp()
        URLProtocolStub.reset()
    }

    override func tearDown() {
        URLProtocolStub.reset()
        super.tearDown()
    }

    func testSearchSongsReturnsEmptyArrayForEmptyKeyword() async throws {
        let service = makeService()

        let songs = try await service.searchSongs(keyword: "")

        XCTAssertTrue(songs.isEmpty)
        XCTAssertNil(URLProtocolStub.lastRequest)
    }

    func testSearchSongsDecodesPayloadOnSuccess() async throws {
        let payload = """
        {
          "resultCount": 1,
          "results": [
            {
              "trackId": 101,
              "trackName": "Song A",
              "artistName": "Artist A",
              "artworkUrl100": "https://example.com/a.jpg",
              "previewUrl": "https://example.com/a.m4a",
              "trackTimeMillis": 200000
            }
          ]
        }
        """.data(using: .utf8)!

        URLProtocolStub.handler = { request in
            let response = HTTPURLResponse(
                url: try XCTUnwrap(request.url),
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            )!
            return (response, payload)
        }

        let service = makeService()

        let songs = try await service.searchSongs(keyword: "weeknd")

        XCTAssertEqual(songs.count, 1)
        XCTAssertEqual(songs.first?.trackName, "Song A")
        XCTAssertEqual(songs.first?.artistName, "Artist A")
    }

    func testSearchSongsThrowsClientErrorFor4xxStatus() async {
        URLProtocolStub.handler = { request in
            let response = HTTPURLResponse(
                url: try XCTUnwrap(request.url),
                statusCode: 404,
                httpVersion: nil,
                headerFields: nil
            )!
            return (response, Data())
        }

        let service = makeService()

        do {
            _ = try await service.searchSongs(keyword: "weeknd")
            XCTFail("Expected client error")
        } catch let error as NetworkError {
            guard case .clientError(let statusCode, _) = error else {
                XCTFail("Expected clientError, got \(error)")
                return
            }
            XCTAssertEqual(statusCode, 404)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }

    func testSearchSongsThrowsDecodingErrorForInvalidPayload() async {
        URLProtocolStub.handler = { request in
            let response = HTTPURLResponse(
                url: try XCTUnwrap(request.url),
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            )!
            return (response, Data("{ bad-json }".utf8))
        }

        let service = makeService()

        do {
            _ = try await service.searchSongs(keyword: "weeknd")
            XCTFail("Expected decoding error")
        } catch let error as NetworkError {
            guard case .decodingError = error else {
                XCTFail("Expected decodingError, got \(error)")
                return
            }
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }

    private func makeService() -> ITunesService {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [URLProtocolStub.self]
        let session = URLSession(configuration: config)
        return ITunesService(session: session)
    }
}

private final class URLProtocolStub: URLProtocol {
    static var handler: ((URLRequest) throws -> (HTTPURLResponse, Data))?
    static var lastRequest: URLRequest?

    static func reset() {
        handler = nil
        lastRequest = nil
    }

    override class func canInit(with request: URLRequest) -> Bool {
        true
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {
        URLProtocolStub.lastRequest = request

        guard let handler = URLProtocolStub.handler else {
            client?.urlProtocol(self, didFailWithError: NSError(domain: "URLProtocolStub", code: 0))
            return
        }

        do {
            let (response, data) = try handler(request)
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            client?.urlProtocol(self, didLoad: data)
            client?.urlProtocolDidFinishLoading(self)
        } catch {
            client?.urlProtocol(self, didFailWithError: error)
        }
    }

    override func stopLoading() {}
}
