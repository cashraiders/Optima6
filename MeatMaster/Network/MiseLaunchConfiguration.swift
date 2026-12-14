import Foundation

struct MiseLaunchConfiguration {
    let endpoint: URL
    let privacyPolicyURL: URL

    static let production = Self(
        endpoint: URL(string: "https://meat.meatmasterapp.com/api/config")!,
        privacyPolicyURL: URL(string: "https://www.freeprivacypolicy.com/live/236a38d0-f4cc-4e65-b285-ddd7221a31db")!
    )
}
