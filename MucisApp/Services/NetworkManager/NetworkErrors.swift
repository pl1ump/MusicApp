import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case noData
    case transportError(Error)          // network error
    case decodingError(Error)           // JSON decode failed
    case serverError(statusCode: Int, message: String?) // 5xx
    case clientError(statusCode: Int, message: String?) // 4xx, other
    case unknown(statusCode: Int, message: String?)

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Wrong URL"
        case .noData: return "No data from server"
        case .transportError(let e): return e.localizedDescription
        case .decodingError: return "Data error"
        case .serverError(let code, let m): return m ?? "Server erroe (\(code))"
        case .clientError(let code, let m): return m ?? "Client error (\(code))"
        case .unknown(let code, let m): return m ?? "Error (\(code))"
        }
    }
}

