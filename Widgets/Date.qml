
pragma Singleton
import Quickshell
import QtQuick

Singleton {
  id: root
  readonly property string date: {
    Qt.formatDateTime(clock.date, "dd.MM.yy")
  }

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }
}
