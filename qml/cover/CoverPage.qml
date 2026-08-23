import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.DBus 2.0

CoverBackground {

    DBusInterface {
        id: maliitService

        bus: DBus.SessionBus
        service: "org.freedesktop.systemd1"
        path: "/org/freedesktop/systemd1/unit/maliit_2dserver_2eservice"
        iface: "org.freedesktop.systemd1.Unit"
    }

    Image {
        width: parent.height*1.1
        height: parent.height*1.1
        anchors {
            horizontalCenter: parent.horizontalCenter
            verticalCenter: parent.verticalCenter
        }
        fillMode: Image.PreserveAspectFit
        rotation: 10
        opacity: 0.2
        source: "custom-keyboard.png";
    }

    Image {
        width: parent.width / 2
        height: width
        anchors {
            horizontalCenter: parent.horizontalCenter
            verticalCenter: parent.verticalCenter
        }
        fillMode: Image.PreserveAspectFit
        opacity: 0.9
        source: "custom-keyboard.png";
    }

    CoverActionList {
        CoverAction {
            iconSource: "image://theme/icon-cover-refresh"
            onTriggered: {
                maliitService.call("Restart", ["replace"], function () {
                    console.log("Keyboard restarted")
                }, function (error) {
                    console.log("Keyboard restart failed:", error)
                })
            }
        }
    }

}
