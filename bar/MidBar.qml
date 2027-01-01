import QtQuick
import qs.services

Rectangle {
  height: 25
  width: currentTime.width + 10

  radius: 5

  Text {
    id: currentTime
    anchors.centerIn: parent

    text: Time.dateAndTime + "| Uptime: " + Time.uptimeText

  }
}
