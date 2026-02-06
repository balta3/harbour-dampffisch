/*
 * This file is part of Dampffisch.
 * SPDX-FileCopyrightText: 2025 Marcel Witte
 * SPDX-FileCopyrightText: 2025-2026 Mirian Margiani
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

import QtQuick 2.0
import Sailfish.Silica 1.0
import Sailfish.Share 1.0
import Nemo.Configuration 1.0
import Opal.Delegates 1.0 as D

import "../components"

D.ThreeLineDelegate {
    id: root

    readonly property string formattedDate: Format.formatDate(new Date(model.date * 1000), Formatter.DateMedium)

    showOddEven: true
    title: model.gameName
    text: model.title
    description: formattedDate + (model.feedlabel != "Community Announcements" ? " • " + model.feedlabel : "")

    titleLabel {
        wrapped: false
        palette.primaryColor: isNewConfig.value ? Theme.highlightColor : Theme.secondaryHighlightColor
    }

    textLabel {
        wrapped: true
        palette.primaryColor: isNewConfig.value ? Theme.primaryColor : Theme.secondaryColor
    }

    menu: ContextMenu {
        MenuItem {
            text: qsTr("Open externally")
            onClicked: Qt.openUrlExternally(model.url)
        }
        MenuItem {
            text: qsTr("Share link")
            onClicked: shareAction.shareLink(model.title, model.url)
        }
        MenuItem {
            text: isNewConfig.value ? qsTr("Mark as read") : qsTr("Mark as unread")
            onClicked: isNewConfig.value = !isNewConfig.value
        }
    }

    onClicked: {
        isNewConfig.value = false
        pageStack.push(Qt.resolvedUrl("../pages/NewsDetailPage.qml"), {
            title: model.title,
            date: model.date,
            feedlabel: model.feedlabel,
            contents: model.contents,
            appid: model.model.appid,
            imageUrl: model.headerImageUrl,
            newsUrl: model.url
        })
    }

    ConfigurationValue {
        id: isNewConfig
        key: isNewStatusConfig.itemPath(model.appid, model.url)
        defaultValue: true
    }

    GlassItem {
        parent: titleLabel
        visible: isNewConfig.value
        width: Theme.itemSizeSmall
        height: Theme.itemSizeSmall
        anchors {
            horizontalCenter: parent.left
            horizontalCenterOffset: -root.padding.effectiveLeft
            verticalCenter: parent.verticalCenter
        }
        radius: 0.14
        falloffRadius: 0.13
        color: Theme.highlightColor
    }

    Item {
        z: -1
        opacity: Theme.opacityFaint
        anchors {
            left: parent.left
            leftMargin: -root.padding.effectiveLeft
            right: parent.right
            top: parent.top
            topMargin: -root.padding.effectiveTop
        }

        SteamGameImage {
            id: banner

            width: root.width
            height: root.contentHeight

            appid: model.appid
            imageUrl: model.thumbnailImageUrl
            variant: variants.capsule
        }

        OpacityRampEffect {
            sourceItem: banner
            direction: OpacityRamp.RightToLeft
            slope: 2.0
            offset: 0.3
        }
    }

    LinkShareAction {
        id: shareAction
    }
}
