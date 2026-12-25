import Quickshell
import Quickshell.Io

ShellRoot {
    id: shellRoot

    Goose {
        id: goose
    }

    IpcHandler {
        target: "goose"

        function toggle(): void {
            goose.setDisplayed(!goose.visible)
        }

        function display(): void {
            goose.setDisplayed(true)
        }

        function hide(): void {
            goose.setDisplayed(false)
        }

        function hatch(): void {
            goose.hatch()
        }

        function death(): void {
            goose.die()
        }
    }
}
