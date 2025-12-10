import QtQuick 2.0
import Sailfish.Silica 1.0

import "../components"
import "../models"
import "../."
import "../js/steamapi.js" as SteamAPI
import "../js/storage.js" as Storage

ListItem {
    id: gameListItem

    property int appid
    property string name
    property string imgHash

    menu: ContextMenu {
        MenuItem {
            text: qsTr("Add to tracked games")
            onClicked: {
                SteamAPI.loadGameDetails(appid,
                                           function(game) {
                                               Storage.saveGame(game);
                                               GamesModel.reloadGames();
                                               notify.show(game.name + " added to tracked games")
                                           },
                                           function(error) {notify.show(error)});
            }
        }
    }

    Row {
        id: contentRow
        anchors.fill: parent
        anchors.margins: Theme.paddingMedium
        spacing: Theme.paddingMedium

        SteamGameImage {
            id: thumbnailImage

            width: 64
            height: 64
            anchors.verticalCenter: parent.verticalCenter

            appid: gameListItem.appid
            imageUrl: "http://media.steampowered.com/steamcommunity/public/images/apps/" + gameListItem.appid + "/" + gameListItem.imgHash + ".jpg"
            variant: variants.capsule
        }

        Label {
            text: gameListItem.name

            width: parent.width - thumbnailImage.width - parent.spacing
            height: parent.height
            verticalAlignment: Text.AlignVCenter
            wrapMode: Text.WordWrap

            font.pixelSize: Theme.fontSizeSmall
            color: Theme.highlightColor
            truncationMode: TruncationMode.Fade
        }
    }
}
