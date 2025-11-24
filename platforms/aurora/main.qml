import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

ApplicationWindow {
    id: window
    width: 1280
    height: 720
    visible: true
    title: qsTr("Bug Bounty Hunter")

    menuBar: MenuBar {
        Menu {
            title: qsTr("File")
            Action { text: qsTr("New") }
            Action { text: qsTr("Open") }
            Action { text: qsTr("Save") }
        }
        Menu {
            title: qsTr("Edit")
            Action { text: qsTr("Cut") }
            Action { text: qsTr("Copy") }
            Action { text: qsTr("Paste") }
        }
        Menu {
            title: qsTr("Help")
            Action { text: qsTr("About") }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 16

        Text {
            text: qsTr("Bug Bounty Hunter")
            font.pixelSize: 24
            font.bold: true
        }

        // Flutter view integration
        // TODO: Integrate Flutter view
    }
}

