/*
 * This file is part of Dampffisch.
 * SPDX-FileCopyrightText: 2025 Marcel Witte
 * SPDX-FileCopyrightText: 2025-2026 Mirian Margiani
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0

import "../components"
import "../models"

CoverBackground {
    id: root

    property int currentCoverIndex: 0
    property int currentUnreadCount: Math.floor(newsSlider.width / root.width)
    property int maxCoverIndex: Math.min(currentUnreadCount, 10) - 1

    function increment() {
        if (currentCoverIndex >= maxCoverIndex) {
            currentCoverIndex = 0
        } else {
            currentCoverIndex++
        }
    }

    Timer {
        id: timer
        interval: 5000
        repeat: true
        running: true

        onTriggered: increment()
    }

    Label {
        anchors.fill: parent
        visible: GamesModel.count == 0 && currentUnreadCount == 0
        wrapMode: "WordWrap"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        color: Theme.highlightColor
        font.pixelSize: Theme.fontSizeLarge
        text: qsTr("No games to track yet.")
    }

    Label {
        anchors.fill: parent
        visible: GamesModel.count > 0 && currentUnreadCount == 0
        wrapMode: "WordWrap"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        color: Theme.highlightColor
        font.pixelSize: Theme.fontSizeLarge
        text: qsTr("No news available.")
    }

    Row {
        id: newsSlider
        x: currentCoverIndex * parent.width * -1
        width: childrenRect.width
        height: root.height - coverActionArea.height

        Behavior on x {
            NumberAnimation { duration: currentCoverIndex >= maxCoverIndex ? 0 : 250 }
        }

        Repeater {
            model: NewsModel

            Item {
                visible: isNewConfig.value
                width: visible ? root.width : 0
                height: visible ? parent.height : 0

                onVisibleChanged: {
                    // Workaround: text is invisible after marking an
                    // entry as "unread". Resetting the elide mode fixes this.
                    if (visible) {
                        titleLabel.elide = Text.ElideNone
                        titleLabel.elide = Text.ElideRight
                    }
                }

                ConfigurationValue {
                    id: isNewConfig
                    key: isNewStatusConfig.itemPath(model.appid, model.url)
                    defaultValue: true
                }

                SteamGameImage {
                    id: headerImage
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    fillMode: Image.PreserveAspectCrop
                    height: 200

                    //opacity: 0.5

                    imageUrl: model.headerImageUrl
                }

                Label {
                    id: titleLabel

                    anchors {
                        top: headerImage.bottom
                        bottom: parent.bottom
                        left: parent.left
                        right: parent.right
                        margins: Theme.paddingMedium
                    }

                    text: model.title
                    color: Theme.primaryColor
                    wrapMode: Text.Wrap
                    elide: Text.ElideRight
                    font.pixelSize: Theme.fontSizeMedium
                }
            }
        }
    }

    CoverActionList {
        CoverAction {
            iconSource: "image://theme/icon-cover-refresh"
            onTriggered: NewsModel.refresh()
        }
    }
}
