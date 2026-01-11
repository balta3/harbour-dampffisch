/*
 * This file is part of Dampffisch.
 * SPDX-FileCopyrightText: 2025-2026 Mirian Margiani
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick 2.0
import Sailfish.Silica 1.0

import Opal.Delegates 1.0

import "../components"
import "../models"
import "../js/storage.js" as Storage

OneLineDelegate {
    id: root

    property int appid
    property string name
    property string imageUrl

    text: name
    textLabel {
        wrapped: true
        topPadding: Theme.paddingSmall
        bottomPadding: Theme.paddingSmall
    }

    showOddEven: true
    padding {
        topBottom: 0
        right: 0
    }

    rightItemAlignment: Qt.AlignTop
    rightItem: SteamGameImage {
        width: 231 * (height / 87)
        height: minContentHeight

        appid: root.appid
        imageUrl: root.imageUrl
        variant: variants.capsule
    }

    onClicked: openMenu()
    menu: ContextMenu {
        MenuItem {
            text: qsTr("Remove")
            onClicked: {
                root.remorseDelete(function(){
                    Storage.removeGame(this.appid)
                    GamesModel.reloadGames()
                    notify.show(qsTr("%1 removed from tracked games.").arg(this.name))
                }.bind({appid: appid, name: name}))
            }
        }
    }
}
