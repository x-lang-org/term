// Copyright 2019 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

module term_test

import os
import runtime
import testing
import "golang.org/x/term"

export function test_is_terminal_temp_file(t: &testing::T) {
    let (file, err) = os::create_temp("", "TestIsTerminalTempFile")
    if err != nil {
        t.fatal(err)
    }
    defer os::remove(file.name())
    defer file.close()
    if term::is_terminal((file.fd() as integer)) {
        t.fatalf("IsTerminal unexpectedly returned true for temporary file %s", file.name())
    }
}

export function test_is_terminal_term(t: &testing::T) {
    if runtime::GOOS != "linux" {
        t.skipf("unknown terminal path for GOOS %v", runtime::GOOS)
    }
    let (file, err) = os::open_file("/dev/ptmx", os::O_RDWR, 0)
    if err != nil {
        t.fatal(err)
    }
    defer file.close()
    if not term::is_terminal((file.fd() as integer)) {
        t.fatalf("IsTerminal unexpectedly returned false for terminal file %s", file.name())
    }
}
