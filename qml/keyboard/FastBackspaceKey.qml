import QtQuick 2.6
import Sailfish.Silica 1.0
import com.jolla.keyboard 1.0
import com.meego.maliitquick 1.0
import ".." as JollaKeyboard

JollaKeyboard.BackspaceKey {
    id: backspaceKey

    property int holdDelay: 400
    property int repeatDelay: 180
    property int minRepeatDelay: 20
    property real accelerationFactor: 0.82
    property int repeatCount: 0
    property bool repeatActive: false

    MouseArea {
        anchors.fill: parent
        preventStealing: true

        onPressed: {
            backspaceKey.repeatActive = false
            backspaceKey.pressed = true
            buttonPressEffect.play()
            repeatTimer.interval = backspaceKey.repeatDelay
            holdTimer.restart()
        }

        onReleased: {
            holdTimer.stop()
            repeatTimer.stop()

            if (!backspaceKey.repeatActive) {
                keyboard.triggerKey(backspaceKey)
            } else {
                backspaceKey.pressed = false
            }

            backspaceKey.repeatActive = false
        }

        onCanceled: {
            holdTimer.stop()
            repeatTimer.stop()

            backspaceKey.pressed = false
            backspaceKey.repeatActive = false
        }

        Timer {
            id: holdTimer
            interval: backspaceKey.holdDelay
            repeat: false

            onTriggered: {
                backspaceKey.repeatActive = true

                if (keyboard.inputHandler.preedit !== "") {
                    keyboard.inputHandler.commit(
                                keyboard.inputHandler.preedit)
                }

                keyboard.inputHandler.reset()

                deleteCharacter()
                repeatTimer.start()
            }
        }

        Timer {
            id: repeatTimer
            interval: backspaceKey.repeatDelay
            repeat: true

            onTriggered: {
                deleteCharacter()

                repeatTimer.interval = Math.max(
                            backspaceKey.minRepeatDelay,
                            repeatTimer.interval * backspaceKey.accelerationFactor)
            }
        }
    }

    function deleteCharacter() {
        MInputMethodQuick.sendKey(
                    Qt.Key_Backspace,
                    0,
                    "",
                    Maliit.KeyClick)
    }
}
