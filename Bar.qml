import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Wayland
import "Widgets" as Widgets

Scope {
  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData
      screen: modelData
      WlrLayershell.layer: WlrLayer.Overlay
      exclusionMode: ExclusionMode.Ignore
      color: "transparent"

      anchors {
        top: true
	left: true
        right: true
      }

      implicitHeight: 40

      RowLayout {
	id: bar
	anchors.fill: parent
	spacing: 8

	Rectangle {
	  Layout.margins: 2
	  width: 60
	  radius: 10
	  height: bar.height
	  color: "white"

	  RowLayout {
	    anchors.centerIn: parent
  	    Text {
	      text: "󰂯"
	    }
  	    Text {
	      text: ""
	    }
  	    Text {
	      text: ""
	    }
	  }

	}
	Item { Layout.fillWidth: true}
	


	Repeater {
	  model: 3

	  Component { id:batteryw; Widgets.BatteryWidget {}}
	  Component { id: calendarw; Widgets.CalendarWidget {}}
	  Component { id:clockw; Widgets.ClockWidget {}}

	  Rectangle {
	    Layout.margins: 5
	    width: 80
	    radius: 10
	    height: bar.height
	    color: "white"

	    readonly property var widgets: [batteryw, calendarw, clockw]

	    Loader {
	      anchors.centerIn: parent
	      sourceComponent: widgets[index]
	    }
  	}
	}
      }
    }
  }
}
