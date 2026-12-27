//
//  FeatureFlags.swift
//  MyFridge
//
//  Switches for features that are not part of the current release.
//

enum FeatureFlags {

    /// false = the app is completely free: unlimited receipt scans, and no paywall,
    /// premium section or "coming soon" premium teaser anywhere.
    ///
    /// To bring MyFridge Premium back, set this to true. Before releasing it you also need:
    /// the signed Paid Apps Agreement (with tax and banking), the two subscriptions in
    /// App Store Connect, and the subscription text restored in the store listing,
    /// privacy policy and review notes (see git history).
    static let premiumEnabled = false
}
