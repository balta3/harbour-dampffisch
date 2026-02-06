/*
 * This file is part of Dampffisch.
 * SPDX-FileCopyrightText: 2020-2026 Mirian Margiani
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick 2.0
import Sailfish.Silica 1.0
import Opal.About 1.0

AboutPageBase {
    id: root
    allowedOrientations: Orientation.All

    appName: "Dampffisch"
    appIcon: Qt.resolvedUrl("../images/harbour-dampffisch.png")
    appVersion: "0.1"
    description: qsTr('An app to show game news from <a href="https://store.steampowered.com">Steam</a>')
    // sourcesUrl: "https://github.com/balta3/harbour-dampffisch"
    // translationsUrl: "https://hosted.weblate.org/projects/example/"

    authors: ["2025-%1 Marcel Witte".arg((new Date()).getFullYear())]
    licenses: License { spdxId: "GPL-3.0-or-later" }

    /* changelogItems: [
        // add new items at the top of the list
        ChangelogItem {
            version: "1.0.0-1"
            date: "2020-01-01"   // optional
            author: "Jane Doe"   // optional
            paragraphs: "A short paragraph describing this initial version."
        }
    ] */

    /* donations.text: donations.defaultTextCoffee
    donations.services: DonationService {
        name: "Liberapay"
        url: "https://liberapay.com/example"
    } */

    extraSections: [
        InfoSection {
            text: qsTr("For suggestions, bugs and ideas visit:")

            buttons: [
                InfoButton {
                    text: "GitHub"
                    onClicked: openOrCopyUrl("https://github.com/balta3/harbour-dampffisch")
                }
            ]
        }
    ]

    contributionSections: [
        ContributionSection {
            groups: [
                ContributionGroup {
                    title: qsTr("Programming")
                    entries: [
                        "Marcel Witte",
                        "Mirian Margiani"
                    ]
                },
                ContributionGroup {
                    title: qsTr("Icon Design")
                    entries: ["Marcel Witte", "Steam"]
                }
            ]
        } /*,
        ContributionSection {
            title: qsTr("Translations")
            groups: [
                ContributionGroup {
                    title: qsTr("English")
                    entries: ["Marcel Witte"]
                },
                ContributionGroup {
                    title: qsTr("German")
                    entries: ["Marcel Witte"]
                }
            ]
        } */
    ]
}
