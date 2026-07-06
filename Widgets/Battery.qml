pragma Singleton
import Quickshell
import Quickshell.Services.UPower

Singleton {
  readonly property var power: UPower.onBattery
}
