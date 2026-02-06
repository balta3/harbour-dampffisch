import QtQuick 2.0
import Sailfish.Silica 1.0

import "../components"
import "../js/bbcode.js" as BBCode

Page {
    id: newsDetailPage

    allowedOrientations: Orientation.All

    property string feedlabel
    property string title
    property int date
    property string contents
    property int appid
    property string imageUrl
    property string newsUrl

    LinkShareAction {
        id: shareAction
    }

    SilicaFlickable {
        id: flick
        anchors.fill: parent
        contentHeight: thumbnailImage.height + contentColumn.height

        PullDownMenu {
            MenuItem {
                text: qsTr("Open externally")
                onClicked: Qt.openUrlExternally(newsDetailPage.newsUrl)
            }
            MenuItem {
                text: qsTr("Share link")
                onClicked: shareAction.shareLink(newsDetailPage.title, newsDetailPage.newsUrl)
            }
        }

        VerticalScrollDecorator { flickable: flick }

        SteamGameImage {
            id: thumbnailImage

            width: parent.width

            appid: newsDetailPage.appid
            imageUrl: newsDetailPage.imageUrl
            variant: variants.header
        }

        Column {
            id: contentColumn
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: Theme.paddingLarge
            anchors.rightMargin: Theme.paddingLarge
            anchors.top: thumbnailImage.bottom
            spacing: Theme.paddingLarge

            Label {
                text: new Date(newsDetailPage.date*1000).toLocaleDateString()
                width: parent.width
                wrapMode: Text.WordWrap
                font.pixelSize: Theme.fontSizeTiny
                truncationMode: TruncationMode.Fade
            }
            Label {
                width: parent.width
                wrapMode: Text.WordWrap
                font.pixelSize: Theme.fontSizeExtraLarge
                color: Theme.highlightColor
                truncationMode: TruncationMode.Fade
                text: newsDetailPage.title
            }
            Label {
                text: newsDetailPage.feedlabel
                width: parent.width
                wrapMode: Text.WordWrap
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryColor
                truncationMode: TruncationMode.Fade
            }
            Text {
                width: parent.width
                wrapMode: Text.WordWrap
                font.pixelSize: Theme.fontSizeSmall
                textFormat: Text.RichText
                color: Theme.primaryColor
                onLinkActivated: Qt.openUrlExternally(link)
                text: BBCode.bbcodeToHtml(newsDetailPage.contents, width, Theme.highlightColor)
            }
        }
    }
}
