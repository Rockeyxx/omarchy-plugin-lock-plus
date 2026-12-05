import QtQuick
import QtQuick.Layouts
import Quickshell
import qs.Commons
import qs.Commons as Commons
import qs.Ui

// Lock Plus layer. StockLockView.qml is Omarchy's LockView.qml copied
// verbatim, so this view inherits every property the stock Service.qml sets
// and Omarchy updates replace StockLockView.qml without touching this file.
StockLockView {
  id: root

  property var lockPlusNow: new Date()

  Timer {
    interval: 1000
    repeat: true
    running: root.loadBackground
    onRunningChanged: if (running) root.lockPlusNow = new Date()
    onTriggered: root.lockPlusNow = new Date()
  }

  // Clock & Date display, above the stock password field (centered in the view)
  ColumnLayout {
    anchors.bottom: parent.verticalCenter
    anchors.bottomMargin: root.fieldHeight / 2 + Style.space(48)
    anchors.horizontalCenter: parent.horizontalCenter
    spacing: Style.space(4)

    Text {
      Layout.alignment: Qt.AlignHCenter
      text: Qt.formatDateTime(root.lockPlusNow, "HH:mm")
      color: Commons.Color.lock.text
      font.family: Style.font.family
      font.pixelSize: Math.round(Style.font.heading * 3.2)
      font.bold: true
    }

    Text {
      Layout.alignment: Qt.AlignHCenter
      text: Qt.formatDateTime(root.lockPlusNow, "dddd, MMMM d")
      color: Commons.Color.lock.placeholder || Qt.darker(Commons.Color.lock.text, 1.3)
      font.family: Style.font.family
      font.pixelSize: Math.round(Style.font.body * 1.15)
    }
  }

  // Shutdown and Reboot action buttons anchored to bottom center
  RowLayout {
    anchors.bottom: parent.bottom
    anchors.bottomMargin: Style.space(48)
    anchors.horizontalCenter: parent.horizontalCenter
    spacing: Style.space(16)

    Rectangle {
      id: shutdownBtn
      implicitWidth: shutdownLayout.implicitWidth + Style.space(24)
      implicitHeight: Style.space(38)
      radius: Style.cornerRadius
      color: shutdownHover.hovered ? Commons.Color.lock.borderActive : Commons.Color.lock.background
      border.color: Commons.Color.lock.borderActive
      border.width: 2
      opacity: shutdownHover.hovered ? 1.0 : 0.85

      HoverHandler { id: shutdownHover }

      MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
          Quickshell.execDetached(["systemctl", "poweroff"])
        }
      }

      RowLayout {
        id: shutdownLayout
        anchors.centerIn: parent
        spacing: Style.space(8)

        Text {
          text: ""
          color: shutdownHover.hovered ? Commons.Color.lock.background : Commons.Color.lock.text
          font.family: Style.font.family
          font.pixelSize: Math.round(Style.font.heading * 0.9)
        }

        Text {
          text: "Shutdown"
          color: shutdownHover.hovered ? Commons.Color.lock.background : Commons.Color.lock.text
          font.family: Style.font.family
          font.pixelSize: Style.font.body
          font.bold: true
        }
      }
    }

    Rectangle {
      id: rebootBtn
      implicitWidth: rebootLayout.implicitWidth + Style.space(24)
      implicitHeight: Style.space(38)
      radius: Style.cornerRadius
      color: rebootHover.hovered ? Commons.Color.lock.borderActive : Commons.Color.lock.background
      border.color: Commons.Color.lock.borderActive
      border.width: 2
      opacity: rebootHover.hovered ? 1.0 : 0.85

      HoverHandler { id: rebootHover }

      MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
          Quickshell.execDetached(["systemctl", "reboot"])
        }
      }

      RowLayout {
        id: rebootLayout
        anchors.centerIn: parent
        spacing: Style.space(8)

        Text {
          text: ""
          color: rebootHover.hovered ? Commons.Color.lock.background : Commons.Color.lock.text
          font.family: Style.font.family
          font.pixelSize: Math.round(Style.font.heading * 0.9)
        }

        Text {
          text: "Reboot"
          color: rebootHover.hovered ? Commons.Color.lock.background : Commons.Color.lock.text
          font.family: Style.font.family
          font.pixelSize: Style.font.body
          font.bold: true
        }
      }
    }
  }
}
