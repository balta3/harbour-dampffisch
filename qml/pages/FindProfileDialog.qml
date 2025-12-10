import QtQuick 2.0
import Sailfish.Silica 1.0

import "../components"
import "../models"
import "../js/steamapi.js" as SteamAPI
import "../js/storage.js" as Storage
import "../."

Dialog {
    id: findProfileDialog
    property bool profileFound: false
    property var profileDetails

    canAccept: profileFound

    DialogHeader {
        id: header
        title: profileFound ? qsTr("Profile found") : qsTr("Find your Steam profile")
        acceptText: profileFound ? qsTr("Set profile") : ""
    }

    Column {
        id: findProfileColumn
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Theme.paddingLarge
        anchors.rightMargin: Theme.paddingLarge
        anchors.top: header.bottom
        anchors.topMargin: Theme.paddingLarge
        spacing: Theme.paddingLarge
        visible: !profileFound

        Text {
            width: parent.width
            wrapMode: Text.WordWrap
            font.pixelSize: Theme.fontSizeSmall
            textFormat: Text.RichText
            color: Theme.primaryColor
            onLinkActivated: Qt.openUrlExternally(link)
            text: "<style>a {color: " + Theme.highlightColor + "}</style>" + qsTr("You need to specify the Steam-ID of your profile. You can find this in your profile URL or for example by using <a href=\"https://steamid.io//\">STEAMID I/O</a>. Your profile may not be set to private for this to work.")

        }

        TextField {
            id: steamidField
            width: parent.width
            placeholderText: qsTr("Steam-ID")
            label: qsTr("Steam-ID")
            inputMethodHints: Qt.ImhDigitsOnly
            focus: true

            EnterKey.enabled: text.length > 0
            EnterKey.iconSource: "image://theme/icon-m-search"
            EnterKey.onClicked: {
                SteamAPI.loadProfileDetails(
                            steamidField.text,
                            function(profile) {
                                findProfileDialog.profileDetails = profile;
                                findProfileDialog.profileFound = true
                                focus = false
                            },
                            function(error) {notify.show(error)})
            }
        }
    }

    Column {
        id: foundProfileColumn
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Theme.paddingLarge
        anchors.rightMargin: Theme.paddingLarge
        anchors.top: header.bottom
        anchors.topMargin: Theme.paddingLarge
        spacing: Theme.paddingLarge
        visible: profileFound

        Text {
            width: parent.width
            wrapMode: Text.WordWrap
            font.pixelSize: Theme.fontSizeSmall
            textFormat: Text.RichText
            color: Theme.primaryColor
            text: qsTr("A profile with the given Steam-ID was found:")
        }

        Text {
            width: parent.width
            wrapMode: Text.WordWrap
            font.pixelSize: Theme.fontSizeLarge
            textFormat: Text.RichText
            color: Theme.highlightColor
            text: profileFound ? findProfileDialog.profileDetails.name : ""
        }
    }

    SteamGameImage {
        id: headerImage

        anchors.top: foundProfileColumn.bottom
        anchors.topMargin: Theme.paddingLarge
        anchors.left: parent.left
        anchors.leftMargin: Theme.paddingLarge
        anchors.right: parent.right
        anchors.rightMargin: Theme.paddingLarge
        visible: profileFound

        appid: 0
        imageUrl: profileFound ? findProfileDialog.profileDetails.avatarUrl : ""
        variant: variants.header
    }

    onAccepted: {
        Storage.saveProfile(profileDetails)
        ProfileModel.reloadProfile()
    }
}
