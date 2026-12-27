//
//  AppLinks.swift
//  MyFridge
//
//  Central place for the public URLs / contact details shown in the app.
//

import Foundation

enum AppLinks {

    /// Served by GitHub Pages from docs/privacy.html.
    static let privacyPolicy = URL(string: "https://josephandraos.github.io/MyFridge/privacy.html")!

    /// Apple's standard EULA. Fine to use as-is; swap for a custom one if you write your own.
    static let termsOfUse = URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!

    static let supportEmail = "support.myfridgeapp@gmail.com"

    static var supportMailURL: URL {
        URL(string: "mailto:\(supportEmail)?subject=MyFridge%20Support")!
    }
}
