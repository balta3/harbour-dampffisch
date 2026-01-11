/*
 * This file is part of Dampffisch.
 * SPDX-FileCopyrightText: 2025 Marcel Witte
 * SPDX-FileCopyrightText: 2025-2026 Mirian Margiani
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick 2.0
import Sailfish.Silica 1.0
import Sailfish.Share 1.0

import Opal.SmartScrollbar 1.0

import "../delegates"
import "../models"
import "../js/storage.js" as Storage
import "../js/steamapi.js" as SteamAPI

Page {
    id: newspage
    allowedOrientations: Orientation.All

    onStatusChanged: if (status === PageStatus.Active) pageStack.pushAttached(Qt.resolvedUrl("GamesPage.qml"));

    Component.onCompleted: {
        NewsModel.refresh()
    }

    function addGame(appid) {
        var existingGame = Storage.getGame(appid);
        if (!existingGame) {
            SteamAPI.loadGameDetails(appid, function(game) {
                Storage.saveGame(game)
            })
        }
    }

    SilicaListView {
        id: listView
        anchors.fill: parent
        header: PageHeader { title: qsTr("News") }

        SmartScrollbar {
            flickable: listView
            smartWhen: listView.count > 50

            readonly property var scrollItem: !!flickable ?
                flickable.itemAt(flickable.contentX, flickable.contentY) : null
            readonly property int scrollIndex: !!flickable ?
                flickable.indexAt(flickable.contentX, flickable.contentY) : -1

            text: "%1 / %2".arg(scrollIndex + 2).arg(flickable.count)
            description: !!scrollItem ? scrollItem.formattedDate : ""
        }

        model: NewsModel
        delegate: NewsListItem {}

        PullDownMenu {
            MenuItem {
                text: qsTr("About")
                onClicked: pageStack.push(Qt.resolvedUrl("AboutPage.qml"));
            }
            MenuItem {
                text: qsTr("Mark all as read")
                onClicked: {
                    Remorse.popupAction(newspage, qsTr("Marking all entries as read"), function(){
                        isNewStatusConfig.markAllRead()
                    }, 5000)
                }
            }
            MenuItem {
                text: qsTr("Refresh")
                onClicked: NewsModel.refresh()
            }
        }

        ViewPlaceholder {
            enabled: listView.count == 0 && GamesModel.count == 0
            text: qsTr("No games tracked.")
            hintText: qsTr("Swipe right to manage your games.")
        }

        ViewPlaceholder {
            enabled: listView.count == 0 && GamesModel.count > 0
            text: qsTr("No news available.")
            hintText: qsTr("Pull down to refresh.")
        }
    }
}
