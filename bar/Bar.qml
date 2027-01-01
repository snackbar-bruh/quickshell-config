import Quickshell
import QtQuick

Variants {
  model: Quickshell.screens
  delegate: PanelWindow {
    property var modelData
    screen: modelData
    anchors {
      top: true
      left: true
      right: true
    }
    color: "transparent"

    implicitHeight: midBar.height

    MidBar {
      id: "midBar"
      anchors.centerIn: parent
    }
  }
}

