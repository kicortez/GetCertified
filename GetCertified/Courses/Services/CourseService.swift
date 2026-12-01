import Foundation

protocol CourseServiceProtocol {
  func fetchCourses() async throws -> [Course]
}

struct CourseService: CourseServiceProtocol {
  enum ServiceError: Error {
    case fileNotFound
  }
  
  /// Fetches the list of courses.
  ///
  /// For now it reads the bundled `courses.json`. A real backend would plug in here.
  func fetchCourses() async throws -> [Course] {
    // Fake latency: reading bundled JSON is instant, so this keeps the loading
    // state on screen for a moment. Remove it once a real backend is connected.
    try await Task.sleep(for: .seconds(1))
    return try BundledJSON.load([Course].self, from: "courses")
  }
}
