package ls

import "core:terminal/ansi"
import "core:fmt"
import "core:os"

FILE_FMT :: ansi.CSI + ansi.FG_CYAN + ansi.SGR + "%s"+ ansi.CSI + ansi.RESET + ansi.SGR
DIR_FMT :: ansi.CSI + ansi.FG_GREEN + ansi.SGR + "%s/"+ ansi.CSI + ansi.RESET + ansi.SGR

main :: proc() {
    dir, err := os.open(".")
    if err != nil {
        fmt.panicf("Failed to open current directory: %s", err)
    }
    files, read_err := os.read_dir(dir, 0)

    if read_err != nil {
        fmt.panicf("Failed to read current directory files: %s", read_err)
    }

    for file, i in files {
        if i != 0 do fmt.print(" ")
            fmt.printf(DIR_FMT if file.is_dir else FILE_FMT, file.name)
        
    }
}