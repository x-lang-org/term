// Copyright 2011 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

module windows

export struct WSAData {
    export version: uint16 `json:"Version"`,
    export high_version: uint16 `json:"HighVersion"`,
    export max_sockets: uint16 `json:"MaxSockets"`,
    export max_udp_dg: uint16 `json:"MaxUdpDg"`,
    export vendor_info: &byte `json:"VendorInfo"`,
    export description: [byte; WSADESCRIPTION_LEN + 1] `json:"Description"`,
    export system_status: [byte; WSASYS_STATUS_LEN + 1] `json:"SystemStatus"`,
}

export struct Servent {
    export name: &byte `json:"Name"`,
    export aliases: &&byte `json:"Aliases"`,
    export proto: &byte `json:"Proto"`,
    export port: uint16 `json:"Port"`,
}

export struct JOBOBJECT_BASIC_LIMIT_INFORMATION {
    export per_process_user_time_limit: int64 `json:"PerProcessUserTimeLimit"`,
    export per_job_user_time_limit: int64 `json:"PerJobUserTimeLimit"`,
    export limit_flags: uint32 `json:"LimitFlags"`,
    export minimum_working_set_size: uintptr `json:"MinimumWorkingSetSize"`,
    export maximum_working_set_size: uintptr `json:"MaximumWorkingSetSize"`,
    export active_process_limit: uint32 `json:"ActiveProcessLimit"`,
    export affinity: uintptr `json:"Affinity"`,
    export priority_class: uint32 `json:"PriorityClass"`,
    export scheduling_class: uint32 `json:"SchedulingClass"`,
}

export struct MemoryBasicInformation {
    export base_address: uintptr `json:"BaseAddress"`,
    export allocation_base: uintptr `json:"AllocationBase"`,
    export allocation_protect: uint32 `json:"AllocationProtect"`,
    export partition_id: uint16 `json:"PartitionId"`,
    export region_size: uintptr `json:"RegionSize"`,
    export state: uint32 `json:"State"`,
    export protect: uint32 `json:"Protect"`,
    export type: uint32 `json:"Type"`,
}
