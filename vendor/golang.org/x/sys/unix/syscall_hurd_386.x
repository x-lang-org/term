// Copyright 2022 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

//x:build 386 && hurd

module unix

export const TIOCGETA = 0x62251713

export struct Winsize {
    export row: uint16 `json:"Row"`,
    export col: uint16 `json:"Col"`,
    export xpixel: uint16 `json:"Xpixel"`,
    export ypixel: uint16 `json:"Ypixel"`,
}

export struct Termios {
    export iflag: uint32 `json:"Iflag"`,
    export oflag: uint32 `json:"Oflag"`,
    export cflag: uint32 `json:"Cflag"`,
    export lflag: uint32 `json:"Lflag"`,
    export cc: [uint8; 20] `json:"Cc"`,
    export ispeed: int32 `json:"Ispeed"`,
    export ospeed: int32 `json:"Ospeed"`,
}
