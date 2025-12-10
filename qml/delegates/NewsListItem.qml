import QtQuick 2.0
import Sailfish.Silica 1.0
import Sailfish.Share 1.0

import "../components"
import "../."

ListItem {
    id: newsListItem

    property int appid
    property string feedlabel
    property string title
    property int date
    property string imageUrl
    property string newsUrl

    contentHeight: contentRow.height + separatorBottom.height

    LinkShareAction {
        id: shareAction
    }

    menu: ContextMenu {
        MenuItem {
            text: qsTr("Open externally")
            onClicked: Qt.openUrlExternally(newsListItem.newsUrl)
        }
        MenuItem {
            text: qsTr("Share link")
            onClicked: shareAction.shareLink(newsListItem.title, newsListItem.newsUrl)
        }
    }

    Row {
        id: contentRow
        x: Theme.horizontalPageMargin
        width: parent.width - 2*x
        spacing: Theme.paddingSmall

        SteamGameImage {
            id: thumbnailImage

            width: 231
            height: 87

            appid: newsListItem.appid
            imageUrl: newsListItem.imageUrl
            variant: variants.capsule
        }

        Column {
            id: column
            width: parent.width - thumbnailImage.width - parent.spacing
            spacing: Theme.paddingSmall

            Label {
                text: new Date(newsListItem.date*1000).toLocaleDateString()

                width: parent.width
                wrapMode: Text.WordWrap

                font.pixelSize: Theme.fontSizeTiny
                truncationMode: TruncationMode.Fade
            }
            Label {
                text: newsListItem.title

                width: parent.width
                wrapMode: Text.WordWrap

                font.pixelSize: Theme.fontSizeSmall
                color: Theme.highlightColor
                truncationMode: TruncationMode.Fade
            }
            Label {
                text: newsListItem.feedlabel

                width: parent.width
                wrapMode: Text.WordWrap

                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryColor
                truncationMode: TruncationMode.Fade
            }
            Item {
                width: 1
                height: Theme.paddingSmall
            }
        }
    }

    Separator {
        id: separatorBottom
        visible: index < (listView.count - 1)
        x: Theme.horizontalPageMargin
        width: parent.width - 2*x
        anchors.top: contentRow.bottom
        color: Theme.primaryColor
    }
}
