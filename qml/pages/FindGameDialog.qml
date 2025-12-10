import QtQuick 2.0
import Sailfish.Silica 1.0

import "../components"
import "../models"
import "../js/steamapi.js" as SteamAPI
import "../js/storage.js" as Storage
import "../."

Dialog {
    id: findGameDialog
    property bool gameFound: false
    property var gameDetails

    canAccept: gameFound

    DialogHeader {
        id: header
        title: gameFound ? qsTr("Game found") : qsTr("Find a game")
        acceptText: gameFound ? qsTr("Add game") : ""
    }

    Column {
        id: findGameColumn
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Theme.paddingLarge
        anchors.rightMargin: Theme.paddingLarge
        anchors.top: header.bottom
        anchors.topMargin: Theme.paddingLarge
        spacing: Theme.paddingLarge
        visible: !gameFound

        Text {
            width: parent.width
            wrapMode: Text.WordWrap
            font.pixelSize: Theme.fontSizeSmall
            textFormat: Text.RichText
            color: Theme.primaryColor
            onLinkActivated: Qt.openUrlExternally(link)
            text: "<style>a {color: " + Theme.highlightColor + "}</style>" + qsTr("You need to specify the App-ID of the game you want to add. You can get this for example by using <a href=\"https://steamdb.info/\">SteamDB</a>.")

        }

        TextField {
            id: appidField
            width: parent.width
            placeholderText: qsTr("App-ID")
            label: qsTr("App-ID")
            inputMethodHints: Qt.ImhDigitsOnly
            focus: true

            EnterKey.enabled: text.length > 0
            EnterKey.iconSource: "image://theme/icon-m-search"
            EnterKey.onClicked: {
                SteamAPI.loadGameDetails(
                            appidField.text,
                            function(game) {
                                findGameDialog.gameDetails = game;
                                findGameDialog.gameFound = true
                                focus = false
                            },
                            function(error) {notify.show(error)})
            }
        }
    }

    Column {
        id: foundGameColumn
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Theme.paddingLarge
        anchors.rightMargin: Theme.paddingLarge
        anchors.top: header.bottom
        anchors.topMargin: Theme.paddingLarge
        spacing: Theme.paddingLarge
        visible: gameFound

        Text {
            width: parent.width
            wrapMode: Text.WordWrap
            font.pixelSize: Theme.fontSizeSmall
            textFormat: Text.RichText
            color: Theme.primaryColor
            text: qsTr("A game with the given App-ID was found:")
        }

        Text {
            width: parent.width
            wrapMode: Text.WordWrap
            font.pixelSize: Theme.fontSizeLarge
            textFormat: Text.RichText
            color: Theme.highlightColor
            text: gameFound ? findGameDialog.gameDetails.name : ""
        }
    }

    SteamGameImage {
        id: headerImage

        anchors.top: foundGameColumn.bottom
        width: parent.width
        visible: gameFound

        appid: gameFound ? findGameDialog.gameDetails.appid : 0
        imageUrl: gameFound ? findGameDialog.gameDetails.headerImageUrl : ""
        variant: variants.header
    }

    onAccepted: {
        Storage.saveGame(gameDetails)
        GamesModel.reloadGames()
        notify.show(gameDetails.name + " added to tracked games")
    }
}
