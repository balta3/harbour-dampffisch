import QtQuick 2.0
import Sailfish.Silica 1.0

import "../components"
import "../delegates"
import "../models"

import "../js/storage.js" as Storage

Page {
    allowedOrientations: Orientation.All
    Component.onCompleted: ProfileModel.reloadProfile()

    Label {
        anchors.fill: parent
        anchors.margins: Theme.paddingLarge
        visible: !ProfileModel.available
        wrapMode: "WordWrap"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        color: Theme.highlightColor
        font.pixelSize: Theme.fontSizeLarge
        text: qsTr("No Steam profile connected, pull down to add your profile.")
    }

    SilicaListView {
        anchors.fill: parent

        model: ProfileModel.recentlyPlayedGames

        PullDownMenu {
            MenuItem {
                text: qsTr("Set my steam profile")
                visible: !ProfileModel.available
                onClicked: {
                    pageStack.push(Qt.resolvedUrl("FindProfileDialog.qml"));
                }
            }
            MenuItem {
                text: qsTr("Remove my steam profile")
                visible: ProfileModel.available
                onClicked: {
                    Storage.removeProfile()
                    ProfileModel.reloadProfile()
                    notify.show(qsTr("Removed profile"))
                }
            }
        }

        header: PageHeader {
            title: qsTr("Profile")
            extraContent.children: SteamGameImage {
                id: avatarImage
                width: parent.height - Theme.paddingMedium * 2
                anchors.top: parent.top
                anchors.topMargin: Theme.paddingMedium

                appid: 0
                imageUrl: ProfileModel.available ? ProfileModel.avatarUrl : ""
                variant: variants.header
                visible: ProfileModel.available
            }
            description: ProfileModel.available ? ProfileModel.name + " - " + qsTr("Recently played games") : ""
        }


        delegate: RecentlyPlayedGameListItem {
            appid: model.appid
            name: model.name
            imgHash: model.img_icon_url
        }
    }
}
