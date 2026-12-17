// Copyright 2020 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

//x:build zos && s390x

// Hand edited based on ztypes_linux_s390x.go
// TODO: auto-generate.

module unix

export const SIZEOF_PTR = 0x8
export const SIZEOF_SHORT = 0x2
export const SIZEOF_INT = 0x4
export const SIZEOF_LONG = 0x8
export const SIZEOF_LONG_LONG = 0x8
export const PATH_MAX = 0x1000

export const SIZEOF_SOCKADDR_ANY = 128
export const SIZEOF_CMSGHDR = 12
export const SIZEOF_IP_MREQ = 8
export const SIZEOF_I_PV6_MREQ = 20
export const SIZEOF_ICM_PV6_FILTER = 32
export const SIZEOF_I_PV6_MTU_INFO = 32
export const SIZEOF_INET4_PKTINFO = 8
export const SIZEOF_INET6_PKTINFO = 20
export const SIZEOF_LINGER = 8
export const SIZEOF_SOCKADDR_INET4 = 16
export const SIZEOF_SOCKADDR_INET6 = 28
export const SIZEOF_TCP_INFO = 0x68
export const SIZEOF_UCRED = 12

type C_short = int16
type C_int = int32
type C_long = int64
type C_long_long = int64

export struct Timespec {
    export sec: int64 `json:"Sec"`,
    export nsec: int64 `json:"Nsec"`,
}

export struct Timeval {
    export sec: int64 `json:"Sec"`,
    export usec: int64 `json:"Usec"`,
}

struct Timeval_zos {
    export sec: int64 `json:"Sec"`,
    _: [byte; 4],
    export usec: int32 `json:"Usec"`,
}

export struct Tms {
    export utime: uint32 `json:"Utime"`,
    export stime: uint32 `json:"Stime"`,
    export cutime: uint32 `json:"Cutime"`,
    export cstime: uint32 `json:"Cstime"`,
}

export type Time_t = int64

export struct Utimbuf {
    export actime: int64 `json:"Actime"`,
    export modtime: int64 `json:"Modtime"`,
}

export struct Utsname {
    export sysname: [byte; 16] `json:"Sysname"`,
    export nodename: [byte; 32] `json:"Nodename"`,
    export release: [byte; 8] `json:"Release"`,
    export version: [byte; 8] `json:"Version"`,
    export machine: [byte; 16] `json:"Machine"`,
}

export struct Ucred {
    export pid: int32 `json:"Pid"`,
    export uid: uint32 `json:"Uid"`,
    export gid: uint32 `json:"Gid"`,
}

export struct RawSockaddrInet4 {
    export len: uint8 `json:"Len"`,
    export family: uint8 `json:"Family"`,
    export port: uint16 `json:"Port"`,
    export addr: [byte; 4] `json:"Addr"`,
    export zero: [uint8; 8] `json:"Zero"`,
}

export struct RawSockaddrInet6 {
    export len: uint8 `json:"Len"`,
    export family: uint8 `json:"Family"`,
    export port: uint16 `json:"Port"`,
    export flowinfo: uint32 `json:"Flowinfo"`,
    export addr: [byte; 16] `json:"Addr"`,
    export scope_id: uint32 `json:"Scope_id"`,
}

export struct RawSockaddrUnix {
    export len: uint8 `json:"Len"`,
    export family: uint8 `json:"Family"`,
    export path: [int8; 108] `json:"Path"`,
}

export struct RawSockaddr {
    export len: uint8 `json:"Len"`,
    export family: uint8 `json:"Family"`,
    export data: [uint8; 14] `json:"Data"`,
}

export struct RawSockaddrAny {
    export addr: RawSockaddr `json:"Addr"`,
    _: [uint8; 112],
}

type Socklen = uint32

export struct Linger {
    export onoff: int32 `json:"Onoff"`,
    export linger: int32 `json:"Linger"`,
}

export struct Iovec {
    export base: &byte `json:"Base"`,
    export len: uint64 `json:"Len"`,
}

export struct IPMreq {
    export multiaddr: [byte; 4] `json:"Multiaddr"`,
    export interface: [byte; 4] `json:"Interface"`,
}

export struct IPv6Mreq {
    export multiaddr: [byte; 16] `json:"Multiaddr"`,
    export interface: uint32 `json:"Interface"`,
}

export struct Msghdr {
    export name: &byte `json:"Name"`,
    export iov: &Iovec `json:"Iov"`,
    export control: &byte `json:"Control"`,
    export flags: int32 `json:"Flags"`,
    export namelen: int32 `json:"Namelen"`,
    export iovlen: int32 `json:"Iovlen"`,
    export controllen: int32 `json:"Controllen"`,
}

export struct Cmsghdr {
    export len: int32 `json:"Len"`,
    export level: int32 `json:"Level"`,
    export type: int32 `json:"Type"`,
}

export struct Inet4Pktinfo {
    export addr: [byte; 4] `json:"Addr"`,
    export ifindex: uint32 `json:"Ifindex"`,
}

export struct Inet6Pktinfo {
    export addr: [byte; 16] `json:"Addr"`,
    export ifindex: uint32 `json:"Ifindex"`,
}

export struct IPv6MTUInfo {
    export addr: RawSockaddrInet6 `json:"Addr"`,
    export mtu: uint32 `json:"Mtu"`,
}

export struct ICMPv6Filter {
    export data: [uint32; 8] `json:"Data"`,
}

export struct TCPInfo {
    export state: uint8 `json:"State"`,
    export ca_state: uint8 `json:"Ca_state"`,
    export retransmits: uint8 `json:"Retransmits"`,
    export probes: uint8 `json:"Probes"`,
    export backoff: uint8 `json:"Backoff"`,
    export options: uint8 `json:"Options"`,
    export rto: uint32 `json:"Rto"`,
    export ato: uint32 `json:"Ato"`,
    export snd_mss: uint32 `json:"Snd_mss"`,
    export rcv_mss: uint32 `json:"Rcv_mss"`,
    export unacked: uint32 `json:"Unacked"`,
    export sacked: uint32 `json:"Sacked"`,
    export lost: uint32 `json:"Lost"`,
    export retrans: uint32 `json:"Retrans"`,
    export fackets: uint32 `json:"Fackets"`,
    export last_data_sent: uint32 `json:"Last_data_sent"`,
    export last_ack_sent: uint32 `json:"Last_ack_sent"`,
    export last_data_recv: uint32 `json:"Last_data_recv"`,
    export last_ack_recv: uint32 `json:"Last_ack_recv"`,
    export pmtu: uint32 `json:"Pmtu"`,
    export rcv_ssthresh: uint32 `json:"Rcv_ssthresh"`,
    export rtt: uint32 `json:"Rtt"`,
    export rttvar: uint32 `json:"Rttvar"`,
    export snd_ssthresh: uint32 `json:"Snd_ssthresh"`,
    export snd_cwnd: uint32 `json:"Snd_cwnd"`,
    export advmss: uint32 `json:"Advmss"`,
    export reordering: uint32 `json:"Reordering"`,
    export rcv_rtt: uint32 `json:"Rcv_rtt"`,
    export rcv_space: uint32 `json:"Rcv_space"`,
    export total_retrans: uint32 `json:"Total_retrans"`,
}

export struct PtraceRegs {
    export psw: PtracePsw `json:"Psw"`,
    export gprs: [uint64; 16] `json:"Gprs"`,
    export acrs: [uint32; 16] `json:"Acrs"`,
    export orig_gpr2: uint64 `json:"Orig_gpr2"`,
    export fp_regs: PtraceFpregs `json:"Fp_regs"`,
    export per_info: PtracePer `json:"Per_info"`,
    export ieee_instruction_pointer: uint64 `json:"Ieee_instruction_pointer"`,
}

export struct PtracePsw {
    export mask: uint64 `json:"Mask"`,
    export addr: uint64 `json:"Addr"`,
}

export struct PtraceFpregs {
    export fpc: uint32 `json:"Fpc"`,
    export fprs: [float; 16] `json:"Fprs"`,
}

export struct PtracePer {
    export control_regs: [uint64; 3] `json:"Control_regs"`,
    _: [byte; 8],
    export starting_addr: uint64 `json:"Starting_addr"`,
    export ending_addr: uint64 `json:"Ending_addr"`,
    export perc_atmid: uint16 `json:"Perc_atmid"`,
    export address: uint64 `json:"Address"`,
    export access_id: uint8 `json:"Access_id"`,
    __1: [byte; 7],
}

// PT_BLOCKREQ structures for block ptrace requests
// Layout matches BPXYPTRC HLASM macro (PtBR_GPR + PtBR_GPR_EXT):
//
//	Offset 0-1:    Writebitflags (PtBR_GPR_CntlGPR, 2 bytes)
//	Offset 2-3:    Wpsw (PtBR_GPR_CntlMisc, 2 bytes with WPSW bit flag)
//	Offset 4-15:   Reserved (12 bytes)
//	Offset 16-79:  Gpr (64 bytes, 16 GPRs)
//	Offset 80-143: Ctl (64 bytes, 16 CRs)
//	Offset 144-151: Psw old format (8 bytes, PtBR_GPR_PSW)
//	Offset 152-167: Pswg extended (16 bytes, PtBR_GPR_PSWG for 64-bit)
//	Total: 168 bytes (base 152 + extended 16)
export struct PtraceBlkGpr {
    export writebitflags: uint16 `json:"Writebitflags"`,
    export wpsw: uint16 `json:"Wpsw"`,
    _: [byte; 12],
    export gpr: [uint32; 16] `json:"Gpr"`,
    export ctl: [uint32; 16] `json:"Ctl"`,
    export psw: [byte; 8] `json:"Psw"`,
    export pswg: [byte; 16] `json:"Pswg"`,
}

export struct PtraceBlkReqReq {
    export reqtype: int32 `json:"Reqtype"`,
    export reqstat: int32 `json:"Reqstat"`,
    export reqdata: uint32 `json:"Reqdata"`,
    _: [byte; 4],
}

export struct PtraceBlkReq {
    export numreq: int32 `json:"Numreq"`,
    _: [byte; 12],
}

// PT_READ_U structures for reading user area (control info)
export struct PtraceBlkUarOcw {
    export ofs: uint32 `json:"Ofs"`,
    export ctl: uint32 `json:"Ctl"`,
}

export struct PtraceBlkUar {
    export num: uint32 `json:"Num"`,
    _: [byte; 4],
}

type Gid_t = uint32

struct Rusage_zos {
    export utime: Timeval_zos `json:"Utime"`,
    export stime: Timeval_zos `json:"Stime"`,
}

export struct Rusage {
    export utime: Timeval `json:"Utime"`,
    export stime: Timeval `json:"Stime"`,
    export maxrss: int64 `json:"Maxrss"`,
    export ixrss: int64 `json:"Ixrss"`,
    export idrss: int64 `json:"Idrss"`,
    export isrss: int64 `json:"Isrss"`,
    export minflt: int64 `json:"Minflt"`,
    export majflt: int64 `json:"Majflt"`,
    export nswap: int64 `json:"Nswap"`,
    export inblock: int64 `json:"Inblock"`,
    export oublock: int64 `json:"Oublock"`,
    export msgsnd: int64 `json:"Msgsnd"`,
    export msgrcv: int64 `json:"Msgrcv"`,
    export nsignals: int64 `json:"Nsignals"`,
    export nvcsw: int64 `json:"Nvcsw"`,
    export nivcsw: int64 `json:"Nivcsw"`,
}

export struct Rlimit {
    export cur: uint64 `json:"Cur"`,
    export max: uint64 `json:"Max"`,
}

// { int, short, short } in poll.h
export struct PollFd {
    export fd: int32 `json:"Fd"`,
    export events: int16 `json:"Events"`,
    export revents: int16 `json:"Revents"`,
}

export struct Stat_t {
    export dev: uint64 `json:"Dev"`,
    export ino: uint64 `json:"Ino"`,
    export nlink: uint64 `json:"Nlink"`,
    export mode: uint32 `json:"Mode"`,
    export uid: uint32 `json:"Uid"`,
    export gid: uint32 `json:"Gid"`,
    _: int32,
    export rdev: uint64 `json:"Rdev"`,
    export size: int64 `json:"Size"`,
    export atim: Timespec `json:"Atim"`,
    export mtim: Timespec `json:"Mtim"`,
    export ctim: Timespec `json:"Ctim"`,
    export blksize: int64 `json:"Blksize"`,
    export blocks: int64 `json:"Blocks"`,
    __1: [int64; 3],
}

export struct Stat_LE_t {
    _: [byte; 4],
    export length: uint16 `json:"Length"`,
    export version: uint16 `json:"Version"`,
    export mode: int32 `json:"Mode"`,
    export ino: uint32 `json:"Ino"`,
    export dev: uint32 `json:"Dev"`,
    export nlink: int32 `json:"Nlink"`,
    export uid: int32 `json:"Uid"`,
    export gid: int32 `json:"Gid"`,
    export size: int64 `json:"Size"`,
    export atim31: [byte; 4] `json:"Atim31"`,
    export mtim31: [byte; 4] `json:"Mtim31"`,
    export ctim31: [byte; 4] `json:"Ctim31"`,
    export rdev: uint32 `json:"Rdev"`,
    export auditoraudit: uint32 `json:"Auditoraudit"`,
    export useraudit: uint32 `json:"Useraudit"`,
    export blksize: int32 `json:"Blksize"`,
    export creatim31: [byte; 4] `json:"Creatim31"`,
    export audit_id: [byte; 16] `json:"AuditID"`,
    __1: [byte; 4],
    export file_tag: struct { export ccsid: uint16 `json:"Ccsid"`, export txtflag: uint16 `json:"Txtflag"` } `json:"File_tag"`,
    export charset_id: [byte; 8] `json:"CharsetID"`,
    export blocks: int64 `json:"Blocks"`,
    export genvalue: uint32 `json:"Genvalue"`,
    export reftim31: [byte; 4] `json:"Reftim31"`,
    export fid: [byte; 8] `json:"Fid"`,
    export filefmt: byte `json:"Filefmt"`,
    export fspflag2: byte `json:"Fspflag2"`,
    __2: [byte; 2],
    export ctimemsec: int32 `json:"Ctimemsec"`,
    export seclabel: [byte; 8] `json:"Seclabel"`,
    __3: [byte; 4],
    __4: [byte; 4],
    export atim: Time_t `json:"Atim"`,
    export mtim: Time_t `json:"Mtim"`,
    export ctim: Time_t `json:"Ctim"`,
    export creatim: Time_t `json:"Creatim"`,
    export reftim: Time_t `json:"Reftim"`,
    __5: [byte; 24],
}

export struct Statvfs_t {
    export id: [byte; 4] `json:"ID"`,
    export len: int32 `json:"Len"`,
    export bsize: uint64 `json:"Bsize"`,
    export blocks: uint64 `json:"Blocks"`,
    export usedspace: uint64 `json:"Usedspace"`,
    export bavail: uint64 `json:"Bavail"`,
    export flag: uint64 `json:"Flag"`,
    export maxfilesize: int64 `json:"Maxfilesize"`,
    _: [byte; 16],
    export frsize: uint64 `json:"Frsize"`,
    export bfree: uint64 `json:"Bfree"`,
    export files: uint32 `json:"Files"`,
    export ffree: uint32 `json:"Ffree"`,
    export favail: uint32 `json:"Favail"`,
    export namemax31: uint32 `json:"Namemax31"`,
    export invarsec: uint32 `json:"Invarsec"`,
    __1: [byte; 4],
    export fsid: uint64 `json:"Fsid"`,
    export namemax: uint64 `json:"Namemax"`,
}

export struct Statfs_t {
    export type: uint64 `json:"Type"`,
    export bsize: uint64 `json:"Bsize"`,
    export blocks: uint64 `json:"Blocks"`,
    export bfree: uint64 `json:"Bfree"`,
    export bavail: uint64 `json:"Bavail"`,
    export files: uint32 `json:"Files"`,
    export ffree: uint32 `json:"Ffree"`,
    export fsid: uint64 `json:"Fsid"`,
    export namelen: uint64 `json:"Namelen"`,
    export frsize: uint64 `json:"Frsize"`,
    export flags: uint64 `json:"Flags"`,
    _: [uint64; 4],
}

struct DirentLE {
    export reclen: uint16 `json:"Reclen"`,
    export namlen: uint16 `json:"Namlen"`,
    export ino: uint32 `json:"Ino"`,
    export extra: uintptr `json:"Extra"`,
    export name: [byte; 256] `json:"Name"`,
}

export struct Dirent {
    export ino: uint64 `json:"Ino"`,
    export off: int64 `json:"Off"`,
    export reclen: uint16 `json:"Reclen"`,
    export type: uint8 `json:"Type"`,
    export name: [uint8; 256] `json:"Name"`,
    _: [byte; 5],
}

export struct FdSet {
    export bits: [int32; 64] `json:"Bits"`,
}

// This struct is packed on z/OS so it can't be used directly.
export struct Flock_t {
    export type: int16 `json:"Type"`,
    export whence: int16 `json:"Whence"`,
    export start: int64 `json:"Start"`,
    export len: int64 `json:"Len"`,
    export pid: int32 `json:"Pid"`,
}

export struct F_cnvrt {
    export cvtcmd: int32 `json:"Cvtcmd"`,
    export pccsid: int16 `json:"Pccsid"`,
    export fccsid: int16 `json:"Fccsid"`,
}

export struct Termios {
    export cflag: uint32 `json:"Cflag"`,
    export iflag: uint32 `json:"Iflag"`,
    export lflag: uint32 `json:"Lflag"`,
    export oflag: uint32 `json:"Oflag"`,
    export cc: [uint8; 11] `json:"Cc"`,
}

export struct Winsize {
    export row: uint16 `json:"Row"`,
    export col: uint16 `json:"Col"`,
    export xpixel: uint16 `json:"Xpixel"`,
    export ypixel: uint16 `json:"Ypixel"`,
}

export struct W_Mnth {
    export hid: [byte; 4] `json:"Hid"`,
    export size: int32 `json:"Size"`,
    export cur1: int32 `json:"Cur1"`,
    export cur2: int32 `json:"Cur2"`,
    export devno: uint32 `json:"Devno"`,
    _: [byte; 4],
}

export struct W_Mntent {
    export fstype: uint32 `json:"Fstype"`,
    export mode: uint32 `json:"Mode"`,
    export dev: uint32 `json:"Dev"`,
    export parentdev: uint32 `json:"Parentdev"`,
    export rootino: uint32 `json:"Rootino"`,
    export status: byte `json:"Status"`,
    export ddname: [byte; 9] `json:"Ddname"`,
    export fstname: [byte; 9] `json:"Fstname"`,
    export fsname: [byte; 45] `json:"Fsname"`,
    export pathlen: uint32 `json:"Pathlen"`,
    export mountpoint: [byte; 1024] `json:"Mountpoint"`,
    export jobname: [byte; 8] `json:"Jobname"`,
    export pid: int32 `json:"PID"`,
    export parmoffset: int32 `json:"Parmoffset"`,
    export parmlen: int16 `json:"Parmlen"`,
    export owner: [byte; 8] `json:"Owner"`,
    export quiesceowner: [byte; 8] `json:"Quiesceowner"`,
    _: [byte; 38],
}

export struct EpollEvent {
    export events: uint32 `json:"Events"`,
    _: int32,
    export fd: int32 `json:"Fd"`,
    export pad: int32 `json:"Pad"`,
}

export struct InotifyEvent {
    export wd: int32 `json:"Wd"`,
    export mask: uint32 `json:"Mask"`,
    export cookie: uint32 `json:"Cookie"`,
    export len: uint32 `json:"Len"`,
    export name: string `json:"Name"`,
}

export const SIZEOF_INOTIFY_EVENT = 0x10

export struct ConsMsg2 {
    export cm2_format: uint16 `json:"Cm2Format"`,
    export cm2_r1: uint16 `json:"Cm2R1"`,
    export cm2_msglength: uint32 `json:"Cm2Msglength"`,
    export cm2_msg: &byte `json:"Cm2Msg"`,
    export cm2_r2: [byte; 4] `json:"Cm2R2"`,
    export cm2_r3: [byte; 4] `json:"Cm2R3"`,
    export cm2_routcde: &uint32 `json:"Cm2Routcde"`,
    export cm2_descr: &uint32 `json:"Cm2Descr"`,
    export cm2_msgflag: uint32 `json:"Cm2Msgflag"`,
    export cm2_token: uint32 `json:"Cm2Token"`,
    export cm2_msgid: &uint32 `json:"Cm2Msgid"`,
    export cm2_r4: [byte; 4] `json:"Cm2R4"`,
    export cm2_dom_token: uint32 `json:"Cm2DomToken"`,
    export cm2_dom_msgid: &uint32 `json:"Cm2DomMsgid"`,
    export cm2_mod_cartptr: &byte `json:"Cm2ModCartptr"`,
    export cm2_mod_considptr: &byte `json:"Cm2ModConsidptr"`,
    export cm2_msg_cart: [byte; 8] `json:"Cm2MsgCart"`,
    export cm2_msg_consid: [byte; 4] `json:"Cm2MsgConsid"`,
    export cm2_r5: [byte; 12] `json:"Cm2R5"`,
}

export const CC_MODIFY = 1
export const CC_STOP = 2
export const CONSOLE_FORMAT2 = 2
export const CONSOLE_FORMAT3 = 3
export const CONSOLE_HRDCPY = 0x80000000

export struct OpenHow {
    export flags: uint64 `json:"Flags"`,
    export mode: uint64 `json:"Mode"`,
    export resolve: uint64 `json:"Resolve"`,
}

export const SIZEOF_OPEN_HOW = 0x18

export const RESOLVE_CACHED = 0x20
export const RESOLVE_BENEATH = 0x8
export const RESOLVE_IN_ROOT = 0x10
export const RESOLVE_NO_MAGICLINKS = 0x2
export const RESOLVE_NO_SYMLINKS = 0x4
export const RESOLVE_NO_XDEV = 0x1

export struct Siginfo {
    export signo: int32 `json:"Signo"`,
    export errno: int32 `json:"Errno"`,
    export code: int32 `json:"Code"`,
    export pid: int32 `json:"Pid"`,
    export uid: uint32 `json:"Uid"`,
    _: [byte; 44],
}

export struct SysvIpcPerm {
    export uid: uint32 `json:"Uid"`,
    export gid: uint32 `json:"Gid"`,
    export cuid: uint32 `json:"Cuid"`,
    export cgid: uint32 `json:"Cgid"`,
    export mode: int32 `json:"Mode"`,
}

export struct SysvShmDesc {
    export perm: SysvIpcPerm `json:"Perm"`,
    _: [byte; 4],
    export lpid: int32 `json:"Lpid"`,
    export cpid: int32 `json:"Cpid"`,
    export nattch: uint32 `json:"Nattch"`,
    __1: [byte; 4],
    __2: [byte; 4],
    __3: [byte; 4],
    __4: int32,
    __5: uint8,
    __6: uint8,
    __7: uint16,
    __8: &byte,
    export segsz: uint64 `json:"Segsz"`,
    export atime: Time_t `json:"Atime"`,
    export dtime: Time_t `json:"Dtime"`,
    export ctime: Time_t `json:"Ctime"`,
}

export struct SysvShmDesc64 {
    export perm: SysvIpcPerm `json:"Perm"`,
    _: [byte; 4],
    export lpid: int32 `json:"Lpid"`,
    export cpid: int32 `json:"Cpid"`,
    export nattch: uint32 `json:"Nattch"`,
    __1: [byte; 4],
    __2: [byte; 4],
    __3: [byte; 4],
    __4: int32,
    __5: byte,
    __6: uint8,
    __7: uint16,
    __8: &byte,
    export segsz: uint64 `json:"Segsz"`,
    export atime: int64 `json:"Atime"`,
    export dtime: int64 `json:"Dtime"`,
    export ctime: int64 `json:"Ctime"`,
}
