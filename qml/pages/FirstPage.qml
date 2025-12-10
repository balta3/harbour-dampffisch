import QtQuick 2.0
import Sailfish.Silica 1.0
import Sailfish.Share 1.0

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

    Label {
        anchors.fill: parent
        anchors.margins: Theme.paddingLarge
        visible: GamesModel.count == 0 && NewsModel.count == 0
        wrapMode: "WordWrap"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        color: Theme.highlightColor
        font.pixelSize: Theme.fontSizeLarge
        text: qsTr("No games to track yet, swipe right to manage your games.")
    }

    Label {
        anchors.fill: parent
        anchors.margins: Theme.paddingLarge
        visible: GamesModel.count > 0 && NewsModel.count == 0
        wrapMode: "WordWrap"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        color: Theme.highlightColor
        font.pixelSize: Theme.fontSizeLarge
        text: qsTr("No news available, pull down to refresh.")
    }

    SilicaListView {
        id: listView
        anchors.fill: parent
        header: PageHeader { title: qsTr("News") }

        model: NewsModel

        delegate: NewsListItem {
            appid: model.appid
            title: model.title
            feedlabel: model.feedlabel
            date: model.date
            imageUrl: model.thumbnailImageUrl
            newsUrl: model.url
            onClicked: pageStack.push(Qt.resolvedUrl("NewsDetailPage.qml"),
                                      {
                                          title: model.title,
                                          date: model.date,
                                          feedlabel: model.feedlabel,
                                          contents: model.contents,
                                          appid: model.appid,
                                          imageUrl: model.headerImageUrl,
                                          newsUrl: model.url })
        }

        PullDownMenu {
            MenuItem {
                text: qsTr("About")
                onClicked: pageStack.push(Qt.resolvedUrl("AboutPage.qml"));
            }
            MenuItem {
                text: qsTr("Refresh")
                onClicked: NewsModel.refresh()
            }
        }
    }
}
