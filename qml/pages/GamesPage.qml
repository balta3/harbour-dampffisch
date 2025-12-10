import QtQuick 2.0
import Sailfish.Silica 1.0

import "../delegates"
import "../models"
import "../js/storage.js" as Storage

Page {
    id: gamesPage
    allowedOrientations: Orientation.All

    onStatusChanged: if (status === PageStatus.Active) pageStack.pushAttached(Qt.resolvedUrl("ProfilePage.qml"));

    Label {
        anchors.fill: parent
        anchors.margins: Theme.paddingLarge
        visible: GamesModel.count == 0
        wrapMode: "WordWrap"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        color: Theme.highlightColor
        font.pixelSize: Theme.fontSizeLarge
        text: qsTr("No games to track yet, pull down to add your first game or swipe right to select one of your last played ones.")
    }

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
    }

    Component.onCompleted: GamesModel.reloadGames()
}
