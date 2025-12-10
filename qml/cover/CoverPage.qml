import QtQuick 2.0
import Sailfish.Silica 1.0

import "../components"
import "../models"

CoverBackground {

    property int currentCoverIndex: 0

    function increment() {
        if (currentCoverIndex === (Math.min(NewsModel.count, 10) - 1)) {
            currentCoverIndex = 0
        } else {
            currentCoverIndex++
        }
    }

    id: coverBackground

    Timer {
        id: timer
        interval: 5000
        repeat: true
        running: true

        onTriggered: increment()
    }

    Label {
        anchors.fill: parent
        visible: GamesModel.count == 0 && NewsModel.count == 0
        wrapMode: "WordWrap"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        color: Theme.highlightColor
        font.pixelSize: Theme.fontSizeLarge
        text: qsTr("No games to track yet.")
    }

    Label {
        anchors.fill: parent
        visible: GamesModel.count > 0 && NewsModel.count == 0
        wrapMode: "WordWrap"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        color: Theme.highlightColor
        font.pixelSize: Theme.fontSizeLarge
        text: qsTr("No news available.")
    }

    Row {
        x: currentCoverIndex * parent.width * -1
        height: parent.height

        Behavior on x {
            NumberAnimation { duration: currentCoverIndex === (Math.min(NewsModel.count, 10) - 1) ? 0 : 250 }
        }

        Repeater {
            model: NewsModel

            Rectangle {
                width: coverBackground.width
                height: coverBackground.height
                color: "#00000000"

                SteamGameImage {
                    id: headerImage
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    fillMode: Image.PreserveAspectCrop
                    height: 200

                    //opacity: 0.5

                    imageUrl: model.headerImageUrl
                }

                Column {
                    anchors.top: headerImage.bottom
                    anchors.bottom: parent.Bottom
                    anchors.left: parent.left
                    anchors.right: parent.right
                    spacing: Theme.paddingSmall

                    Item {
                        width: 1
                        height: Theme.paddingSmall
                    }

                    Label {
                        anchors.left: parent.left
                        anchors.leftMargin: Theme.paddingMedium
                        anchors.right: parent.right
                        anchors.rightMargin: Theme.paddingMedium
                        text: model.title
                        font.bold: true
                        wrapMode: Text.WordWrap
                        font.pixelSize: Theme.fontSizeSmall
                        truncationMode: TruncationMode.Fade
                    }
                }
            }
        }
    }

    CoverActionList {
        id: coverAction

        CoverAction {
            iconSource: "image://theme/icon-cover-refresh"
            onTriggered: NewsModel.refresh()
        }
    }
}
