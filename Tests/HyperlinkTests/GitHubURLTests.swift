import Testing
import Foundation
@testable import hyperlink

@Suite("GitHubURL Tests")
struct GitHubURLTests {

    static let repo = "https://github.com/example-org/widget"

    @Test("Returns the PR or issue number", arguments: [
        ("/pull/4821", "4821"),
        ("/pull/4821/files", "4821"),
        ("/pull/4821/files?w=1", "4821"),
        ("/pull/4821/changes", "4821"),
        ("/pull/4821/commits", "4821"),
        ("/pull/4821/commits/3f9c2a7e5b1d4086c8e2f7a9b0d6c4e1a5f3b928", "4821"),
        ("/pull/4821/checks", "4821"),
        ("/pull/4821#discussion_r1873350642", "4821"),
        ("/pull/4821#pullrequestreview-2510398877", "4821"),
        ("/issues/317", "317"),
        ("/issues/317#issuecomment-2264019385", "317"),
    ])
    func returnsNumber(path: String, expected: String) {
        let url = URL(string: Self.repo + path)!
        #expect(GitHubURL.issueOrPullRequestNumber(in: url) == expected)
    }

    @Test("Returns nil for anything else", arguments: [
        "https://github.com/",
        repo,
        repo + "/pulls",
        repo + "/pulls/4821",
        repo + "/issues",
        repo + "/issues/new",
        repo + "/pull/new/feature-branch",
        repo + "/commit/3f9c2a7e5b1d4086c8e2f7a9b0d6c4e1a5f3b928",
        "https://gitea.example.com/example-org/widget/issues/317",
    ])
    func returnsNil(urlString: String) {
        let url = URL(string: urlString)!
        #expect(GitHubURL.issueOrPullRequestNumber(in: url) == nil)
    }
}
