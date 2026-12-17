// Copyright 2011 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

module term

import bytes
import errors
import fmt
import io
import os
import runtime
import testing

export struct MockTerminal {
    to_send: [byte],
    bytes_per_read: integer,
    received: [byte],
}

export function (mutable c: &MockTerminal).read(data: [byte]) -> (integer, Error) {
    let mutable n: integer = 0
    _ = n
    n = data.length()
    if n == 0 {
        return (n, nil)
    }
    if n > c.to_send.length() {
        n = c.to_send.length()
    }
    if n == 0 {
        return (0, io::eof)
    }
    if (c.bytes_per_read > 0) and (n > c.bytes_per_read) {
        n = c.bytes_per_read
    }
    data.copy_from(c.to_send[..<n])
    c.to_send = c.to_send[n..]
    return (n, nil)
}

export function (mutable c: &MockTerminal).write(data: [byte]) -> (integer, Error) {
    c.received = c.received.extend(data)
    return (data.length(), nil)
}

export function test_close(t: &testing::T) {
    let c = &MockTerminal {}
    let ss = new_terminal(c, "> ")
    let (line, err) = ss.read_line()
    if line != "" {
        t.errorf("Expected empty line but got: %s", line)
    }
    if err != io::eof {
        t.errorf("Error should have been EOF but got: %s", err)
    }
}

export function test_read_line_processes_data_with_eof(t: &testing::T) {
    let c = &DataAndEOFReader { data: ("line\r" as [byte]) }
    let ss = new_terminal(c, "> ")
    let (mutable line, mutable err) = ss.read_line()
    if err != nil {
        t.fatalf("ReadLine returned error with line data: %v", err)
    }
    if line != "line" {
        t.fatalf("ReadLine returned %q, want %q", line, "line")
    }
    (line, err) = ss.read_line()
    if (line != "") or (err != io::eof) {
        t.fatalf("ReadLine after buffered data returned (%q, %v), want (%q, EOF)", line, err, "")
    }
    if c.reads != 1 {
        t.fatalf("ReadLine performed %d reads, want 1", c.reads)
    }
}

struct DataAndEOFReader {
    data: [byte],
    reads: integer,
}

export function (mutable r: &DataAndEOFReader).read(p: [byte]) -> (integer, Error) {
    if r.reads > 0 {
        return (0, io::eof)
    }
    r.reads += 1
    let n = p.copy_from(r.data)
    return (n, io::eof)
}

export function (r: &DataAndEOFReader).write(p: [byte]) -> (integer, Error) {
    return (p.length(), nil)
}

let key_press_tests = ([struct { in: string, line: string, err: Error, throw_away_lines: integer }]) { struct { in: string, line: string, err: Error, throw_away_lines: integer } { err: io::eof }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\r", line: "" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "foo\r", line: "foo" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\x1b[Cb\r", line: "ab" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\x1b[Db\r", line: "ba" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\006b\r", line: "ab" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\002b\r", line: "ba" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\177b\r", line: "b" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\x1b[A\r" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\x1b[B\r" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\016\r" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\014\r" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "line\x1b[A\x1b[B\r", line: "line" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "line1\rline2\x1b[A\r", line: "line1", throw_away_lines: 1 }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "line1\rline2\rline3\x1b[A\x1b[Axxx\r", line: "line1xxx", throw_away_lines: 2 }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a b \001\013\r", line: "" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a b \001\005\013\r", line: "a b " }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\027\r", line: "" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\027\r", line: "" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a \027\r", line: "" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a b\027\r", line: "a " }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a b \027\r", line: "a " }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "one two thr\x1b[D\027\r", line: "one two r" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\013\r", line: "" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\013\r", line: "a" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "ab\x1b[D\013\r", line: "a" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "Ξεσκεπάζω\r", line: "Ξεσκεπάζω" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "£\r\x1b[A\177\r", line: "", throw_away_lines: 1 }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "£\r££\x1b[A\x1b[B\177\r", line: "£", throw_away_lines: 1 }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\004\r", line: "a" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "ab\x1b[D\004\r", line: "a" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abcd\x1b[D\x1b[D\025\r", line: "cd" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x1b[200~de\177f\x1b[201~\177\r", line: "abcde\177" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x1b[200~d\refg\x1b[201~h\r", line: "efgh", throw_away_lines: 1 }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x1b[200~d\nefg\x1b[201~h\r", line: "efgh", throw_away_lines: 1 }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\x1b[200~a\r", line: "a", err: err_paste_indicator }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\x1b[200~a\n", line: "a", err: err_paste_indicator }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\003", err: io::eof }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\003\r", err: io::eof }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x1b[3~\r", line: "abc" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\x1b[3~\r", line: "" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x1b[D\x1b[3~\r", line: "ab" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x1b[H\x1b[3~\r", line: "bc" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x1b[H\x1b[3~\x1b[3~\r", line: "c" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x14\r", line: "acb" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x14N\r", line: "acbN" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x1b[D\x14\r", line: "acb" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abcd\x1b[D\x1b[D\x14N\r", line: "acbNd" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x1b[H\x1b[C\x14N\r", line: "baNc" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\x14\r", line: "a" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "a\x14N\r", line: "aN" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "ab\x1b[H\x14\r", line: "ab" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "ab\x1b[H\x14N\r", line: "Nab" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "\x14\r", line: "" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abc\x14\x14\r", line: "abc" }, struct { in: string, line: string, err: Error, throw_away_lines: integer } { in: "abcd\x1b[D\x1b[D\x1b[D\x14\x14\x14\r", line: "bcda" } }

export function test_key_presses(t: &testing::T) {
    for (i, test) in key_press_tests {
        {
            let mutable j = 1
            while j < test.in.length() {
                let c = &MockTerminal { to_send: (test.in as [byte]), bytes_per_read: j }
                let ss = new_terminal(c, "> ")
                {
                    let mutable k = 0
                    while k < test.throw_away_lines {
                        let (_, err) = ss.read_line()
                        if err != nil {
                            t.errorf("Throwaway line %d from test %d resulted in error: %s", k, i, err)
                        }
                        k += 1
                    }
                }
                let (line, err_1) = ss.read_line()
                if line != test.line {
                    t.errorf("Line resulting from test %d (%d bytes per read) was '%s', expected '%s'", i, j, line, test.line)
                    break
                }
                if err_1 != test.err {
                    t.errorf("Error resulting from test %d (%d bytes per read) was '%v', expected '%v'", i, j, err_1, test.err)
                    break
                }
                j += 1
            }
        }
    }
}

let render_tests = ([struct { in: string, received: string, err: Error }]) { struct { in: string, received: string, err: Error } { in: "abcd\x1b[H\r", received: "> abcd\x1b[4D\x1b[4C\r\n" }, struct { in: string, received: string, err: Error } { in: "cdef\x1b[Hab\r", received: "> cdef" + "\x1b[4Da" + "cdef" + "\x1b[4Dbcdef" + "\x1b[4D" + "\x1b[4C\r\n" } }

export function test_render(t: &testing::T) {
    for (i, test) in render_tests {
        {
            let mutable j = 1
            while j < test.in.length() {
                let c = &MockTerminal { to_send: (test.in as [byte]), bytes_per_read: j }
                let ss = new_terminal(c, "> ")
                let (_, err) = ss.read_line()
                if err != test.err {
                    t.errorf("Error resulting from test %d (%d bytes per read) was '%v', expected '%v'", i, j, err, test.err)
                    break
                }
                if test.received != (c.received as string) {
                    t.errorf("Results rendered from test %d (%d bytes per read) was '%s', expected '%s'", i, j, c.received, test.received)
                    break
                }
                j += 1
            }
        }
    }
}

export function test_crlf(t: &testing::T) {
    let c = &MockTerminal { to_send: ("line1\rline2\r\nline3\n" as [byte]) }
    let ss = new_terminal(c, "> ")
    for i in 0..<3 {
        let (line, err) = ss.read_line()
        if err != nil {
            t.fatalf("failed to read line %d: %v", i + 1, err)
        }
        let expected = fmt::sprintf("line%d", i + 1)
        if line != expected {
            t.fatalf("expected '%s', got '%s'", expected, line)
        }
    }
    let (line_1, err_1) = ss.read_line()
    if not errors::is(err_1, io::eof) {
        t.fatalf("expected EOF after 3 lines, got '%s' with error %v", line_1, err_1)
    }
    if line_1 != "" {
        t.fatalf("expected empty line after EOF, got '%s'", line_1)
    }
}

export function test_password_not_saved(t: &testing::T) {
    let c = &MockTerminal { to_send: ("password\r\x1b[A\r" as [byte]), bytes_per_read: 1 }
    let ss = new_terminal(c, "> ")
    let (pw, _) = ss.read_password("> ")
    if pw != "password" {
        t.fatalf("failed to read password, got %s", pw)
    }
    let (line, _) = ss.read_line()
    if line.length() > 0 {
        t.fatalf("password was saved in history")
    }
}

let set_size_tests = ([struct { width: integer, height: integer }]) { struct { width: integer, height: integer } { width: 40, height: 13 }, struct { width: integer, height: integer } { width: 80, height: 24 }, struct { width: integer, height: integer } { width: 132, height: 43 } }

export function test_terminal_set_size(t: &testing::T) {
    for set_size in set_size_tests {
        let c = &MockTerminal { to_send: ("password\r\x1b[A\r" as [byte]), bytes_per_read: 1 }
        let ss = new_terminal(c, "> ")
        ss.set_size(set_size.width, set_size.height)
        let (pw, _) = ss.read_password("Password: ")
        if pw != "password" {
            t.fatalf("failed to read password, got %s", pw)
        }
        if (c.received as string) != "Password: \r\n" {
            t.errorf("failed to set the temporary prompt expected %q, got %q", "Password: ", c.received)
        }
    }
}

export function test_read_password_line_end(t: &testing::T) {
    struct TestType {
        input: string,
        want: string,
    }
    let mutable tests = ([TestType]) { TestType { input: "\r\n", want: "" }, TestType { input: "test\r\n", want: "test" }, TestType { input: "test\r", want: "test" }, TestType { input: "test\n", want: "test" }, TestType { input: "testtesttesttes\n", want: "testtesttesttes" }, TestType { input: "testtesttesttes\r\n", want: "testtesttesttes" }, TestType { input: "testtesttesttesttest\n", want: "testtesttesttesttest" }, TestType { input: "testtesttesttesttest\r\n", want: "testtesttesttesttest" }, TestType { input: "\btest", want: "test" }, TestType { input: "t\best", want: "est" }, TestType { input: "te\bst", want: "tst" }, TestType { input: "test\b", want: "tes" }, TestType { input: "test\b\r\n", want: "tes" }, TestType { input: "test\b\n", want: "tes" }, TestType { input: "test\b\r", want: "tes" } }
    let mutable eol = "\n"
    if runtime::GOOS == "windows" {
        eol = "\r"
    }
    tests = tests.appending(TestType { input: eol, want: "" })
    for test in tests {
        let buf = &bytes::Buffer {}
        {
            let (_, mutable err) = buf.write_string(test.input)
            if err != nil {
                t.fatal(err)
            }
        }
        let (mutable have, mutable err_1) = read_password_line(buf)
        if err_1 != nil {
            t.errorf("readPasswordLine(%q) failed: %v", test.input, err_1)
            continue
        }
        if (have as string) != test.want {
            t.errorf("readPasswordLine(%q) returns %q, but %q is expected", test.input, (have as string), test.want)
            continue
        }
        {
            (_, err_1) = buf.write_string(test.input)
            if err_1 != nil {
                t.fatal(err_1)
            }
        }
        (have, err_1) = read_password_line(buf)
        if err_1 != nil {
            t.errorf("readPasswordLine(%q) failed: %v", test.input, err_1)
            continue
        }
        if (have as string) != test.want {
            t.errorf("readPasswordLine(%q) returns %q, but %q is expected", test.input, (have as string), test.want)
            continue
        }
    }
}

export function mock_auto_complete_callback(line: string, pos: integer, key: character) -> (string, integer, boolean) {
    return ("not-good", pos, true)
}

export function test_read_password_disabled_auto_complete_callback(t: &testing::T) {
    let input = "testgood\ranother line\r"
    let expected_password = "testgood"
    let mutable terminal = new_terminal(&MockTerminal { to_send: (input as [byte]), bytes_per_read: 1 }, "prompt")
    terminal.auto_complete_callback = mock_auto_complete_callback
    let (password, err) = terminal.read_password("Password: ")
    if err != nil {
        t.fatalf("failed to read password: %v", err)
    }
    if password != expected_password {
        t.fatalf("failed to read password, got %q", password)
    }
    if terminal.auto_complete_callback == nil {
        t.fatalf("AutoCompleteCallback should not be nil after ReadPassword")
    }
}

export function test_make_raw_state(t: &testing::T) {
    let fd = (os::stdout.fd() as integer)
    if not is_terminal(fd) {
        t.skip("stdout is not a terminal; skipping test")
    }
    let (st, mutable err) = get_state(fd)
    if err != nil {
        t.fatalf("failed to get terminal state from GetState: %s", err)
    }
    if runtime::GOOS == "ios" {
        t.skip("MakeRaw not allowed on iOS; skipping test")
    }
    defer restore(fd, st)
    let (raw, _tmp) = make_raw(fd)
    err = _tmp
    if err != nil {
        t.fatalf("failed to get terminal state from MakeRaw: %s", err)
    }
    if *st != *raw {
        t.errorf("states do not match; was %v, expected %v", raw, st)
    }
}

export function test_output_newlines(t: &testing::T) {
    let buf = &bytes::Buffer {}
    let term = new_terminal(buf, ">")
    term.write(("1\n2\n" as [byte]))
    let output = buf.string()
    const EXPECTED = "1\r\n2\r\n"
    if output != EXPECTED {
        t.errorf("incorrect output: was %q, expected %q", output, EXPECTED)
    }
}
