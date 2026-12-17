// Copyright 2011 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

module windows

import net
import syscall
import unsafe

// NTStatus corresponds with NTSTATUS, error values returned by ntdll.dll and
// other native functions.
export type NTStatus = uint32

// Invented values to support what package os expects.
export const O_RDONLY = 0x00000
export const O_WRONLY = 0x00001
export const O_RDWR = 0x00002
export const O_CREAT = 0x00040
export const O_EXCL = 0x00080
export const O_NOCTTY = 0x00100
export const O_TRUNC = 0x00200
export const O_NONBLOCK = 0x00800
export const O_APPEND = 0x00400
export const O_SYNC = 0x01000
export const O_ASYNC = 0x02000
export const O_CLOEXEC = 0x80000

// More invented values for signals
export const SIGHUP = (0x1 as Signal)
export const SIGINT = (0x2 as Signal)
export const SIGQUIT = (0x3 as Signal)
export const SIGILL = (0x4 as Signal)
export const SIGTRAP = (0x5 as Signal)
export const SIGABRT = (0x6 as Signal)
export const SIGBUS = (0x7 as Signal)
export const SIGFPE = (0x8 as Signal)
export const SIGKILL = (0x9 as Signal)
export const SIGSEGV = (0xb as Signal)
export const SIGPIPE = (0xd as Signal)
export const SIGALRM = (0xe as Signal)
export const SIGTERM = (0xf as Signal)

let signals = ([string; 16]) { 1: "hangup", 2: "interrupt", 3: "quit", 4: "illegal instruction", 5: "trace/breakpoint trap", 6: "aborted", 7: "bus error", 8: "floating point exception", 9: "killed", 10: "user defined signal 1", 11: "segmentation fault", 12: "user defined signal 2", 13: "broken pipe", 14: "alarm clock", 15: "terminated" }

// File flags for [os.OpenFile]. The O_ prefix is used to indicate
// that these flags are specific to the OpenFile function.
export const O_FILE_FLAG_OPEN_NO_RECALL = FILE_FLAG_OPEN_NO_RECALL
export const O_FILE_FLAG_OPEN_REPARSE_POINT = FILE_FLAG_OPEN_REPARSE_POINT
export const O_FILE_FLAG_SESSION_AWARE = FILE_FLAG_SESSION_AWARE
export const O_FILE_FLAG_POSIX_SEMANTICS = FILE_FLAG_POSIX_SEMANTICS
export const O_FILE_FLAG_BACKUP_SEMANTICS = FILE_FLAG_BACKUP_SEMANTICS
export const O_FILE_FLAG_DELETE_ON_CLOSE = FILE_FLAG_DELETE_ON_CLOSE
export const O_FILE_FLAG_SEQUENTIAL_SCAN = FILE_FLAG_SEQUENTIAL_SCAN
export const O_FILE_FLAG_RANDOM_ACCESS = FILE_FLAG_RANDOM_ACCESS
export const O_FILE_FLAG_NO_BUFFERING = FILE_FLAG_NO_BUFFERING
export const O_FILE_FLAG_OVERLAPPED = FILE_FLAG_OVERLAPPED
export const O_FILE_FLAG_WRITE_THROUGH = FILE_FLAG_WRITE_THROUGH

export const FILE_READ_DATA = 0x00000001
export const FILE_READ_ATTRIBUTES = 0x00000080
export const FILE_READ_EA = 0x00000008
export const FILE_WRITE_DATA = 0x00000002
export const FILE_WRITE_ATTRIBUTES = 0x00000100
export const FILE_WRITE_EA = 0x00000010
export const FILE_APPEND_DATA = 0x00000004
export const FILE_EXECUTE = 0x00000020
export const FILE_GENERIC_READ = STANDARD_RIGHTS_READ | FILE_READ_DATA | FILE_READ_ATTRIBUTES | FILE_READ_EA | SYNCHRONIZE
export const FILE_GENERIC_WRITE = STANDARD_RIGHTS_WRITE | FILE_WRITE_DATA | FILE_WRITE_ATTRIBUTES | FILE_WRITE_EA | FILE_APPEND_DATA | SYNCHRONIZE
export const FILE_GENERIC_EXECUTE = STANDARD_RIGHTS_EXECUTE | FILE_READ_ATTRIBUTES | FILE_EXECUTE | SYNCHRONIZE
export const FILE_LIST_DIRECTORY = 0x00000001
export const FILE_TRAVERSE = 0x00000020
export const FILE_SHARE_READ = 0x00000001
export const FILE_SHARE_WRITE = 0x00000002
export const FILE_SHARE_DELETE = 0x00000004
export const FILE_ATTRIBUTE_READONLY = 0x00000001
export const FILE_ATTRIBUTE_HIDDEN = 0x00000002
export const FILE_ATTRIBUTE_SYSTEM = 0x00000004
export const FILE_ATTRIBUTE_DIRECTORY = 0x00000010
export const FILE_ATTRIBUTE_ARCHIVE = 0x00000020
export const FILE_ATTRIBUTE_DEVICE = 0x00000040
export const FILE_ATTRIBUTE_NORMAL = 0x00000080
export const FILE_ATTRIBUTE_TEMPORARY = 0x00000100
export const FILE_ATTRIBUTE_SPARSE_FILE = 0x00000200
export const FILE_ATTRIBUTE_REPARSE_POINT = 0x00000400
export const FILE_ATTRIBUTE_COMPRESSED = 0x00000800
export const FILE_ATTRIBUTE_OFFLINE = 0x00001000
export const FILE_ATTRIBUTE_NOT_CONTENT_INDEXED = 0x00002000
export const FILE_ATTRIBUTE_ENCRYPTED = 0x00004000
export const FILE_ATTRIBUTE_INTEGRITY_STREAM = 0x00008000
export const FILE_ATTRIBUTE_VIRTUAL = 0x00010000
export const FILE_ATTRIBUTE_NO_SCRUB_DATA = 0x00020000
export const FILE_ATTRIBUTE_RECALL_ON_OPEN = 0x00040000
export const FILE_ATTRIBUTE_RECALL_ON_DATA_ACCESS = 0x00400000
export const INVALID_FILE_ATTRIBUTES = 0xffffffff
export const CREATE_NEW = 1
export const CREATE_ALWAYS = 2
export const OPEN_EXISTING = 3
export const OPEN_ALWAYS = 4
export const TRUNCATE_EXISTING = 5
export const FILE_FLAG_OPEN_REQUIRING_OPLOCK = 0x00040000
export const FILE_FLAG_FIRST_PIPE_INSTANCE = 0x00080000
export const FILE_FLAG_OPEN_NO_RECALL = 0x00100000
export const FILE_FLAG_OPEN_REPARSE_POINT = 0x00200000
export const FILE_FLAG_SESSION_AWARE = 0x00800000
export const FILE_FLAG_POSIX_SEMANTICS = 0x01000000
export const FILE_FLAG_BACKUP_SEMANTICS = 0x02000000
export const FILE_FLAG_DELETE_ON_CLOSE = 0x04000000
export const FILE_FLAG_SEQUENTIAL_SCAN = 0x08000000
export const FILE_FLAG_RANDOM_ACCESS = 0x10000000
export const FILE_FLAG_NO_BUFFERING = 0x20000000
export const FILE_FLAG_OVERLAPPED = 0x40000000
export const FILE_FLAG_WRITE_THROUGH = 0x80000000
export const HANDLE_FLAG_INHERIT = 0x00000001
export const STARTF_USESTDHANDLES = 0x00000100
export const STARTF_USESHOWWINDOW = 0x00000001
export const DUPLICATE_CLOSE_SOURCE = 0x00000001
export const DUPLICATE_SAME_ACCESS = 0x00000002
export const STD_INPUT_HANDLE = -10 & ((1 << 32) - 1)
export const STD_OUTPUT_HANDLE = -11 & ((1 << 32) - 1)
export const STD_ERROR_HANDLE = -12 & ((1 << 32) - 1)
export const FILE_BEGIN = 0
export const FILE_CURRENT = 1
export const FILE_END = 2
export const LANG_ENGLISH = 0x09
export const SUBLANG_ENGLISH_US = 0x01
export const FORMAT_MESSAGE_ALLOCATE_BUFFER = 256
export const FORMAT_MESSAGE_IGNORE_INSERTS = 512
export const FORMAT_MESSAGE_FROM_STRING = 1024
export const FORMAT_MESSAGE_FROM_HMODULE = 2048
export const FORMAT_MESSAGE_FROM_SYSTEM = 4096
export const FORMAT_MESSAGE_ARGUMENT_ARRAY = 8192
export const FORMAT_MESSAGE_MAX_WIDTH_MASK = 255
export const MAX_USHORT = 0xffff
export const MAX_PATH = 260
export const MAX_LONG_PATH = 32768
export const MAX_MODULE_NAME32 = 255
export const MAX_COMPUTERNAME_LENGTH = 15
export const MAX_DHCPV6_DUID_LENGTH = 130
export const MAX_DNS_SUFFIX_STRING_LENGTH = 256
export const TIME_ZONE_ID_UNKNOWN = 0
export const TIME_ZONE_ID_STANDARD = 1
export const TIME_ZONE_ID_DAYLIGHT = 2
export const IGNORE = 0
export const INFINITE = 0xffffffff
export const WAIT_ABANDONED = 0x00000080
export const WAIT_OBJECT0 = 0x00000000
export const WAIT_FAILED = 0xFFFFFFFF
// Access rights for process.
export const PROCESS_ALL_ACCESS = 0xFFFF
export const PROCESS_CREATE_PROCESS = 0x0080
export const PROCESS_CREATE_THREAD = 0x0002
export const PROCESS_DUP_HANDLE = 0x0040
export const PROCESS_QUERY_INFORMATION = 0x0400
export const PROCESS_QUERY_LIMITED_INFORMATION = 0x1000
export const PROCESS_SET_INFORMATION = 0x0200
export const PROCESS_SET_QUOTA = 0x0100
export const PROCESS_SUSPEND_RESUME = 0x0800
export const PROCESS_TERMINATE = 0x0001
export const PROCESS_VM_OPERATION = 0x0008
export const PROCESS_VM_READ = 0x0010
export const PROCESS_VM_WRITE = 0x0020
// Access rights for thread.
export const THREAD_DIRECT_IMPERSONATION = 0x0200
export const THREAD_GET_CONTEXT = 0x0008
export const THREAD_IMPERSONATE = 0x0100
export const THREAD_QUERY_INFORMATION = 0x0040
export const THREAD_QUERY_LIMITED_INFORMATION = 0x0800
export const THREAD_SET_CONTEXT = 0x0010
export const THREAD_SET_INFORMATION = 0x0020
export const THREAD_SET_LIMITED_INFORMATION = 0x0400
export const THREAD_SET_THREAD_TOKEN = 0x0080
export const THREAD_SUSPEND_RESUME = 0x0002
export const THREAD_TERMINATE = 0x0001
export const FILE_MAP_COPY = 0x01
export const FILE_MAP_WRITE = 0x02
export const FILE_MAP_READ = 0x04
export const FILE_MAP_EXECUTE = 0x20
export const CTRL_C_EVENT = 0
export const CTRL_BREAK_EVENT = 1
export const CTRL_CLOSE_EVENT = 2
export const CTRL_LOGOFF_EVENT = 5
export const CTRL_SHUTDOWN_EVENT = 6
// Windows reserves errors >= 1<<29 for application use.
export const APPLICATION_ERROR = 1 << 29

// Process creation flags.
export const CREATE_BREAKAWAY_FROM_JOB = 0x01000000
export const CREATE_DEFAULT_ERROR_MODE = 0x04000000
export const CREATE_NEW_CONSOLE = 0x00000010
export const CREATE_NEW_PROCESS_GROUP = 0x00000200
export const CREATE_NO_WINDOW = 0x08000000
export const CREATE_PROTECTED_PROCESS = 0x00040000
export const CREATE_PRESERVE_CODE_AUTHZ_LEVEL = 0x02000000
export const CREATE_SEPARATE_WOW_VDM = 0x00000800
export const CREATE_SHARED_WOW_VDM = 0x00001000
export const CREATE_SUSPENDED = 0x00000004
export const CREATE_UNICODE_ENVIRONMENT = 0x00000400
export const DEBUG_ONLY_THIS_PROCESS = 0x00000002
export const DEBUG_PROCESS = 0x00000001
export const DETACHED_PROCESS = 0x00000008
export const EXTENDED_STARTUPINFO_PRESENT = 0x00080000
export const INHERIT_PARENT_AFFINITY = 0x00010000

// attributes for ProcThreadAttributeList
export const PROC_THREAD_ATTRIBUTE_PARENT_PROCESS = 0x00020000
export const PROC_THREAD_ATTRIBUTE_HANDLE_LIST = 0x00020002
export const PROC_THREAD_ATTRIBUTE_GROUP_AFFINITY = 0x00030003
export const PROC_THREAD_ATTRIBUTE_PREFERRED_NODE = 0x00020004
export const PROC_THREAD_ATTRIBUTE_IDEAL_PROCESSOR = 0x00030005
export const PROC_THREAD_ATTRIBUTE_MITIGATION_POLICY = 0x00020007
export const PROC_THREAD_ATTRIBUTE_UMS_THREAD = 0x00030006
export const PROC_THREAD_ATTRIBUTE_PROTECTION_LEVEL = 0x0002000b
export const PROC_THREAD_ATTRIBUTE_PSEUDOCONSOLE = 0x00020016

// flags for CreateToolhelp32Snapshot
export const TH32_CS_SNAPHEAPLIST = 0x01
export const TH32_CS_SNAPPROCESS = 0x02
export const TH32_CS_SNAPTHREAD = 0x04
export const TH32_CS_SNAPMODULE = 0x08
export const TH32_CS_SNAPMODULE32 = 0x10
export const TH32_CS_SNAPALL = TH32_CS_SNAPHEAPLIST | TH32_CS_SNAPMODULE | TH32_CS_SNAPPROCESS | TH32_CS_SNAPTHREAD
export const TH32_CS_INHERIT = 0x80000000

// flags for EnumProcessModulesEx
export const LIST_MODULES32_BIT = 0x01
export const LIST_MODULES64_BIT = 0x02
export const LIST_MODULES_ALL = 0x03
export const LIST_MODULES_DEFAULT = 0x00

// filters for ReadDirectoryChangesW and FindFirstChangeNotificationW
export const FILE_NOTIFY_CHANGE_FILE_NAME = 0x001
export const FILE_NOTIFY_CHANGE_DIR_NAME = 0x002
export const FILE_NOTIFY_CHANGE_ATTRIBUTES = 0x004
export const FILE_NOTIFY_CHANGE_SIZE = 0x008
export const FILE_NOTIFY_CHANGE_LAST_WRITE = 0x010
export const FILE_NOTIFY_CHANGE_LAST_ACCESS = 0x020
export const FILE_NOTIFY_CHANGE_CREATION = 0x040
export const FILE_NOTIFY_CHANGE_SECURITY = 0x100

// do not reorder
export const FILE_ACTION_ADDED = 0 + 1
export const FILE_ACTION_REMOVED = 1 + 1
export const FILE_ACTION_MODIFIED = 2 + 1
export const FILE_ACTION_RENAMED_OLD_NAME = 3 + 1
export const FILE_ACTION_RENAMED_NEW_NAME = 4 + 1

// wincrypt.h
/* certenrolld_begin -- PROV_RSA_*/
export const PROV_RSA_FULL = 1
export const PROV_RSA_SIG = 2
export const PROV_DSS = 3
export const PROV_FORTEZZA = 4
export const PROV_MS_EXCHANGE = 5
export const PROV_SSL = 6
export const PROV_RSA_SCHANNEL = 12
export const PROV_DSS_DH = 13
export const PROV_EC_ECDSA_SIG = 14
export const PROV_EC_ECNRA_SIG = 15
export const PROV_EC_ECDSA_FULL = 16
export const PROV_EC_ECNRA_FULL = 17
export const PROV_DH_SCHANNEL = 18
export const PROV_SPYRUS_LYNKS = 20
export const PROV_RNG = 21
export const PROV_INTEL_SEC = 22
export const PROV_REPLACE_OWF = 23
export const PROV_RSA_AES = 24
/* dwFlags definitions for CryptAcquireContext */
export const CRYPT_VERIFYCONTEXT = 0xF0000000
export const CRYPT_NEWKEYSET = 0x00000008
export const CRYPT_DELETEKEYSET = 0x00000010
export const CRYPT_MACHINE_KEYSET = 0x00000020
export const CRYPT_SILENT = 0x00000040
export const CRYPT_DEFAULT_CONTAINER_OPTIONAL = 0x00000080
/* Flags for PFXImportCertStore */
export const CRYPT_EXPORTABLE = 0x00000001
export const CRYPT_USER_PROTECTED = 0x00000002
export const CRYPT_USER_KEYSET = 0x00001000
export const PKCS12_PREFER_CNG_KSP = 0x00000100
export const PKCS12_ALWAYS_CNG_KSP = 0x00000200
export const PKCS12_ALLOW_OVERWRITE_KEY = 0x00004000
export const PKCS12_NO_PERSIST_KEY = 0x00008000
export const PKCS12_INCLUDE_EXTENDED_PROPERTIES = 0x00000010
/* Flags for CryptAcquireCertificatePrivateKey */
export const CRYPT_ACQUIRE_CACHE_FLAG = 0x00000001
export const CRYPT_ACQUIRE_USE_PROV_INFO_FLAG = 0x00000002
export const CRYPT_ACQUIRE_COMPARE_KEY_FLAG = 0x00000004
export const CRYPT_ACQUIRE_NO_HEALING = 0x00000008
export const CRYPT_ACQUIRE_SILENT_FLAG = 0x00000040
export const CRYPT_ACQUIRE_WINDOW_HANDLE_FLAG = 0x00000080
export const CRYPT_ACQUIRE_NCRYPT_KEY_FLAGS_MASK = 0x00070000
export const CRYPT_ACQUIRE_ALLOW_NCRYPT_KEY_FLAG = 0x00010000
export const CRYPT_ACQUIRE_PREFER_NCRYPT_KEY_FLAG = 0x00020000
export const CRYPT_ACQUIRE_ONLY_NCRYPT_KEY_FLAG = 0x00040000
/* pdwKeySpec for CryptAcquireCertificatePrivateKey */
export const AT_KEYEXCHANGE = 1
export const AT_SIGNATURE = 2
export const CERT_NCRYPT_KEY_SPEC = 0xFFFFFFFF
/* Default usage match type is AND with value zero */
export const USAGE_MATCH_TYPE_AND = 0
export const USAGE_MATCH_TYPE_OR = 1
/* msgAndCertEncodingType values for CertOpenStore function */
export const X509_ASN_ENCODING = 0x00000001
export const PKCS7_ASN_ENCODING = 0x00010000
/* storeProvider values for CertOpenStore function */
export const CERT_STORE_PROV_MSG = 1
export const CERT_STORE_PROV_MEMORY = 2
export const CERT_STORE_PROV_FILE = 3
export const CERT_STORE_PROV_REG = 4
export const CERT_STORE_PROV_PKCS7 = 5
export const CERT_STORE_PROV_SERIALIZED = 6
export const CERT_STORE_PROV_FILENAME_A = 7
export const CERT_STORE_PROV_FILENAME_W = 8
export const CERT_STORE_PROV_FILENAME = CERT_STORE_PROV_FILENAME_W
export const CERT_STORE_PROV_SYSTEM_A = 9
export const CERT_STORE_PROV_SYSTEM_W = 10
export const CERT_STORE_PROV_SYSTEM = CERT_STORE_PROV_SYSTEM_W
export const CERT_STORE_PROV_COLLECTION = 11
export const CERT_STORE_PROV_SYSTEM_REGISTRY_A = 12
export const CERT_STORE_PROV_SYSTEM_REGISTRY_W = 13
export const CERT_STORE_PROV_SYSTEM_REGISTRY = CERT_STORE_PROV_SYSTEM_REGISTRY_W
export const CERT_STORE_PROV_PHYSICAL_W = 14
export const CERT_STORE_PROV_PHYSICAL = CERT_STORE_PROV_PHYSICAL_W
export const CERT_STORE_PROV_SMART_CARD_W = 15
export const CERT_STORE_PROV_SMART_CARD = CERT_STORE_PROV_SMART_CARD_W
export const CERT_STORE_PROV_LDAP_W = 16
export const CERT_STORE_PROV_LDAP = CERT_STORE_PROV_LDAP_W
export const CERT_STORE_PROV_PKCS12 = 17
/* store characteristics (low WORD of flag) for CertOpenStore function */
export const CERT_STORE_NO_CRYPT_RELEASE_FLAG = 0x00000001
export const CERT_STORE_SET_LOCALIZED_NAME_FLAG = 0x00000002
export const CERT_STORE_DEFER_CLOSE_UNTIL_LAST_FREE_FLAG = 0x00000004
export const CERT_STORE_DELETE_FLAG = 0x00000010
export const CERT_STORE_UNSAFE_PHYSICAL_FLAG = 0x00000020
export const CERT_STORE_SHARE_STORE_FLAG = 0x00000040
export const CERT_STORE_SHARE_CONTEXT_FLAG = 0x00000080
export const CERT_STORE_MANIFOLD_FLAG = 0x00000100
export const CERT_STORE_ENUM_ARCHIVED_FLAG = 0x00000200
export const CERT_STORE_UPDATE_KEYID_FLAG = 0x00000400
export const CERT_STORE_BACKUP_RESTORE_FLAG = 0x00000800
export const CERT_STORE_MAXIMUM_ALLOWED_FLAG = 0x00001000
export const CERT_STORE_CREATE_NEW_FLAG = 0x00002000
export const CERT_STORE_OPEN_EXISTING_FLAG = 0x00004000
export const CERT_STORE_READONLY_FLAG = 0x00008000
/* store locations (high WORD of flag) for CertOpenStore function */
export const CERT_SYSTEM_STORE_CURRENT_USER = 0x00010000
export const CERT_SYSTEM_STORE_LOCAL_MACHINE = 0x00020000
export const CERT_SYSTEM_STORE_CURRENT_SERVICE = 0x00040000
export const CERT_SYSTEM_STORE_SERVICES = 0x00050000
export const CERT_SYSTEM_STORE_USERS = 0x00060000
export const CERT_SYSTEM_STORE_CURRENT_USER_GROUP_POLICY = 0x00070000
export const CERT_SYSTEM_STORE_LOCAL_MACHINE_GROUP_POLICY = 0x00080000
export const CERT_SYSTEM_STORE_LOCAL_MACHINE_ENTERPRISE = 0x00090000
export const CERT_SYSTEM_STORE_UNPROTECTED_FLAG = 0x40000000
export const CERT_SYSTEM_STORE_RELOCATE_FLAG = 0x80000000
/* Miscellaneous high-WORD flags for CertOpenStore function */
export const CERT_REGISTRY_STORE_REMOTE_FLAG = 0x00010000
export const CERT_REGISTRY_STORE_SERIALIZED_FLAG = 0x00020000
export const CERT_REGISTRY_STORE_ROAMING_FLAG = 0x00040000
export const CERT_REGISTRY_STORE_MY_IE_DIRTY_FLAG = 0x00080000
export const CERT_REGISTRY_STORE_LM_GPT_FLAG = 0x01000000
export const CERT_REGISTRY_STORE_CLIENT_GPT_FLAG = 0x80000000
export const CERT_FILE_STORE_COMMIT_ENABLE_FLAG = 0x00010000
export const CERT_LDAP_STORE_SIGN_FLAG = 0x00010000
export const CERT_LDAP_STORE_AREC_EXCLUSIVE_FLAG = 0x00020000
export const CERT_LDAP_STORE_OPENED_FLAG = 0x00040000
export const CERT_LDAP_STORE_UNBIND_FLAG = 0x00080000
/* addDisposition values for CertAddCertificateContextToStore function */
export const CERT_STORE_ADD_NEW = 1
export const CERT_STORE_ADD_USE_EXISTING = 2
export const CERT_STORE_ADD_REPLACE_EXISTING = 3
export const CERT_STORE_ADD_ALWAYS = 4
export const CERT_STORE_ADD_REPLACE_EXISTING_INHERIT_PROPERTIES = 5
export const CERT_STORE_ADD_NEWER = 6
export const CERT_STORE_ADD_NEWER_INHERIT_PROPERTIES = 7
/* ErrorStatus values for CertTrustStatus struct */
export const CERT_TRUST_NO_ERROR = 0x00000000
export const CERT_TRUST_IS_NOT_TIME_VALID = 0x00000001
export const CERT_TRUST_IS_REVOKED = 0x00000004
export const CERT_TRUST_IS_NOT_SIGNATURE_VALID = 0x00000008
export const CERT_TRUST_IS_NOT_VALID_FOR_USAGE = 0x00000010
export const CERT_TRUST_IS_UNTRUSTED_ROOT = 0x00000020
export const CERT_TRUST_REVOCATION_STATUS_UNKNOWN = 0x00000040
export const CERT_TRUST_IS_CYCLIC = 0x00000080
export const CERT_TRUST_INVALID_EXTENSION = 0x00000100
export const CERT_TRUST_INVALID_POLICY_CONSTRAINTS = 0x00000200
export const CERT_TRUST_INVALID_BASIC_CONSTRAINTS = 0x00000400
export const CERT_TRUST_INVALID_NAME_CONSTRAINTS = 0x00000800
export const CERT_TRUST_HAS_NOT_SUPPORTED_NAME_CONSTRAINT = 0x00001000
export const CERT_TRUST_HAS_NOT_DEFINED_NAME_CONSTRAINT = 0x00002000
export const CERT_TRUST_HAS_NOT_PERMITTED_NAME_CONSTRAINT = 0x00004000
export const CERT_TRUST_HAS_EXCLUDED_NAME_CONSTRAINT = 0x00008000
export const CERT_TRUST_IS_PARTIAL_CHAIN = 0x00010000
export const CERT_TRUST_CTL_IS_NOT_TIME_VALID = 0x00020000
export const CERT_TRUST_CTL_IS_NOT_SIGNATURE_VALID = 0x00040000
export const CERT_TRUST_CTL_IS_NOT_VALID_FOR_USAGE = 0x00080000
export const CERT_TRUST_HAS_WEAK_SIGNATURE = 0x00100000
export const CERT_TRUST_IS_OFFLINE_REVOCATION = 0x01000000
export const CERT_TRUST_NO_ISSUANCE_CHAIN_POLICY = 0x02000000
export const CERT_TRUST_IS_EXPLICIT_DISTRUST = 0x04000000
export const CERT_TRUST_HAS_NOT_SUPPORTED_CRITICAL_EXT = 0x08000000
/* InfoStatus values for CertTrustStatus struct */
export const CERT_TRUST_HAS_EXACT_MATCH_ISSUER = 0x00000001
export const CERT_TRUST_HAS_KEY_MATCH_ISSUER = 0x00000002
export const CERT_TRUST_HAS_NAME_MATCH_ISSUER = 0x00000004
export const CERT_TRUST_IS_SELF_SIGNED = 0x00000008
export const CERT_TRUST_HAS_PREFERRED_ISSUER = 0x00000100
export const CERT_TRUST_HAS_ISSUANCE_CHAIN_POLICY = 0x00000400
export const CERT_TRUST_HAS_VALID_NAME_CONSTRAINTS = 0x00000400
export const CERT_TRUST_IS_PEER_TRUSTED = 0x00000800
export const CERT_TRUST_HAS_CRL_VALIDITY_EXTENDED = 0x00001000
export const CERT_TRUST_IS_FROM_EXCLUSIVE_TRUST_STORE = 0x00002000
export const CERT_TRUST_IS_CA_TRUSTED = 0x00004000
export const CERT_TRUST_IS_COMPLEX_CHAIN = 0x00010000
/* Certificate Information Flags */
export const CERT_INFO_VERSION_FLAG = 1
export const CERT_INFO_SERIAL_NUMBER_FLAG = 2
export const CERT_INFO_SIGNATURE_ALGORITHM_FLAG = 3
export const CERT_INFO_ISSUER_FLAG = 4
export const CERT_INFO_NOT_BEFORE_FLAG = 5
export const CERT_INFO_NOT_AFTER_FLAG = 6
export const CERT_INFO_SUBJECT_FLAG = 7
export const CERT_INFO_SUBJECT_PUBLIC_KEY_INFO_FLAG = 8
export const CERT_INFO_ISSUER_UNIQUE_ID_FLAG = 9
export const CERT_INFO_SUBJECT_UNIQUE_ID_FLAG = 10
export const CERT_INFO_EXTENSION_FLAG = 11
/* dwFindType for CertFindCertificateInStore  */
export const CERT_COMPARE_MASK = 0xFFFF
export const CERT_COMPARE_SHIFT = 16
export const CERT_COMPARE_ANY = 0
export const CERT_COMPARE_SHA1_HASH = 1
export const CERT_COMPARE_NAME = 2
export const CERT_COMPARE_ATTR = 3
export const CERT_COMPARE_MD5_HASH = 4
export const CERT_COMPARE_PROPERTY = 5
export const CERT_COMPARE_PUBLIC_KEY = 6
export const CERT_COMPARE_HASH = CERT_COMPARE_SHA1_HASH
export const CERT_COMPARE_NAME_STR_A = 7
export const CERT_COMPARE_NAME_STR_W = 8
export const CERT_COMPARE_KEY_SPEC = 9
export const CERT_COMPARE_ENHKEY_USAGE = 10
export const CERT_COMPARE_CTL_USAGE = CERT_COMPARE_ENHKEY_USAGE
export const CERT_COMPARE_SUBJECT_CERT = 11
export const CERT_COMPARE_ISSUER_OF = 12
export const CERT_COMPARE_EXISTING = 13
export const CERT_COMPARE_SIGNATURE_HASH = 14
export const CERT_COMPARE_KEY_IDENTIFIER = 15
export const CERT_COMPARE_CERT_ID = 16
export const CERT_COMPARE_CROSS_CERT_DIST_POINTS = 17
export const CERT_COMPARE_PUBKEY_MD5_HASH = 18
export const CERT_COMPARE_SUBJECT_INFO_ACCESS = 19
export const CERT_COMPARE_HASH_STR = 20
export const CERT_COMPARE_HAS_PRIVATE_KEY = 21
export const CERT_FIND_ANY = (CERT_COMPARE_ANY << CERT_COMPARE_SHIFT)
export const CERT_FIND_SHA1_HASH = (CERT_COMPARE_SHA1_HASH << CERT_COMPARE_SHIFT)
export const CERT_FIND_MD5_HASH = (CERT_COMPARE_MD5_HASH << CERT_COMPARE_SHIFT)
export const CERT_FIND_SIGNATURE_HASH = (CERT_COMPARE_SIGNATURE_HASH << CERT_COMPARE_SHIFT)
export const CERT_FIND_KEY_IDENTIFIER = (CERT_COMPARE_KEY_IDENTIFIER << CERT_COMPARE_SHIFT)
export const CERT_FIND_HASH = CERT_FIND_SHA1_HASH
export const CERT_FIND_PROPERTY = (CERT_COMPARE_PROPERTY << CERT_COMPARE_SHIFT)
export const CERT_FIND_PUBLIC_KEY = (CERT_COMPARE_PUBLIC_KEY << CERT_COMPARE_SHIFT)
export const CERT_FIND_SUBJECT_NAME = ((CERT_COMPARE_NAME << CERT_COMPARE_SHIFT) | CERT_INFO_SUBJECT_FLAG)
export const CERT_FIND_SUBJECT_ATTR = ((CERT_COMPARE_ATTR << CERT_COMPARE_SHIFT) | CERT_INFO_SUBJECT_FLAG)
export const CERT_FIND_ISSUER_NAME = ((CERT_COMPARE_NAME << CERT_COMPARE_SHIFT) | CERT_INFO_ISSUER_FLAG)
export const CERT_FIND_ISSUER_ATTR = ((CERT_COMPARE_ATTR << CERT_COMPARE_SHIFT) | CERT_INFO_ISSUER_FLAG)
export const CERT_FIND_SUBJECT_STR_A = ((CERT_COMPARE_NAME_STR_A << CERT_COMPARE_SHIFT) | CERT_INFO_SUBJECT_FLAG)
export const CERT_FIND_SUBJECT_STR_W = ((CERT_COMPARE_NAME_STR_W << CERT_COMPARE_SHIFT) | CERT_INFO_SUBJECT_FLAG)
export const CERT_FIND_SUBJECT_STR = CERT_FIND_SUBJECT_STR_W
export const CERT_FIND_ISSUER_STR_A = ((CERT_COMPARE_NAME_STR_A << CERT_COMPARE_SHIFT) | CERT_INFO_ISSUER_FLAG)
export const CERT_FIND_ISSUER_STR_W = ((CERT_COMPARE_NAME_STR_W << CERT_COMPARE_SHIFT) | CERT_INFO_ISSUER_FLAG)
export const CERT_FIND_ISSUER_STR = CERT_FIND_ISSUER_STR_W
export const CERT_FIND_KEY_SPEC = (CERT_COMPARE_KEY_SPEC << CERT_COMPARE_SHIFT)
export const CERT_FIND_ENHKEY_USAGE = (CERT_COMPARE_ENHKEY_USAGE << CERT_COMPARE_SHIFT)
export const CERT_FIND_CTL_USAGE = CERT_FIND_ENHKEY_USAGE
export const CERT_FIND_SUBJECT_CERT = (CERT_COMPARE_SUBJECT_CERT << CERT_COMPARE_SHIFT)
export const CERT_FIND_ISSUER_OF = (CERT_COMPARE_ISSUER_OF << CERT_COMPARE_SHIFT)
export const CERT_FIND_EXISTING = (CERT_COMPARE_EXISTING << CERT_COMPARE_SHIFT)
export const CERT_FIND_CERT_ID = (CERT_COMPARE_CERT_ID << CERT_COMPARE_SHIFT)
export const CERT_FIND_CROSS_CERT_DIST_POINTS = (CERT_COMPARE_CROSS_CERT_DIST_POINTS << CERT_COMPARE_SHIFT)
export const CERT_FIND_PUBKEY_MD5_HASH = (CERT_COMPARE_PUBKEY_MD5_HASH << CERT_COMPARE_SHIFT)
export const CERT_FIND_SUBJECT_INFO_ACCESS = (CERT_COMPARE_SUBJECT_INFO_ACCESS << CERT_COMPARE_SHIFT)
export const CERT_FIND_HASH_STR = (CERT_COMPARE_HASH_STR << CERT_COMPARE_SHIFT)
export const CERT_FIND_HAS_PRIVATE_KEY = (CERT_COMPARE_HAS_PRIVATE_KEY << CERT_COMPARE_SHIFT)
export const CERT_FIND_OPTIONAL_ENHKEY_USAGE_FLAG = 0x1
export const CERT_FIND_EXT_ONLY_ENHKEY_USAGE_FLAG = 0x2
export const CERT_FIND_PROP_ONLY_ENHKEY_USAGE_FLAG = 0x4
export const CERT_FIND_NO_ENHKEY_USAGE_FLAG = 0x8
export const CERT_FIND_OR_ENHKEY_USAGE_FLAG = 0x10
export const CERT_FIND_VALID_ENHKEY_USAGE_FLAG = 0x20
export const CERT_FIND_OPTIONAL_CTL_USAGE_FLAG = CERT_FIND_OPTIONAL_ENHKEY_USAGE_FLAG
export const CERT_FIND_EXT_ONLY_CTL_USAGE_FLAG = CERT_FIND_EXT_ONLY_ENHKEY_USAGE_FLAG
export const CERT_FIND_PROP_ONLY_CTL_USAGE_FLAG = CERT_FIND_PROP_ONLY_ENHKEY_USAGE_FLAG
export const CERT_FIND_NO_CTL_USAGE_FLAG = CERT_FIND_NO_ENHKEY_USAGE_FLAG
export const CERT_FIND_OR_CTL_USAGE_FLAG = CERT_FIND_OR_ENHKEY_USAGE_FLAG
export const CERT_FIND_VALID_CTL_USAGE_FLAG = CERT_FIND_VALID_ENHKEY_USAGE_FLAG
/* policyOID values for CertVerifyCertificateChainPolicy function */
export const CERT_CHAIN_POLICY_BASE = 1
export const CERT_CHAIN_POLICY_AUTHENTICODE = 2
export const CERT_CHAIN_POLICY_AUTHENTICODE_TS = 3
export const CERT_CHAIN_POLICY_SSL = 4
export const CERT_CHAIN_POLICY_BASIC_CONSTRAINTS = 5
export const CERT_CHAIN_POLICY_NT_AUTH = 6
export const CERT_CHAIN_POLICY_MICROSOFT_ROOT = 7
export const CERT_CHAIN_POLICY_EV = 8
export const CERT_CHAIN_POLICY_SSL_F12 = 9
/* flag for dwFindType CertFindChainInStore  */
export const CERT_CHAIN_FIND_BY_ISSUER = 1
/* dwFindFlags for CertFindChainInStore when dwFindType == CERT_CHAIN_FIND_BY_ISSUER */
export const CERT_CHAIN_FIND_BY_ISSUER_COMPARE_KEY_FLAG = 0x0001
export const CERT_CHAIN_FIND_BY_ISSUER_COMPLEX_CHAIN_FLAG = 0x0002
export const CERT_CHAIN_FIND_BY_ISSUER_CACHE_ONLY_URL_FLAG = 0x0004
export const CERT_CHAIN_FIND_BY_ISSUER_LOCAL_MACHINE_FLAG = 0x0008
export const CERT_CHAIN_FIND_BY_ISSUER_NO_KEY_FLAG = 0x4000
export const CERT_CHAIN_FIND_BY_ISSUER_CACHE_ONLY_FLAG = 0x8000
/* Certificate Store close flags */
export const CERT_CLOSE_STORE_FORCE_FLAG = 0x00000001
export const CERT_CLOSE_STORE_CHECK_FLAG = 0x00000002
/* CryptQueryObject object type */
export const CERT_QUERY_OBJECT_FILE = 1
export const CERT_QUERY_OBJECT_BLOB = 2
/* CryptQueryObject content type flags */
export const CERT_QUERY_CONTENT_CERT = 1
export const CERT_QUERY_CONTENT_CTL = 2
export const CERT_QUERY_CONTENT_CRL = 3
export const CERT_QUERY_CONTENT_SERIALIZED_STORE = 4
export const CERT_QUERY_CONTENT_SERIALIZED_CERT = 5
export const CERT_QUERY_CONTENT_SERIALIZED_CTL = 6
export const CERT_QUERY_CONTENT_SERIALIZED_CRL = 7
export const CERT_QUERY_CONTENT_PKCS7_SIGNED = 8
export const CERT_QUERY_CONTENT_PKCS7_UNSIGNED = 9
export const CERT_QUERY_CONTENT_PKCS7_SIGNED_EMBED = 10
export const CERT_QUERY_CONTENT_PKCS10 = 11
export const CERT_QUERY_CONTENT_PFX = 12
export const CERT_QUERY_CONTENT_CERT_PAIR = 13
export const CERT_QUERY_CONTENT_PFX_AND_LOAD = 14
export const CERT_QUERY_CONTENT_FLAG_CERT = (1 << CERT_QUERY_CONTENT_CERT)
export const CERT_QUERY_CONTENT_FLAG_CTL = (1 << CERT_QUERY_CONTENT_CTL)
export const CERT_QUERY_CONTENT_FLAG_CRL = (1 << CERT_QUERY_CONTENT_CRL)
export const CERT_QUERY_CONTENT_FLAG_SERIALIZED_STORE = (1 << CERT_QUERY_CONTENT_SERIALIZED_STORE)
export const CERT_QUERY_CONTENT_FLAG_SERIALIZED_CERT = (1 << CERT_QUERY_CONTENT_SERIALIZED_CERT)
export const CERT_QUERY_CONTENT_FLAG_SERIALIZED_CTL = (1 << CERT_QUERY_CONTENT_SERIALIZED_CTL)
export const CERT_QUERY_CONTENT_FLAG_SERIALIZED_CRL = (1 << CERT_QUERY_CONTENT_SERIALIZED_CRL)
export const CERT_QUERY_CONTENT_FLAG_PKCS7_SIGNED = (1 << CERT_QUERY_CONTENT_PKCS7_SIGNED)
export const CERT_QUERY_CONTENT_FLAG_PKCS7_UNSIGNED = (1 << CERT_QUERY_CONTENT_PKCS7_UNSIGNED)
export const CERT_QUERY_CONTENT_FLAG_PKCS7_SIGNED_EMBED = (1 << CERT_QUERY_CONTENT_PKCS7_SIGNED_EMBED)
export const CERT_QUERY_CONTENT_FLAG_PKCS10 = (1 << CERT_QUERY_CONTENT_PKCS10)
export const CERT_QUERY_CONTENT_FLAG_PFX = (1 << CERT_QUERY_CONTENT_PFX)
export const CERT_QUERY_CONTENT_FLAG_CERT_PAIR = (1 << CERT_QUERY_CONTENT_CERT_PAIR)
export const CERT_QUERY_CONTENT_FLAG_PFX_AND_LOAD = (1 << CERT_QUERY_CONTENT_PFX_AND_LOAD)
export const CERT_QUERY_CONTENT_FLAG_ALL = (CERT_QUERY_CONTENT_FLAG_CERT | CERT_QUERY_CONTENT_FLAG_CTL | CERT_QUERY_CONTENT_FLAG_CRL | CERT_QUERY_CONTENT_FLAG_SERIALIZED_STORE | CERT_QUERY_CONTENT_FLAG_SERIALIZED_CERT | CERT_QUERY_CONTENT_FLAG_SERIALIZED_CTL | CERT_QUERY_CONTENT_FLAG_SERIALIZED_CRL | CERT_QUERY_CONTENT_FLAG_PKCS7_SIGNED | CERT_QUERY_CONTENT_FLAG_PKCS7_UNSIGNED | CERT_QUERY_CONTENT_FLAG_PKCS7_SIGNED_EMBED | CERT_QUERY_CONTENT_FLAG_PKCS10 | CERT_QUERY_CONTENT_FLAG_PFX | CERT_QUERY_CONTENT_FLAG_CERT_PAIR)
export const CERT_QUERY_CONTENT_FLAG_ALL_ISSUER_CERT = (CERT_QUERY_CONTENT_FLAG_CERT | CERT_QUERY_CONTENT_FLAG_SERIALIZED_STORE | CERT_QUERY_CONTENT_FLAG_SERIALIZED_CERT | CERT_QUERY_CONTENT_FLAG_PKCS7_SIGNED | CERT_QUERY_CONTENT_FLAG_PKCS7_UNSIGNED)
/* CryptQueryObject format type flags */
export const CERT_QUERY_FORMAT_BINARY = 1
export const CERT_QUERY_FORMAT_BASE64_ENCODED = 2
export const CERT_QUERY_FORMAT_ASN_ASCII_HEX_ENCODED = 3
export const CERT_QUERY_FORMAT_FLAG_BINARY = (1 << CERT_QUERY_FORMAT_BINARY)
export const CERT_QUERY_FORMAT_FLAG_BASE64_ENCODED = (1 << CERT_QUERY_FORMAT_BASE64_ENCODED)
export const CERT_QUERY_FORMAT_FLAG_ASN_ASCII_HEX_ENCODED = (1 << CERT_QUERY_FORMAT_ASN_ASCII_HEX_ENCODED)
export const CERT_QUERY_FORMAT_FLAG_ALL = (CERT_QUERY_FORMAT_FLAG_BINARY | CERT_QUERY_FORMAT_FLAG_BASE64_ENCODED | CERT_QUERY_FORMAT_FLAG_ASN_ASCII_HEX_ENCODED)
/* CertGetNameString name types */
export const CERT_NAME_EMAIL_TYPE = 1
export const CERT_NAME_RDN_TYPE = 2
export const CERT_NAME_ATTR_TYPE = 3
export const CERT_NAME_SIMPLE_DISPLAY_TYPE = 4
export const CERT_NAME_FRIENDLY_DISPLAY_TYPE = 5
export const CERT_NAME_DNS_TYPE = 6
export const CERT_NAME_URL_TYPE = 7
export const CERT_NAME_UPN_TYPE = 8
/* CertGetNameString flags */
export const CERT_NAME_ISSUER_FLAG = 0x1
export const CERT_NAME_DISABLE_IE4_UTF8_FLAG = 0x10000
export const CERT_NAME_SEARCH_ALL_NAMES_FLAG = 0x2
export const CERT_NAME_STR_ENABLE_PUNYCODE_FLAG = 0x00200000
/* AuthType values for SSLExtraCertChainPolicyPara struct */
export const AUTHTYPE_CLIENT = 1
export const AUTHTYPE_SERVER = 2
/* Checks values for SSLExtraCertChainPolicyPara struct */
export const SECURITY_FLAG_IGNORE_REVOCATION = 0x00000080
export const SECURITY_FLAG_IGNORE_UNKNOWN_CA = 0x00000100
export const SECURITY_FLAG_IGNORE_WRONG_USAGE = 0x00000200
export const SECURITY_FLAG_IGNORE_CERT_CN_INVALID = 0x00001000
export const SECURITY_FLAG_IGNORE_CERT_DATE_INVALID = 0x00002000
/* Flags for Crypt[Un]ProtectData */
export const CRYPTPROTECT_UI_FORBIDDEN = 0x1
export const CRYPTPROTECT_LOCAL_MACHINE = 0x4
export const CRYPTPROTECT_CRED_SYNC = 0x8
export const CRYPTPROTECT_AUDIT = 0x10
export const CRYPTPROTECT_NO_RECOVERY = 0x20
export const CRYPTPROTECT_VERIFY_PROTECTION = 0x40
export const CRYPTPROTECT_CRED_REGENERATE = 0x80
/* Flags for CryptProtectPromptStruct */
export const CRYPTPROTECT_PROMPT_ON_UNPROTECT = 1
export const CRYPTPROTECT_PROMPT_ON_PROTECT = 2
export const CRYPTPROTECT_PROMPT_RESERVED = 4
export const CRYPTPROTECT_PROMPT_STRONG = 8
export const CRYPTPROTECT_PROMPT_REQUIRE_STRONG = 16

// flags for SetErrorMode
export const SEM_FAILCRITICALERRORS = 0x0001
export const SEM_NOALIGNMENTFAULTEXCEPT = 0x0004
export const SEM_NOGPFAULTERRORBOX = 0x0002
export const SEM_NOOPENFILEERRORBOX = 0x8000

// Priority class.
export const ABOVE_NORMAL_PRIORITY_CLASS = 0x00008000
export const BELOW_NORMAL_PRIORITY_CLASS = 0x00004000
export const HIGH_PRIORITY_CLASS = 0x00000080
export const IDLE_PRIORITY_CLASS = 0x00000040
export const NORMAL_PRIORITY_CLASS = 0x00000020
export const PROCESS_MODE_BACKGROUND_BEGIN = 0x00100000
export const PROCESS_MODE_BACKGROUND_END = 0x00200000
export const REALTIME_PRIORITY_CLASS = 0x00000100

/* wintrust.h constants for WinVerifyTrustEx */
export const WTD_UI_ALL = 1
export const WTD_UI_NONE = 2
export const WTD_UI_NOBAD = 3
export const WTD_UI_NOGOOD = 4
export const WTD_REVOKE_NONE = 0
export const WTD_REVOKE_WHOLECHAIN = 1
export const WTD_CHOICE_FILE = 1
export const WTD_CHOICE_CATALOG = 2
export const WTD_CHOICE_BLOB = 3
export const WTD_CHOICE_SIGNER = 4
export const WTD_CHOICE_CERT = 5
export const WTD_STATEACTION_IGNORE = 0x00000000
export const WTD_STATEACTION_VERIFY = 0x00000001
export const WTD_STATEACTION_CLOSE = 0x00000002
export const WTD_STATEACTION_AUTO_CACHE = 0x00000003
export const WTD_STATEACTION_AUTO_CACHE_FLUSH = 0x00000004
export const WTD_USE_IE4_TRUST_FLAG = 0x1
export const WTD_NO_IE4_CHAIN_FLAG = 0x2
export const WTD_NO_POLICY_USAGE_FLAG = 0x4
export const WTD_REVOCATION_CHECK_NONE = 0x10
export const WTD_REVOCATION_CHECK_END_CERT = 0x20
export const WTD_REVOCATION_CHECK_CHAIN = 0x40
export const WTD_REVOCATION_CHECK_CHAIN_EXCLUDE_ROOT = 0x80
export const WTD_SAFER_FLAG = 0x100
export const WTD_HASH_ONLY_FLAG = 0x200
export const WTD_USE_DEFAULT_OSVER_CHECK = 0x400
export const WTD_LIFETIME_SIGNING_FLAG = 0x800
export const WTD_CACHE_ONLY_URL_RETRIEVAL = 0x1000
export const WTD_DISABLE_MD2_MD4 = 0x2000
export const WTD_MOTW = 0x4000
export const WTD_UICONTEXT_EXECUTE = 0
export const WTD_UICONTEXT_INSTALL = 1

export let oid_pkix_kp_server_auth = ("1.3.6.1.5.5.7.3.1\x00" as [byte])
export let oid_server_gated_crypto = ("1.3.6.1.4.1.311.10.3.3\x00" as [byte])
export let oid_sgc_netscape = ("2.16.840.1.113730.4.1\x00" as [byte])
export let wintrust_action_generic_verify_v2 = GUID { data1: 0xaac56b, data2: 0xcd44, data3: 0x11d0, data4: ([byte; 8]) { 0x8c, 0xc2, 0x0, 0xc0, 0x4f, 0xc2, 0x95, 0xee } }

// Pointer represents a pointer to an arbitrary Windows type.
//
// Pointer-typed fields may point to one of many different types. It's
// up to the caller to provide a pointer to the appropriate type, cast
// to Pointer. The caller must obey the unsafe.Pointer rules while
// doing so.
export type Pointer = &struct {}

// Invented values to support what package os expects.
export struct Timeval {
    export sec: int32 `json:"Sec"`,
    export usec: int32 `json:"Usec"`,
}

export function (tv: &Timeval).nanoseconds() -> int64 {
    return (((tv.sec as int64) * 1e6) + (tv.usec as int64)) * 1e3
}

export function nsec_to_timeval(nsec: int64) -> Timeval {
    let mutable tv: Timeval = Timeval {}
    _ = tv
    tv.sec = ((nsec / 1e9) as int32)
    tv.usec = (((nsec % 1e9) / 1e3) as int32)
    return tv
}

export struct Overlapped {
    export internal: uintptr `json:"Internal"`,
    export internal_high: uintptr `json:"InternalHigh"`,
    export offset: uint32 `json:"Offset"`,
    export offset_high: uint32 `json:"OffsetHigh"`,
    export h_event: Handle `json:"HEvent"`,
}

export struct FileNotifyInformation {
    export next_entry_offset: uint32 `json:"NextEntryOffset"`,
    export action: uint32 `json:"Action"`,
    export file_name_length: uint32 `json:"FileNameLength"`,
    export file_name: uint16 `json:"FileName"`,
}

export struct Filetime {
    export low_date_time: uint32 `json:"LowDateTime"`,
    export high_date_time: uint32 `json:"HighDateTime"`,
}

// Nanoseconds returns Filetime ft in nanoseconds
// since Epoch (00:00:00 UTC, January 1, 1970).
export function (ft: &Filetime).nanoseconds() -> int64 {
    let mutable nsec = ((ft.high_date_time as int64) << 32) + (ft.low_date_time as int64)
    nsec -= 116444736000000000
    nsec *= 100
    return nsec
}

export function nsec_to_filetime(mutable nsec: int64) -> Filetime {
    let mutable ft: Filetime = Filetime {}
    _ = ft
    nsec /= 100
    nsec += 116444736000000000
    ft.low_date_time = ((nsec & 0xffffffff) as uint32)
    ft.high_date_time = (((nsec >> 32) & 0xffffffff) as uint32)
    return ft
}

export struct Win32finddata {
    export file_attributes: uint32 `json:"FileAttributes"`,
    export creation_time: Filetime `json:"CreationTime"`,
    export last_access_time: Filetime `json:"LastAccessTime"`,
    export last_write_time: Filetime `json:"LastWriteTime"`,
    export file_size_high: uint32 `json:"FileSizeHigh"`,
    export file_size_low: uint32 `json:"FileSizeLow"`,
    export reserved0: uint32 `json:"Reserved0"`,
    export reserved1: uint32 `json:"Reserved1"`,
    export file_name: [uint16; MAX_PATH - 1] `json:"FileName"`,
    export alternate_file_name: [uint16; 13] `json:"AlternateFileName"`,
}

// This is the actual system call structure.
// Win32finddata is what we committed to in Go 1.
struct Win32finddata1 {
    export file_attributes: uint32 `json:"FileAttributes"`,
    export creation_time: Filetime `json:"CreationTime"`,
    export last_access_time: Filetime `json:"LastAccessTime"`,
    export last_write_time: Filetime `json:"LastWriteTime"`,
    export file_size_high: uint32 `json:"FileSizeHigh"`,
    export file_size_low: uint32 `json:"FileSizeLow"`,
    export reserved0: uint32 `json:"Reserved0"`,
    export reserved1: uint32 `json:"Reserved1"`,
    export file_name: [uint16; MAX_PATH] `json:"FileName"`,
    export alternate_file_name: [uint16; 14] `json:"AlternateFileName"`,
}

function copy_find_data(mutable dst: &Win32finddata, src: &Win32finddata1) {
    dst.file_attributes = src.file_attributes
    dst.creation_time = src.creation_time
    dst.last_access_time = src.last_access_time
    dst.last_write_time = src.last_write_time
    dst.file_size_high = src.file_size_high
    dst.file_size_low = src.file_size_low
    dst.reserved0 = src.reserved0
    dst.reserved1 = src.reserved1
    dst.file_name[..].copy_from(src.file_name[..])
    dst.alternate_file_name[..].copy_from(src.alternate_file_name[..])
}

export struct ByHandleFileInformation {
    export file_attributes: uint32 `json:"FileAttributes"`,
    export creation_time: Filetime `json:"CreationTime"`,
    export last_access_time: Filetime `json:"LastAccessTime"`,
    export last_write_time: Filetime `json:"LastWriteTime"`,
    export volume_serial_number: uint32 `json:"VolumeSerialNumber"`,
    export file_size_high: uint32 `json:"FileSizeHigh"`,
    export file_size_low: uint32 `json:"FileSizeLow"`,
    export number_of_links: uint32 `json:"NumberOfLinks"`,
    export file_index_high: uint32 `json:"FileIndexHigh"`,
    export file_index_low: uint32 `json:"FileIndexLow"`,
}

export const GET_FILE_EX_INFO_STANDARD = 0
export const GET_FILE_EX_MAX_INFO_LEVEL = 1

export struct Win32FileAttributeData {
    export file_attributes: uint32 `json:"FileAttributes"`,
    export creation_time: Filetime `json:"CreationTime"`,
    export last_access_time: Filetime `json:"LastAccessTime"`,
    export last_write_time: Filetime `json:"LastWriteTime"`,
    export file_size_high: uint32 `json:"FileSizeHigh"`,
    export file_size_low: uint32 `json:"FileSizeLow"`,
}

// ShowWindow constants
// winuser.h
export const SW_HIDE = 0
export const SW_NORMAL = 1
export const SW_SHOWNORMAL = 1
export const SW_SHOWMINIMIZED = 2
export const SW_SHOWMAXIMIZED = 3
export const SW_MAXIMIZE = 3
export const SW_SHOWNOACTIVATE = 4
export const SW_SHOW = 5
export const SW_MINIMIZE = 6
export const SW_SHOWMINNOACTIVE = 7
export const SW_SHOWNA = 8
export const SW_RESTORE = 9
export const SW_SHOWDEFAULT = 10
export const SW_FORCEMINIMIZE = 11

export struct StartupInfo {
    export cb: uint32 `json:"Cb"`,
    _: &uint16,
    export desktop: &uint16 `json:"Desktop"`,
    export title: &uint16 `json:"Title"`,
    export x: uint32 `json:"X"`,
    export y: uint32 `json:"Y"`,
    export x_size: uint32 `json:"XSize"`,
    export y_size: uint32 `json:"YSize"`,
    export x_count_chars: uint32 `json:"XCountChars"`,
    export y_count_chars: uint32 `json:"YCountChars"`,
    export fill_attribute: uint32 `json:"FillAttribute"`,
    export flags: uint32 `json:"Flags"`,
    export show_window: uint16 `json:"ShowWindow"`,
    __1: uint16,
    __2: &byte,
    export std_input: Handle `json:"StdInput"`,
    export std_output: Handle `json:"StdOutput"`,
    export std_err: Handle `json:"StdErr"`,
}

export struct StartupInfoEx {
    export StartupInfo,
    export proc_thread_attribute_list: &ProcThreadAttributeList `json:"ProcThreadAttributeList"`,
}

// ProcThreadAttributeList is a placeholder type to represent a PROC_THREAD_ATTRIBUTE_LIST.
//
// To create a *ProcThreadAttributeList, use NewProcThreadAttributeList, update
// it with ProcThreadAttributeListContainer.Update, free its memory using
// ProcThreadAttributeListContainer.Delete, and access the list itself using
// ProcThreadAttributeListContainer.List.
export struct ProcThreadAttributeList {
}

export struct ProcThreadAttributeListContainer {
    data: &ProcThreadAttributeList,
    pointers: [unsafe::Pointer],
}

export struct ProcessInformation {
    export process: Handle `json:"Process"`,
    export thread: Handle `json:"Thread"`,
    export process_id: uint32 `json:"ProcessId"`,
    export thread_id: uint32 `json:"ThreadId"`,
}

export struct ProcessEntry32 {
    export size: uint32 `json:"Size"`,
    export usage: uint32 `json:"Usage"`,
    export process_id: uint32 `json:"ProcessID"`,
    export default_heap_id: uintptr `json:"DefaultHeapID"`,
    export module_id: uint32 `json:"ModuleID"`,
    export threads: uint32 `json:"Threads"`,
    export parent_process_id: uint32 `json:"ParentProcessID"`,
    export pri_class_base: int32 `json:"PriClassBase"`,
    export flags: uint32 `json:"Flags"`,
    export exe_file: [uint16; MAX_PATH] `json:"ExeFile"`,
}

export struct ThreadEntry32 {
    export size: uint32 `json:"Size"`,
    export usage: uint32 `json:"Usage"`,
    export thread_id: uint32 `json:"ThreadID"`,
    export owner_process_id: uint32 `json:"OwnerProcessID"`,
    export base_pri: int32 `json:"BasePri"`,
    export delta_pri: int32 `json:"DeltaPri"`,
    export flags: uint32 `json:"Flags"`,
}

export struct ModuleEntry32 {
    export size: uint32 `json:"Size"`,
    export module_id: uint32 `json:"ModuleID"`,
    export process_id: uint32 `json:"ProcessID"`,
    export glblcnt_usage: uint32 `json:"GlblcntUsage"`,
    export proccnt_usage: uint32 `json:"ProccntUsage"`,
    export mod_base_addr: uintptr `json:"ModBaseAddr"`,
    export mod_base_size: uint32 `json:"ModBaseSize"`,
    export module_handle: Handle `json:"ModuleHandle"`,
    export module: [uint16; MAX_MODULE_NAME32 + 1] `json:"Module"`,
    export exe_path: [uint16; MAX_PATH] `json:"ExePath"`,
}

export const SIZEOF_MODULE_ENTRY32 = unsafe::sizeof(ModuleEntry32 {})

export struct Systemtime {
    export year: uint16 `json:"Year"`,
    export month: uint16 `json:"Month"`,
    export day_of_week: uint16 `json:"DayOfWeek"`,
    export day: uint16 `json:"Day"`,
    export hour: uint16 `json:"Hour"`,
    export minute: uint16 `json:"Minute"`,
    export second: uint16 `json:"Second"`,
    export milliseconds: uint16 `json:"Milliseconds"`,
}

export struct Timezoneinformation {
    export bias: int32 `json:"Bias"`,
    export standard_name: [uint16; 32] `json:"StandardName"`,
    export standard_date: Systemtime `json:"StandardDate"`,
    export standard_bias: int32 `json:"StandardBias"`,
    export daylight_name: [uint16; 32] `json:"DaylightName"`,
    export daylight_date: Systemtime `json:"DaylightDate"`,
    export daylight_bias: int32 `json:"DaylightBias"`,
}

export const AF_UNSPEC = 0
export const AF_UNIX = 1
export const AF_INET = 2
export const AF_NETBIOS = 17
export const AF_INET6 = 23
export const AF_IRDA = 26
export const AF_BTH = 32
export const SOCK_STREAM = 1
export const SOCK_DGRAM = 2
export const SOCK_RAW = 3
export const SOCK_RDM = 4
export const SOCK_SEQPACKET = 5
export const IPPROTO_IP = 0
export const IPPROTO_ICMP = 1
export const IPPROTO_IGMP = 2
export const BTHPROTO_RFCOMM = 3
export const IPPROTO_TCP = 6
export const IPPROTO_UDP = 17
export const IPPROTO_IPV6 = 41
export const IPPROTO_ICMPV6 = 58
export const IPPROTO_RM = 113
export const SOL_SOCKET = 0xffff
export const SO_REUSEADDR = 4
export const SO_KEEPALIVE = 8
export const SO_DONTROUTE = 16
export const SO_BROADCAST = 32
export const SO_LINGER = 128
export const SO_RCVBUF = 0x1002
export const SO_SNDTIMEO = 0x1005
export const SO_RCVTIMEO = 0x1006
export const SO_SNDBUF = 0x1001
export const SO_UPDATE_ACCEPT_CONTEXT = 0x700b
export const SO_UPDATE_CONNECT_CONTEXT = 0x7010
export const IOC_OUT = 0x40000000
export const IOC_IN = 0x80000000
export const IOC_VENDOR = 0x18000000
export const IOC_INOUT = IOC_IN | IOC_OUT
export const IOC_WS2 = 0x08000000
export const SIO_GET_EXTENSION_FUNCTION_POINTER = IOC_INOUT | IOC_WS2 | 6
export const SIO_KEEPALIVE_VALS = IOC_IN | IOC_VENDOR | 4
export const SIO_UDP_CONNRESET = IOC_IN | IOC_VENDOR | 12
export const SIO_UDP_NETRESET = IOC_IN | IOC_VENDOR | 15
export const IP_HDRINCL = 0x2
export const IP_TOS = 0x3
export const IP_TTL = 0x4
export const IP_MULTICAST_IF = 0x9
export const IP_MULTICAST_TTL = 0xa
export const IP_MULTICAST_LOOP = 0xb
export const IP_ADD_MEMBERSHIP = 0xc
export const IP_DROP_MEMBERSHIP = 0xd
export const IP_PKTINFO = 0x13
export const IP_MTU_DISCOVER = 0x47
export const IPV6_V6_ONLY = 0x1b
export const IPV6_UNICAST_HOPS = 0x4
export const IPV6_MULTICAST_IF = 0x9
export const IPV6_MULTICAST_HOPS = 0xa
export const IPV6_MULTICAST_LOOP = 0xb
export const IPV6_JOIN_GROUP = 0xc
export const IPV6_LEAVE_GROUP = 0xd
export const IPV6_PKTINFO = 0x13
export const IPV6_MTU_DISCOVER = 0x47
export const MSG_OOB = 0x1
export const MSG_PEEK = 0x2
export const MSG_DONTROUTE = 0x4
export const MSG_WAITALL = 0x8
export const MSG_TRUNC = 0x0100
export const MSG_CTRUNC = 0x0200
export const MSG_BCAST = 0x0400
export const MSG_MCAST = 0x0800
export const SOMAXCONN = 0x7fffffff
export const TCP_NODELAY = 1
export const TCP_EXPEDITED1122 = 2
export const TCP_KEEPALIVE = 3
export const TCP_MAXSEG = 4
export const TCP_MAXRT = 5
export const TCP_STDURG = 6
export const TCP_NOURG = 7
export const TCP_ATMARK = 8
export const TCP_NOSYNRETRIES = 9
export const TCP_TIMESTAMPS = 10
export const TCP_OFFLOAD_PREFERENCE = 11
export const TCP_CONGESTION_ALGORITHM = 12
export const TCP_DELAY_FIN_ACK = 13
export const TCP_MAXRTMS = 14
export const TCP_FASTOPEN = 15
export const TCP_KEEPCNT = 16
export const TCP_KEEPIDLE = TCP_KEEPALIVE
export const TCP_KEEPINTVL = 17
export const TCP_FAIL_CONNECT_ON_ICMP_ERROR = 18
export const TCP_ICMP_ERROR_INFO = 19
export const UDP_NOCHECKSUM = 1
export const UDP_SEND_MSG_SIZE = 2
export const UDP_RECV_MAX_COALESCED_SIZE = 3
export const UDP_CHECKSUM_COVERAGE = 20
export const UDP_COALESCED_INFO = 3
export const SHUT_RD = 0
export const SHUT_WR = 1
export const SHUT_RDWR = 2
export const WSADESCRIPTION_LEN = 256
export const WSASYS_STATUS_LEN = 128

// enum PMTUD_STATE from ws2ipdef.h
export const IP_PMTUDISC_NOT_SET = 0
export const IP_PMTUDISC_DO = 1
export const IP_PMTUDISC_DONT = 2
export const IP_PMTUDISC_PROBE = 3
export const IP_PMTUDISC_MAX = 4

export struct WSABuf {
    export len: uint32 `json:"Len"`,
    export buf: &byte `json:"Buf"`,
}

export struct WSAMsg {
    export name: &syscall::RawSockaddrAny `json:"Name"`,
    export namelen: int32 `json:"Namelen"`,
    export buffers: &WSABuf `json:"Buffers"`,
    export buffer_count: uint32 `json:"BufferCount"`,
    export control: WSABuf `json:"Control"`,
    export flags: uint32 `json:"Flags"`,
}

export struct WSACMSGHDR {
    export len: uintptr `json:"Len"`,
    export level: int32 `json:"Level"`,
    export type: int32 `json:"Type"`,
}

export struct IN_PKTINFO {
    export addr: [byte; 4] `json:"Addr"`,
    export ifindex: uint32 `json:"Ifindex"`,
}

export struct IN6_PKTINFO {
    export addr: [byte; 16] `json:"Addr"`,
    export ifindex: uint32 `json:"Ifindex"`,
}

// Flags for WSASocket
export const WSA_FLAG_OVERLAPPED = 0x01
export const WSA_FLAG_MULTIPOINT_C_ROOT = 0x02
export const WSA_FLAG_MULTIPOINT_C_LEAF = 0x04
export const WSA_FLAG_MULTIPOINT_D_ROOT = 0x08
export const WSA_FLAG_MULTIPOINT_D_LEAF = 0x10
export const WSA_FLAG_ACCESS_SYSTEM_SECURITY = 0x40
export const WSA_FLAG_NO_HANDLE_INHERIT = 0x80
export const WSA_FLAG_REGISTERED_IO = 0x100

// Invented values to support what package os expects.
export const S_IFMT = 0x1f000
export const S_IFIFO = 0x1000
export const S_IFCHR = 0x2000
export const S_IFDIR = 0x4000
export const S_IFBLK = 0x6000
export const S_IFREG = 0x8000
export const S_IFLNK = 0xa000
export const S_IFSOCK = 0xc000
export const S_ISUID = 0x800
export const S_ISGID = 0x400
export const S_ISVTX = 0x200
export const S_IRUSR = 0x100
export const S_IWRITE = 0x80
export const S_IWUSR = 0x80
export const S_IXUSR = 0x40

export const FILE_TYPE_CHAR = 0x0002
export const FILE_TYPE_DISK = 0x0001
export const FILE_TYPE_PIPE = 0x0003
export const FILE_TYPE_REMOTE = 0x8000
export const FILE_TYPE_UNKNOWN = 0x0000

export struct Hostent {
    export name: &byte `json:"Name"`,
    export aliases: &&byte `json:"Aliases"`,
    export addr_type: uint16 `json:"AddrType"`,
    export length: uint16 `json:"Length"`,
    export addr_list: &&byte `json:"AddrList"`,
}

export struct Protoent {
    export name: &byte `json:"Name"`,
    export aliases: &&byte `json:"Aliases"`,
    export proto: uint16 `json:"Proto"`,
}

export const DNS_TYPE_A = 0x0001
export const DNS_TYPE_NS = 0x0002
export const DNS_TYPE_MD = 0x0003
export const DNS_TYPE_MF = 0x0004
export const DNS_TYPE_CNAME = 0x0005
export const DNS_TYPE_SOA = 0x0006
export const DNS_TYPE_MB = 0x0007
export const DNS_TYPE_MG = 0x0008
export const DNS_TYPE_MR = 0x0009
export const DNS_TYPE_NULL = 0x000a
export const DNS_TYPE_WKS = 0x000b
export const DNS_TYPE_PTR = 0x000c
export const DNS_TYPE_HINFO = 0x000d
export const DNS_TYPE_MINFO = 0x000e
export const DNS_TYPE_MX = 0x000f
export const DNS_TYPE_TEXT = 0x0010
export const DNS_TYPE_RP = 0x0011
export const DNS_TYPE_AFSDB = 0x0012
export const DNS_TYPE_X25 = 0x0013
export const DNS_TYPE_ISDN = 0x0014
export const DNS_TYPE_RT = 0x0015
export const DNS_TYPE_NSAP = 0x0016
export const DNS_TYPE_NSAPPTR = 0x0017
export const DNS_TYPE_SIG = 0x0018
export const DNS_TYPE_KEY = 0x0019
export const DNS_TYPE_PX = 0x001a
export const DNS_TYPE_GPOS = 0x001b
export const DNS_TYPE_AAAA = 0x001c
export const DNS_TYPE_LOC = 0x001d
export const DNS_TYPE_NXT = 0x001e
export const DNS_TYPE_EID = 0x001f
export const DNS_TYPE_NIMLOC = 0x0020
export const DNS_TYPE_SRV = 0x0021
export const DNS_TYPE_ATMA = 0x0022
export const DNS_TYPE_NAPTR = 0x0023
export const DNS_TYPE_KX = 0x0024
export const DNS_TYPE_CERT = 0x0025
export const DNS_TYPE_A6 = 0x0026
export const DNS_TYPE_DNAME = 0x0027
export const DNS_TYPE_SINK = 0x0028
export const DNS_TYPE_OPT = 0x0029
export const DNS_TYPE_DS = 0x002B
export const DNS_TYPE_RRSIG = 0x002E
export const DNS_TYPE_NSEC = 0x002F
export const DNS_TYPE_DNSKEY = 0x0030
export const DNS_TYPE_DHCID = 0x0031
export const DNS_TYPE_UINFO = 0x0064
export const DNS_TYPE_UID = 0x0065
export const DNS_TYPE_GID = 0x0066
export const DNS_TYPE_UNSPEC = 0x0067
export const DNS_TYPE_ADDRS = 0x00f8
export const DNS_TYPE_TKEY = 0x00f9
export const DNS_TYPE_TSIG = 0x00fa
export const DNS_TYPE_IXFR = 0x00fb
export const DNS_TYPE_AXFR = 0x00fc
export const DNS_TYPE_MAILB = 0x00fd
export const DNS_TYPE_MAILA = 0x00fe
export const DNS_TYPE_ALL = 0x00ff
export const DNS_TYPE_ANY = 0x00ff
export const DNS_TYPE_WINS = 0xff01
export const DNS_TYPE_WINSR = 0xff02
export const DNS_TYPE_NBSTAT = 0xff01

// flags inside DNSRecord.Dw
export const DNS_SECTION_QUESTION = 0x0000
export const DNS_SECTION_ANSWER = 0x0001
export const DNS_SECTION_AUTHORITY = 0x0002
export const DNS_SECTION_ADDITIONAL = 0x0003

// flags of WSALookupService
export const LUP_DEEP = 0x0001
export const LUP_CONTAINERS = 0x0002
export const LUP_NOCONTAINERS = 0x0004
export const LUP_NEAREST = 0x0008
export const LUP_RETURN_NAME = 0x0010
export const LUP_RETURN_TYPE = 0x0020
export const LUP_RETURN_VERSION = 0x0040
export const LUP_RETURN_COMMENT = 0x0080
export const LUP_RETURN_ADDR = 0x0100
export const LUP_RETURN_BLOB = 0x0200
export const LUP_RETURN_ALIASES = 0x0400
export const LUP_RETURN_QUERY_STRING = 0x0800
export const LUP_RETURN_ALL = 0x0FF0
export const LUP_RES_SERVICE = 0x8000
export const LUP_FLUSHCACHE = 0x1000
export const LUP_FLUSHPREVIOUS = 0x2000
export const LUP_NON_AUTHORITATIVE = 0x4000
export const LUP_SECURE = 0x8000
export const LUP_RETURN_PREFERRED_NAMES = 0x10000
export const LUP_DNS_ONLY = 0x20000
export const LUP_ADDRCONFIG = 0x100000
export const LUP_DUAL_ADDR = 0x200000
export const LUP_FILESERVER = 0x400000
export const LUP_DISABLE_IDN_ENCODING = 0x00800000
export const LUP_API_ANSI = 0x01000000
export const LUP_RESOLUTION_HANDLE = 0x80000000

// values of WSAQUERYSET's namespace
export const NS_ALL = 0
export const NS_DNS = 12
export const NS_NLA = 15
export const NS_BTH = 16
export const NS_EMAIL = 37
export const NS_PNRPNAME = 38
export const NS_PNRPCLOUD = 39

export struct DNSSRVData {
    export target: &uint16 `json:"Target"`,
    export priority: uint16 `json:"Priority"`,
    export weight: uint16 `json:"Weight"`,
    export port: uint16 `json:"Port"`,
    export pad: uint16 `json:"Pad"`,
}

export struct DNSPTRData {
    export host: &uint16 `json:"Host"`,
}

export struct DNSMXData {
    export name_exchange: &uint16 `json:"NameExchange"`,
    export preference: uint16 `json:"Preference"`,
    export pad: uint16 `json:"Pad"`,
}

export struct DNSTXTData {
    export string_count: uint16 `json:"StringCount"`,
    export string_array: [&uint16; 1] `json:"StringArray"`,
}

export struct DNSRecord {
    export next: &DNSRecord `json:"Next"`,
    export name: &uint16 `json:"Name"`,
    export type: uint16 `json:"Type"`,
    export length: uint16 `json:"Length"`,
    export dw: uint32 `json:"Dw"`,
    export ttl: uint32 `json:"Ttl"`,
    export reserved: uint32 `json:"Reserved"`,
    export data: [byte; 40] `json:"Data"`,
}

export const TF_DISCONNECT = 1
export const TF_REUSE_SOCKET = 2
export const TF_WRITE_BEHIND = 4
export const TF_USE_DEFAULT_WORKER = 0
export const TF_USE_SYSTEM_THREAD = 16
export const TF_USE_KERNEL_APC = 32

export struct TransmitFileBuffers {
    export head: uintptr `json:"Head"`,
    export head_length: uint32 `json:"HeadLength"`,
    export tail: uintptr `json:"Tail"`,
    export tail_length: uint32 `json:"TailLength"`,
}

export const IFF_UP = 1
export const IFF_BROADCAST = 2
export const IFF_LOOPBACK = 4
export const IFF_POINTTOPOINT = 8
export const IFF_MULTICAST = 16

export const SIO_GET_INTERFACE_LIST = 0x4004747F

export type SockaddrGen = [byte; 24]

export struct InterfaceInfo {
    export flags: uint32 `json:"Flags"`,
    export address: SockaddrGen `json:"Address"`,
    export broadcast_address: SockaddrGen `json:"BroadcastAddress"`,
    export netmask: SockaddrGen `json:"Netmask"`,
}

export struct IpAddressString {
    export string: [byte; 16] `json:"String"`,
}

export type IpMaskString = IpAddressString

export struct IpAddrString {
    export next: &IpAddrString `json:"Next"`,
    export ip_address: IpAddressString `json:"IpAddress"`,
    export ip_mask: IpMaskString `json:"IpMask"`,
    export context: uint32 `json:"Context"`,
}

export const MAX_ADAPTER_NAME_LENGTH = 256

export const MAX_ADAPTER_DESCRIPTION_LENGTH = 128

export const MAX_ADAPTER_ADDRESS_LENGTH = 8

export struct IpAdapterInfo {
    export next: &IpAdapterInfo `json:"Next"`,
    export combo_index: uint32 `json:"ComboIndex"`,
    export adapter_name: [byte; MAX_ADAPTER_NAME_LENGTH + 4] `json:"AdapterName"`,
    export description: [byte; MAX_ADAPTER_DESCRIPTION_LENGTH + 4] `json:"Description"`,
    export address_length: uint32 `json:"AddressLength"`,
    export address: [byte; MAX_ADAPTER_ADDRESS_LENGTH] `json:"Address"`,
    export index: uint32 `json:"Index"`,
    export type: uint32 `json:"Type"`,
    export dhcp_enabled: uint32 `json:"DhcpEnabled"`,
    export current_ip_address: &IpAddrString `json:"CurrentIpAddress"`,
    export ip_address_list: IpAddrString `json:"IpAddressList"`,
    export gateway_list: IpAddrString `json:"GatewayList"`,
    export dhcp_server: IpAddrString `json:"DhcpServer"`,
    export have_wins: boolean `json:"HaveWins"`,
    export primary_wins_server: IpAddrString `json:"PrimaryWinsServer"`,
    export secondary_wins_server: IpAddrString `json:"SecondaryWinsServer"`,
    export lease_obtained: int64 `json:"LeaseObtained"`,
    export lease_expires: int64 `json:"LeaseExpires"`,
}

export const MAXLEN_PHYSADDR = 8

export const MAX_INTERFACE_NAME_LEN = 256

export const MAXLEN_IFDESCR = 256

export struct MibIfRow {
    export name: [uint16; MAX_INTERFACE_NAME_LEN] `json:"Name"`,
    export index: uint32 `json:"Index"`,
    export type: uint32 `json:"Type"`,
    export mtu: uint32 `json:"Mtu"`,
    export speed: uint32 `json:"Speed"`,
    export phys_addr_len: uint32 `json:"PhysAddrLen"`,
    export phys_addr: [byte; MAXLEN_PHYSADDR] `json:"PhysAddr"`,
    export admin_status: uint32 `json:"AdminStatus"`,
    export oper_status: uint32 `json:"OperStatus"`,
    export last_change: uint32 `json:"LastChange"`,
    export in_octets: uint32 `json:"InOctets"`,
    export in_ucast_pkts: uint32 `json:"InUcastPkts"`,
    export in_n_ucast_pkts: uint32 `json:"InNUcastPkts"`,
    export in_discards: uint32 `json:"InDiscards"`,
    export in_errors: uint32 `json:"InErrors"`,
    export in_unknown_protos: uint32 `json:"InUnknownProtos"`,
    export out_octets: uint32 `json:"OutOctets"`,
    export out_ucast_pkts: uint32 `json:"OutUcastPkts"`,
    export out_n_ucast_pkts: uint32 `json:"OutNUcastPkts"`,
    export out_discards: uint32 `json:"OutDiscards"`,
    export out_errors: uint32 `json:"OutErrors"`,
    export out_q_len: uint32 `json:"OutQLen"`,
    export descr_len: uint32 `json:"DescrLen"`,
    export descr: [byte; MAXLEN_IFDESCR] `json:"Descr"`,
}

export struct CertInfo {
    export version: uint32 `json:"Version"`,
    export serial_number: CryptIntegerBlob `json:"SerialNumber"`,
    export signature_algorithm: CryptAlgorithmIdentifier `json:"SignatureAlgorithm"`,
    export issuer: CertNameBlob `json:"Issuer"`,
    export not_before: Filetime `json:"NotBefore"`,
    export not_after: Filetime `json:"NotAfter"`,
    export subject: CertNameBlob `json:"Subject"`,
    export subject_public_key_info: CertPublicKeyInfo `json:"SubjectPublicKeyInfo"`,
    export issuer_unique_id: CryptBitBlob `json:"IssuerUniqueId"`,
    export subject_unique_id: CryptBitBlob `json:"SubjectUniqueId"`,
    export count_extensions: uint32 `json:"CountExtensions"`,
    export extensions: &CertExtension `json:"Extensions"`,
}

export struct CertExtension {
    export obj_id: &byte `json:"ObjId"`,
    export critical: int32 `json:"Critical"`,
    export value: CryptObjidBlob `json:"Value"`,
}

export struct CryptAlgorithmIdentifier {
    export obj_id: &byte `json:"ObjId"`,
    export parameters: CryptObjidBlob `json:"Parameters"`,
}

export struct CertPublicKeyInfo {
    export algorithm: CryptAlgorithmIdentifier `json:"Algorithm"`,
    export public_key: CryptBitBlob `json:"PublicKey"`,
}

export struct DataBlob {
    export size: uint32 `json:"Size"`,
    export data: &byte `json:"Data"`,
}

export type CryptIntegerBlob = DataBlob

export type CryptUintBlob = DataBlob

export type CryptObjidBlob = DataBlob

export type CertNameBlob = DataBlob

export type CertRdnValueBlob = DataBlob

export type CertBlob = DataBlob

export type CrlBlob = DataBlob

export type CryptDataBlob = DataBlob

export type CryptHashBlob = DataBlob

export type CryptDigestBlob = DataBlob

export type CryptDerBlob = DataBlob

export type CryptAttrBlob = DataBlob

export struct CryptBitBlob {
    export size: uint32 `json:"Size"`,
    export data: &byte `json:"Data"`,
    export unused_bits: uint32 `json:"UnusedBits"`,
}

export struct CertContext {
    export encoding_type: uint32 `json:"EncodingType"`,
    export encoded_cert: &byte `json:"EncodedCert"`,
    export length: uint32 `json:"Length"`,
    export cert_info: &CertInfo `json:"CertInfo"`,
    export store: Handle `json:"Store"`,
}

export struct CertChainContext {
    export size: uint32 `json:"Size"`,
    export trust_status: CertTrustStatus `json:"TrustStatus"`,
    export chain_count: uint32 `json:"ChainCount"`,
    export chains: &&CertSimpleChain `json:"Chains"`,
    export lower_quality_chain_count: uint32 `json:"LowerQualityChainCount"`,
    export lower_quality_chains: &&CertChainContext `json:"LowerQualityChains"`,
    export has_revocation_freshness_time: uint32 `json:"HasRevocationFreshnessTime"`,
    export revocation_freshness_time: uint32 `json:"RevocationFreshnessTime"`,
}

export struct CertTrustListInfo {
}

export struct CertSimpleChain {
    export size: uint32 `json:"Size"`,
    export trust_status: CertTrustStatus `json:"TrustStatus"`,
    export num_elements: uint32 `json:"NumElements"`,
    export elements: &&CertChainElement `json:"Elements"`,
    export trust_list_info: &CertTrustListInfo `json:"TrustListInfo"`,
    export has_revocation_freshness_time: uint32 `json:"HasRevocationFreshnessTime"`,
    export revocation_freshness_time: uint32 `json:"RevocationFreshnessTime"`,
}

export struct CertChainElement {
    export size: uint32 `json:"Size"`,
    export cert_context: &CertContext `json:"CertContext"`,
    export trust_status: CertTrustStatus `json:"TrustStatus"`,
    export revocation_info: &CertRevocationInfo `json:"RevocationInfo"`,
    export issuance_usage: &CertEnhKeyUsage `json:"IssuanceUsage"`,
    export application_usage: &CertEnhKeyUsage `json:"ApplicationUsage"`,
    export extended_error_info: &uint16 `json:"ExtendedErrorInfo"`,
}

export struct CertRevocationCrlInfo {
}

export struct CertRevocationInfo {
    export size: uint32 `json:"Size"`,
    export revocation_result: uint32 `json:"RevocationResult"`,
    export revocation_oid: &byte `json:"RevocationOid"`,
    export oid_specific_info: Pointer `json:"OidSpecificInfo"`,
    export has_freshness_time: uint32 `json:"HasFreshnessTime"`,
    export freshness_time: uint32 `json:"FreshnessTime"`,
    export crl_info: &CertRevocationCrlInfo `json:"CrlInfo"`,
}

export struct CertTrustStatus {
    export error_status: uint32 `json:"ErrorStatus"`,
    export info_status: uint32 `json:"InfoStatus"`,
}

export struct CertUsageMatch {
    export type: uint32 `json:"Type"`,
    export usage: CertEnhKeyUsage `json:"Usage"`,
}

export struct CertEnhKeyUsage {
    export length: uint32 `json:"Length"`,
    export usage_identifiers: &&byte `json:"UsageIdentifiers"`,
}

export struct CertChainPara {
    export size: uint32 `json:"Size"`,
    export requested_usage: CertUsageMatch `json:"RequestedUsage"`,
    export requsted_issuance_policy: CertUsageMatch `json:"RequstedIssuancePolicy"`,
    export url_retrieval_timeout: uint32 `json:"URLRetrievalTimeout"`,
    export check_revocation_freshness_time: uint32 `json:"CheckRevocationFreshnessTime"`,
    export revocation_freshness_time: uint32 `json:"RevocationFreshnessTime"`,
    export cache_resync: &Filetime `json:"CacheResync"`,
}

export struct CertChainPolicyPara {
    export size: uint32 `json:"Size"`,
    export flags: uint32 `json:"Flags"`,
    export extra_policy_para: Pointer `json:"ExtraPolicyPara"`,
}

export struct SSLExtraCertChainPolicyPara {
    export size: uint32 `json:"Size"`,
    export auth_type: uint32 `json:"AuthType"`,
    export checks: uint32 `json:"Checks"`,
    export server_name: &uint16 `json:"ServerName"`,
}

export struct CertChainPolicyStatus {
    export size: uint32 `json:"Size"`,
    export error: uint32 `json:"Error"`,
    export chain_index: uint32 `json:"ChainIndex"`,
    export element_index: uint32 `json:"ElementIndex"`,
    export extra_policy_status: Pointer `json:"ExtraPolicyStatus"`,
}

export struct CertPolicyInfo {
    export identifier: &byte `json:"Identifier"`,
    export count_qualifiers: uint32 `json:"CountQualifiers"`,
    export qualifiers: &CertPolicyQualifierInfo `json:"Qualifiers"`,
}

export struct CertPoliciesInfo {
    export count: uint32 `json:"Count"`,
    export policy_infos: &CertPolicyInfo `json:"PolicyInfos"`,
}

export struct CertPolicyQualifierInfo {
}

export struct CertStrongSignPara {
    export size: uint32 `json:"Size"`,
    export info_choice: uint32 `json:"InfoChoice"`,
    export info_or_serialized_info_or_oid: unsafe::Pointer `json:"InfoOrSerializedInfoOrOID"`,
}

export struct CryptProtectPromptStruct {
    export size: uint32 `json:"Size"`,
    export prompt_flags: uint32 `json:"PromptFlags"`,
    export app: HWND `json:"App"`,
    export prompt: &uint16 `json:"Prompt"`,
}

export struct CertChainFindByIssuerPara {
    export size: uint32 `json:"Size"`,
    export usage_identifier: &byte `json:"UsageIdentifier"`,
    export key_spec: uint32 `json:"KeySpec"`,
    export acquire_private_key_flags: uint32 `json:"AcquirePrivateKeyFlags"`,
    export issuer_count: uint32 `json:"IssuerCount"`,
    export issuer: Pointer `json:"Issuer"`,
    export find_callback: Pointer `json:"FindCallback"`,
    export find_arg: Pointer `json:"FindArg"`,
    export issuer_chain_index: &uint32 `json:"IssuerChainIndex"`,
    export issuer_element_index: &uint32 `json:"IssuerElementIndex"`,
}

export struct WinTrustData {
    export size: uint32 `json:"Size"`,
    export policy_callback_data: uintptr `json:"PolicyCallbackData"`,
    export sip_client_data: uintptr `json:"SIPClientData"`,
    export ui_choice: uint32 `json:"UIChoice"`,
    export revocation_checks: uint32 `json:"RevocationChecks"`,
    export union_choice: uint32 `json:"UnionChoice"`,
    export file_or_catalog_or_blob_or_sgnr_or_cert: unsafe::Pointer `json:"FileOrCatalogOrBlobOrSgnrOrCert"`,
    export state_action: uint32 `json:"StateAction"`,
    export state_data: Handle `json:"StateData"`,
    export url_reference: &uint16 `json:"URLReference"`,
    export prov_flags: uint32 `json:"ProvFlags"`,
    export ui_context: uint32 `json:"UIContext"`,
    export signature_settings: &WinTrustSignatureSettings `json:"SignatureSettings"`,
}

export struct WinTrustFileInfo {
    export size: uint32 `json:"Size"`,
    export file_path: &uint16 `json:"FilePath"`,
    export file: Handle `json:"File"`,
    export known_subject: &GUID `json:"KnownSubject"`,
}

export struct WinTrustSignatureSettings {
    export size: uint32 `json:"Size"`,
    export index: uint32 `json:"Index"`,
    export flags: uint32 `json:"Flags"`,
    export secondary_sigs: uint32 `json:"SecondarySigs"`,
    export verified_sig_index: uint32 `json:"VerifiedSigIndex"`,
    export crypto_policy: &CertStrongSignPara `json:"CryptoPolicy"`,
}

// do not reorder
export const HKEY_CLASSES_ROOT = 0x80000000 + 0
export const HKEY_CURRENT_USER = 0x80000000 + 1
export const HKEY_LOCAL_MACHINE = 0x80000000 + 2
export const HKEY_USERS = 0x80000000 + 3
export const HKEY_PERFORMANCE_DATA = 0x80000000 + 4
export const HKEY_CURRENT_CONFIG = 0x80000000 + 5
export const HKEY_DYN_DATA = 0x80000000 + 6
export const KEY_QUERY_VALUE = 1
export const KEY_SET_VALUE = 2
export const KEY_CREATE_SUB_KEY = 4
export const KEY_ENUMERATE_SUB_KEYS = 8
export const KEY_NOTIFY = 16
export const KEY_CREATE_LINK = 32
export const KEY_WRITE = 0x20006
export const KEY_EXECUTE = 0x20019
export const KEY_READ = 0x20019
export const KEY_WOW64_64_KEY = 0x0100
export const KEY_WOW64_32_KEY = 0x0200
export const KEY_ALL_ACCESS = 0xf003f

// do not reorder
export const REG_NONE = 0
export const REG_SZ = 1
export const REG_EXPAND_SZ = 2
export const REG_BINARY = 3
export const REG_DWORD_LITTLE_ENDIAN = 4
export const REG_DWORD_BIG_ENDIAN = 5
export const REG_LINK = 6
export const REG_MULTI_SZ = 7
export const REG_RESOURCE_LIST = 8
export const REG_FULL_RESOURCE_DESCRIPTOR = 9
export const REG_RESOURCE_REQUIREMENTS_LIST = 10
export const REG_QWORD_LITTLE_ENDIAN = 11
export const REG_DWORD = REG_DWORD_LITTLE_ENDIAN
export const REG_QWORD = REG_QWORD_LITTLE_ENDIAN

export const EVENT_MODIFY_STATE = 0x0002
export const EVENT_ALL_ACCESS = STANDARD_RIGHTS_REQUIRED | SYNCHRONIZE | 0x3
export const MUTANT_QUERY_STATE = 0x0001
export const MUTANT_ALL_ACCESS = STANDARD_RIGHTS_REQUIRED | SYNCHRONIZE | MUTANT_QUERY_STATE
export const SEMAPHORE_MODIFY_STATE = 0x0002
export const SEMAPHORE_ALL_ACCESS = STANDARD_RIGHTS_REQUIRED | SYNCHRONIZE | 0x3
export const TIMER_QUERY_STATE = 0x0001
export const TIMER_MODIFY_STATE = 0x0002
export const TIMER_ALL_ACCESS = STANDARD_RIGHTS_REQUIRED | SYNCHRONIZE | TIMER_QUERY_STATE | TIMER_MODIFY_STATE
export const MUTEX_MODIFY_STATE = MUTANT_QUERY_STATE
export const MUTEX_ALL_ACCESS = MUTANT_ALL_ACCESS
export const CREATE_EVENT_MANUAL_RESET = 0x1
export const CREATE_EVENT_INITIAL_SET = 0x2
export const CREATE_MUTEX_INITIAL_OWNER = 0x1

export struct AddrinfoW {
    export flags: int32 `json:"Flags"`,
    export family: int32 `json:"Family"`,
    export socktype: int32 `json:"Socktype"`,
    export protocol: int32 `json:"Protocol"`,
    export addrlen: uintptr `json:"Addrlen"`,
    export canonname: &uint16 `json:"Canonname"`,
    export addr: uintptr `json:"Addr"`,
    export next: &AddrinfoW `json:"Next"`,
}

export const AI_PASSIVE = 1
export const AI_CANONNAME = 2
export const AI_NUMERICHOST = 4

export struct GUID {
    export data1: uint32 `json:"Data1"`,
    export data2: uint16 `json:"Data2"`,
    export data3: uint16 `json:"Data3"`,
    export data4: [byte; 8] `json:"Data4"`,
}

export let mutable wsaid_connectex = GUID { data1: 0x25a207b9, data2: 0xddf3, data3: 0x4660, data4: ([byte; 8]) { 0x8e, 0xe9, 0x76, 0xe5, 0x8c, 0x74, 0x06, 0x3e } }

export let mutable wsaid_wsasendmsg = GUID { data1: 0xa441e712, data2: 0x754f, data3: 0x43ca, data4: ([byte; 8]) { 0x84, 0xa7, 0x0d, 0xee, 0x44, 0xcf, 0x60, 0x6d } }

export let mutable wsaid_wsarecvmsg = GUID { data1: 0xf689d7c8, data2: 0x6f1f, data3: 0x436b, data4: ([byte; 8]) { 0x8a, 0x53, 0xe5, 0x4f, 0xe3, 0x51, 0xc3, 0x22 } }

export const FILE_SKIP_COMPLETION_PORT_ON_SUCCESS = 1
export const FILE_SKIP_SET_EVENT_ON_HANDLE = 2

export const WSAPROTOCOL_LEN = 255
export const MAX_PROTOCOL_CHAIN = 7
export const BASE_PROTOCOL = 1
export const LAYERED_PROTOCOL = 0
export const XP1_CONNECTIONLESS = 0x00000001
export const XP1_GUARANTEED_DELIVERY = 0x00000002
export const XP1_GUARANTEED_ORDER = 0x00000004
export const XP1_MESSAGE_ORIENTED = 0x00000008
export const XP1_PSEUDO_STREAM = 0x00000010
export const XP1_GRACEFUL_CLOSE = 0x00000020
export const XP1_EXPEDITED_DATA = 0x00000040
export const XP1_CONNECT_DATA = 0x00000080
export const XP1_DISCONNECT_DATA = 0x00000100
export const XP1_SUPPORT_BROADCAST = 0x00000200
export const XP1_SUPPORT_MULTIPOINT = 0x00000400
export const XP1_MULTIPOINT_CONTROL_PLANE = 0x00000800
export const XP1_MULTIPOINT_DATA_PLANE = 0x00001000
export const XP1_QOS_SUPPORTED = 0x00002000
export const XP1_UNI_SEND = 0x00008000
export const XP1_UNI_RECV = 0x00010000
export const XP1_IFS_HANDLES = 0x00020000
export const XP1_PARTIAL_MESSAGE = 0x00040000
export const XP1_SAN_SUPPORT_SDP = 0x00080000
export const PFL_MULTIPLE_PROTO_ENTRIES = 0x00000001
export const PFL_RECOMMENDED_PROTO_ENTRY = 0x00000002
export const PFL_HIDDEN = 0x00000004
export const PFL_MATCHES_PROTOCOL_ZERO = 0x00000008
export const PFL_NETWORKDIRECT_PROVIDER = 0x00000010

export struct WSAProtocolInfo {
    export service_flags1: uint32 `json:"ServiceFlags1"`,
    export service_flags2: uint32 `json:"ServiceFlags2"`,
    export service_flags3: uint32 `json:"ServiceFlags3"`,
    export service_flags4: uint32 `json:"ServiceFlags4"`,
    export provider_flags: uint32 `json:"ProviderFlags"`,
    export provider_id: GUID `json:"ProviderId"`,
    export catalog_entry_id: uint32 `json:"CatalogEntryId"`,
    export protocol_chain: WSAProtocolChain `json:"ProtocolChain"`,
    export version: int32 `json:"Version"`,
    export address_family: int32 `json:"AddressFamily"`,
    export max_sock_addr: int32 `json:"MaxSockAddr"`,
    export min_sock_addr: int32 `json:"MinSockAddr"`,
    export socket_type: int32 `json:"SocketType"`,
    export protocol: int32 `json:"Protocol"`,
    export protocol_max_offset: int32 `json:"ProtocolMaxOffset"`,
    export network_byte_order: int32 `json:"NetworkByteOrder"`,
    export security_scheme: int32 `json:"SecurityScheme"`,
    export message_size: uint32 `json:"MessageSize"`,
    export provider_reserved: uint32 `json:"ProviderReserved"`,
    export protocol_name: [uint16; WSAPROTOCOL_LEN + 1] `json:"ProtocolName"`,
}

export struct WSAProtocolChain {
    export chain_len: int32 `json:"ChainLen"`,
    export chain_entries: [uint32; MAX_PROTOCOL_CHAIN] `json:"ChainEntries"`,
}

export struct TCPKeepalive {
    export on_off: uint32 `json:"OnOff"`,
    export time: uint32 `json:"Time"`,
    export interval: uint32 `json:"Interval"`,
}

struct SymbolicLinkReparseBuffer {
    export substitute_name_offset: uint16 `json:"SubstituteNameOffset"`,
    export substitute_name_length: uint16 `json:"SubstituteNameLength"`,
    export print_name_offset: uint16 `json:"PrintNameOffset"`,
    export print_name_length: uint16 `json:"PrintNameLength"`,
    export flags: uint32 `json:"Flags"`,
    export path_buffer: [uint16; 1] `json:"PathBuffer"`,
}

struct MountPointReparseBuffer {
    export substitute_name_offset: uint16 `json:"SubstituteNameOffset"`,
    export substitute_name_length: uint16 `json:"SubstituteNameLength"`,
    export print_name_offset: uint16 `json:"PrintNameOffset"`,
    export print_name_length: uint16 `json:"PrintNameLength"`,
    export path_buffer: [uint16; 1] `json:"PathBuffer"`,
}

struct ReparseDataBuffer {
    export reparse_tag: uint32 `json:"ReparseTag"`,
    export reparse_data_length: uint16 `json:"ReparseDataLength"`,
    export reserved: uint16 `json:"Reserved"`,
    reparse_buffer: byte,
}

export const FSCTL_CREATE_OR_GET_OBJECT_ID = 0x0900C0
export const FSCTL_DELETE_OBJECT_ID = 0x0900A0
export const FSCTL_DELETE_REPARSE_POINT = 0x0900AC
export const FSCTL_DUPLICATE_EXTENTS_TO_FILE = 0x098344
export const FSCTL_DUPLICATE_EXTENTS_TO_FILE_EX = 0x0983E8
export const FSCTL_FILESYSTEM_GET_STATISTICS = 0x090060
export const FSCTL_FILE_LEVEL_TRIM = 0x098208
export const FSCTL_FIND_FILES_BY_SID = 0x09008F
export const FSCTL_GET_COMPRESSION = 0x09003C
export const FSCTL_GET_INTEGRITY_INFORMATION = 0x09027C
export const FSCTL_GET_NTFS_VOLUME_DATA = 0x090064
export const FSCTL_GET_REFS_VOLUME_DATA = 0x0902D8
export const FSCTL_GET_OBJECT_ID = 0x09009C
export const FSCTL_GET_REPARSE_POINT = 0x0900A8
export const FSCTL_GET_RETRIEVAL_POINTER_COUNT = 0x09042B
export const FSCTL_GET_RETRIEVAL_POINTERS = 0x090073
export const FSCTL_GET_RETRIEVAL_POINTERS_AND_REFCOUNT = 0x0903D3
export const FSCTL_IS_PATHNAME_VALID = 0x09002C
export const FSCTL_LMR_SET_LINK_TRACKING_INFORMATION = 0x1400EC
export const FSCTL_MARK_HANDLE = 0x0900FC
export const FSCTL_OFFLOAD_READ = 0x094264
export const FSCTL_OFFLOAD_WRITE = 0x098268
export const FSCTL_PIPE_PEEK = 0x11400C
export const FSCTL_PIPE_TRANSCEIVE = 0x11C017
export const FSCTL_PIPE_WAIT = 0x110018
export const FSCTL_QUERY_ALLOCATED_RANGES = 0x0940CF
export const FSCTL_QUERY_FAT_BPB = 0x090058
export const FSCTL_QUERY_FILE_REGIONS = 0x090284
export const FSCTL_QUERY_ON_DISK_VOLUME_INFO = 0x09013C
export const FSCTL_QUERY_SPARING_INFO = 0x090138
export const FSCTL_READ_FILE_USN_DATA = 0x0900EB
export const FSCTL_RECALL_FILE = 0x090117
export const FSCTL_REFS_STREAM_SNAPSHOT_MANAGEMENT = 0x090440
export const FSCTL_SET_COMPRESSION = 0x09C040
export const FSCTL_SET_DEFECT_MANAGEMENT = 0x098134
export const FSCTL_SET_ENCRYPTION = 0x0900D7
export const FSCTL_SET_INTEGRITY_INFORMATION = 0x09C280
export const FSCTL_SET_INTEGRITY_INFORMATION_EX = 0x090380
export const FSCTL_SET_OBJECT_ID = 0x090098
export const FSCTL_SET_OBJECT_ID_EXTENDED = 0x0900BC
export const FSCTL_SET_REPARSE_POINT = 0x0900A4
export const FSCTL_SET_SPARSE = 0x0900C4
export const FSCTL_SET_ZERO_DATA = 0x0980C8
export const FSCTL_SET_ZERO_ON_DEALLOCATION = 0x090194
export const FSCTL_SIS_COPYFILE = 0x090100
export const FSCTL_WRITE_USN_CLOSE_RECORD = 0x0900EF
export const MAXIMUM_REPARSE_DATA_BUFFER_SIZE = 16 * 1024
export const IO_REPARSE_TAG_MOUNT_POINT = 0xA0000003
export const IO_REPARSE_TAG_SYMLINK = 0xA000000C
export const SYMBOLIC_LINK_FLAG_DIRECTORY = 0x1

// FILE_ZERO_DATA_INFORMATION from winioctl.h
export struct FileZeroDataInformation {
    export file_offset: int64 `json:"FileOffset"`,
    export beyond_final_zero: int64 `json:"BeyondFinalZero"`,
}

export const COMPUTER_NAME_NET_BIOS = 0
export const COMPUTER_NAME_DNS_HOSTNAME = 1
export const COMPUTER_NAME_DNS_DOMAIN = 2
export const COMPUTER_NAME_DNS_FULLY_QUALIFIED = 3
export const COMPUTER_NAME_PHYSICAL_NET_BIOS = 4
export const COMPUTER_NAME_PHYSICAL_DNS_HOSTNAME = 5
export const COMPUTER_NAME_PHYSICAL_DNS_DOMAIN = 6
export const COMPUTER_NAME_PHYSICAL_DNS_FULLY_QUALIFIED = 7
export const COMPUTER_NAME_MAX = 8

// For MessageBox()
export const MB_OK = 0x00000000
export const MB_OKCANCEL = 0x00000001
export const MB_ABORTRETRYIGNORE = 0x00000002
export const MB_YESNOCANCEL = 0x00000003
export const MB_YESNO = 0x00000004
export const MB_RETRYCANCEL = 0x00000005
export const MB_CANCELTRYCONTINUE = 0x00000006
export const MB_ICONHAND = 0x00000010
export const MB_ICONQUESTION = 0x00000020
export const MB_ICONEXCLAMATION = 0x00000030
export const MB_ICONASTERISK = 0x00000040
export const MB_USERICON = 0x00000080
export const MB_ICONWARNING = MB_ICONEXCLAMATION
export const MB_ICONERROR = MB_ICONHAND
export const MB_ICONINFORMATION = MB_ICONASTERISK
export const MB_ICONSTOP = MB_ICONHAND
export const MB_DEFBUTTON1 = 0x00000000
export const MB_DEFBUTTON2 = 0x00000100
export const MB_DEFBUTTON3 = 0x00000200
export const MB_DEFBUTTON4 = 0x00000300
export const MB_APPLMODAL = 0x00000000
export const MB_SYSTEMMODAL = 0x00001000
export const MB_TASKMODAL = 0x00002000
export const MB_HELP = 0x00004000
export const MB_NOFOCUS = 0x00008000
export const MB_SETFOREGROUND = 0x00010000
export const MB_DEFAULT_DESKTOP_ONLY = 0x00020000
export const MB_TOPMOST = 0x00040000
export const MB_RIGHT = 0x00080000
export const MB_RTLREADING = 0x00100000
export const MB_SERVICE_NOTIFICATION = 0x00200000

export const MOVEFILE_REPLACE_EXISTING = 0x1
export const MOVEFILE_COPY_ALLOWED = 0x2
export const MOVEFILE_DELAY_UNTIL_REBOOT = 0x4
export const MOVEFILE_WRITE_THROUGH = 0x8
export const MOVEFILE_CREATE_HARDLINK = 0x10
export const MOVEFILE_FAIL_IF_NOT_TRACKABLE = 0x20

// Flags for GetAdaptersAddresses, see
// https://learn.microsoft.com/en-us/windows/win32/api/iphlpapi/nf-iphlpapi-getadaptersaddresses.
export const GAA_FLAG_SKIP_UNICAST = 0x1
export const GAA_FLAG_SKIP_ANYCAST = 0x2
export const GAA_FLAG_SKIP_MULTICAST = 0x4
export const GAA_FLAG_SKIP_DNS_SERVER = 0x8
export const GAA_FLAG_INCLUDE_PREFIX = 0x10
export const GAA_FLAG_SKIP_FRIENDLY_NAME = 0x20
export const GAA_FLAG_INCLUDE_WINS_INFO = 0x40
export const GAA_FLAG_INCLUDE_GATEWAYS = 0x80
export const GAA_FLAG_INCLUDE_ALL_INTERFACES = 0x100
export const GAA_FLAG_INCLUDE_ALL_COMPARTMENTS = 0x200
export const GAA_FLAG_INCLUDE_TUNNEL_BINDINGORDER = 0x400

export const IF_TYPE_OTHER = 1
export const IF_TYPE_ETHERNET_CSMACD = 6
export const IF_TYPE_ISO88025_TOKENRING = 9
export const IF_TYPE_PPP = 23
export const IF_TYPE_SOFTWARE_LOOPBACK = 24
export const IF_TYPE_ATM = 37
export const IF_TYPE_IEEE80211 = 71
export const IF_TYPE_TUNNEL = 131
export const IF_TYPE_IEEE1394 = 144

// Enum NL_PREFIX_ORIGIN for [IpAdapterUnicastAddress], see
// https://learn.microsoft.com/en-us/windows/win32/api/nldef/ne-nldef-nl_prefix_origin
export const IP_PREFIX_ORIGIN_OTHER = 0
export const IP_PREFIX_ORIGIN_MANUAL = 1
export const IP_PREFIX_ORIGIN_WELL_KNOWN = 2
export const IP_PREFIX_ORIGIN_DHCP = 3
export const IP_PREFIX_ORIGIN_ROUTER_ADVERTISEMENT = 4
export const IP_PREFIX_ORIGIN_UNCHANGED = 1 << 4

// Enum NL_SUFFIX_ORIGIN for [IpAdapterUnicastAddress], see
// https://learn.microsoft.com/en-us/windows/win32/api/nldef/ne-nldef-nl_suffix_origin
export const NLSO_OTHER = 0
export const NLSO_MANUAL = 1
export const NLSO_WELL_KNOWN = 2
export const NLSO_DHCP = 3
export const NLSO_LINK_LAYER_ADDRESS = 4
export const NLSO_RANDOM = 5
export const IP_SUFFIX_ORIGIN_OTHER = 0
export const IP_SUFFIX_ORIGIN_MANUAL = 1
export const IP_SUFFIX_ORIGIN_WELL_KNOWN = 2
export const IP_SUFFIX_ORIGIN_DHCP = 3
export const IP_SUFFIX_ORIGIN_LINK_LAYER_ADDRESS = 4
export const IP_SUFFIX_ORIGIN_RANDOM = 5
export const IP_SUFFIX_ORIGIN_UNCHANGED = 1 << 4

// Enum NL_DAD_STATE for [IpAdapterUnicastAddress], see
// https://learn.microsoft.com/en-us/windows/win32/api/nldef/ne-nldef-nl_dad_state
export const NLDS_INVALID = 0
export const NLDS_TENTATIVE = 1
export const NLDS_DUPLICATE = 2
export const NLDS_DEPRECATED = 3
export const NLDS_PREFERRED = 4
export const IP_DAD_STATE_INVALID = 0
export const IP_DAD_STATE_TENTATIVE = 1
export const IP_DAD_STATE_DUPLICATE = 2
export const IP_DAD_STATE_DEPRECATED = 3
export const IP_DAD_STATE_PREFERRED = 4

export struct SocketAddress {
    export sockaddr: &syscall::RawSockaddrAny `json:"Sockaddr"`,
    export sockaddr_length: int32 `json:"SockaddrLength"`,
}

// IP returns an IPv4 or IPv6 address, or nil if the underlying SocketAddress is neither.
export function (addr: &SocketAddress).ip() -> net::IP {
    if ((addr.sockaddr_length as uintptr) >= unsafe::sizeof(RawSockaddrInet4 {})) and (addr.sockaddr.addr.family == AF_INET) {
        return ((addr.sockaddr as unsafe::Pointer) as (&RawSockaddrInet4)).addr[..]
    } else if ((addr.sockaddr_length as uintptr) >= unsafe::sizeof(RawSockaddrInet6 {})) and (addr.sockaddr.addr.family == AF_INET6) {
        return ((addr.sockaddr as unsafe::Pointer) as (&RawSockaddrInet6)).addr[..]
    }
    return nil
}

export struct IpAdapterUnicastAddress {
    export length: uint32 `json:"Length"`,
    export flags: uint32 `json:"Flags"`,
    export next: &IpAdapterUnicastAddress `json:"Next"`,
    export address: SocketAddress `json:"Address"`,
    export prefix_origin: int32 `json:"PrefixOrigin"`,
    export suffix_origin: int32 `json:"SuffixOrigin"`,
    export dad_state: int32 `json:"DadState"`,
    export valid_lifetime: uint32 `json:"ValidLifetime"`,
    export preferred_lifetime: uint32 `json:"PreferredLifetime"`,
    export lease_lifetime: uint32 `json:"LeaseLifetime"`,
    export on_link_prefix_length: uint8 `json:"OnLinkPrefixLength"`,
}

export struct IpAdapterAnycastAddress {
    export length: uint32 `json:"Length"`,
    export flags: uint32 `json:"Flags"`,
    export next: &IpAdapterAnycastAddress `json:"Next"`,
    export address: SocketAddress `json:"Address"`,
}

export struct IpAdapterMulticastAddress {
    export length: uint32 `json:"Length"`,
    export flags: uint32 `json:"Flags"`,
    export next: &IpAdapterMulticastAddress `json:"Next"`,
    export address: SocketAddress `json:"Address"`,
}

export struct IpAdapterDnsServerAdapter {
    export length: uint32 `json:"Length"`,
    export reserved: uint32 `json:"Reserved"`,
    export next: &IpAdapterDnsServerAdapter `json:"Next"`,
    export address: SocketAddress `json:"Address"`,
}

export struct IpAdapterPrefix {
    export length: uint32 `json:"Length"`,
    export flags: uint32 `json:"Flags"`,
    export next: &IpAdapterPrefix `json:"Next"`,
    export address: SocketAddress `json:"Address"`,
    export prefix_length: uint32 `json:"PrefixLength"`,
}

export struct IpAdapterAddresses {
    export length: uint32 `json:"Length"`,
    export if_index: uint32 `json:"IfIndex"`,
    export next: &IpAdapterAddresses `json:"Next"`,
    export adapter_name: &byte `json:"AdapterName"`,
    export first_unicast_address: &IpAdapterUnicastAddress `json:"FirstUnicastAddress"`,
    export first_anycast_address: &IpAdapterAnycastAddress `json:"FirstAnycastAddress"`,
    export first_multicast_address: &IpAdapterMulticastAddress `json:"FirstMulticastAddress"`,
    export first_dns_server_address: &IpAdapterDnsServerAdapter `json:"FirstDnsServerAddress"`,
    export dns_suffix: &uint16 `json:"DnsSuffix"`,
    export description: &uint16 `json:"Description"`,
    export friendly_name: &uint16 `json:"FriendlyName"`,
    export physical_address: [byte; syscall::MAX_ADAPTER_ADDRESS_LENGTH] `json:"PhysicalAddress"`,
    export physical_address_length: uint32 `json:"PhysicalAddressLength"`,
    export flags: uint32 `json:"Flags"`,
    export mtu: uint32 `json:"Mtu"`,
    export if_type: uint32 `json:"IfType"`,
    export oper_status: uint32 `json:"OperStatus"`,
    export ipv6_if_index: uint32 `json:"Ipv6IfIndex"`,
    export zone_indices: [uint32; 16] `json:"ZoneIndices"`,
    export first_prefix: &IpAdapterPrefix `json:"FirstPrefix"`,
    export transmit_link_speed: uint64 `json:"TransmitLinkSpeed"`,
    export receive_link_speed: uint64 `json:"ReceiveLinkSpeed"`,
    export first_wins_server_address: &IpAdapterWinsServerAddress `json:"FirstWinsServerAddress"`,
    export first_gateway_address: &IpAdapterGatewayAddress `json:"FirstGatewayAddress"`,
    export ipv4_metric: uint32 `json:"Ipv4Metric"`,
    export ipv6_metric: uint32 `json:"Ipv6Metric"`,
    export luid: uint64 `json:"Luid"`,
    export dhcpv4_server: SocketAddress `json:"Dhcpv4Server"`,
    export compartment_id: uint32 `json:"CompartmentId"`,
    export network_guid: GUID `json:"NetworkGuid"`,
    export connection_type: uint32 `json:"ConnectionType"`,
    export tunnel_type: uint32 `json:"TunnelType"`,
    export dhcpv6_server: SocketAddress `json:"Dhcpv6Server"`,
    export dhcpv6_client_duid: [byte; MAX_DHCPV6_DUID_LENGTH] `json:"Dhcpv6ClientDuid"`,
    export dhcpv6_client_duid_length: uint32 `json:"Dhcpv6ClientDuidLength"`,
    export dhcpv6_iaid: uint32 `json:"Dhcpv6Iaid"`,
    export first_dns_suffix: &IpAdapterDNSSuffix `json:"FirstDnsSuffix"`,
}

export struct IpAdapterWinsServerAddress {
    export length: uint32 `json:"Length"`,
    export reserved: uint32 `json:"Reserved"`,
    export next: &IpAdapterWinsServerAddress `json:"Next"`,
    export address: SocketAddress `json:"Address"`,
}

export struct IpAdapterGatewayAddress {
    export length: uint32 `json:"Length"`,
    export reserved: uint32 `json:"Reserved"`,
    export next: &IpAdapterGatewayAddress `json:"Next"`,
    export address: SocketAddress `json:"Address"`,
}

export struct IpAdapterDNSSuffix {
    export next: &IpAdapterDNSSuffix `json:"Next"`,
    export string: [uint16; MAX_DNS_SUFFIX_STRING_LENGTH] `json:"String"`,
}

export const IF_OPER_STATUS_UP = 1
export const IF_OPER_STATUS_DOWN = 2
export const IF_OPER_STATUS_TESTING = 3
export const IF_OPER_STATUS_UNKNOWN = 4
export const IF_OPER_STATUS_DORMANT = 5
export const IF_OPER_STATUS_NOT_PRESENT = 6
export const IF_OPER_STATUS_LOWER_LAYER_DOWN = 7

export const IF_MAX_PHYS_ADDRESS_LENGTH = 32
export const IF_MAX_STRING_SIZE = 256

// MIB_IF_ENTRY_LEVEL enumeration from netioapi.h or
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/nf-netioapi-getifentry2ex.
export const MIB_IF_ENTRY_NORMAL = 0
export const MIB_IF_ENTRY_NORMAL_WITHOUT_STATISTICS = 2

// MIB_NOTIFICATION_TYPE enumeration from netioapi.h or
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ne-netioapi-mib_notification_type.
export const MIB_PARAMETER_NOTIFICATION = 0
export const MIB_ADD_INSTANCE = 1
export const MIB_DELETE_INSTANCE = 2
export const MIB_INITIAL_NOTIFICATION = 3

// MibIfRow2 stores information about a particular interface. See
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ns-netioapi-mib_if_row2.
export struct MibIfRow2 {
    export interface_luid: uint64 `json:"InterfaceLuid"`,
    export interface_index: uint32 `json:"InterfaceIndex"`,
    export interface_guid: GUID `json:"InterfaceGuid"`,
    export alias: [uint16; IF_MAX_STRING_SIZE + 1] `json:"Alias"`,
    export description: [uint16; IF_MAX_STRING_SIZE + 1] `json:"Description"`,
    export physical_address_length: uint32 `json:"PhysicalAddressLength"`,
    export physical_address: [uint8; IF_MAX_PHYS_ADDRESS_LENGTH] `json:"PhysicalAddress"`,
    export permanent_physical_address: [uint8; IF_MAX_PHYS_ADDRESS_LENGTH] `json:"PermanentPhysicalAddress"`,
    export mtu: uint32 `json:"Mtu"`,
    export type: uint32 `json:"Type"`,
    export tunnel_type: uint32 `json:"TunnelType"`,
    export media_type: uint32 `json:"MediaType"`,
    export physical_medium_type: uint32 `json:"PhysicalMediumType"`,
    export access_type: uint32 `json:"AccessType"`,
    export direction_type: uint32 `json:"DirectionType"`,
    export interface_and_oper_status_flags: uint8 `json:"InterfaceAndOperStatusFlags"`,
    export oper_status: uint32 `json:"OperStatus"`,
    export admin_status: uint32 `json:"AdminStatus"`,
    export media_connect_state: uint32 `json:"MediaConnectState"`,
    export network_guid: GUID `json:"NetworkGuid"`,
    export connection_type: uint32 `json:"ConnectionType"`,
    export transmit_link_speed: uint64 `json:"TransmitLinkSpeed"`,
    export receive_link_speed: uint64 `json:"ReceiveLinkSpeed"`,
    export in_octets: uint64 `json:"InOctets"`,
    export in_ucast_pkts: uint64 `json:"InUcastPkts"`,
    export in_n_ucast_pkts: uint64 `json:"InNUcastPkts"`,
    export in_discards: uint64 `json:"InDiscards"`,
    export in_errors: uint64 `json:"InErrors"`,
    export in_unknown_protos: uint64 `json:"InUnknownProtos"`,
    export in_ucast_octets: uint64 `json:"InUcastOctets"`,
    export in_multicast_octets: uint64 `json:"InMulticastOctets"`,
    export in_broadcast_octets: uint64 `json:"InBroadcastOctets"`,
    export out_octets: uint64 `json:"OutOctets"`,
    export out_ucast_pkts: uint64 `json:"OutUcastPkts"`,
    export out_n_ucast_pkts: uint64 `json:"OutNUcastPkts"`,
    export out_discards: uint64 `json:"OutDiscards"`,
    export out_errors: uint64 `json:"OutErrors"`,
    export out_ucast_octets: uint64 `json:"OutUcastOctets"`,
    export out_multicast_octets: uint64 `json:"OutMulticastOctets"`,
    export out_broadcast_octets: uint64 `json:"OutBroadcastOctets"`,
    export out_q_len: uint64 `json:"OutQLen"`,
}

// MIB_IF_TABLE_LEVEL enumeration from netioapi.h or
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ne-netioapi-mib_if_table_level.
export const MIB_IF_TABLE_NORMAL = 0
export const MIB_IF_TABLE_RAW = 1
export const MIB_IF_TABLE_NORMAL_WITHOUT_STATISTICS = 2

// MibIfTable2 contains a table of logical and physical interface entries. See
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ns-netioapi-mib_if_table2.
export struct MibIfTable2 {
    export num_entries: uint32 `json:"NumEntries"`,
    export table: [MibIfRow2; 1] `json:"Table"`,
}

// IP_ADDRESS_PREFIX stores an IP address prefix. See
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ns-netioapi-ip_address_prefix.
export struct IpAddressPrefix {
    export prefix: RawSockaddrInet `json:"Prefix"`,
    export prefix_length: uint8 `json:"PrefixLength"`,
}

// NL_ROUTE_ORIGIN enumeration from nldef.h or
// https://learn.microsoft.com/en-us/windows/win32/api/nldef/ne-nldef-nl_route_origin.
export const NLRO_MANUAL = 0
export const NLRO_WELL_KNOWN = 1
export const NLRO_DHCP = 2
export const NLRO_ROUTER_ADVERTISEMENT = 3
export const NLRO6TO4 = 4

// NL_ROUTE_ORIGIN enumeration from nldef.h or
// https://learn.microsoft.com/en-us/windows/win32/api/nldef/ne-nldef-nl_route_protocol.
export const MIB_IPPROTO_OTHER = 1
export const MIB_IPPROTO_LOCAL = 2
export const MIB_IPPROTO_NETMGMT = 3
export const MIB_IPPROTO_ICMP = 4
export const MIB_IPPROTO_EGP = 5
export const MIB_IPPROTO_GGP = 6
export const MIB_IPPROTO_HELLO = 7
export const MIB_IPPROTO_RIP = 8
export const MIB_IPPROTO_IS_IS = 9
export const MIB_IPPROTO_ES_IS = 10
export const MIB_IPPROTO_CISCO = 11
export const MIB_IPPROTO_BBN = 12
export const MIB_IPPROTO_OSPF = 13
export const MIB_IPPROTO_BGP = 14
export const MIB_IPPROTO_IDPR = 15
export const MIB_IPPROTO_EIGRP = 16
export const MIB_IPPROTO_DVMRP = 17
export const MIB_IPPROTO_RPL = 18
export const MIB_IPPROTO_DHCP = 19
export const MIB_IPPROTO_NT_AUTOSTATIC = 10002
export const MIB_IPPROTO_NT_STATIC = 10006
export const MIB_IPPROTO_NT_STATIC_NON_DOD = 10007

// MIB_IPFORWARD_ROW2 stores information about an IP route entry. See
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ns-netioapi-mib_ipforward_row2.
export struct MibIpForwardRow2 {
    export interface_luid: uint64 `json:"InterfaceLuid"`,
    export interface_index: uint32 `json:"InterfaceIndex"`,
    export destination_prefix: IpAddressPrefix `json:"DestinationPrefix"`,
    export next_hop: RawSockaddrInet `json:"NextHop"`,
    export site_prefix_length: uint8 `json:"SitePrefixLength"`,
    export valid_lifetime: uint32 `json:"ValidLifetime"`,
    export preferred_lifetime: uint32 `json:"PreferredLifetime"`,
    export metric: uint32 `json:"Metric"`,
    export protocol: uint32 `json:"Protocol"`,
    export loopback: uint8 `json:"Loopback"`,
    export autoconfigure_address: uint8 `json:"AutoconfigureAddress"`,
    export publish: uint8 `json:"Publish"`,
    export immortal: uint8 `json:"Immortal"`,
    export age: uint32 `json:"Age"`,
    export origin: uint32 `json:"Origin"`,
}

// MIB_IPFORWARD_TABLE2 contains a table of IP route entries. See
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ns-netioapi-mib_ipforward_table2.
export struct MibIpForwardTable2 {
    export num_entries: uint32 `json:"NumEntries"`,
    export table: [MibIpForwardRow2; 1] `json:"Table"`,
}

// Rows returns the IP route entries in the table.
export function (t: &MibIpForwardTable2).rows() -> [MibIpForwardRow2] {
    return unsafe::slice(&t.table[0], t.num_entries)
}

// MIB_UNICASTIPADDRESS_ROW stores information about a unicast IP address. See
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ns-netioapi-mib_unicastipaddress_row.
export struct MibUnicastIpAddressRow {
    export address: RawSockaddrInet6 `json:"Address"`,
    export interface_luid: uint64 `json:"InterfaceLuid"`,
    export interface_index: uint32 `json:"InterfaceIndex"`,
    export prefix_origin: uint32 `json:"PrefixOrigin"`,
    export suffix_origin: uint32 `json:"SuffixOrigin"`,
    export valid_lifetime: uint32 `json:"ValidLifetime"`,
    export preferred_lifetime: uint32 `json:"PreferredLifetime"`,
    export on_link_prefix_length: uint8 `json:"OnLinkPrefixLength"`,
    export skip_as_source: uint8 `json:"SkipAsSource"`,
    export dad_state: uint32 `json:"DadState"`,
    export scope_id: uint32 `json:"ScopeId"`,
    export creation_time_stamp: Filetime `json:"CreationTimeStamp"`,
}

// MibUnicastIpAddressTable contains a table of unicast IP address entries. See
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ns-netioapi-mib_unicastipaddress_table.
export struct MibUnicastIpAddressTable {
    export num_entries: uint32 `json:"NumEntries"`,
    export table: [MibUnicastIpAddressRow; 1] `json:"Table"`,
}

export const SCOPE_LEVEL_COUNT = 16

// MIB_IPINTERFACE_ROW stores interface management information for a particular IP address family on a network interface.
// See https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ns-netioapi-mib_ipinterface_row.
export struct MibIpInterfaceRow {
    export family: uint16 `json:"Family"`,
    export interface_luid: uint64 `json:"InterfaceLuid"`,
    export interface_index: uint32 `json:"InterfaceIndex"`,
    export max_reassembly_size: uint32 `json:"MaxReassemblySize"`,
    export interface_identifier: uint64 `json:"InterfaceIdentifier"`,
    export min_router_advertisement_interval: uint32 `json:"MinRouterAdvertisementInterval"`,
    export max_router_advertisement_interval: uint32 `json:"MaxRouterAdvertisementInterval"`,
    export advertising_enabled: uint8 `json:"AdvertisingEnabled"`,
    export forwarding_enabled: uint8 `json:"ForwardingEnabled"`,
    export weak_host_send: uint8 `json:"WeakHostSend"`,
    export weak_host_receive: uint8 `json:"WeakHostReceive"`,
    export use_automatic_metric: uint8 `json:"UseAutomaticMetric"`,
    export use_neighbor_unreachability_detection: uint8 `json:"UseNeighborUnreachabilityDetection"`,
    export managed_address_configuration_supported: uint8 `json:"ManagedAddressConfigurationSupported"`,
    export other_stateful_configuration_supported: uint8 `json:"OtherStatefulConfigurationSupported"`,
    export advertise_default_route: uint8 `json:"AdvertiseDefaultRoute"`,
    export router_discovery_behavior: uint32 `json:"RouterDiscoveryBehavior"`,
    export dad_transmits: uint32 `json:"DadTransmits"`,
    export base_reachable_time: uint32 `json:"BaseReachableTime"`,
    export retransmit_time: uint32 `json:"RetransmitTime"`,
    export path_mtu_discovery_timeout: uint32 `json:"PathMtuDiscoveryTimeout"`,
    export link_local_address_behavior: uint32 `json:"LinkLocalAddressBehavior"`,
    export link_local_address_timeout: uint32 `json:"LinkLocalAddressTimeout"`,
    export zone_indices: [uint32; SCOPE_LEVEL_COUNT] `json:"ZoneIndices"`,
    export site_prefix_length: uint32 `json:"SitePrefixLength"`,
    export metric: uint32 `json:"Metric"`,
    export nl_mtu: uint32 `json:"NlMtu"`,
    export connected: uint8 `json:"Connected"`,
    export supports_wake_up_patterns: uint8 `json:"SupportsWakeUpPatterns"`,
    export supports_neighbor_discovery: uint8 `json:"SupportsNeighborDiscovery"`,
    export supports_router_discovery: uint8 `json:"SupportsRouterDiscovery"`,
    export reachable_time: uint32 `json:"ReachableTime"`,
    export transmit_offload: uint32 `json:"TransmitOffload"`,
    export receive_offload: uint32 `json:"ReceiveOffload"`,
    export disable_default_routes: uint8 `json:"DisableDefaultRoutes"`,
}

// MibIpInterfaceTable contains a table of IP interface entries. See
// https://learn.microsoft.com/en-us/windows/win32/api/netioapi/ns-netioapi-mib_ipinterface_table.
export struct MibIpInterfaceTable {
    export num_entries: uint32 `json:"NumEntries"`,
    export table: [MibIpInterfaceRow; 1] `json:"Table"`,
}

export const ENABLE_PROCESSED_INPUT = 0x1
export const ENABLE_LINE_INPUT = 0x2
export const ENABLE_ECHO_INPUT = 0x4
export const ENABLE_WINDOW_INPUT = 0x8
export const ENABLE_MOUSE_INPUT = 0x10
export const ENABLE_INSERT_MODE = 0x20
export const ENABLE_QUICK_EDIT_MODE = 0x40
export const ENABLE_EXTENDED_FLAGS = 0x80
export const ENABLE_AUTO_POSITION = 0x100
export const ENABLE_VIRTUAL_TERMINAL_INPUT = 0x200
export const ENABLE_PROCESSED_OUTPUT = 0x1
export const ENABLE_WRAP_AT_EOL_OUTPUT = 0x2
export const ENABLE_VIRTUAL_TERMINAL_PROCESSING = 0x4
export const DISABLE_NEWLINE_AUTO_RETURN = 0x8
export const ENABLE_LVB_GRID_WORLDWIDE = 0x10

// Pseudo console related constants used for the flags parameter to
// CreatePseudoConsole. See: https://learn.microsoft.com/en-us/windows/console/createpseudoconsole
export const PSEUDOCONSOLE_INHERIT_CURSOR = 0x1

export struct Coord {
    export x: int16 `json:"X"`,
    export y: int16 `json:"Y"`,
}

export struct SmallRect {
    export left: int16 `json:"Left"`,
    export top: int16 `json:"Top"`,
    export right: int16 `json:"Right"`,
    export bottom: int16 `json:"Bottom"`,
}

export struct ConsoleScreenBufferInfo {
    export size: Coord `json:"Size"`,
    export cursor_position: Coord `json:"CursorPosition"`,
    export attributes: uint16 `json:"Attributes"`,
    export window: SmallRect `json:"Window"`,
    export maximum_window_size: Coord `json:"MaximumWindowSize"`,
}

export const UNIX_PATH_MAX = 108

// flags for JOBOBJECT_BASIC_LIMIT_INFORMATION.LimitFlags
export const JOB_OBJECT_LIMIT_ACTIVE_PROCESS = 0x00000008
export const JOB_OBJECT_LIMIT_AFFINITY = 0x00000010
export const JOB_OBJECT_LIMIT_BREAKAWAY_OK = 0x00000800
export const JOB_OBJECT_LIMIT_DIE_ON_UNHANDLED_EXCEPTION = 0x00000400
export const JOB_OBJECT_LIMIT_JOB_MEMORY = 0x00000200
export const JOB_OBJECT_LIMIT_JOB_TIME = 0x00000004
export const JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE = 0x00002000
export const JOB_OBJECT_LIMIT_PRESERVE_JOB_TIME = 0x00000040
export const JOB_OBJECT_LIMIT_PRIORITY_CLASS = 0x00000020
export const JOB_OBJECT_LIMIT_PROCESS_MEMORY = 0x00000100
export const JOB_OBJECT_LIMIT_PROCESS_TIME = 0x00000002
export const JOB_OBJECT_LIMIT_SCHEDULING_CLASS = 0x00000080
export const JOB_OBJECT_LIMIT_SILENT_BREAKAWAY_OK = 0x00001000
export const JOB_OBJECT_LIMIT_SUBSET_AFFINITY = 0x00004000
export const JOB_OBJECT_LIMIT_WORKINGSET = 0x00000001

export struct IO_COUNTERS {
    export read_operation_count: uint64 `json:"ReadOperationCount"`,
    export write_operation_count: uint64 `json:"WriteOperationCount"`,
    export other_operation_count: uint64 `json:"OtherOperationCount"`,
    export read_transfer_count: uint64 `json:"ReadTransferCount"`,
    export write_transfer_count: uint64 `json:"WriteTransferCount"`,
    export other_transfer_count: uint64 `json:"OtherTransferCount"`,
}

export struct JOBOBJECT_EXTENDED_LIMIT_INFORMATION {
    export basic_limit_information: JOBOBJECT_BASIC_LIMIT_INFORMATION `json:"BasicLimitInformation"`,
    export io_info: IO_COUNTERS `json:"IoInfo"`,
    export process_memory_limit: uintptr `json:"ProcessMemoryLimit"`,
    export job_memory_limit: uintptr `json:"JobMemoryLimit"`,
    export peak_process_memory_used: uintptr `json:"PeakProcessMemoryUsed"`,
    export peak_job_memory_used: uintptr `json:"PeakJobMemoryUsed"`,
}

// UIRestrictionsClass
export const JOB_OBJECT_UILIMIT_DESKTOP = 0x00000040
export const JOB_OBJECT_UILIMIT_DISPLAYSETTINGS = 0x00000010
export const JOB_OBJECT_UILIMIT_EXITWINDOWS = 0x00000080
export const JOB_OBJECT_UILIMIT_GLOBALATOMS = 0x00000020
export const JOB_OBJECT_UILIMIT_HANDLES = 0x00000001
export const JOB_OBJECT_UILIMIT_READCLIPBOARD = 0x00000002
export const JOB_OBJECT_UILIMIT_SYSTEMPARAMETERS = 0x00000008
export const JOB_OBJECT_UILIMIT_WRITECLIPBOARD = 0x00000004

export struct JOBOBJECT_BASIC_UI_RESTRICTIONS {
    export ui_restrictions_class: uint32 `json:"UIRestrictionsClass"`,
}

// JobObjectInformationClass for QueryInformationJobObject and SetInformationJobObject
export const JOB_OBJECT_ASSOCIATE_COMPLETION_PORT_INFORMATION = 7
export const JOB_OBJECT_BASIC_ACCOUNTING_INFORMATION = 1
export const JOB_OBJECT_BASIC_AND_IO_ACCOUNTING_INFORMATION = 8
export const JOB_OBJECT_BASIC_LIMIT_INFORMATION = 2
export const JOB_OBJECT_BASIC_PROCESS_ID_LIST = 3
export const JOB_OBJECT_BASIC_UI_RESTRICTIONS = 4
export const JOB_OBJECT_CPU_RATE_CONTROL_INFORMATION = 15
export const JOB_OBJECT_END_OF_JOB_TIME_INFORMATION = 6
export const JOB_OBJECT_EXTENDED_LIMIT_INFORMATION = 9
export const JOB_OBJECT_GROUP_INFORMATION = 11
export const JOB_OBJECT_GROUP_INFORMATION_EX = 14
export const JOB_OBJECT_LIMIT_VIOLATION_INFORMATION = 13
export const JOB_OBJECT_LIMIT_VIOLATION_INFORMATION2 = 34
export const JOB_OBJECT_NET_RATE_CONTROL_INFORMATION = 32
export const JOB_OBJECT_NOTIFICATION_LIMIT_INFORMATION = 12
export const JOB_OBJECT_NOTIFICATION_LIMIT_INFORMATION2 = 33
export const JOB_OBJECT_SECURITY_LIMIT_INFORMATION = 5

export const KF_FLAG_DEFAULT = 0x00000000
export const KF_FLAG_FORCE_APP_DATA_REDIRECTION = 0x00080000
export const KF_FLAG_RETURN_FILTER_REDIRECTION_TARGET = 0x00040000
export const KF_FLAG_FORCE_PACKAGE_REDIRECTION = 0x00020000
export const KF_FLAG_NO_PACKAGE_REDIRECTION = 0x00010000
export const KF_FLAG_FORCE_APPCONTAINER_REDIRECTION = 0x00020000
export const KF_FLAG_NO_APPCONTAINER_REDIRECTION = 0x00010000
export const KF_FLAG_CREATE = 0x00008000
export const KF_FLAG_DONT_VERIFY = 0x00004000
export const KF_FLAG_DONT_UNEXPAND = 0x00002000
export const KF_FLAG_NO_ALIAS = 0x00001000
export const KF_FLAG_INIT = 0x00000800
export const KF_FLAG_DEFAULT_PATH = 0x00000400
export const KF_FLAG_NOT_PARENT_RELATIVE = 0x00000200
export const KF_FLAG_SIMPLE_IDLIST = 0x00000100
export const KF_FLAG_ALIAS_ONLY = 0x80000000

export struct OsVersionInfoEx {
    os_version_info_size: uint32,
    export major_version: uint32 `json:"MajorVersion"`,
    export minor_version: uint32 `json:"MinorVersion"`,
    export build_number: uint32 `json:"BuildNumber"`,
    export platform_id: uint32 `json:"PlatformId"`,
    export csd_version: [uint16; 128] `json:"CsdVersion"`,
    export service_pack_major: uint16 `json:"ServicePackMajor"`,
    export service_pack_minor: uint16 `json:"ServicePackMinor"`,
    export suite_mask: uint16 `json:"SuiteMask"`,
    export product_type: byte `json:"ProductType"`,
    _: byte,
}

export const EWX_LOGOFF = 0x00000000
export const EWX_SHUTDOWN = 0x00000001
export const EWX_REBOOT = 0x00000002
export const EWX_FORCE = 0x00000004
export const EWX_POWEROFF = 0x00000008
export const EWX_FORCEIFHUNG = 0x00000010
export const EWX_QUICKRESOLVE = 0x00000020
export const EWX_RESTARTAPPS = 0x00000040
export const EWX_HYBRID_SHUTDOWN = 0x00400000
export const EWX_BOOTOPTIONS = 0x01000000
export const SHTDN_REASON_FLAG_COMMENT_REQUIRED = 0x01000000
export const SHTDN_REASON_FLAG_DIRTY_PROBLEM_ID_REQUIRED = 0x02000000
export const SHTDN_REASON_FLAG_CLEAN_UI = 0x04000000
export const SHTDN_REASON_FLAG_DIRTY_UI = 0x08000000
export const SHTDN_REASON_FLAG_USER_DEFINED = 0x40000000
export const SHTDN_REASON_FLAG_PLANNED = 0x80000000
export const SHTDN_REASON_MAJOR_OTHER = 0x00000000
export const SHTDN_REASON_MAJOR_NONE = 0x00000000
export const SHTDN_REASON_MAJOR_HARDWARE = 0x00010000
export const SHTDN_REASON_MAJOR_OPERATINGSYSTEM = 0x00020000
export const SHTDN_REASON_MAJOR_SOFTWARE = 0x00030000
export const SHTDN_REASON_MAJOR_APPLICATION = 0x00040000
export const SHTDN_REASON_MAJOR_SYSTEM = 0x00050000
export const SHTDN_REASON_MAJOR_POWER = 0x00060000
export const SHTDN_REASON_MAJOR_LEGACY_API = 0x00070000
export const SHTDN_REASON_MINOR_OTHER = 0x00000000
export const SHTDN_REASON_MINOR_NONE = 0x000000ff
export const SHTDN_REASON_MINOR_MAINTENANCE = 0x00000001
export const SHTDN_REASON_MINOR_INSTALLATION = 0x00000002
export const SHTDN_REASON_MINOR_UPGRADE = 0x00000003
export const SHTDN_REASON_MINOR_RECONFIG = 0x00000004
export const SHTDN_REASON_MINOR_HUNG = 0x00000005
export const SHTDN_REASON_MINOR_UNSTABLE = 0x00000006
export const SHTDN_REASON_MINOR_DISK = 0x00000007
export const SHTDN_REASON_MINOR_PROCESSOR = 0x00000008
export const SHTDN_REASON_MINOR_NETWORKCARD = 0x00000009
export const SHTDN_REASON_MINOR_POWER_SUPPLY = 0x0000000a
export const SHTDN_REASON_MINOR_CORDUNPLUGGED = 0x0000000b
export const SHTDN_REASON_MINOR_ENVIRONMENT = 0x0000000c
export const SHTDN_REASON_MINOR_HARDWARE_DRIVER = 0x0000000d
export const SHTDN_REASON_MINOR_OTHERDRIVER = 0x0000000e
export const SHTDN_REASON_MINOR_BLUESCREEN = 0x0000000F
export const SHTDN_REASON_MINOR_SERVICEPACK = 0x00000010
export const SHTDN_REASON_MINOR_HOTFIX = 0x00000011
export const SHTDN_REASON_MINOR_SECURITYFIX = 0x00000012
export const SHTDN_REASON_MINOR_SECURITY = 0x00000013
export const SHTDN_REASON_MINOR_NETWORK_CONNECTIVITY = 0x00000014
export const SHTDN_REASON_MINOR_WMI = 0x00000015
export const SHTDN_REASON_MINOR_SERVICEPACK_UNINSTALL = 0x00000016
export const SHTDN_REASON_MINOR_HOTFIX_UNINSTALL = 0x00000017
export const SHTDN_REASON_MINOR_SECURITYFIX_UNINSTALL = 0x00000018
export const SHTDN_REASON_MINOR_MMC = 0x00000019
export const SHTDN_REASON_MINOR_SYSTEMRESTORE = 0x0000001a
export const SHTDN_REASON_MINOR_TERMSRV = 0x00000020
export const SHTDN_REASON_MINOR_DC_PROMOTION = 0x00000021
export const SHTDN_REASON_MINOR_DC_DEMOTION = 0x00000022
export const SHTDN_REASON_UNKNOWN = SHTDN_REASON_MINOR_NONE
export const SHTDN_REASON_LEGACY_API = SHTDN_REASON_MAJOR_LEGACY_API | SHTDN_REASON_FLAG_PLANNED
export const SHTDN_REASON_VALID_BIT_MASK = 0xc0ffffff
export const SHUTDOWN_NORETRY = 0x1

// Flags used for GetModuleHandleEx
export const GET_MODULE_HANDLE_EX_FLAG_PIN = 1
export const GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT = 2
export const GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS = 4

// MUI function flag values
export const MUI_LANGUAGE_ID = 0x4
export const MUI_LANGUAGE_NAME = 0x8
export const MUI_MERGE_SYSTEM_FALLBACK = 0x10
export const MUI_MERGE_USER_FALLBACK = 0x20
export const MUI_UI_FALLBACK = MUI_MERGE_SYSTEM_FALLBACK | MUI_MERGE_USER_FALLBACK
export const MUI_THREAD_LANGUAGES = 0x40
export const MUI_CONSOLE_FILTER = 0x100
export const MUI_COMPLEX_SCRIPT_FILTER = 0x200
export const MUI_RESET_FILTERS = 0x001
export const MUI_USER_PREFERRED_UI_LANGUAGES = 0x10
export const MUI_USE_INSTALLED_LANGUAGES = 0x20
export const MUI_USE_SEARCH_ALL_LANGUAGES = 0x40
export const MUI_LANG_NEUTRAL_PE_FILE = 0x100
export const MUI_NON_LANG_NEUTRAL_FILE = 0x200
export const MUI_MACHINE_LANGUAGE_SETTINGS = 0x400
export const MUI_FILETYPE_NOT_LANGUAGE_NEUTRAL = 0x001
export const MUI_FILETYPE_LANGUAGE_NEUTRAL_MAIN = 0x002
export const MUI_FILETYPE_LANGUAGE_NEUTRAL_MUI = 0x004
export const MUI_QUERY_TYPE = 0x001
export const MUI_QUERY_CHECKSUM = 0x002
export const MUI_QUERY_LANGUAGE_NAME = 0x004
export const MUI_QUERY_RESOURCE_TYPES = 0x008
export const MUI_FILEINFO_VERSION = 0x001
export const MUI_FULL_LANGUAGE = 0x01
export const MUI_PARTIAL_LANGUAGE = 0x02
export const MUI_LIP_LANGUAGE = 0x04
export const MUI_LANGUAGE_INSTALLED = 0x20
export const MUI_LANGUAGE_LICENSED = 0x40

// FILE_INFO_BY_HANDLE_CLASS constants for SetFileInformationByHandle/GetFileInformationByHandleEx
export const FILE_BASIC_INFO = 0
export const FILE_STANDARD_INFO = 1
export const FILE_NAME_INFO = 2
export const FILE_RENAME_INFO = 3
export const FILE_DISPOSITION_INFO = 4
export const FILE_ALLOCATION_INFO = 5
export const FILE_END_OF_FILE_INFO = 6
export const FILE_STREAM_INFO = 7
export const FILE_COMPRESSION_INFO = 8
export const FILE_ATTRIBUTE_TAG_INFO = 9
export const FILE_ID_BOTH_DIRECTORY_INFO = 10
export const FILE_ID_BOTH_DIRECTORY_RESTART_INFO = 11
export const FILE_IO_PRIORITY_HINT_INFO = 12
export const FILE_REMOTE_PROTOCOL_INFO = 13
export const FILE_FULL_DIRECTORY_INFO = 14
export const FILE_FULL_DIRECTORY_RESTART_INFO = 15
export const FILE_STORAGE_INFO = 16
export const FILE_ALIGNMENT_INFO = 17
export const FILE_ID_INFO = 18
export const FILE_ID_EXTD_DIRECTORY_INFO = 19
export const FILE_ID_EXTD_DIRECTORY_RESTART_INFO = 20
export const FILE_DISPOSITION_INFO_EX = 21
export const FILE_RENAME_INFO_EX = 22
export const FILE_CASE_SENSITIVE_INFO = 23
export const FILE_NORMALIZED_NAME_INFO = 24

// LoadLibrary flags for determining from where to search for a DLL
export const DONT_RESOLVE_DLL_REFERENCES = 0x1
export const LOAD_LIBRARY_AS_DATAFILE = 0x2
export const LOAD_WITH_ALTERED_SEARCH_PATH = 0x8
export const LOAD_IGNORE_CODE_AUTHZ_LEVEL = 0x10
export const LOAD_LIBRARY_AS_IMAGE_RESOURCE = 0x20
export const LOAD_LIBRARY_AS_DATAFILE_EXCLUSIVE = 0x40
export const LOAD_LIBRARY_REQUIRE_SIGNED_TARGET = 0x80
export const LOAD_LIBRARY_SEARCH_DLL_LOAD_DIR = 0x100
export const LOAD_LIBRARY_SEARCH_APPLICATION_DIR = 0x200
export const LOAD_LIBRARY_SEARCH_USER_DIRS = 0x400
export const LOAD_LIBRARY_SEARCH_SYSTEM32 = 0x800
export const LOAD_LIBRARY_SEARCH_DEFAULT_DIRS = 0x1000
export const LOAD_LIBRARY_SAFE_CURRENT_DIRS = 0x00002000
export const LOAD_LIBRARY_SEARCH_SYSTEM32_NO_FORWARDER = 0x00004000
export const LOAD_LIBRARY_OS_INTEGRITY_CONTINUITY = 0x00008000

// RegNotifyChangeKeyValue notifyFilter flags.
// REG_NOTIFY_CHANGE_NAME notifies the caller if a subkey is added or deleted.
export const REG_NOTIFY_CHANGE_NAME = 0x00000001
// REG_NOTIFY_CHANGE_ATTRIBUTES notifies the caller of changes to the attributes of the key, such as the security descriptor information.
export const REG_NOTIFY_CHANGE_ATTRIBUTES = 0x00000002
// REG_NOTIFY_CHANGE_LAST_SET notifies the caller of changes to a value of the key. This can include adding or deleting a value, or changing an existing value.
export const REG_NOTIFY_CHANGE_LAST_SET = 0x00000004
// REG_NOTIFY_CHANGE_SECURITY notifies the caller of changes to the security descriptor of the key.
export const REG_NOTIFY_CHANGE_SECURITY = 0x00000008
// REG_NOTIFY_THREAD_AGNOSTIC indicates that the lifetime of the registration must not be tied to the lifetime of the thread issuing the RegNotifyChangeKeyValue call. Note: This flag value is only supported in Windows 8 and later.
export const REG_NOTIFY_THREAD_AGNOSTIC = 0x10000000

export struct CommTimeouts {
    export read_interval_timeout: uint32 `json:"ReadIntervalTimeout"`,
    export read_total_timeout_multiplier: uint32 `json:"ReadTotalTimeoutMultiplier"`,
    export read_total_timeout_constant: uint32 `json:"ReadTotalTimeoutConstant"`,
    export write_total_timeout_multiplier: uint32 `json:"WriteTotalTimeoutMultiplier"`,
    export write_total_timeout_constant: uint32 `json:"WriteTotalTimeoutConstant"`,
}

// NTUnicodeString is a UTF-16 string for NT native APIs, corresponding to UNICODE_STRING.
export struct NTUnicodeString {
    export length: uint16 `json:"Length"`,
    export maximum_length: uint16 `json:"MaximumLength"`,
    export buffer: &uint16 `json:"Buffer"`,
}

// NTString is an ANSI string for NT native APIs, corresponding to STRING.
export struct NTString {
    export length: uint16 `json:"Length"`,
    export maximum_length: uint16 `json:"MaximumLength"`,
    export buffer: &byte `json:"Buffer"`,
}

export struct LIST_ENTRY {
    export flink: &LIST_ENTRY `json:"Flink"`,
    export blink: &LIST_ENTRY `json:"Blink"`,
}

export struct RUNTIME_FUNCTION {
    export begin_address: uint32 `json:"BeginAddress"`,
    export end_address: uint32 `json:"EndAddress"`,
    export unwind_data: uint32 `json:"UnwindData"`,
}

export struct LDR_DATA_TABLE_ENTRY {
    reserved1: [uintptr; 2],
    export in_memory_order_links: LIST_ENTRY `json:"InMemoryOrderLinks"`,
    reserved2: [uintptr; 2],
    export dll_base: uintptr `json:"DllBase"`,
    reserved3: [uintptr; 2],
    export full_dll_name: NTUnicodeString `json:"FullDllName"`,
    reserved4: [byte; 8],
    reserved5: [uintptr; 3],
    reserved6: uintptr,
    export time_date_stamp: uint32 `json:"TimeDateStamp"`,
}

export struct PEB_LDR_DATA {
    reserved1: [byte; 8],
    reserved2: [uintptr; 3],
    export in_memory_order_module_list: LIST_ENTRY `json:"InMemoryOrderModuleList"`,
}

export struct CURDIR {
    export dos_path: NTUnicodeString `json:"DosPath"`,
    export handle: Handle `json:"Handle"`,
}

export struct RTL_DRIVE_LETTER_CURDIR {
    export flags: uint16 `json:"Flags"`,
    export length: uint16 `json:"Length"`,
    export time_stamp: uint32 `json:"TimeStamp"`,
    export dos_path: NTString `json:"DosPath"`,
}

export struct RTL_USER_PROCESS_PARAMETERS {
    export maximum_length: uint32 `json:"MaximumLength"`,
    export length: uint32 `json:"Length"`,
    export flags: uint32 `json:"Flags"`,
    export debug_flags: uint32 `json:"DebugFlags"`,
    export console_handle: Handle `json:"ConsoleHandle"`,
    export console_flags: uint32 `json:"ConsoleFlags"`,
    export standard_input: Handle `json:"StandardInput"`,
    export standard_output: Handle `json:"StandardOutput"`,
    export standard_error: Handle `json:"StandardError"`,
    export current_directory: CURDIR `json:"CurrentDirectory"`,
    export dll_path: NTUnicodeString `json:"DllPath"`,
    export image_path_name: NTUnicodeString `json:"ImagePathName"`,
    export command_line: NTUnicodeString `json:"CommandLine"`,
    export environment: unsafe::Pointer `json:"Environment"`,
    export starting_x: uint32 `json:"StartingX"`,
    export starting_y: uint32 `json:"StartingY"`,
    export count_x: uint32 `json:"CountX"`,
    export count_y: uint32 `json:"CountY"`,
    export count_chars_x: uint32 `json:"CountCharsX"`,
    export count_chars_y: uint32 `json:"CountCharsY"`,
    export fill_attribute: uint32 `json:"FillAttribute"`,
    export window_flags: uint32 `json:"WindowFlags"`,
    export show_window_flags: uint32 `json:"ShowWindowFlags"`,
    export window_title: NTUnicodeString `json:"WindowTitle"`,
    export desktop_info: NTUnicodeString `json:"DesktopInfo"`,
    export shell_info: NTUnicodeString `json:"ShellInfo"`,
    export runtime_data: NTUnicodeString `json:"RuntimeData"`,
    export current_directories: [RTL_DRIVE_LETTER_CURDIR; 32] `json:"CurrentDirectories"`,
    export environment_size: uintptr `json:"EnvironmentSize"`,
    export environment_version: uintptr `json:"EnvironmentVersion"`,
    export package_dependency_data: unsafe::Pointer `json:"PackageDependencyData"`,
    export process_group_id: uint32 `json:"ProcessGroupId"`,
    export loader_threads: uint32 `json:"LoaderThreads"`,
    export redirection_dll_name: NTUnicodeString `json:"RedirectionDllName"`,
    export heap_partition_name: NTUnicodeString `json:"HeapPartitionName"`,
    export default_threadpool_cpu_set_masks: uintptr `json:"DefaultThreadpoolCpuSetMasks"`,
    export default_threadpool_cpu_set_mask_count: uint32 `json:"DefaultThreadpoolCpuSetMaskCount"`,
}

export struct PEB {
    reserved1: [byte; 2],
    export being_debugged: byte `json:"BeingDebugged"`,
    export bit_field: byte `json:"BitField"`,
    reserved3: uintptr,
    export image_base_address: uintptr `json:"ImageBaseAddress"`,
    export ldr: &PEB_LDR_DATA `json:"Ldr"`,
    export process_parameters: &RTL_USER_PROCESS_PARAMETERS `json:"ProcessParameters"`,
    reserved4: [uintptr; 3],
    export atl_thunk_s_list_ptr: uintptr `json:"AtlThunkSListPtr"`,
    reserved5: uintptr,
    reserved6: uint32,
    reserved7: uintptr,
    reserved8: uint32,
    export atl_thunk_s_list_ptr32: uint32 `json:"AtlThunkSListPtr32"`,
    reserved9: [uintptr; 45],
    reserved10: [byte; 96],
    export post_process_init_routine: uintptr `json:"PostProcessInitRoutine"`,
    reserved11: [byte; 128],
    reserved12: [uintptr; 1],
    export session_id: uint32 `json:"SessionId"`,
}

export struct OBJECT_ATTRIBUTES {
    export length: uint32 `json:"Length"`,
    export root_directory: Handle `json:"RootDirectory"`,
    export object_name: &NTUnicodeString `json:"ObjectName"`,
    export attributes: uint32 `json:"Attributes"`,
    export security_descriptor: &SECURITY_DESCRIPTOR `json:"SecurityDescriptor"`,
    export security_qo_s: &SECURITY_QUALITY_OF_SERVICE `json:"SecurityQoS"`,
}

// Values for the Attributes member of OBJECT_ATTRIBUTES.
export const OBJ_INHERIT = 0x00000002
export const OBJ_PERMANENT = 0x00000010
export const OBJ_EXCLUSIVE = 0x00000020
export const OBJ_CASE_INSENSITIVE = 0x00000040
export const OBJ_OPENIF = 0x00000080
export const OBJ_OPENLINK = 0x00000100
export const OBJ_KERNEL_HANDLE = 0x00000200
export const OBJ_FORCE_ACCESS_CHECK = 0x00000400
export const OBJ_IGNORE_IMPERSONATED_DEVICEMAP = 0x00000800
export const OBJ_DONT_REPARSE = 0x00001000
export const OBJ_VALID_ATTRIBUTES = 0x00001FF2

export struct IO_STATUS_BLOCK {
    export status: NTStatus `json:"Status"`,
    export information: uintptr `json:"Information"`,
}

export struct RTLP_CURDIR_REF {
    export ref_count: int32 `json:"RefCount"`,
    export handle: Handle `json:"Handle"`,
}

export struct RTL_RELATIVE_NAME {
    export relative_name: NTUnicodeString `json:"RelativeName"`,
    export containing_directory: Handle `json:"ContainingDirectory"`,
    export cur_dir_ref: &RTLP_CURDIR_REF `json:"CurDirRef"`,
}

// CreateDisposition flags for NtCreateFile and NtCreateNamedPipeFile.
export const FILE_SUPERSEDE = 0x00000000
export const FILE_OPEN = 0x00000001
export const FILE_CREATE = 0x00000002
export const FILE_OPEN_IF = 0x00000003
export const FILE_OVERWRITE = 0x00000004
export const FILE_OVERWRITE_IF = 0x00000005
export const FILE_MAXIMUM_DISPOSITION = 0x00000005
// CreateOptions flags for NtCreateFile and NtCreateNamedPipeFile.
export const FILE_DIRECTORY_FILE = 0x00000001
export const FILE_WRITE_THROUGH = 0x00000002
export const FILE_SEQUENTIAL_ONLY = 0x00000004
export const FILE_NO_INTERMEDIATE_BUFFERING = 0x00000008
export const FILE_SYNCHRONOUS_IO_ALERT = 0x00000010
export const FILE_SYNCHRONOUS_IO_NONALERT = 0x00000020
export const FILE_NON_DIRECTORY_FILE = 0x00000040
export const FILE_CREATE_TREE_CONNECTION = 0x00000080
export const FILE_COMPLETE_IF_OPLOCKED = 0x00000100
export const FILE_NO_EA_KNOWLEDGE = 0x00000200
export const FILE_OPEN_REMOTE_INSTANCE = 0x00000400
export const FILE_RANDOM_ACCESS = 0x00000800
export const FILE_DELETE_ON_CLOSE = 0x00001000
export const FILE_OPEN_BY_FILE_ID = 0x00002000
export const FILE_OPEN_FOR_BACKUP_INTENT = 0x00004000
export const FILE_NO_COMPRESSION = 0x00008000
export const FILE_OPEN_REQUIRING_OPLOCK = 0x00010000
export const FILE_DISALLOW_EXCLUSIVE = 0x00020000
export const FILE_RESERVE_OPFILTER = 0x00100000
export const FILE_OPEN_REPARSE_POINT = 0x00200000
export const FILE_OPEN_NO_RECALL = 0x00400000
export const FILE_OPEN_FOR_FREE_SPACE_QUERY = 0x00800000
export const FILE_PIPE_BYTE_STREAM_TYPE = 0x00000000
export const FILE_PIPE_MESSAGE_TYPE = 0x00000001
export const FILE_PIPE_ACCEPT_REMOTE_CLIENTS = 0x00000000
export const FILE_PIPE_REJECT_REMOTE_CLIENTS = 0x00000002
export const FILE_PIPE_TYPE_VALID_MASK = 0x00000003
export const FILE_PIPE_BYTE_STREAM_MODE = 0x00000000
export const FILE_PIPE_MESSAGE_MODE = 0x00000001
export const FILE_PIPE_QUEUE_OPERATION = 0x00000000
export const FILE_PIPE_COMPLETE_OPERATION = 0x00000001
export const FILE_PIPE_INBOUND = 0x00000000
export const FILE_PIPE_OUTBOUND = 0x00000001
export const FILE_PIPE_FULL_DUPLEX = 0x00000002
export const FILE_PIPE_DISCONNECTED_STATE = 0x00000001
export const FILE_PIPE_LISTENING_STATE = 0x00000002
export const FILE_PIPE_CONNECTED_STATE = 0x00000003
export const FILE_PIPE_CLOSING_STATE = 0x00000004
export const FILE_PIPE_CLIENT_END = 0x00000000
export const FILE_PIPE_SERVER_END = 0x00000001

// FileInformationClass for NtSetInformationFile/NtQueryInformationFile, see
// https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/wdm/ne-wdm-_file_information_class
export const FILE_BASIC_INFORMATION = 4
export const FILE_EA_INFORMATION = 7
export const FILE_RENAME_INFORMATION = 10
export const FILE_DISPOSITION_INFORMATION = 13
export const FILE_POSITION_INFORMATION = 14
export const FILE_END_OF_FILE_INFORMATION = 20
export const FILE_VALID_DATA_LENGTH_INFORMATION = 39
export const FILE_SHORT_NAME_INFORMATION = 40
export const FILE_IO_PRIORITY_HINT_INFORMATION = 43
export const FILE_REPLACE_COMPLETION_INFORMATION = 61
export const FILE_DISPOSITION_INFORMATION_EX = 64
export const FILE_CASE_SENSITIVE_INFORMATION = 71
export const FILE_LINK_INFORMATION = 72
export const FILE_CASE_SENSITIVE_INFORMATION_FORCE_ACCESS_CHECK = 75
export const FILE_KNOWN_FOLDER_INFORMATION = 76
// Flags for FILE_RENAME_INFORMATION
export const FILE_RENAME_REPLACE_IF_EXISTS = 0x00000001
export const FILE_RENAME_POSIX_SEMANTICS = 0x00000002
export const FILE_RENAME_SUPPRESS_PIN_STATE_INHERITANCE = 0x00000004
export const FILE_RENAME_SUPPRESS_STORAGE_RESERVE_INHERITANCE = 0x00000008
export const FILE_RENAME_NO_INCREASE_AVAILABLE_SPACE = 0x00000010
export const FILE_RENAME_NO_DECREASE_AVAILABLE_SPACE = 0x00000020
export const FILE_RENAME_PRESERVE_AVAILABLE_SPACE = 0x00000030
export const FILE_RENAME_IGNORE_READONLY_ATTRIBUTE = 0x00000040
export const FILE_RENAME_FORCE_RESIZE_TARGET_SR = 0x00000080
export const FILE_RENAME_FORCE_RESIZE_SOURCE_SR = 0x00000100
export const FILE_RENAME_FORCE_RESIZE_SR = 0x00000180
// Flags for FILE_DISPOSITION_INFORMATION_EX
export const FILE_DISPOSITION_DO_NOT_DELETE = 0x00000000
export const FILE_DISPOSITION_DELETE = 0x00000001
export const FILE_DISPOSITION_POSIX_SEMANTICS = 0x00000002
export const FILE_DISPOSITION_FORCE_IMAGE_SECTION_CHECK = 0x00000004
export const FILE_DISPOSITION_ON_CLOSE = 0x00000008
export const FILE_DISPOSITION_IGNORE_READONLY_ATTRIBUTE = 0x00000010
// Flags for FILE_CASE_SENSITIVE_INFORMATION
export const FILE_CS_FLAG_CASE_SENSITIVE_DIR = 0x00000001
// Flags for FILE_LINK_INFORMATION
export const FILE_LINK_REPLACE_IF_EXISTS = 0x00000001
export const FILE_LINK_POSIX_SEMANTICS = 0x00000002
export const FILE_LINK_SUPPRESS_STORAGE_RESERVE_INHERITANCE = 0x00000008
export const FILE_LINK_NO_INCREASE_AVAILABLE_SPACE = 0x00000010
export const FILE_LINK_NO_DECREASE_AVAILABLE_SPACE = 0x00000020
export const FILE_LINK_PRESERVE_AVAILABLE_SPACE = 0x00000030
export const FILE_LINK_IGNORE_READONLY_ATTRIBUTE = 0x00000040
export const FILE_LINK_FORCE_RESIZE_TARGET_SR = 0x00000080
export const FILE_LINK_FORCE_RESIZE_SOURCE_SR = 0x00000100
export const FILE_LINK_FORCE_RESIZE_SR = 0x00000180

// ProcessInformationClasses for NtQueryInformationProcess and NtSetInformationProcess.
export const PROCESS_BASIC_INFORMATION_1 = 0
export const PROCESS_QUOTA_LIMITS = 1
export const PROCESS_IO_COUNTERS = 2
export const PROCESS_VM_COUNTERS = 3
export const PROCESS_TIMES = 4
export const PROCESS_BASE_PRIORITY = 5
export const PROCESS_RAISE_PRIORITY = 6
export const PROCESS_DEBUG_PORT = 7
export const PROCESS_EXCEPTION_PORT = 8
export const PROCESS_ACCESS_TOKEN = 9
export const PROCESS_LDT_INFORMATION = 10
export const PROCESS_LDT_SIZE = 11
export const PROCESS_DEFAULT_HARD_ERROR_MODE = 12
export const PROCESS_IO_PORT_HANDLERS = 13
export const PROCESS_POOLED_USAGE_AND_LIMITS = 14
export const PROCESS_WORKING_SET_WATCH = 15
export const PROCESS_USER_MODE_IOPL = 16
export const PROCESS_ENABLE_ALIGNMENT_FAULT_FIXUP = 17
export const PROCESS_PRIORITY_CLASS = 18
export const PROCESS_WX86_INFORMATION = 19
export const PROCESS_HANDLE_COUNT = 20
export const PROCESS_AFFINITY_MASK = 21
export const PROCESS_PRIORITY_BOOST = 22
export const PROCESS_DEVICE_MAP = 23
export const PROCESS_SESSION_INFORMATION = 24
export const PROCESS_FOREGROUND_INFORMATION = 25
export const PROCESS_WOW64_INFORMATION = 26
export const PROCESS_IMAGE_FILE_NAME = 27
export const PROCESS_LUID_DEVICE_MAPS_ENABLED = 28
export const PROCESS_BREAK_ON_TERMINATION = 29
export const PROCESS_DEBUG_OBJECT_HANDLE = 30
export const PROCESS_DEBUG_FLAGS = 31
export const PROCESS_HANDLE_TRACING = 32
export const PROCESS_IO_PRIORITY = 33
export const PROCESS_EXECUTE_FLAGS = 34
export const PROCESS_TLS_INFORMATION = 35
export const PROCESS_COOKIE = 36
export const PROCESS_IMAGE_INFORMATION = 37
export const PROCESS_CYCLE_TIME = 38
export const PROCESS_PAGE_PRIORITY = 39
export const PROCESS_INSTRUMENTATION_CALLBACK = 40
export const PROCESS_THREAD_STACK_ALLOCATION = 41
export const PROCESS_WORKING_SET_WATCH_EX = 42
export const PROCESS_IMAGE_FILE_NAME_WIN32 = 43
export const PROCESS_IMAGE_FILE_MAPPING = 44
export const PROCESS_AFFINITY_UPDATE_MODE = 45
export const PROCESS_MEMORY_ALLOCATION_MODE = 46
export const PROCESS_GROUP_INFORMATION = 47
export const PROCESS_TOKEN_VIRTUALIZATION_ENABLED = 48
export const PROCESS_CONSOLE_HOST_PROCESS = 49
export const PROCESS_WINDOW_INFORMATION = 50
export const PROCESS_HANDLE_INFORMATION = 51
export const PROCESS_MITIGATION_POLICY = 52
export const PROCESS_DYNAMIC_FUNCTION_TABLE_INFORMATION = 53
export const PROCESS_HANDLE_CHECKING_MODE = 54
export const PROCESS_KEEP_ALIVE_COUNT = 55
export const PROCESS_REVOKE_FILE_HANDLES = 56
export const PROCESS_WORKING_SET_CONTROL = 57
export const PROCESS_HANDLE_TABLE = 58
export const PROCESS_CHECK_STACK_EXTENTS_MODE = 59
export const PROCESS_COMMAND_LINE_INFORMATION = 60
export const PROCESS_PROTECTION_INFORMATION = 61
export const PROCESS_MEMORY_EXHAUSTION = 62
export const PROCESS_FAULT_INFORMATION = 63
export const PROCESS_TELEMETRY_ID_INFORMATION = 64
export const PROCESS_COMMIT_RELEASE_INFORMATION = 65
export const PROCESS_DEFAULT_CPU_SETS_INFORMATION = 66
export const PROCESS_ALLOWED_CPU_SETS_INFORMATION = 67
export const PROCESS_SUBSYSTEM_PROCESS = 68
export const PROCESS_JOB_MEMORY_INFORMATION = 69
export const PROCESS_IN_PRIVATE = 70
export const PROCESS_RAISE_UM_EXCEPTION_ON_INVALID_HANDLE_CLOSE = 71
export const PROCESS_IUM_CHALLENGE_RESPONSE = 72
export const PROCESS_CHILD_PROCESS_INFORMATION = 73
export const PROCESS_HIGH_GRAPHICS_PRIORITY_INFORMATION = 74
export const PROCESS_SUBSYSTEM_INFORMATION = 75
export const PROCESS_ENERGY_VALUES = 76
export const PROCESS_ACTIVITY_THROTTLE_STATE = 77
export const PROCESS_ACTIVITY_THROTTLE_POLICY = 78
export const PROCESS_WIN32K_SYSCALL_FILTER_INFORMATION = 79
export const PROCESS_DISABLE_SYSTEM_ALLOWED_CPU_SETS = 80
export const PROCESS_WAKE_INFORMATION = 81
export const PROCESS_ENERGY_TRACKING_STATE = 82
export const PROCESS_MANAGE_WRITES_TO_EXECUTABLE_MEMORY = 83
export const PROCESS_CAPTURE_TRUSTLET_LIVE_DUMP = 84
export const PROCESS_TELEMETRY_COVERAGE = 85
export const PROCESS_ENCLAVE_INFORMATION = 86
export const PROCESS_ENABLE_READ_WRITE_VM_LOGGING = 87
export const PROCESS_UPTIME_INFORMATION = 88
export const PROCESS_IMAGE_SECTION = 89
export const PROCESS_DEBUG_AUTH_INFORMATION = 90
export const PROCESS_SYSTEM_RESOURCE_MANAGEMENT = 91
export const PROCESS_SEQUENCE_NUMBER = 92
export const PROCESS_LOADER_DETOUR = 93
export const PROCESS_SECURITY_DOMAIN_INFORMATION = 94
export const PROCESS_COMBINE_SECURITY_DOMAINS_INFORMATION = 95
export const PROCESS_ENABLE_LOGGING = 96
export const PROCESS_LEAP_SECOND_INFORMATION = 97
export const PROCESS_FIBER_SHADOW_STACK_ALLOCATION = 98
export const PROCESS_FREE_FIBER_SHADOW_STACK_ALLOCATION = 99
export const PROCESS_ALT_SYSTEM_CALL_INFORMATION = 100
export const PROCESS_DYNAMIC_EH_CONTINUATION_TARGETS = 101
export const PROCESS_DYNAMIC_ENFORCED_CET_COMPATIBLE_RANGES = 102

export struct PROCESS_BASIC_INFORMATION {
    export exit_status: NTStatus `json:"ExitStatus"`,
    export peb_base_address: &PEB `json:"PebBaseAddress"`,
    export affinity_mask: uintptr `json:"AffinityMask"`,
    export base_priority: int32 `json:"BasePriority"`,
    export unique_process_id: uintptr `json:"UniqueProcessId"`,
    export inherited_from_unique_process_id: uintptr `json:"InheritedFromUniqueProcessId"`,
}

export struct SYSTEM_PROCESS_INFORMATION {
    export next_entry_offset: uint32 `json:"NextEntryOffset"`,
    export number_of_threads: uint32 `json:"NumberOfThreads"`,
    export working_set_private_size: int64 `json:"WorkingSetPrivateSize"`,
    export hard_fault_count: uint32 `json:"HardFaultCount"`,
    export number_of_threads_high_watermark: uint32 `json:"NumberOfThreadsHighWatermark"`,
    export cycle_time: uint64 `json:"CycleTime"`,
    export create_time: int64 `json:"CreateTime"`,
    export user_time: int64 `json:"UserTime"`,
    export kernel_time: int64 `json:"KernelTime"`,
    export image_name: NTUnicodeString `json:"ImageName"`,
    export base_priority: int32 `json:"BasePriority"`,
    export unique_process_id: uintptr `json:"UniqueProcessID"`,
    export inherited_from_unique_process_id: uintptr `json:"InheritedFromUniqueProcessID"`,
    export handle_count: uint32 `json:"HandleCount"`,
    export session_id: uint32 `json:"SessionID"`,
    export unique_process_key: &uint32 `json:"UniqueProcessKey"`,
    export peak_virtual_size: uintptr `json:"PeakVirtualSize"`,
    export virtual_size: uintptr `json:"VirtualSize"`,
    export page_fault_count: uint32 `json:"PageFaultCount"`,
    export peak_working_set_size: uintptr `json:"PeakWorkingSetSize"`,
    export working_set_size: uintptr `json:"WorkingSetSize"`,
    export quota_peak_paged_pool_usage: uintptr `json:"QuotaPeakPagedPoolUsage"`,
    export quota_paged_pool_usage: uintptr `json:"QuotaPagedPoolUsage"`,
    export quota_peak_non_paged_pool_usage: uintptr `json:"QuotaPeakNonPagedPoolUsage"`,
    export quota_non_paged_pool_usage: uintptr `json:"QuotaNonPagedPoolUsage"`,
    export pagefile_usage: uintptr `json:"PagefileUsage"`,
    export peak_pagefile_usage: uintptr `json:"PeakPagefileUsage"`,
    export private_page_count: uintptr `json:"PrivatePageCount"`,
    export read_operation_count: int64 `json:"ReadOperationCount"`,
    export write_operation_count: int64 `json:"WriteOperationCount"`,
    export other_operation_count: int64 `json:"OtherOperationCount"`,
    export read_transfer_count: int64 `json:"ReadTransferCount"`,
    export write_transfer_count: int64 `json:"WriteTransferCount"`,
    export other_transfer_count: int64 `json:"OtherTransferCount"`,
}

// SystemInformationClasses for NtQuerySystemInformation and NtSetSystemInformation
export const SYSTEM_BASIC_INFORMATION = 0
export const SYSTEM_PROCESSOR_INFORMATION = 1
export const SYSTEM_PERFORMANCE_INFORMATION = 2
export const SYSTEM_TIME_OF_DAY_INFORMATION = 3
export const SYSTEM_PATH_INFORMATION = 4
export const SYSTEM_PROCESS_INFORMATION_1 = 5
export const SYSTEM_CALL_COUNT_INFORMATION = 6
export const SYSTEM_DEVICE_INFORMATION = 7
export const SYSTEM_PROCESSOR_PERFORMANCE_INFORMATION = 8
export const SYSTEM_FLAGS_INFORMATION = 9
export const SYSTEM_CALL_TIME_INFORMATION = 10
export const SYSTEM_MODULE_INFORMATION = 11
export const SYSTEM_LOCKS_INFORMATION = 12
export const SYSTEM_STACK_TRACE_INFORMATION = 13
export const SYSTEM_PAGED_POOL_INFORMATION = 14
export const SYSTEM_NON_PAGED_POOL_INFORMATION = 15
export const SYSTEM_HANDLE_INFORMATION = 16
export const SYSTEM_OBJECT_INFORMATION = 17
export const SYSTEM_PAGE_FILE_INFORMATION = 18
export const SYSTEM_VDM_INSTEMUL_INFORMATION = 19
export const SYSTEM_VDM_BOP_INFORMATION = 20
export const SYSTEM_FILE_CACHE_INFORMATION = 21
export const SYSTEM_POOL_TAG_INFORMATION = 22
export const SYSTEM_INTERRUPT_INFORMATION = 23
export const SYSTEM_DPC_BEHAVIOR_INFORMATION = 24
export const SYSTEM_FULL_MEMORY_INFORMATION = 25
export const SYSTEM_LOAD_GDI_DRIVER_INFORMATION = 26
export const SYSTEM_UNLOAD_GDI_DRIVER_INFORMATION = 27
export const SYSTEM_TIME_ADJUSTMENT_INFORMATION = 28
export const SYSTEM_SUMMARY_MEMORY_INFORMATION = 29
export const SYSTEM_MIRROR_MEMORY_INFORMATION = 30
export const SYSTEM_PERFORMANCE_TRACE_INFORMATION = 31
const SYSTEM_OBSOLETE0 = 32
export const SYSTEM_EXCEPTION_INFORMATION = 33
export const SYSTEM_CRASH_DUMP_STATE_INFORMATION = 34
export const SYSTEM_KERNEL_DEBUGGER_INFORMATION = 35
export const SYSTEM_CONTEXT_SWITCH_INFORMATION = 36
export const SYSTEM_REGISTRY_QUOTA_INFORMATION = 37
export const SYSTEM_EXTEND_SERVICE_TABLE_INFORMATION = 38
export const SYSTEM_PRIORITY_SEPERATION = 39
export const SYSTEM_VERIFIER_ADD_DRIVER_INFORMATION = 40
export const SYSTEM_VERIFIER_REMOVE_DRIVER_INFORMATION = 41
export const SYSTEM_PROCESSOR_IDLE_INFORMATION = 42
export const SYSTEM_LEGACY_DRIVER_INFORMATION = 43
export const SYSTEM_CURRENT_TIME_ZONE_INFORMATION = 44
export const SYSTEM_LOOKASIDE_INFORMATION = 45
export const SYSTEM_TIME_SLIP_NOTIFICATION = 46
export const SYSTEM_SESSION_CREATE = 47
export const SYSTEM_SESSION_DETACH = 48
export const SYSTEM_SESSION_INFORMATION = 49
export const SYSTEM_RANGE_START_INFORMATION = 50
export const SYSTEM_VERIFIER_INFORMATION = 51
export const SYSTEM_VERIFIER_THUNK_EXTEND = 52
export const SYSTEM_SESSION_PROCESS_INFORMATION = 53
export const SYSTEM_LOAD_GDI_DRIVER_IN_SYSTEM_SPACE = 54
export const SYSTEM_NUMA_PROCESSOR_MAP = 55
export const SYSTEM_PREFETCHER_INFORMATION = 56
export const SYSTEM_EXTENDED_PROCESS_INFORMATION = 57
export const SYSTEM_RECOMMENDED_SHARED_DATA_ALIGNMENT = 58
export const SYSTEM_COM_PLUS_PACKAGE = 59
export const SYSTEM_NUMA_AVAILABLE_MEMORY = 60
export const SYSTEM_PROCESSOR_POWER_INFORMATION = 61
export const SYSTEM_EMULATION_BASIC_INFORMATION = 62
export const SYSTEM_EMULATION_PROCESSOR_INFORMATION = 63
export const SYSTEM_EXTENDED_HANDLE_INFORMATION = 64
export const SYSTEM_LOST_DELAYED_WRITE_INFORMATION = 65
export const SYSTEM_BIG_POOL_INFORMATION = 66
export const SYSTEM_SESSION_POOL_TAG_INFORMATION = 67
export const SYSTEM_SESSION_MAPPED_VIEW_INFORMATION = 68
export const SYSTEM_HOTPATCH_INFORMATION = 69
export const SYSTEM_OBJECT_SECURITY_MODE = 70
export const SYSTEM_WATCHDOG_TIMER_HANDLER = 71
export const SYSTEM_WATCHDOG_TIMER_INFORMATION = 72
export const SYSTEM_LOGICAL_PROCESSOR_INFORMATION = 73
export const SYSTEM_WOW64_SHARED_INFORMATION_OBSOLETE = 74
export const SYSTEM_REGISTER_FIRMWARE_TABLE_INFORMATION_HANDLER = 75
export const SYSTEM_FIRMWARE_TABLE_INFORMATION = 76
export const SYSTEM_MODULE_INFORMATION_EX = 77
export const SYSTEM_VERIFIER_TRIAGE_INFORMATION = 78
export const SYSTEM_SUPERFETCH_INFORMATION = 79
export const SYSTEM_MEMORY_LIST_INFORMATION = 80
export const SYSTEM_FILE_CACHE_INFORMATION_EX = 81
export const SYSTEM_THREAD_PRIORITY_CLIENT_ID_INFORMATION = 82
export const SYSTEM_PROCESSOR_IDLE_CYCLE_TIME_INFORMATION = 83
export const SYSTEM_VERIFIER_CANCELLATION_INFORMATION = 84
export const SYSTEM_PROCESSOR_POWER_INFORMATION_EX = 85
export const SYSTEM_REF_TRACE_INFORMATION = 86
export const SYSTEM_SPECIAL_POOL_INFORMATION = 87
export const SYSTEM_PROCESS_ID_INFORMATION = 88
export const SYSTEM_ERROR_PORT_INFORMATION = 89
export const SYSTEM_BOOT_ENVIRONMENT_INFORMATION = 90
export const SYSTEM_HYPERVISOR_INFORMATION = 91
export const SYSTEM_VERIFIER_INFORMATION_EX = 92
export const SYSTEM_TIME_ZONE_INFORMATION = 93
export const SYSTEM_IMAGE_FILE_EXECUTION_OPTIONS_INFORMATION = 94
export const SYSTEM_COVERAGE_INFORMATION = 95
export const SYSTEM_PREFETCH_PATCH_INFORMATION = 96
export const SYSTEM_VERIFIER_FAULTS_INFORMATION = 97
export const SYSTEM_SYSTEM_PARTITION_INFORMATION = 98
export const SYSTEM_SYSTEM_DISK_INFORMATION = 99
export const SYSTEM_PROCESSOR_PERFORMANCE_DISTRIBUTION = 100
export const SYSTEM_NUMA_PROXIMITY_NODE_INFORMATION = 101
export const SYSTEM_DYNAMIC_TIME_ZONE_INFORMATION = 102
export const SYSTEM_CODE_INTEGRITY_INFORMATION = 103
export const SYSTEM_PROCESSOR_MICROCODE_UPDATE_INFORMATION = 104
export const SYSTEM_PROCESSOR_BRAND_STRING = 105
export const SYSTEM_VIRTUAL_ADDRESS_INFORMATION = 106
export const SYSTEM_LOGICAL_PROCESSOR_AND_GROUP_INFORMATION = 107
export const SYSTEM_PROCESSOR_CYCLE_TIME_INFORMATION = 108
export const SYSTEM_STORE_INFORMATION = 109
export const SYSTEM_REGISTRY_APPEND_STRING = 110
export const SYSTEM_AIT_SAMPLING_VALUE = 111
export const SYSTEM_VHD_BOOT_INFORMATION = 112
export const SYSTEM_CPU_QUOTA_INFORMATION = 113
export const SYSTEM_NATIVE_BASIC_INFORMATION = 114
const SYSTEM_SPARE1 = 115
export const SYSTEM_LOW_PRIORITY_IO_INFORMATION = 116
export const SYSTEM_TPM_BOOT_ENTROPY_INFORMATION = 117
export const SYSTEM_VERIFIER_COUNTERS_INFORMATION = 118
export const SYSTEM_PAGED_POOL_INFORMATION_EX = 119
export const SYSTEM_SYSTEM_PTES_INFORMATION_EX = 120
export const SYSTEM_NODE_DISTANCE_INFORMATION = 121
export const SYSTEM_ACPI_AUDIT_INFORMATION = 122
export const SYSTEM_BASIC_PERFORMANCE_INFORMATION = 123
export const SYSTEM_QUERY_PERFORMANCE_COUNTER_INFORMATION = 124
export const SYSTEM_SESSION_BIG_POOL_INFORMATION = 125
export const SYSTEM_BOOT_GRAPHICS_INFORMATION = 126
export const SYSTEM_SCRUB_PHYSICAL_MEMORY_INFORMATION = 127
export const SYSTEM_BAD_PAGE_INFORMATION = 128
export const SYSTEM_PROCESSOR_PROFILE_CONTROL_AREA = 129
export const SYSTEM_COMBINE_PHYSICAL_MEMORY_INFORMATION = 130
export const SYSTEM_ENTROPY_INTERRUPT_TIMING_CALLBACK = 131
export const SYSTEM_CONSOLE_INFORMATION = 132
export const SYSTEM_PLATFORM_BINARY_INFORMATION = 133
export const SYSTEM_THROTTLE_NOTIFICATION_INFORMATION = 134
export const SYSTEM_HYPERVISOR_PROCESSOR_COUNT_INFORMATION = 135
export const SYSTEM_DEVICE_DATA_INFORMATION = 136
export const SYSTEM_DEVICE_DATA_ENUMERATION_INFORMATION = 137
export const SYSTEM_MEMORY_TOPOLOGY_INFORMATION = 138
export const SYSTEM_MEMORY_CHANNEL_INFORMATION = 139
export const SYSTEM_BOOT_LOGO_INFORMATION = 140
export const SYSTEM_PROCESSOR_PERFORMANCE_INFORMATION_EX = 141
const SYSTEM_SPARE0 = 142
export const SYSTEM_SECURE_BOOT_POLICY_INFORMATION = 143
export const SYSTEM_PAGE_FILE_INFORMATION_EX = 144
export const SYSTEM_SECURE_BOOT_INFORMATION = 145
export const SYSTEM_ENTROPY_INTERRUPT_TIMING_RAW_INFORMATION = 146
export const SYSTEM_PORTABLE_WORKSPACE_EFI_LAUNCHER_INFORMATION = 147
export const SYSTEM_FULL_PROCESS_INFORMATION = 148
export const SYSTEM_KERNEL_DEBUGGER_INFORMATION_EX = 149
export const SYSTEM_BOOT_METADATA_INFORMATION = 150
export const SYSTEM_SOFT_REBOOT_INFORMATION = 151
export const SYSTEM_ELAM_CERTIFICATE_INFORMATION = 152
export const SYSTEM_OFFLINE_DUMP_CONFIG_INFORMATION = 153
export const SYSTEM_PROCESSOR_FEATURES_INFORMATION = 154
export const SYSTEM_REGISTRY_RECONCILIATION_INFORMATION = 155
export const SYSTEM_EDID_INFORMATION = 156
export const SYSTEM_MANUFACTURING_INFORMATION = 157
export const SYSTEM_ENERGY_ESTIMATION_CONFIG_INFORMATION = 158
export const SYSTEM_HYPERVISOR_DETAIL_INFORMATION = 159
export const SYSTEM_PROCESSOR_CYCLE_STATS_INFORMATION = 160
export const SYSTEM_VM_GENERATION_COUNT_INFORMATION = 161
export const SYSTEM_TRUSTED_PLATFORM_MODULE_INFORMATION = 162
export const SYSTEM_KERNEL_DEBUGGER_FLAGS = 163
export const SYSTEM_CODE_INTEGRITY_POLICY_INFORMATION = 164
export const SYSTEM_ISOLATED_USER_MODE_INFORMATION = 165
export const SYSTEM_HARDWARE_SECURITY_TEST_INTERFACE_RESULTS_INFORMATION = 166
export const SYSTEM_SINGLE_MODULE_INFORMATION = 167
export const SYSTEM_ALLOWED_CPU_SETS_INFORMATION = 168
export const SYSTEM_DMA_PROTECTION_INFORMATION = 169
export const SYSTEM_INTERRUPT_CPU_SETS_INFORMATION = 170
export const SYSTEM_SECURE_BOOT_POLICY_FULL_INFORMATION = 171
export const SYSTEM_CODE_INTEGRITY_POLICY_FULL_INFORMATION = 172
export const SYSTEM_AFFINITIZED_INTERRUPT_PROCESSOR_INFORMATION = 173
export const SYSTEM_ROOT_SILO_INFORMATION = 174

export struct RTL_PROCESS_MODULE_INFORMATION {
    export section: Handle `json:"Section"`,
    export mapped_base: uintptr `json:"MappedBase"`,
    export image_base: uintptr `json:"ImageBase"`,
    export image_size: uint32 `json:"ImageSize"`,
    export flags: uint32 `json:"Flags"`,
    export load_order_index: uint16 `json:"LoadOrderIndex"`,
    export init_order_index: uint16 `json:"InitOrderIndex"`,
    export load_count: uint16 `json:"LoadCount"`,
    export offset_to_file_name: uint16 `json:"OffsetToFileName"`,
    export full_path_name: [byte; 256] `json:"FullPathName"`,
}

export struct RTL_PROCESS_MODULES {
    export number_of_modules: uint32 `json:"NumberOfModules"`,
    export modules: [RTL_PROCESS_MODULE_INFORMATION; 1] `json:"Modules"`,
}

// Constants for LocalAlloc flags.
export const LMEM_FIXED = 0x0
export const LMEM_MOVEABLE = 0x2
export const LMEM_NOCOMPACT = 0x10
export const LMEM_NODISCARD = 0x20
export const LMEM_ZEROINIT = 0x40
export const LMEM_MODIFY = 0x80
export const LMEM_DISCARDABLE = 0xf00
export const LMEM_VALID_FLAGS = 0xf72
export const LMEM_INVALID_HANDLE = 0x8000
export const LHND = LMEM_MOVEABLE | LMEM_ZEROINIT
export const LPTR = LMEM_FIXED | LMEM_ZEROINIT
export const NONZEROLHND = LMEM_MOVEABLE
export const NONZEROLPTR = LMEM_FIXED

// Constants for the CreateNamedPipe-family of functions.
export const PIPE_ACCESS_INBOUND = 0x1
export const PIPE_ACCESS_OUTBOUND = 0x2
export const PIPE_ACCESS_DUPLEX = 0x3
export const PIPE_CLIENT_END = 0x0
export const PIPE_SERVER_END = 0x1
export const PIPE_WAIT = 0x0
export const PIPE_NOWAIT = 0x1
export const PIPE_READMODE_BYTE = 0x0
export const PIPE_READMODE_MESSAGE = 0x2
export const PIPE_TYPE_BYTE = 0x0
export const PIPE_TYPE_MESSAGE = 0x4
export const PIPE_ACCEPT_REMOTE_CLIENTS = 0x0
export const PIPE_REJECT_REMOTE_CLIENTS = 0x8
export const PIPE_UNLIMITED_INSTANCES = 255

// Constants for security attributes when opening named pipes.
export const SECURITY_ANONYMOUS = SECURITY_ANONYMOUS_1 << 16
export const SECURITY_IDENTIFICATION = SECURITY_IDENTIFICATION_1 << 16
export const SECURITY_IMPERSONATION = SECURITY_IMPERSONATION_1 << 16
export const SECURITY_DELEGATION = SECURITY_DELEGATION_1 << 16
export const SECURITY_CONTEXT_TRACKING = 0x40000
export const SECURITY_EFFECTIVE_ONLY = 0x80000
export const SECURITY_SQOS_PRESENT = 0x100000
export const SECURITY_VALID_SQOS_FLAGS = 0x1f0000

// ResourceID represents a 16-bit resource identifier, traditionally created with the MAKEINTRESOURCE macro.
export type ResourceID = uint16

// ResourceIDOrString must be either a ResourceID, to specify a resource or resource type by ID,
// or a string, to specify a resource or resource type by name.
export interface ResourceIDOrString {}

// Predefined resource names and types.
// Predefined names.
export let createprocess_manifest_resource_id: ResourceID = 1
export let isolationaware_manifest_resource_id: ResourceID = 2
export let isolationaware_nostaticimport_manifest_resource_id: ResourceID = 3
export let isolationpolicy_manifest_resource_id: ResourceID = 4
export let isolationpolicy_browser_manifest_resource_id: ResourceID = 5
export let minimum_reserved_manifest_resource_id: ResourceID = 1
export let maximum_reserved_manifest_resource_id: ResourceID = 16
// Predefined types.
export let rt_cursor: ResourceID = 1
export let rt_bitmap: ResourceID = 2
export let rt_icon: ResourceID = 3
export let rt_menu: ResourceID = 4
export let rt_dialog: ResourceID = 5
export let rt_string: ResourceID = 6
export let rt_fontdir: ResourceID = 7
export let rt_font: ResourceID = 8
export let rt_accelerator: ResourceID = 9
export let rt_rcdata: ResourceID = 10
export let rt_messagetable: ResourceID = 11
export let rt_group_cursor: ResourceID = 12
export let rt_group_icon: ResourceID = 14
export let rt_version: ResourceID = 16
export let rt_dlginclude: ResourceID = 17
export let rt_plugplay: ResourceID = 19
export let rt_vxd: ResourceID = 20
export let rt_anicursor: ResourceID = 21
export let rt_aniicon: ResourceID = 22
export let rt_html: ResourceID = 23
export let rt_manifest: ResourceID = 24

export struct VS_FIXEDFILEINFO {
    export signature: uint32 `json:"Signature"`,
    export struc_version: uint32 `json:"StrucVersion"`,
    export file_version_ms: uint32 `json:"FileVersionMS"`,
    export file_version_ls: uint32 `json:"FileVersionLS"`,
    export product_version_ms: uint32 `json:"ProductVersionMS"`,
    export product_version_ls: uint32 `json:"ProductVersionLS"`,
    export file_flags_mask: uint32 `json:"FileFlagsMask"`,
    export file_flags: uint32 `json:"FileFlags"`,
    export file_os: uint32 `json:"FileOS"`,
    export file_type: uint32 `json:"FileType"`,
    export file_subtype: uint32 `json:"FileSubtype"`,
    export file_date_ms: uint32 `json:"FileDateMS"`,
    export file_date_ls: uint32 `json:"FileDateLS"`,
}

export struct COAUTHIDENTITY {
    export user: &uint16 `json:"User"`,
    export user_length: uint32 `json:"UserLength"`,
    export domain: &uint16 `json:"Domain"`,
    export domain_length: uint32 `json:"DomainLength"`,
    export password: &uint16 `json:"Password"`,
    export password_length: uint32 `json:"PasswordLength"`,
    export flags: uint32 `json:"Flags"`,
}

export struct COAUTHINFO {
    export authn_svc: uint32 `json:"AuthnSvc"`,
    export authz_svc: uint32 `json:"AuthzSvc"`,
    export server_princ_name: &uint16 `json:"ServerPrincName"`,
    export authn_level: uint32 `json:"AuthnLevel"`,
    export impersonation_level: uint32 `json:"ImpersonationLevel"`,
    export auth_identity_data: &COAUTHIDENTITY `json:"AuthIdentityData"`,
    export capabilities: uint32 `json:"Capabilities"`,
}

export struct COSERVERINFO {
    export reserved1: uint32 `json:"Reserved1"`,
    export aame: &uint16 `json:"Aame"`,
    export auth_info: &COAUTHINFO `json:"AuthInfo"`,
    export reserved2: uint32 `json:"Reserved2"`,
}

export struct BIND_OPTS3 {
    export cb_struct: uint32 `json:"CbStruct"`,
    export flags: uint32 `json:"Flags"`,
    export mode: uint32 `json:"Mode"`,
    export tick_count_deadline: uint32 `json:"TickCountDeadline"`,
    export track_flags: uint32 `json:"TrackFlags"`,
    export class_context: uint32 `json:"ClassContext"`,
    export locale: uint32 `json:"Locale"`,
    export server_info: &COSERVERINFO `json:"ServerInfo"`,
    export hwnd: HWND `json:"Hwnd"`,
}

export const CLSCTX_INPROC_SERVER = 0x1
export const CLSCTX_INPROC_HANDLER = 0x2
export const CLSCTX_LOCAL_SERVER = 0x4
export const CLSCTX_INPROC_SERVER16 = 0x8
export const CLSCTX_REMOTE_SERVER = 0x10
export const CLSCTX_INPROC_HANDLER16 = 0x20
export const CLSCTX_RESERVED1 = 0x40
export const CLSCTX_RESERVED2 = 0x80
export const CLSCTX_RESERVED3 = 0x100
export const CLSCTX_RESERVED4 = 0x200
export const CLSCTX_NO_CODE_DOWNLOAD = 0x400
export const CLSCTX_RESERVED5 = 0x800
export const CLSCTX_NO_CUSTOM_MARSHAL = 0x1000
export const CLSCTX_ENABLE_CODE_DOWNLOAD = 0x2000
export const CLSCTX_NO_FAILURE_LOG = 0x4000
export const CLSCTX_DISABLE_AAA = 0x8000
export const CLSCTX_ENABLE_AAA = 0x10000
export const CLSCTX_FROM_DEFAULT_CONTEXT = 0x20000
export const CLSCTX_ACTIVATE32_BIT_SERVER = 0x40000
export const CLSCTX_ACTIVATE64_BIT_SERVER = 0x80000
export const CLSCTX_ENABLE_CLOAKING = 0x100000
export const CLSCTX_APPCONTAINER = 0x400000
export const CLSCTX_ACTIVATE_AAA_AS_IU = 0x800000
export const CLSCTX_PS_DLL = 0x80000000
export const COINIT_MULTITHREADED = 0x0
export const COINIT_APARTMENTTHREADED = 0x2
export const COINIT_DISABLE_OLE1_DDE = 0x4
export const COINIT_SPEED_OVER_MEMORY = 0x8

// Flag for QueryFullProcessImageName.
export const PROCESS_NAME_NATIVE = 1

export struct ModuleInfo {
    export base_of_dll: uintptr `json:"BaseOfDll"`,
    export size_of_image: uint32 `json:"SizeOfImage"`,
    export entry_point: uintptr `json:"EntryPoint"`,
}

export const ALL_PROCESSOR_GROUPS = 0xFFFF

export struct Rect {
    export left: int32 `json:"Left"`,
    export top: int32 `json:"Top"`,
    export right: int32 `json:"Right"`,
    export bottom: int32 `json:"Bottom"`,
}

export struct GUIThreadInfo {
    export size: uint32 `json:"Size"`,
    export flags: uint32 `json:"Flags"`,
    export active: HWND `json:"Active"`,
    export focus: HWND `json:"Focus"`,
    export capture: HWND `json:"Capture"`,
    export menu_owner: HWND `json:"MenuOwner"`,
    export move_size: HWND `json:"MoveSize"`,
    export caret_handle: HWND `json:"CaretHandle"`,
    export caret_rect: Rect `json:"CaretRect"`,
}

export const DWMWA_NCRENDERING_ENABLED = 1
export const DWMWA_NCRENDERING_POLICY = 2
export const DWMWA_TRANSITIONS_FORCEDISABLED = 3
export const DWMWA_ALLOW_NCPAINT = 4
export const DWMWA_CAPTION_BUTTON_BOUNDS = 5
export const DWMWA_NONCLIENT_RTL_LAYOUT = 6
export const DWMWA_FORCE_ICONIC_REPRESENTATION = 7
export const DWMWA_FLIP3_D_POLICY = 8
export const DWMWA_EXTENDED_FRAME_BOUNDS = 9
export const DWMWA_HAS_ICONIC_BITMAP = 10
export const DWMWA_DISALLOW_PEEK = 11
export const DWMWA_EXCLUDED_FROM_PEEK = 12
export const DWMWA_CLOAK = 13
export const DWMWA_CLOAKED = 14
export const DWMWA_FREEZE_REPRESENTATION = 15
export const DWMWA_PASSIVE_UPDATE_MODE = 16
export const DWMWA_USE_HOSTBACKDROPBRUSH = 17
export const DWMWA_USE_IMMERSIVE_DARK_MODE = 20
export const DWMWA_WINDOW_CORNER_PREFERENCE = 33
export const DWMWA_BORDER_COLOR = 34
export const DWMWA_CAPTION_COLOR = 35
export const DWMWA_TEXT_COLOR = 36
export const DWMWA_VISIBLE_FRAME_BORDER_THICKNESS = 37

export struct WSAQUERYSET {
    export size: uint32 `json:"Size"`,
    export service_instance_name: &uint16 `json:"ServiceInstanceName"`,
    export service_class_id: &GUID `json:"ServiceClassId"`,
    export version: &WSAVersion `json:"Version"`,
    export comment: &uint16 `json:"Comment"`,
    export name_space: uint32 `json:"NameSpace"`,
    export ns_provider_id: &GUID `json:"NSProviderId"`,
    export context: &uint16 `json:"Context"`,
    export number_of_protocols: uint32 `json:"NumberOfProtocols"`,
    export afp_protocols: &AFProtocols `json:"AfpProtocols"`,
    export query_string: &uint16 `json:"QueryString"`,
    export number_of_cs_addrs: uint32 `json:"NumberOfCsAddrs"`,
    export sa_buffer: &CSAddrInfo `json:"SaBuffer"`,
    export output_flags: uint32 `json:"OutputFlags"`,
    export blob: &BLOB `json:"Blob"`,
}

export struct WSAVersion {
    export version: uint32 `json:"Version"`,
    export enumeration_of_comparison: int32 `json:"EnumerationOfComparison"`,
}

export struct AFProtocols {
    export address_family: int32 `json:"AddressFamily"`,
    export protocol: int32 `json:"Protocol"`,
}

export struct CSAddrInfo {
    export local_addr: SocketAddress `json:"LocalAddr"`,
    export remote_addr: SocketAddress `json:"RemoteAddr"`,
    export socket_type: int32 `json:"SocketType"`,
    export protocol: int32 `json:"Protocol"`,
}

export struct BLOB {
    export size: uint32 `json:"Size"`,
    export blob_data: &byte `json:"BlobData"`,
}

export struct ComStat {
    export flags: uint32 `json:"Flags"`,
    export cb_in_que: uint32 `json:"CBInQue"`,
    export cb_out_que: uint32 `json:"CBOutQue"`,
}

export struct DCB {
    export dc_blength: uint32 `json:"DCBlength"`,
    export baud_rate: uint32 `json:"BaudRate"`,
    export flags: uint32 `json:"Flags"`,
    w_reserved: uint16,
    export xon_lim: uint16 `json:"XonLim"`,
    export xoff_lim: uint16 `json:"XoffLim"`,
    export byte_size: uint8 `json:"ByteSize"`,
    export parity: uint8 `json:"Parity"`,
    export stop_bits: uint8 `json:"StopBits"`,
    export xon_char: byte `json:"XonChar"`,
    export xoff_char: byte `json:"XoffChar"`,
    export error_char: byte `json:"ErrorChar"`,
    export eof_char: byte `json:"EofChar"`,
    export evt_char: byte `json:"EvtChar"`,
    w_reserved1: uint16,
}

// Keyboard Layout Flags.
// See https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-loadkeyboardlayoutw
export const KLF_ACTIVATE = 0x00000001
export const KLF_SUBSTITUTE_OK = 0x00000002
export const KLF_REORDER = 0x00000008
export const KLF_REPLACELANG = 0x00000010
export const KLF_NOTELLSHELL = 0x00000080
export const KLF_SETFORPROCESS = 0x00000100

// Virtual Key codes
// https://docs.microsoft.com/en-us/windows/win32/inputdev/virtual-key-codes
export const VK_LBUTTON = 0x01
export const VK_RBUTTON = 0x02
export const VK_CANCEL = 0x03
export const VK_MBUTTON = 0x04
export const VK_XBUTTON1 = 0x05
export const VK_XBUTTON2 = 0x06
export const VK_BACK = 0x08
export const VK_TAB = 0x09
export const VK_CLEAR = 0x0C
export const VK_RETURN = 0x0D
export const VK_SHIFT = 0x10
export const VK_CONTROL = 0x11
export const VK_MENU = 0x12
export const VK_PAUSE = 0x13
export const VK_CAPITAL = 0x14
export const VK_KANA = 0x15
export const VK_HANGEUL = 0x15
export const VK_HANGUL = 0x15
export const VK_IME_ON = 0x16
export const VK_JUNJA = 0x17
export const VK_FINAL = 0x18
export const VK_HANJA = 0x19
export const VK_KANJI = 0x19
export const VK_IME_OFF = 0x1A
export const VK_ESCAPE = 0x1B
export const VK_CONVERT = 0x1C
export const VK_NONCONVERT = 0x1D
export const VK_ACCEPT = 0x1E
export const VK_MODECHANGE = 0x1F
export const VK_SPACE = 0x20
export const VK_PRIOR = 0x21
export const VK_NEXT = 0x22
export const VK_END = 0x23
export const VK_HOME = 0x24
export const VK_LEFT = 0x25
export const VK_UP = 0x26
export const VK_RIGHT = 0x27
export const VK_DOWN = 0x28
export const VK_SELECT = 0x29
export const VK_PRINT = 0x2A
export const VK_EXECUTE = 0x2B
export const VK_SNAPSHOT = 0x2C
export const VK_INSERT = 0x2D
export const VK_DELETE = 0x2E
export const VK_HELP = 0x2F
export const VK_LWIN = 0x5B
export const VK_RWIN = 0x5C
export const VK_APPS = 0x5D
export const VK_SLEEP = 0x5F
export const VK_NUMPAD0 = 0x60
export const VK_NUMPAD1 = 0x61
export const VK_NUMPAD2 = 0x62
export const VK_NUMPAD3 = 0x63
export const VK_NUMPAD4 = 0x64
export const VK_NUMPAD5 = 0x65
export const VK_NUMPAD6 = 0x66
export const VK_NUMPAD7 = 0x67
export const VK_NUMPAD8 = 0x68
export const VK_NUMPAD9 = 0x69
export const VK_MULTIPLY = 0x6A
export const VK_ADD = 0x6B
export const VK_SEPARATOR = 0x6C
export const VK_SUBTRACT = 0x6D
export const VK_DECIMAL = 0x6E
export const VK_DIVIDE = 0x6F
export const VK_F1 = 0x70
export const VK_F2 = 0x71
export const VK_F3 = 0x72
export const VK_F4 = 0x73
export const VK_F5 = 0x74
export const VK_F6 = 0x75
export const VK_F7 = 0x76
export const VK_F8 = 0x77
export const VK_F9 = 0x78
export const VK_F10 = 0x79
export const VK_F11 = 0x7A
export const VK_F12 = 0x7B
export const VK_F13 = 0x7C
export const VK_F14 = 0x7D
export const VK_F15 = 0x7E
export const VK_F16 = 0x7F
export const VK_F17 = 0x80
export const VK_F18 = 0x81
export const VK_F19 = 0x82
export const VK_F20 = 0x83
export const VK_F21 = 0x84
export const VK_F22 = 0x85
export const VK_F23 = 0x86
export const VK_F24 = 0x87
export const VK_NUMLOCK = 0x90
export const VK_SCROLL = 0x91
export const VK_OEM_NEC_EQUAL = 0x92
export const VK_OEM_FJ_JISHO = 0x92
export const VK_OEM_FJ_MASSHOU = 0x93
export const VK_OEM_FJ_TOUROKU = 0x94
export const VK_OEM_FJ_LOYA = 0x95
export const VK_OEM_FJ_ROYA = 0x96
export const VK_LSHIFT = 0xA0
export const VK_RSHIFT = 0xA1
export const VK_LCONTROL = 0xA2
export const VK_RCONTROL = 0xA3
export const VK_LMENU = 0xA4
export const VK_RMENU = 0xA5
export const VK_BROWSER_BACK = 0xA6
export const VK_BROWSER_FORWARD = 0xA7
export const VK_BROWSER_REFRESH = 0xA8
export const VK_BROWSER_STOP = 0xA9
export const VK_BROWSER_SEARCH = 0xAA
export const VK_BROWSER_FAVORITES = 0xAB
export const VK_BROWSER_HOME = 0xAC
export const VK_VOLUME_MUTE = 0xAD
export const VK_VOLUME_DOWN = 0xAE
export const VK_VOLUME_UP = 0xAF
export const VK_MEDIA_NEXT_TRACK = 0xB0
export const VK_MEDIA_PREV_TRACK = 0xB1
export const VK_MEDIA_STOP = 0xB2
export const VK_MEDIA_PLAY_PAUSE = 0xB3
export const VK_LAUNCH_MAIL = 0xB4
export const VK_LAUNCH_MEDIA_SELECT = 0xB5
export const VK_LAUNCH_APP1 = 0xB6
export const VK_LAUNCH_APP2 = 0xB7
export const VK_OEM1 = 0xBA
export const VK_OEM_PLUS = 0xBB
export const VK_OEM_COMMA = 0xBC
export const VK_OEM_MINUS = 0xBD
export const VK_OEM_PERIOD = 0xBE
export const VK_OEM2 = 0xBF
export const VK_OEM3 = 0xC0
export const VK_OEM4 = 0xDB
export const VK_OEM5 = 0xDC
export const VK_OEM6 = 0xDD
export const VK_OEM7 = 0xDE
export const VK_OEM8 = 0xDF
export const VK_OEM_AX = 0xE1
export const VK_OEM102 = 0xE2
export const VK_ICO_HELP = 0xE3
export const VK_ICO00 = 0xE4
export const VK_PROCESSKEY = 0xE5
export const VK_ICO_CLEAR = 0xE6
export const VK_OEM_RESET = 0xE9
export const VK_OEM_JUMP = 0xEA
export const VK_OEM_PA1 = 0xEB
export const VK_OEM_PA2 = 0xEC
export const VK_OEM_PA3 = 0xED
export const VK_OEM_WSCTRL = 0xEE
export const VK_OEM_CUSEL = 0xEF
export const VK_OEM_ATTN = 0xF0
export const VK_OEM_FINISH = 0xF1
export const VK_OEM_COPY = 0xF2
export const VK_OEM_AUTO = 0xF3
export const VK_OEM_ENLW = 0xF4
export const VK_OEM_BACKTAB = 0xF5
export const VK_ATTN = 0xF6
export const VK_CRSEL = 0xF7
export const VK_EXSEL = 0xF8
export const VK_EREOF = 0xF9
export const VK_PLAY = 0xFA
export const VK_ZOOM = 0xFB
export const VK_NONAME = 0xFC
export const VK_PA1 = 0xFD
export const VK_OEM_CLEAR = 0xFE

// Mouse button constants.
// https://docs.microsoft.com/en-us/windows/console/mouse-event-record-str
export const FROM_LEFT1_ST_BUTTON_PRESSED = 0x0001
export const RIGHTMOST_BUTTON_PRESSED = 0x0002
export const FROM_LEFT2_ND_BUTTON_PRESSED = 0x0004
export const FROM_LEFT3_RD_BUTTON_PRESSED = 0x0008
export const FROM_LEFT4_TH_BUTTON_PRESSED = 0x0010

// Control key state constaints.
// https://docs.microsoft.com/en-us/windows/console/key-event-record-str
// https://docs.microsoft.com/en-us/windows/console/mouse-event-record-str
export const CAPSLOCK_ON = 0x0080
export const ENHANCED_KEY = 0x0100
export const LEFT_ALT_PRESSED = 0x0002
export const LEFT_CTRL_PRESSED = 0x0008
export const NUMLOCK_ON = 0x0020
export const RIGHT_ALT_PRESSED = 0x0001
export const RIGHT_CTRL_PRESSED = 0x0004
export const SCROLLLOCK_ON = 0x0040
export const SHIFT_PRESSED = 0x0010

// Mouse event record event flags.
// https://docs.microsoft.com/en-us/windows/console/mouse-event-record-str
export const MOUSE_MOVED = 0x0001
export const DOUBLE_CLICK = 0x0002
export const MOUSE_WHEELED = 0x0004
export const MOUSE_HWHEELED = 0x0008

// Input Record Event Types
// https://learn.microsoft.com/en-us/windows/console/input-record-str
export const FOCUS_EVENT = 0x0010
export const KEY_EVENT = 0x0001
export const MENU_EVENT = 0x0008
export const MOUSE_EVENT = 0x0002
export const WINDOW_BUFFER_SIZE_EVENT = 0x0004

// The processor features to be tested for IsProcessorFeaturePresent, see
// https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-isprocessorfeaturepresent
export const PF_ARM64_BIT_LOADSTORE_ATOMIC = 25
export const PF_ARM_DIVIDE_INSTRUCTION_AVAILABLE = 24
export const PF_ARM_EXTERNAL_CACHE_AVAILABLE = 26
export const PF_ARM_FMAC_INSTRUCTIONS_AVAILABLE = 27
export const PF_ARM_VFP32_REGISTERS_AVAILABLE = 18
export const PF3_DNOW_INSTRUCTIONS_AVAILABLE = 7
export const PF_CHANNELS_ENABLED = 16
export const PF_COMPARE_EXCHANGE_DOUBLE = 2
export const PF_COMPARE_EXCHANGE128 = 14
export const PF_COMPARE64_EXCHANGE128 = 15
export const PF_FASTFAIL_AVAILABLE = 23
export const PF_FLOATING_POINT_EMULATED = 1
export const PF_FLOATING_POINT_PRECISION_ERRATA = 0
export const PF_MMX_INSTRUCTIONS_AVAILABLE = 3
export const PF_NX_ENABLED = 12
export const PF_PAE_ENABLED = 9
export const PF_RDTSC_INSTRUCTION_AVAILABLE = 8
export const PF_RDWRFSGSBASE_AVAILABLE = 22
export const PF_SECOND_LEVEL_ADDRESS_TRANSLATION = 20
export const PF_SSE3_INSTRUCTIONS_AVAILABLE = 13
export const PF_SSSE3_INSTRUCTIONS_AVAILABLE = 36
export const PF_SSE4_1_INSTRUCTIONS_AVAILABLE = 37
export const PF_SSE4_2_INSTRUCTIONS_AVAILABLE = 38
export const PF_AVX_INSTRUCTIONS_AVAILABLE = 39
export const PF_AVX2_INSTRUCTIONS_AVAILABLE = 40
export const PF_AVX512_F_INSTRUCTIONS_AVAILABLE = 41
export const PF_VIRT_FIRMWARE_ENABLED = 21
export const PF_XMMI_INSTRUCTIONS_AVAILABLE = 6
export const PF_XMMI64_INSTRUCTIONS_AVAILABLE = 10
export const PF_XSAVE_ENABLED = 17
export const PF_ARM_V8_INSTRUCTIONS_AVAILABLE = 29
export const PF_ARM_V8_CRYPTO_INSTRUCTIONS_AVAILABLE = 30
export const PF_ARM_V8_CRC32_INSTRUCTIONS_AVAILABLE = 31
export const PF_ARM_V81_ATOMIC_INSTRUCTIONS_AVAILABLE = 34
export const PF_ARM_V82_DP_INSTRUCTIONS_AVAILABLE = 43
export const PF_ARM_V83_JSCVT_INSTRUCTIONS_AVAILABLE = 44
export const PF_ARM_V83_LRCPC_INSTRUCTIONS_AVAILABLE = 45
export const PF_ARM_SVE_INSTRUCTIONS_AVAILABLE = 46
export const PF_ARM_SVE2_INSTRUCTIONS_AVAILABLE = 47
export const PF_ARM_SVE2_1_INSTRUCTIONS_AVAILABLE = 48
export const PF_ARM_SVE_AES_INSTRUCTIONS_AVAILABLE = 49
export const PF_ARM_SVE_PMULL128_INSTRUCTIONS_AVAILABLE = 50
export const PF_ARM_SVE_BITPERM_INSTRUCTIONS_AVAILABLE = 51
export const PF_ARM_SVE_BF16_INSTRUCTIONS_AVAILABLE = 52
export const PF_ARM_SVE_EBF16_INSTRUCTIONS_AVAILABLE = 53
export const PF_ARM_SVE_B16_B16_INSTRUCTIONS_AVAILABLE = 54
export const PF_ARM_SVE_SHA3_INSTRUCTIONS_AVAILABLE = 55
export const PF_ARM_SVE_SM4_INSTRUCTIONS_AVAILABLE = 56
export const PF_ARM_SVE_I8_MM_INSTRUCTIONS_AVAILABLE = 57
export const PF_ARM_SVE_F32_MM_INSTRUCTIONS_AVAILABLE = 58
export const PF_ARM_SVE_F64_MM_INSTRUCTIONS_AVAILABLE = 59
export const PF_BMI2_INSTRUCTIONS_AVAILABLE = 60
export const PF_MOVDIR64_B_INSTRUCTION_AVAILABLE = 61
export const PF_ARM_LSE2_AVAILABLE = 62
export const PF_ARM_SHA3_INSTRUCTIONS_AVAILABLE = 64
export const PF_ARM_SHA512_INSTRUCTIONS_AVAILABLE = 65
export const PF_ARM_V82_I8_MM_INSTRUCTIONS_AVAILABLE = 66
export const PF_ARM_V82_FP16_INSTRUCTIONS_AVAILABLE = 67
export const PF_ARM_V86_BF16_INSTRUCTIONS_AVAILABLE = 68
export const PF_ARM_V86_EBF16_INSTRUCTIONS_AVAILABLE = 69
export const PF_ARM_SME_INSTRUCTIONS_AVAILABLE = 70
export const PF_ARM_SME2_INSTRUCTIONS_AVAILABLE = 71
export const PF_ARM_SME2_1_INSTRUCTIONS_AVAILABLE = 72
export const PF_ARM_SME2_2_INSTRUCTIONS_AVAILABLE = 73
export const PF_ARM_SME_AES_INSTRUCTIONS_AVAILABLE = 74
export const PF_ARM_SME_SBITPERM_INSTRUCTIONS_AVAILABLE = 75
export const PF_ARM_SME_SF8_MM4_INSTRUCTIONS_AVAILABLE = 76
export const PF_ARM_SME_SF8_MM8_INSTRUCTIONS_AVAILABLE = 77
export const PF_ARM_SME_SF8_DP2_INSTRUCTIONS_AVAILABLE = 78
export const PF_ARM_SME_SF8_DP4_INSTRUCTIONS_AVAILABLE = 79
export const PF_ARM_SME_SF8_FMA_INSTRUCTIONS_AVAILABLE = 80
export const PF_ARM_SME_F8_F32_INSTRUCTIONS_AVAILABLE = 81
export const PF_ARM_SME_F8_F16_INSTRUCTIONS_AVAILABLE = 82
export const PF_ARM_SME_F16_F16_INSTRUCTIONS_AVAILABLE = 83
export const PF_ARM_SME_B16_B16_INSTRUCTIONS_AVAILABLE = 84
export const PF_ARM_SME_F64_F64_INSTRUCTIONS_AVAILABLE = 85
export const PF_ARM_SME_I16_I64_INSTRUCTIONS_AVAILABLE = 86
export const PF_ARM_SME_LU_TV2_INSTRUCTIONS_AVAILABLE = 87
export const PF_ARM_SME_FA64_INSTRUCTIONS_AVAILABLE = 88
export const PF_UMONITOR_INSTRUCTION_AVAILABLE = 89
