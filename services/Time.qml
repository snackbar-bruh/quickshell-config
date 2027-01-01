pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  SystemClock {
    id: clock
    precision: SystemClock.Seconds
  }

  property string time: Qt.locale().toString(clock.date, "hh:mm")
  property string date: Qt.locale().toString(clock.date, "dddd, MMMM dd")
  property string dateAndTime: Qt.locale().toString(clock.date, "ddd, MMMM dd | hh:mm:ss")
  property string uptimeText: "0h, 0m"

  // File to view uptime.
  FileView {
    id: uptimeFile
    path: "/proc/uptime"
  }

  // Timer to update the uptime text.
  Timer {
    interval: 1000
    running: true
    repeat: true
    onTriggered: {
      uptimeFile.reload();
      const uptime = Number(uptimeFile.text().split(" ")[0]);

      const hours = Math.floor(uptime / 3600);
      const minutes = Math.floor((uptime % 3600) / 60);

      uptimeText = `${hours}h, ${minutes}m`;
    }
  }
}
