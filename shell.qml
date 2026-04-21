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
            goose.visible = !goose.visible
        }

        function display(): void {
            goose.visible = true
        }

        function hide(): void {
            goose.visible = false
        }
    }
}
