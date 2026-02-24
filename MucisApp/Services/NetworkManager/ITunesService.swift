import Foundation
final class ITunesService: ITunesServiceProtocol {
    
    private let session: URLSession
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func searchSongs(keyword: String) async throws -> [Song] {
        let endpoint = ITunesEndPoint.searchSongs(keyword: keyword, limit: 30)
        
        guard !keyword.isEmpty else {
            return []
        }
        
        let request = try makeSearchRequest(endpoint: endpoint)
        let data = try await fetchData(with: request)
        let decoded: ITunesSearchResponse
        do {
            decoded = try JSONDecoder().decode(ITunesSearchResponse.self, from: data)
        } catch {
            throw NetworkError.decodingError(error)
        }
        print("Received \(decoded.results.count) songs")
        return decoded.results
    }
    
    private func makeSearchRequest(endpoint: ITunesEndPoint) throws -> URLRequest {
        var components = URLComponents(url: NetworkConfig.baseURL, resolvingAgainstBaseURL: false)
        
        
        components?.path = endpoint.path
        components?.queryItems = endpoint.queryItems
        
        guard let url = components?.url else {
                throw NetworkError.invalidURL
            }
        return URLRequest(url: url)
    }
    
    private func fetchData(with request: URLRequest) async throws -> Data {
        do {
            let(data, response) = try await session.data(for: request)
            return try validateResponse(data: data, response: response)
        } catch let error as NetworkError {
            throw error
        }
        catch {
            throw NetworkError.transportError(error)
        }
    }
    
    private func validateResponse(data: Data, response: URLResponse) throws -> Data {
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.noData
        }
        
        switch httpResponse.statusCode {
        case 200...299:
            return data
        case 400...499:
            throw NetworkError.clientError(statusCode: httpResponse.statusCode, message: nil)
        case 500...599:
            throw NetworkError.serverError(statusCode: httpResponse.statusCode, message: nil)
        default:
            throw NetworkError.unknown(statusCode: httpResponse.statusCode, message: nil)
        }
        
    }
}


