import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import QGroundControl
import QGroundControl.Controls

/// Splash screen displayed on application startup
Rectangle {
    id: splashScreen
    anchors.fill: parent
    color: "#1a1a2e"  // Dark blue background
    z: 1000  // Ensure it's on top

    signal splashFinished()

    // Gradient background
    gradient: Gradient {
        GradientStop {
            position: 0.0
            color: "#0f3460"
        }
        GradientStop {
            position: 1.0
            color: "#1a1a2e"
        }
    }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: ScreenTools.defaultFontPixelHeight * 2
        width: parent.width * 0.8

        // Logo/Icon area
        Rectangle {
            Layout.alignment: Qt.AlignHCenter
            width: ScreenTools.defaultFontPixelHeight * 8
            height: width
            color: "transparent"
            border.color: "#00d4ff"
            border.width: 3
            radius: width * 0.1

            QGCLabel {
                anchors.centerIn: parent
                text: "GQC"
                font.bold: true
                font.pixelSize: ScreenTools.defaultFontPixelHeight * 4
                color: "#00d4ff"
                horizontalAlignment: Text.AlignHCenter
            }
        }

        // University name in Chinese
        QGCLabel {
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("国防科技大学")
            font.pixelSize: ScreenTools.defaultFontPixelHeight * 3
            font.bold: true
            color: "#ffffff"
            horizontalAlignment: Text.AlignHCenter
        }

        // Subtitle
        QGCLabel {
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("National University of Defense Technology")
            font.pixelSize: ScreenTools.defaultFontPixelHeight * 1.2
            color: "#b0b0b0"
            horizontalAlignment: Text.AlignHCenter
        }

        // Loading indicator
        Rectangle {
            Layout.alignment: Qt.AlignHCenter
            width: ScreenTools.defaultFontPixelHeight * 3
            height: ScreenTools.defaultFontPixelHeight * 0.3
            color: "transparent"
            radius: height * 0.5

            Rectangle {
                id: loadingBar
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: parent.width * 0.3
                color: "#00d4ff"
                radius: height * 0.5

                SequentialAnimation on width {
                    running: splashScreen.visible
                    loops: Animation.Infinite
                    PropertyAnimation {
                        to: parent.parent.width * 0.7
                        duration: 1500
                        easing.type: Easing.InOutQuad
                    }
                    PropertyAnimation {
                        to: parent.parent.width * 0.3
                        duration: 1500
                        easing.type: Easing.InOutQuad
                    }
                }
            }

            border.color: "#00d4ff"
            border.width: 1
        }

        // Version info
        QGCLabel {
            Layout.alignment: Qt.AlignHCenter
            text: QGroundControl.appName + " " + QGroundControl.appVersion
            font.pixelSize: ScreenTools.defaultFontPixelHeight * 0.9
            color: "#808080"
            horizontalAlignment: Text.AlignHCenter
        }
    }

    // Auto-hide after 3 seconds
    Timer {
        id: splashTimer
        interval: 3000  // 3 seconds
        running: splashScreen.visible
        repeat: false

        onTriggered: {
            splashScreen.splashFinished()
        }
    }

    // Optional: allow click to dismiss
    MouseArea {
        anchors.fill: parent
        onClicked: {
            splashTimer.stop()
            splashScreen.splashFinished()
        }
    }

    // Fade out animation
    Behavior on opacity {
        NumberAnimation {
            duration: 500
            easing.type: Easing.InOutQuad
        }
    }
}
