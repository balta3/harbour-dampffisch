import QtQuick 2.0
import Sailfish.Silica 1.0

import "../delegates"
import "../models"
import "../js/storage.js" as Storage

Page {
    id: gamesPage
    allowedOrientations: Orientation.All

    onStatusChanged: if (status === PageStatus.Active) pageStack.pushAttached(Qt.resolvedUrl("ProfilePage.qml"));

    SilicaListView {
        id: listView
        anchors.fill: parent
        header: PageHeader { title: qsTr("Games") }

        PullDownMenu {
             MenuItem {
                 text: qsTr("Add new game")
                 onClicked: {
                     pageStack.push(Qt.resolvedUrl("FindGameDialog.qml"));
                 }
             }
         }

        model: GamesModel

        delegate: GameListItem {
            appid: model.appid
            name: model.name
            imageUrl: model.capsuleImageUrl
        }

        ViewPlaceholder {
            enabled: listView.count == 0
            text: qsTr("No games tracked.")
            hintText: qsTr("Pull down to add your first game or " +
                           "swipe right to select one of your last played ones.")
        }
    }

    Component.onCompleted: GamesModel.reloadGames()
}
