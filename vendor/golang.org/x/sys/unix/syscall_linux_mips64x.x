// Copyright 2015 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

//x:build linux && (mips64 || mips64le)

module unix

export function select(nfd: integer, r: &FdSet, w: &FdSet, e: &FdSet, timeout: &Timeval) -> (integer, Error) {
    let mutable ts: &Timespec = nil
    if timeout != nil {
        ts = &Timespec { sec: timeout.sec, nsec: timeout.usec * 1000 }
    }
    return pselect6(nfd, r, w, e, ts, nil)
}

export function time(t: &Time_t) -> (Time_t, Error) {
    let mutable err: Error = nil
    _ = err
    let tv: Timeval = Timeval {}
    err = gettimeofday(&tv)
    if err != nil {
        return (0, err)
    }
    if t != nil {
        *t = (tv.sec as Time_t)
    }
    return ((tv.sec as Time_t), nil)
}

function set_timespec(sec: int64, nsec: int64) -> Timespec {
    return Timespec { sec: sec, nsec: nsec }
}

function set_timeval(sec: int64, usec: int64) -> Timeval {
    return Timeval { sec: sec, usec: usec }
}

export function ioperm(from: integer, num: integer, on: integer) -> Error {
    return ENOSYS
}

export function iopl(level: integer) -> Error {
    return ENOSYS
}

struct Stat_t_1 {
    export dev: uint32 `json:"Dev"`,
    export pad0: [int32; 3] `json:"Pad0"`,
    export ino: uint64 `json:"Ino"`,
    export mode: uint32 `json:"Mode"`,
    export nlink: uint32 `json:"Nlink"`,
    export uid: uint32 `json:"Uid"`,
    export gid: uint32 `json:"Gid"`,
    export rdev: uint32 `json:"Rdev"`,
    export pad1: [uint32; 3] `json:"Pad1"`,
    export size: int64 `json:"Size"`,
    export atime: uint32 `json:"Atime"`,
    export atime_nsec: uint32 `json:"Atime_nsec"`,
    export mtime: uint32 `json:"Mtime"`,
    export mtime_nsec: uint32 `json:"Mtime_nsec"`,
    export ctime: uint32 `json:"Ctime"`,
    export ctime_nsec: uint32 `json:"Ctime_nsec"`,
    export blksize: uint32 `json:"Blksize"`,
    export pad2: uint32 `json:"Pad2"`,
    export blocks: int64 `json:"Blocks"`,
}

export function fstat(fd: integer, s: &Stat_t) -> Error {
    let mutable err: Error = nil
    _ = err
    let st = &Stat_t_1 {}
    err = fstat_1(fd, st)
    fill_stat_t(s, st)
    return err
}

export function fstatat(dirfd_1: integer, path: string, s: &Stat_t, flags: integer) -> Error {
    let mutable err: Error = nil
    _ = err
    let st = &Stat_t_1 {}
    err = fstatat_2(dirfd_1, path, st, flags)
    fill_stat_t(s, st)
    return err
}

export function lstat(path: string, s: &Stat_t) -> Error {
    let mutable err: Error = nil
    _ = err
    let st = &Stat_t_1 {}
    err = lstat_1(path, st)
    fill_stat_t(s, st)
    return err
}

export function stat(path: string, s: &Stat_t) -> Error {
    let mutable err: Error = nil
    _ = err
    let st = &Stat_t_1 {}
    err = stat_1(path, st)
    fill_stat_t(s, st)
    return err
}

function fill_stat_t(mutable s: &Stat_t, st: &Stat_t_1) {
    s.dev = st.dev
    s.ino = st.ino
    s.mode = st.mode
    s.nlink = st.nlink
    s.uid = st.uid
    s.gid = st.gid
    s.rdev = st.rdev
    s.size = st.size
    s.atim = Timespec { sec: (st.atime as int64), nsec: (st.atime_nsec as int64) }
    s.mtim = Timespec { sec: (st.mtime as int64), nsec: (st.mtime_nsec as int64) }
    s.ctim = Timespec { sec: (st.ctime as int64), nsec: (st.ctime_nsec as int64) }
    s.blksize = st.blksize
    s.blocks = st.blocks
}

export function (r: &PtraceRegs).pc() -> uint64 {
    return r.epc
}

export function (mutable r: &PtraceRegs).set_pc(pc: uint64) {
    r.epc = pc
}

export function (mutable iov: &Iovec).set_len(length: integer) {
    iov.len = (length as uint64)
}

export function (mutable msghdr: &Msghdr).set_controllen(length: integer) {
    msghdr.controllen = (length as uint64)
}

export function (mutable msghdr: &Msghdr).set_iovlen(length: integer) {
    msghdr.iovlen = (length as uint64)
}

export function (mutable cmsg: &Cmsghdr).set_len(length: integer) {
    cmsg.len = (length as uint64)
}

export function (mutable rsa: &RawSockaddrNFCLLCP).set_service_name_len(length: integer) {
    rsa.service_name_len = (length as uint64)
}
