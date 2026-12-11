import Foundation

enum GitHubURL {
    /// Returns the number, as bare digits, when `url` is any page of a GitHub
    /// pull request or issue, and nil for any other URL.
    static func issueOrPullRequestNumber(in url: URL) -> String? {
        guard url.host?.lowercased() == "github.com" else { return nil }
        let parts = url.pathComponents
        guard parts.count >= 5, parts[3] == "pull" || parts[3] == "issues" else { return nil }
        let number = parts[4]
        guard !number.isEmpty, number.allSatisfy({ $0.isASCII && $0.isNumber }) else { return nil }
        return number
    }
}
