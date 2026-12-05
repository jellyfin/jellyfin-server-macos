//
// Jellyfin Server is subject to the terms of the Mozilla Public
// License, v2.0. If a copy of the MPL was not distributed with this
// file, you can obtain one at https://mozilla.org/MPL/2.0/.
//
// Copyright (c) 2022 Jellyfin & Jellyfin Contributors
//

import AppKit

class PreferencesViewController: NSViewController {
    @IBOutlet var versionLabel: NSTextField!
    @IBOutlet var addressLabel: NSTextField!
    @objc dynamic var launchAtLogin = LanchAtLoginHelper.kvo
    @IBOutlet var copyrightLabel: NSTextField!

    override func viewDidLoad() {
        super.viewDidLoad()

        let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
        versionLabel.stringValue = "Version \(appVersion ?? "0.0.1")"

        if let address = getLocalNetworkAddress() {
            let (port, _, subPath) = getJellyfinNetworkConfig()
            addressLabel.stringValue = "Server address: \(address):\(port)\(subPath)"
        } else {
            addressLabel.stringValue = ""
        }

        let copyright = Bundle.main.infoDictionary?["NSHumanReadableCopyright"] as? String
        copyrightLabel.stringValue = copyright ?? ""
    }

    @IBAction func launchWebUISelected(_: Any) {
        ActionManager.launchWebUI()
    }

    @IBAction func showLogsSelected(_: Any) {
        ActionManager.showLogs()
    }

    @IBAction func aboutSelected(_: Any) {
        ActionManager.launchAbout()
    }
}
