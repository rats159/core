package echo

import "core:fmt"
import "base:runtime"
import "core:os"

main :: proc() {
    for arg, i in os.args[1:] {
        if i != 0 {
            fmt.print(' ')
        }
        fmt.print(arg)
    }
}