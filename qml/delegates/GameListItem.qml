import QtQuick 2.0
import Sailfish.Silica 1.0

import "../components"
import "../models"
import "../."
import "../js/storage.js" as Storage

ListItem {
    id: gameListItem

    property int appid
    property string name
    property string imageUrl

    menu: ContextMenu {
        MenuItem {
            text: qsTr("Remove")
            onClicked: {
                remorse.execute(gameListItem, "Game removed", function() {
                    Storage.removeGame(appid)
                    GamesModel.reloadGames()
                    notify.show(name + " removed from tracked games")
                })
            }
        }
    }

    RemorseItem { id: remorse }

    Row {
        id: contentRow
        x: Theme.horizontalPageMargin
        width: parent.width - 2*x
        spacing: Theme.paddingSmall

        SteamGameImage {
            id: thumbnailImage

            width: 231
            height: 87

            appid: gameListItem.appid
            imageUrl: gameListItem.imageUrl
            variant: variants.capsule
        }

        Column {
            id: column
            width: parent.width - thumbnailImage.width - parent.spacing
            spacing: Theme.paddingSmall

            Label {
                text: gameListItem.name

                width: parent.width
                wrapMode: Text.WordWrap

                font.pixelSize: Theme.fontSizeSmall
                color: Theme.highlightColor
                truncationMode: TruncationMode.Fade
            }
            Item {
                width: 1
                height: Theme.paddingSmall
            }
        }

    }
}
