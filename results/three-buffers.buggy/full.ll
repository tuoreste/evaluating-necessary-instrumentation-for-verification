; ModuleID = '/tmp/cover-ir-yrl0ch46/input.bc'
source_filename = "/workspace/tests/multi-error/three-buffers.buggy.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.ContractValuePair = type { ptr, ptr }
%struct.ompi_predefined_request_t = type opaque
%struct.ompi_predefined_op_t = type opaque
%struct.ompi_predefined_communicator_t = type opaque
%struct.ompi_predefined_datatype_t = type opaque
%Tag_t = type { ptr, i32 }
%Reference_t = type { ptr, ptr }
%RWOp_t = type { i32, i32, i1 }
%MathExpr_t = type { i32, i1, i32, ptr }
%MemOpFunc_t = type { ptr, ptr, ptr }
%AllocOp_t = type { i32, i32, ptr, i32, ptr, i32 }
%ContractFormula_t = type { ptr, i32, i32, ptr, ptr }
%CallTagOp_t = type { ptr, ptr, i32 }
%ParamReq_t = type { i32, ptr, i1, i1 }
%ParamOp_t = type { i32, ptr, i32, i1 }
%CallParam_t = type { i32, i1, i32, i32 }
%ReleaseOp_t = type { ptr, i32, ptr, i32 }
%Contract_t = type { ptr, ptr, ptr, ptr }
%ContractDB_t = type { ptr, i32, %TagsMap_t, ptr, i32 }
%TagsMap_t = type { ptr, ptr, i32 }

@.str = private unnamed_addr constant [5 x i8] c"NULL\00", align 1, !dbg !0
@ContractValueInfo_0 = internal global %struct.ContractValuePair { ptr @.str, ptr null }, align 1, !dbg !7
@.str.1 = private unnamed_addr constant [11 x i8] c"MPI_BOTTOM\00", align 1, !dbg !34
@ContractValueInfo_1 = internal global %struct.ContractValuePair { ptr @.str.1, ptr null }, align 1, !dbg !39
@.str.2 = private unnamed_addr constant [14 x i8] c"MPI_PROC_NULL\00", align 1, !dbg !49
@ContractValueInfo_2 = internal global %struct.ContractValuePair { ptr @.str.2, ptr inttoptr (i64 -2 to ptr) }, align 1, !dbg !54
@.str.3 = private unnamed_addr constant [15 x i8] c"MPI_ANY_SOURCE\00", align 1, !dbg !56
@ContractValueInfo_3 = internal global %struct.ContractValuePair { ptr @.str.3, ptr inttoptr (i64 -1 to ptr) }, align 1, !dbg !61
@.str.4 = private unnamed_addr constant [12 x i8] c"MPI_ANY_TAG\00", align 1, !dbg !63
@ContractValueInfo_4 = internal global %struct.ContractValuePair { ptr @.str.4, ptr inttoptr (i64 -1 to ptr) }, align 1, !dbg !68
@.str.5 = private unnamed_addr constant [13 x i8] c"MPI_IN_PLACE\00", align 1, !dbg !70
@ContractValueInfo_5 = internal global %struct.ContractValuePair { ptr @.str.5, ptr inttoptr (i64 1 to ptr) }, align 1, !dbg !75
@.str.6 = private unnamed_addr constant [17 x i8] c"MPI_REQUEST_NULL\00", align 1, !dbg !77
@ompi_request_null = external global %struct.ompi_predefined_request_t, align 1
@ContractValueInfo_6 = internal global %struct.ContractValuePair { ptr @.str.6, ptr @ompi_request_null }, align 1, !dbg !82
@.str.7 = private unnamed_addr constant [12 x i8] c"MPI_OP_NULL\00", align 1, !dbg !84
@ompi_mpi_op_null = external global %struct.ompi_predefined_op_t, align 1
@ContractValueInfo_7 = internal global %struct.ContractValuePair { ptr @.str.7, ptr @ompi_mpi_op_null }, align 1, !dbg !86
@.str.8 = private unnamed_addr constant [14 x i8] c"MPI_COMM_NULL\00", align 1, !dbg !88
@ompi_mpi_comm_null = external global %struct.ompi_predefined_communicator_t, align 1
@ContractValueInfo_8 = internal global %struct.ContractValuePair { ptr @.str.8, ptr @ompi_mpi_comm_null }, align 1, !dbg !90
@.str.9 = private unnamed_addr constant [15 x i8] c"MPI_COMM_WORLD\00", align 1, !dbg !92
@ompi_mpi_comm_world = external global %struct.ompi_predefined_communicator_t, align 1
@ContractValueInfo_9 = internal global %struct.ContractValuePair { ptr @.str.9, ptr @ompi_mpi_comm_world }, align 1, !dbg !94
@.str.10 = private unnamed_addr constant [18 x i8] c"MPI_STATUS_IGNORE\00", align 1, !dbg !96
@ContractValueInfo_10 = internal global %struct.ContractValuePair { ptr @.str.10, ptr null }, align 1, !dbg !101
@.str.11 = private unnamed_addr constant [20 x i8] c"MPI_STATUSES_IGNORE\00", align 1, !dbg !103
@ContractValueInfo_11 = internal global %struct.ContractValuePair { ptr @.str.11, ptr null }, align 1, !dbg !108
@.str.12 = private unnamed_addr constant [18 x i8] c"MPI_DATATYPE_NULL\00", align 1, !dbg !110
@ompi_mpi_datatype_null = external global %struct.ompi_predefined_datatype_t, align 1
@ContractValueInfo_12 = internal global %struct.ContractValuePair { ptr @.str.12, ptr @ompi_mpi_datatype_null }, align 1, !dbg !112
@ompi_mpi_int = external global %struct.ompi_predefined_datatype_t, align 1
@.str.13 = private unnamed_addr constant [19 x i8] c"rank 1 read c: %d\0A\00", align 1, !dbg !114
@.str.14 = private unnamed_addr constant [28 x i8] c"rank 1 received: c=%d d=%d\0A\00", align 1, !dbg !120
@.str.15 = private unnamed_addr constant [37 x i8] c"CONTRACT{POST { alloc!(0[1 _arg]) }}\00", section "llvm.metadata"
@.str.16 = private unnamed_addr constant [35 x i8] c"/opt/cover/include/mpi_contracts.h\00", section "llvm.metadata"
@.str.17 = private unnamed_addr constant [28 x i8] c"CONTRACT{POST { free!(0) }}\00", section "llvm.metadata"
@.str.18 = private unnamed_addr constant [39 x i8] c"CONTRACT{POST { alloc!(0[ 1 _arg ]) }}\00", section "llvm.metadata"
@.str.19 = private unnamed_addr constant [89 x i8] c"CONTRACT{POST { call_tag!(mpi_exit) MSG \22Missing Finalization call\22 } TAGS { mpi_init }}\00", section "llvm.metadata"
@.str.20 = private unnamed_addr constant [133 x i8] c"CONTRACT{PRE { call_tag!(mpi_init) MSG \22Missing Initialization call\22 } POST { call_tag!(mpi_exit) MSG \22Missing Finalization call\22 }}\00", section "llvm.metadata"
@.str.21 = private unnamed_addr constant [1046 x i8] c"CONTRACT{PRE { call_tag!(mpi_init) MSG \22Missing Initialization call\22, param!(5:^=MPI_COMM_WORLD,!=NULL,!=MPI_COMM_NULL) MSG \22Communicator is invalid\22, param!(0:!=NULL,!=MPI_IN_PLACE,!=MPI_BOTTOM) MSG \22Parameter is null, MPI_IN_PLACE, or MPI_BOTTOM\22, alloc!(0) MSG \22Buffer is not allocated\22, param!(4:!=MPI_ANY_TAG,>=0) MSG \22Tag is invalid\22 } POST { call_tag!(mpi_exit) MSG \22Missing Finalization call\22, (no! (call_tag!(request_gen,$:6)) until! (call_tag!(req_complete,$:6)) | no! (call_tag!(request_gen,$:6)) until! (call_tag!(req_complete_noidx))) MSG \22Double Request Use\22, (call_tag!(req_complete,$:6) | call_tag!(req_complete_noidx)) MSG \22Request Leak\22, (no! (write!(*0)) until! (call_tag!(req_complete,$:6)) | no! (write!(*0)) until! (call_tag!(req_complete_noidx))) MSG \22Local Data Race - Local write\22, (no! (call_tag!(buf_write,$:0)) until! (call_tag!(req_complete,$:6)) | no! (call_tag!(buf_write,$:0)) until! (call_tag!(req_complete_noidx))) MSG \22Local Data Race - Local write by call\22 } TAGS { request_gen(6), buf_read(0), type_use(2) }}\00", section "llvm.metadata"
@.str.22 = private unnamed_addr constant [291 x i8] c"CONTRACT{PRE { call_tag!(mpi_init) MSG \22Missing Initialization call\22, call_tag!(request_gen,$:0) MSG \22Unmatched Wait\22, param!(1:^=MPI_STATUS_IGNORE,!=NULL,!=MPI_STATUSES_IGNORE) MSG \22Status is invalid\22 } POST { call_tag!(mpi_exit) MSG \22Missing Finalization call\22 } TAGS { req_complete(0) }}\00", section "llvm.metadata"
@.str.23 = private unnamed_addr constant [1316 x i8] c"CONTRACT{PRE { call_tag!(mpi_init) MSG \22Missing Initialization call\22, param!(5:^=MPI_COMM_WORLD,!=NULL,!=MPI_COMM_NULL) MSG \22Communicator is invalid\22, param!(0:!=NULL,!=MPI_IN_PLACE,!=MPI_BOTTOM) MSG \22Parameter is null, MPI_IN_PLACE, or MPI_BOTTOM\22, alloc!(0) MSG \22Buffer is not allocated\22 } POST { call_tag!(mpi_exit) MSG \22Missing Finalization call\22, (no! (call_tag!(request_gen,$:6)) until! (call_tag!(req_complete,$:6)) | no! (call_tag!(request_gen,$:6)) until! (call_tag!(req_complete_noidx))) MSG \22Double Request Use\22, (call_tag!(req_complete,$:6) | call_tag!(req_complete_noidx)) MSG \22Request Leak\22, (no! (read!(*0)) until! (call_tag!(req_complete,$:6)) | no! (read!(*0)) until! (call_tag!(req_complete_noidx))) MSG \22Local Data Race - Local read\22, (no! (call_tag!(buf_read,$:0)) until! (call_tag!(req_complete,$:6)) | no! (call_tag!(buf_read,$:0)) until! (call_tag!(req_complete_noidx))) MSG \22Local Data Race - Local read by call\22, (no! (write!(*0)) until! (call_tag!(req_complete,$:6)) | no! (write!(*0)) until! (call_tag!(req_complete_noidx))) MSG \22Local Data Race - Local write\22, (no! (call_tag!(buf_write,$:0)) until! (call_tag!(req_complete,$:6)) | no! (call_tag!(buf_write,$:0)) until! (call_tag!(req_complete_noidx))) MSG \22Local Data Race - Local write by call\22 } TAGS { request_gen(6), buf_write(0) }}\00", section "llvm.metadata"
@.str.24 = private unnamed_addr constant [90 x i8] c"CONTRACT{PRE { call_tag!(mpi_init) MSG \22Missing Initialization call\22 } TAGS { mpi_exit }}\00", section "llvm.metadata"
@llvm.global.annotations = appending global [9 x { ptr, ptr, ptr, i32, ptr }] [{ ptr, ptr, ptr, i32, ptr } { ptr @CoVer_AllocStack, ptr @.str.15, ptr @.str.16, i32 36, ptr null }, { ptr, ptr, ptr, i32, ptr } { ptr @CoVer_FreeStack, ptr @.str.17, ptr @.str.16, i32 37, ptr null }, { ptr, ptr, ptr, i32, ptr } { ptr @CoVer_RegisterGlobal, ptr @.str.18, ptr @.str.16, i32 39, ptr null }, { ptr, ptr, ptr, i32, ptr } { ptr @MPI_Init, ptr @.str.19, ptr @.str.16, i32 2882, ptr null }, { ptr, ptr, ptr, i32, ptr } { ptr @MPI_Comm_rank, ptr @.str.20, ptr @.str.16, i32 1130, ptr null }, { ptr, ptr, ptr, i32, ptr } { ptr @MPI_Isend, ptr @.str.21, ptr @.str.16, i32 3003, ptr null }, { ptr, ptr, ptr, i32, ptr } { ptr @MPI_Wait, ptr @.str.22, ptr @.str.16, i32 5347, ptr null }, { ptr, ptr, ptr, i32, ptr } { ptr @MPI_Irecv, ptr @.str.23, ptr @.str.16, i32 2946, ptr null }, { ptr, ptr, ptr, i32, ptr } { ptr @MPI_Finalize, ptr @.str.24, ptr @.str.16, i32 2221, ptr null }], section "llvm.metadata"
@llvm.compiler.used = appending global [13 x ptr] [ptr @ContractValueInfo_0, ptr @ContractValueInfo_1, ptr @ContractValueInfo_2, ptr @ContractValueInfo_3, ptr @ContractValueInfo_4, ptr @ContractValueInfo_5, ptr @ContractValueInfo_6, ptr @ContractValueInfo_7, ptr @ContractValueInfo_8, ptr @ContractValueInfo_9, ptr @ContractValueInfo_10, ptr @ContractValueInfo_11, ptr @ContractValueInfo_12], section "llvm.metadata"
@CONTR_TAG_STR_mpi_init = global [9 x i8] c"mpi_init\00"
@CONTR_TAG_STR_request_gen = global [12 x i8] c"request_gen\00"
@CONTR_TAG_STR_buf_read = global [9 x i8] c"buf_read\00"
@CONTR_TAG_STR_type_use = global [9 x i8] c"type_use\00"
@CONTR_TAG_STR_req_complete = global [13 x i8] c"req_complete\00"
@CONTR_TAG_STR_buf_write = global [10 x i8] c"buf_write\00"
@CONTR_TAG_STR_mpi_exit = global [9 x i8] c"mpi_exit\00"
@CONTR_TAG_ARRAY_PTRS = global [8 x ptr] [ptr @MPI_Init, ptr @MPI_Isend, ptr @MPI_Isend, ptr @MPI_Isend, ptr @MPI_Wait, ptr @MPI_Irecv, ptr @MPI_Irecv, ptr @MPI_Finalize]
@CONTR_TAG_ARRAY_TAGS = global [8 x %Tag_t] [%Tag_t { ptr @CONTR_TAG_STR_mpi_init, i32 -1 }, %Tag_t { ptr @CONTR_TAG_STR_request_gen, i32 6 }, %Tag_t { ptr @CONTR_TAG_STR_buf_read, i32 0 }, %Tag_t { ptr @CONTR_TAG_STR_type_use, i32 2 }, %Tag_t { ptr @CONTR_TAG_STR_req_complete, i32 0 }, %Tag_t { ptr @CONTR_TAG_STR_request_gen, i32 6 }, %Tag_t { ptr @CONTR_TAG_STR_buf_write, i32 0 }, %Tag_t { ptr @CONTR_TAG_STR_mpi_exit, i32 -1 }]
@"CONTR_ERROR_TYPE_Double Request Use" = global [19 x i8] c"Double Request Use\00"
@"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:20" = global [54 x i8] c"/workspace/tests/multi-error/three-buffers.buggy.c:20\00"
@"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:18" = global [54 x i8] c"/workspace/tests/multi-error/three-buffers.buggy.c:18\00"
@"CONTR_ERROR_TYPE_Local Data Race - Local write" = global [30 x i8] c"Local Data Race - Local write\00"
@"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:19" = global [54 x i8] c"/workspace/tests/multi-error/three-buffers.buggy.c:19\00"
@"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:26" = global [54 x i8] c"/workspace/tests/multi-error/three-buffers.buggy.c:26\00"
@"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:24" = global [54 x i8] c"/workspace/tests/multi-error/three-buffers.buggy.c:24\00"
@"CONTR_ERROR_TYPE_Local Data Race - Local read" = global [29 x i8] c"Local Data Race - Local read\00"
@"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:25" = global [54 x i8] c"/workspace/tests/multi-error/three-buffers.buggy.c:25\00"
@"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:30" = global [54 x i8] c"/workspace/tests/multi-error/three-buffers.buggy.c:30\00"
@"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:27" = global [54 x i8] c"/workspace/tests/multi-error/three-buffers.buggy.c:27\00"
@CONTR_LIST_REFERENCES = global [20 x %Reference_t] [%Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:20", ptr @"CONTR_ERROR_TYPE_Double Request Use" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:18", ptr @"CONTR_ERROR_TYPE_Double Request Use" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:20", ptr @"CONTR_ERROR_TYPE_Double Request Use" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:18", ptr @"CONTR_ERROR_TYPE_Double Request Use" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:19", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local write" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:18", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local write" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:19", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local write" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:18", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local write" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:26", ptr @"CONTR_ERROR_TYPE_Double Request Use" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:24", ptr @"CONTR_ERROR_TYPE_Double Request Use" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:26", ptr @"CONTR_ERROR_TYPE_Double Request Use" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:24", ptr @"CONTR_ERROR_TYPE_Double Request Use" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:25", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local read" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:24", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local read" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:30", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local read" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:26", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local read" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:27", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local write" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:26", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local write" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:27", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local write" }, %Reference_t { ptr @"CONTR_REFERENCE_/workspace/tests/multi-error/three-buffers.buggy.c:26", ptr @"CONTR_ERROR_TYPE_Local Data Race - Local write" }]
@CONTR_SCOPE_STR_ = global [11 x i8] c"Full Scope\00"
@"CONTR_MSG_alloc!(0[1_arg])" = global [17 x i8] c"alloc!(0[1_arg])\00"
@CONTR_RWOP_0 = global %RWOp_t zeroinitializer
@CONT_MATHEXPR_1 = global %MathExpr_t { i32 1, i1 true, i32 0, ptr null }
@CONTR_RWOP_2 = global %RWOp_t zeroinitializer
@CONTR_RWOP_3 = global %RWOp_t zeroinitializer
@CONT_MATHEXPR_4 = global %MathExpr_t { i32 1, i1 true, i32 0, ptr null }
@CONTR_ALLOCATOR_LIST = global [2 x %MemOpFunc_t] [%MemOpFunc_t { ptr @CoVer_AllocStack, ptr @CONTR_RWOP_0, ptr @CONT_MATHEXPR_1 }, %MemOpFunc_t { ptr @CoVer_RegisterGlobal, ptr @CONTR_RWOP_3, ptr @CONT_MATHEXPR_4 }]
@CONTR_DEALLOCATOR_LIST = global [1 x %MemOpFunc_t] [%MemOpFunc_t { ptr @CoVer_FreeStack, ptr @CONTR_RWOP_2, ptr null }]
@CONTR_ALLOCOP_5 = global %AllocOp_t { i32 0, i32 0, ptr @CONTR_ALLOCATOR_LIST, i32 2, ptr @CONTR_DEALLOCATOR_LIST, i32 1 }
@CONTR_SCOPECONDITIONS_6 = global [1 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 6, ptr @"CONTR_MSG_alloc!(0[1_arg])", ptr @CONTR_ALLOCOP_5 }]
@CONTR_SCOPE_7 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_6, i32 1, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_FUNC_STR_CoVer_AllocStack = global [17 x i8] c"CoVer_AllocStack\00"
@"CONTR_MSG_free!(0)" = global [9 x i8] c"free!(0)\00"
@UNKNOWN_8 = global ptr null
@CONTR_SCOPECONDITIONS_9 = global [1 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 7, ptr @"CONTR_MSG_free!(0)", ptr @UNKNOWN_8 }]
@CONTR_SCOPE_10 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_9, i32 1, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_FUNC_STR_CoVer_FreeStack = global [16 x i8] c"CoVer_FreeStack\00"
@CONTR_ALLOCOP_11 = global %AllocOp_t { i32 0, i32 0, ptr @CONTR_ALLOCATOR_LIST, i32 2, ptr @CONTR_DEALLOCATOR_LIST, i32 1 }
@CONTR_SCOPECONDITIONS_12 = global [1 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 6, ptr @"CONTR_MSG_alloc!(0[1_arg])", ptr @CONTR_ALLOCOP_11 }]
@CONTR_SCOPE_13 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_12, i32 1, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_FUNC_STR_CoVer_RegisterGlobal = global [21 x i8] c"CoVer_RegisterGlobal\00"
@"CONTR_MSG_Missing Finalization call" = global [26 x i8] c"Missing Finalization call\00"
@CONTR_CALLTAGOP_14 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_exit, ptr null, i32 0 }
@CONTR_SCOPECONDITIONS_15 = global [1 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Finalization call", ptr @CONTR_CALLTAGOP_14 }]
@CONTR_SCOPE_16 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_15, i32 1, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_FUNC_STR_MPI_Init = global [9 x i8] c"MPI_Init\00"
@"CONTR_MSG_Missing Initialization call" = global [28 x i8] c"Missing Initialization call\00"
@CONTR_CALLTAGOP_17 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_init, ptr null, i32 0 }
@CONTR_SCOPECONDITIONS_18 = global [1 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Initialization call", ptr @CONTR_CALLTAGOP_17 }]
@CONTR_SCOPE_19 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_18, i32 1, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_CALLTAGOP_20 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_exit, ptr null, i32 0 }
@CONTR_SCOPECONDITIONS_21 = global [1 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Finalization call", ptr @CONTR_CALLTAGOP_20 }]
@CONTR_SCOPE_22 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_21, i32 1, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_FUNC_STR_MPI_Comm_rank = global [14 x i8] c"MPI_Comm_rank\00"
@CONTR_CALLTAGOP_23 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_init, ptr null, i32 0 }
@"CONTR_MSG_Communicator is invalid" = global [24 x i8] c"Communicator is invalid\00"
@CONTR_PARAM_REQS_24 = global [3 x %ParamReq_t] [%ParamReq_t { i32 5, ptr @ompi_mpi_comm_world, i1 false, i1 false }, %ParamReq_t zeroinitializer, %ParamReq_t { i32 0, ptr @ompi_mpi_comm_null, i1 false, i1 false }]
@CONTR_PARAMOP_25 = global %ParamOp_t { i32 5, ptr @CONTR_PARAM_REQS_24, i32 3, i1 false }
@"CONTR_MSG_Parameter is null, MPI_IN_PLACE, or MPI_BOTTOM" = global [47 x i8] c"Parameter is null, MPI_IN_PLACE, or MPI_BOTTOM\00"
@CONTR_PARAM_REQS_26 = global [3 x %ParamReq_t] [%ParamReq_t zeroinitializer, %ParamReq_t { i32 0, ptr inttoptr (i64 1 to ptr), i1 false, i1 false }, %ParamReq_t zeroinitializer]
@CONTR_PARAMOP_27 = global %ParamOp_t { i32 0, ptr @CONTR_PARAM_REQS_26, i32 3, i1 false }
@"CONTR_MSG_Buffer is not allocated" = global [24 x i8] c"Buffer is not allocated\00"
@CONTR_ALLOCOP_28 = global %AllocOp_t { i32 0, i32 0, ptr @CONTR_ALLOCATOR_LIST, i32 2, ptr @CONTR_DEALLOCATOR_LIST, i32 1 }
@"CONTR_MSG_Tag is invalid" = global [15 x i8] c"Tag is invalid\00"
@CONTR_PARAM_REQS_29 = global [2 x %ParamReq_t] [%ParamReq_t { i32 0, ptr inttoptr (i64 -1 to ptr), i1 false, i1 false }, %ParamReq_t { i32 2, ptr null, i1 false, i1 false }]
@CONTR_PARAMOP_30 = global %ParamOp_t { i32 4, ptr @CONTR_PARAM_REQS_29, i32 2, i1 false }
@CONTR_SCOPECONDITIONS_31 = global [5 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Initialization call", ptr @CONTR_CALLTAGOP_23 }, %ContractFormula_t { ptr null, i32 0, i32 11, ptr @"CONTR_MSG_Communicator is invalid", ptr @CONTR_PARAMOP_25 }, %ContractFormula_t { ptr null, i32 0, i32 11, ptr @"CONTR_MSG_Parameter is null, MPI_IN_PLACE, or MPI_BOTTOM", ptr @CONTR_PARAMOP_27 }, %ContractFormula_t { ptr null, i32 0, i32 6, ptr @"CONTR_MSG_Buffer is not allocated", ptr @CONTR_ALLOCOP_28 }, %ContractFormula_t { ptr null, i32 0, i32 11, ptr @"CONTR_MSG_Tag is invalid", ptr @CONTR_PARAMOP_30 }]
@CONTR_SCOPE_32 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_31, i32 5, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_CALLTAGOP_33 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_exit, ptr null, i32 0 }
@"CONTR_MSG_Double Request Use" = global [19 x i8] c"Double Request Use\00"
@"CONTR_MSG_no!(call_tag!(request_gen,$:6))until!(call_tag!(req_complete,$:6))" = global [67 x i8] c"no!(call_tag!(request_gen,$:6))until!(call_tag!(req_complete,$:6))\00"
@CONTR_PARAMLIST_34 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_35 = global %CallTagOp_t { ptr @CONTR_TAG_STR_request_gen, ptr @CONTR_PARAMLIST_34, i32 1 }
@CONTR_PARAMLIST_36 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_37 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_36, i32 1 }
@CONTR_RELEASE_38 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_37, i32 9, ptr @CONTR_CALLTAGOP_35, i32 9 }
@"CONTR_MSG_no!(call_tag!(request_gen,$:6))until!(call_tag!(req_complete_noidx))" = global [69 x i8] c"no!(call_tag!(request_gen,$:6))until!(call_tag!(req_complete_noidx))\00"
@CONTR_PARAMLIST_39 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_40 = global %CallTagOp_t { ptr @CONTR_TAG_STR_request_gen, ptr @CONTR_PARAMLIST_39, i32 1 }
@CONTR_TAG_STR_req_complete_noidx = global [19 x i8] c"req_complete_noidx\00"
@CONTR_CALLTAGOP_41 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTR_RELEASE_42 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_41, i32 9, ptr @CONTR_CALLTAGOP_40, i32 9 }
@CONTRACT_CHILDREN_43 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(request_gen,$:6))until!(call_tag!(req_complete,$:6))", ptr @CONTR_RELEASE_38 }, %ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(request_gen,$:6))until!(call_tag!(req_complete_noidx))", ptr @CONTR_RELEASE_42 }]
@"CONTR_MSG_Request Leak" = global [13 x i8] c"Request Leak\00"
@"CONTR_MSG_call_tag!(req_complete,$:6)" = global [28 x i8] c"call_tag!(req_complete,$:6)\00"
@CONTR_PARAMLIST_44 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_45 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_44, i32 1 }
@"CONTR_MSG_call_tag!(req_complete_noidx)" = global [30 x i8] c"call_tag!(req_complete_noidx)\00"
@CONTR_CALLTAGOP_46 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTRACT_CHILDREN_47 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_call_tag!(req_complete,$:6)", ptr @CONTR_CALLTAGOP_45 }, %ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_call_tag!(req_complete_noidx)", ptr @CONTR_CALLTAGOP_46 }]
@"CONTR_MSG_Local Data Race - Local write" = global [30 x i8] c"Local Data Race - Local write\00"
@"CONTR_MSG_no!(write!(*0))until!(call_tag!(req_complete,$:6))" = global [51 x i8] c"no!(write!(*0))until!(call_tag!(req_complete,$:6))\00"
@CONTR_RWOP_48 = global %RWOp_t { i32 0, i32 1, i1 true }
@CONTR_PARAMLIST_49 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_50 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_49, i32 1 }
@CONTR_RELEASE_51 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_50, i32 9, ptr @CONTR_RWOP_48, i32 5 }
@"CONTR_MSG_no!(write!(*0))until!(call_tag!(req_complete_noidx))" = global [53 x i8] c"no!(write!(*0))until!(call_tag!(req_complete_noidx))\00"
@CONTR_RWOP_52 = global %RWOp_t { i32 0, i32 1, i1 true }
@CONTR_CALLTAGOP_53 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTR_RELEASE_54 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_53, i32 9, ptr @CONTR_RWOP_52, i32 5 }
@CONTRACT_CHILDREN_55 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(write!(*0))until!(call_tag!(req_complete,$:6))", ptr @CONTR_RELEASE_51 }, %ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(write!(*0))until!(call_tag!(req_complete_noidx))", ptr @CONTR_RELEASE_54 }]
@"CONTR_MSG_Local Data Race - Local write by call" = global [38 x i8] c"Local Data Race - Local write by call\00"
@"CONTR_MSG_no!(call_tag!(buf_write,$:0))until!(call_tag!(req_complete,$:6))" = global [65 x i8] c"no!(call_tag!(buf_write,$:0))until!(call_tag!(req_complete,$:6))\00"
@CONTR_PARAMLIST_56 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 0, i32 0 }]
@CONTR_CALLTAGOP_57 = global %CallTagOp_t { ptr @CONTR_TAG_STR_buf_write, ptr @CONTR_PARAMLIST_56, i32 1 }
@CONTR_PARAMLIST_58 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_59 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_58, i32 1 }
@CONTR_RELEASE_60 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_59, i32 9, ptr @CONTR_CALLTAGOP_57, i32 9 }
@"CONTR_MSG_no!(call_tag!(buf_write,$:0))until!(call_tag!(req_complete_noidx))" = global [67 x i8] c"no!(call_tag!(buf_write,$:0))until!(call_tag!(req_complete_noidx))\00"
@CONTR_PARAMLIST_61 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 0, i32 0 }]
@CONTR_CALLTAGOP_62 = global %CallTagOp_t { ptr @CONTR_TAG_STR_buf_write, ptr @CONTR_PARAMLIST_61, i32 1 }
@CONTR_CALLTAGOP_63 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTR_RELEASE_64 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_63, i32 9, ptr @CONTR_CALLTAGOP_62, i32 9 }
@CONTRACT_CHILDREN_65 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(buf_write,$:0))until!(call_tag!(req_complete,$:6))", ptr @CONTR_RELEASE_60 }, %ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(buf_write,$:0))until!(call_tag!(req_complete_noidx))", ptr @CONTR_RELEASE_64 }]
@CONTR_SCOPECONDITIONS_66 = global [5 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Finalization call", ptr @CONTR_CALLTAGOP_33 }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_43, i32 2, i32 1, ptr @"CONTR_MSG_Double Request Use", ptr null }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_47, i32 2, i32 1, ptr @"CONTR_MSG_Request Leak", ptr null }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_55, i32 2, i32 1, ptr @"CONTR_MSG_Local Data Race - Local write", ptr null }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_65, i32 2, i32 1, ptr @"CONTR_MSG_Local Data Race - Local write by call", ptr null }]
@CONTR_SCOPE_67 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_66, i32 5, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_FUNC_STR_MPI_Isend = global [10 x i8] c"MPI_Isend\00"
@CONTR_CALLTAGOP_68 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_init, ptr null, i32 0 }
@"CONTR_MSG_Unmatched Wait" = global [15 x i8] c"Unmatched Wait\00"
@CONTR_PARAMLIST_69 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 0, i32 0 }]
@CONTR_CALLTAGOP_70 = global %CallTagOp_t { ptr @CONTR_TAG_STR_request_gen, ptr @CONTR_PARAMLIST_69, i32 1 }
@"CONTR_MSG_Status is invalid" = global [18 x i8] c"Status is invalid\00"
@CONTR_PARAM_REQS_71 = global [3 x %ParamReq_t] [%ParamReq_t { i32 5, ptr null, i1 false, i1 false }, %ParamReq_t zeroinitializer, %ParamReq_t zeroinitializer]
@CONTR_PARAMOP_72 = global %ParamOp_t { i32 1, ptr @CONTR_PARAM_REQS_71, i32 3, i1 false }
@CONTR_SCOPECONDITIONS_73 = global [3 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Initialization call", ptr @CONTR_CALLTAGOP_68 }, %ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Unmatched Wait", ptr @CONTR_CALLTAGOP_70 }, %ContractFormula_t { ptr null, i32 0, i32 11, ptr @"CONTR_MSG_Status is invalid", ptr @CONTR_PARAMOP_72 }]
@CONTR_SCOPE_74 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_73, i32 3, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_CALLTAGOP_75 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_exit, ptr null, i32 0 }
@CONTR_SCOPECONDITIONS_76 = global [1 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Finalization call", ptr @CONTR_CALLTAGOP_75 }]
@CONTR_SCOPE_77 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_76, i32 1, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_FUNC_STR_MPI_Wait = global [9 x i8] c"MPI_Wait\00"
@CONTR_CALLTAGOP_78 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_init, ptr null, i32 0 }
@CONTR_PARAM_REQS_79 = global [3 x %ParamReq_t] [%ParamReq_t { i32 5, ptr @ompi_mpi_comm_world, i1 false, i1 false }, %ParamReq_t zeroinitializer, %ParamReq_t { i32 0, ptr @ompi_mpi_comm_null, i1 false, i1 false }]
@CONTR_PARAMOP_80 = global %ParamOp_t { i32 5, ptr @CONTR_PARAM_REQS_79, i32 3, i1 false }
@CONTR_PARAM_REQS_81 = global [3 x %ParamReq_t] [%ParamReq_t zeroinitializer, %ParamReq_t { i32 0, ptr inttoptr (i64 1 to ptr), i1 false, i1 false }, %ParamReq_t zeroinitializer]
@CONTR_PARAMOP_82 = global %ParamOp_t { i32 0, ptr @CONTR_PARAM_REQS_81, i32 3, i1 false }
@CONTR_ALLOCOP_83 = global %AllocOp_t { i32 0, i32 0, ptr @CONTR_ALLOCATOR_LIST, i32 2, ptr @CONTR_DEALLOCATOR_LIST, i32 1 }
@CONTR_SCOPECONDITIONS_84 = global [4 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Initialization call", ptr @CONTR_CALLTAGOP_78 }, %ContractFormula_t { ptr null, i32 0, i32 11, ptr @"CONTR_MSG_Communicator is invalid", ptr @CONTR_PARAMOP_80 }, %ContractFormula_t { ptr null, i32 0, i32 11, ptr @"CONTR_MSG_Parameter is null, MPI_IN_PLACE, or MPI_BOTTOM", ptr @CONTR_PARAMOP_82 }, %ContractFormula_t { ptr null, i32 0, i32 6, ptr @"CONTR_MSG_Buffer is not allocated", ptr @CONTR_ALLOCOP_83 }]
@CONTR_SCOPE_85 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_84, i32 4, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_CALLTAGOP_86 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_exit, ptr null, i32 0 }
@CONTR_PARAMLIST_87 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_88 = global %CallTagOp_t { ptr @CONTR_TAG_STR_request_gen, ptr @CONTR_PARAMLIST_87, i32 1 }
@CONTR_PARAMLIST_89 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_90 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_89, i32 1 }
@CONTR_RELEASE_91 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_90, i32 9, ptr @CONTR_CALLTAGOP_88, i32 9 }
@CONTR_PARAMLIST_92 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_93 = global %CallTagOp_t { ptr @CONTR_TAG_STR_request_gen, ptr @CONTR_PARAMLIST_92, i32 1 }
@CONTR_CALLTAGOP_94 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTR_RELEASE_95 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_94, i32 9, ptr @CONTR_CALLTAGOP_93, i32 9 }
@CONTRACT_CHILDREN_96 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(request_gen,$:6))until!(call_tag!(req_complete,$:6))", ptr @CONTR_RELEASE_91 }, %ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(request_gen,$:6))until!(call_tag!(req_complete_noidx))", ptr @CONTR_RELEASE_95 }]
@CONTR_PARAMLIST_97 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_98 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_97, i32 1 }
@CONTR_CALLTAGOP_99 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTRACT_CHILDREN_100 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_call_tag!(req_complete,$:6)", ptr @CONTR_CALLTAGOP_98 }, %ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_call_tag!(req_complete_noidx)", ptr @CONTR_CALLTAGOP_99 }]
@"CONTR_MSG_Local Data Race - Local read" = global [29 x i8] c"Local Data Race - Local read\00"
@"CONTR_MSG_no!(read!(*0))until!(call_tag!(req_complete,$:6))" = global [50 x i8] c"no!(read!(*0))until!(call_tag!(req_complete,$:6))\00"
@CONTR_RWOP_101 = global %RWOp_t { i32 0, i32 1, i1 false }
@CONTR_PARAMLIST_102 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_103 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_102, i32 1 }
@CONTR_RELEASE_104 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_103, i32 9, ptr @CONTR_RWOP_101, i32 4 }
@"CONTR_MSG_no!(read!(*0))until!(call_tag!(req_complete_noidx))" = global [52 x i8] c"no!(read!(*0))until!(call_tag!(req_complete_noidx))\00"
@CONTR_RWOP_105 = global %RWOp_t { i32 0, i32 1, i1 false }
@CONTR_CALLTAGOP_106 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTR_RELEASE_107 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_106, i32 9, ptr @CONTR_RWOP_105, i32 4 }
@CONTRACT_CHILDREN_108 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(read!(*0))until!(call_tag!(req_complete,$:6))", ptr @CONTR_RELEASE_104 }, %ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(read!(*0))until!(call_tag!(req_complete_noidx))", ptr @CONTR_RELEASE_107 }]
@"CONTR_MSG_Local Data Race - Local read by call" = global [37 x i8] c"Local Data Race - Local read by call\00"
@"CONTR_MSG_no!(call_tag!(buf_read,$:0))until!(call_tag!(req_complete,$:6))" = global [64 x i8] c"no!(call_tag!(buf_read,$:0))until!(call_tag!(req_complete,$:6))\00"
@CONTR_PARAMLIST_109 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 0, i32 0 }]
@CONTR_CALLTAGOP_110 = global %CallTagOp_t { ptr @CONTR_TAG_STR_buf_read, ptr @CONTR_PARAMLIST_109, i32 1 }
@CONTR_PARAMLIST_111 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_112 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_111, i32 1 }
@CONTR_RELEASE_113 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_112, i32 9, ptr @CONTR_CALLTAGOP_110, i32 9 }
@"CONTR_MSG_no!(call_tag!(buf_read,$:0))until!(call_tag!(req_complete_noidx))" = global [66 x i8] c"no!(call_tag!(buf_read,$:0))until!(call_tag!(req_complete_noidx))\00"
@CONTR_PARAMLIST_114 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 0, i32 0 }]
@CONTR_CALLTAGOP_115 = global %CallTagOp_t { ptr @CONTR_TAG_STR_buf_read, ptr @CONTR_PARAMLIST_114, i32 1 }
@CONTR_CALLTAGOP_116 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTR_RELEASE_117 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_116, i32 9, ptr @CONTR_CALLTAGOP_115, i32 9 }
@CONTRACT_CHILDREN_118 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(buf_read,$:0))until!(call_tag!(req_complete,$:6))", ptr @CONTR_RELEASE_113 }, %ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(buf_read,$:0))until!(call_tag!(req_complete_noidx))", ptr @CONTR_RELEASE_117 }]
@CONTR_RWOP_119 = global %RWOp_t { i32 0, i32 1, i1 true }
@CONTR_PARAMLIST_120 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_121 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_120, i32 1 }
@CONTR_RELEASE_122 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_121, i32 9, ptr @CONTR_RWOP_119, i32 5 }
@CONTR_RWOP_123 = global %RWOp_t { i32 0, i32 1, i1 true }
@CONTR_CALLTAGOP_124 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTR_RELEASE_125 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_124, i32 9, ptr @CONTR_RWOP_123, i32 5 }
@CONTRACT_CHILDREN_126 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(write!(*0))until!(call_tag!(req_complete,$:6))", ptr @CONTR_RELEASE_122 }, %ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(write!(*0))until!(call_tag!(req_complete_noidx))", ptr @CONTR_RELEASE_125 }]
@CONTR_PARAMLIST_127 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 0, i32 0 }]
@CONTR_CALLTAGOP_128 = global %CallTagOp_t { ptr @CONTR_TAG_STR_buf_write, ptr @CONTR_PARAMLIST_127, i32 1 }
@CONTR_PARAMLIST_129 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 6, i32 0 }]
@CONTR_CALLTAGOP_130 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete, ptr @CONTR_PARAMLIST_129, i32 1 }
@CONTR_RELEASE_131 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_130, i32 9, ptr @CONTR_CALLTAGOP_128, i32 9 }
@CONTR_PARAMLIST_132 = global [1 x %CallParam_t] [%CallParam_t { i32 -1, i1 true, i32 0, i32 0 }]
@CONTR_CALLTAGOP_133 = global %CallTagOp_t { ptr @CONTR_TAG_STR_buf_write, ptr @CONTR_PARAMLIST_132, i32 1 }
@CONTR_CALLTAGOP_134 = global %CallTagOp_t { ptr @CONTR_TAG_STR_req_complete_noidx, ptr null, i32 0 }
@CONTR_RELEASE_135 = global %ReleaseOp_t { ptr @CONTR_CALLTAGOP_134, i32 9, ptr @CONTR_CALLTAGOP_133, i32 9 }
@CONTRACT_CHILDREN_136 = global [2 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(buf_write,$:0))until!(call_tag!(req_complete,$:6))", ptr @CONTR_RELEASE_131 }, %ContractFormula_t { ptr null, i32 0, i32 10, ptr @"CONTR_MSG_no!(call_tag!(buf_write,$:0))until!(call_tag!(req_complete_noidx))", ptr @CONTR_RELEASE_135 }]
@CONTR_SCOPECONDITIONS_137 = global [7 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Finalization call", ptr @CONTR_CALLTAGOP_86 }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_96, i32 2, i32 1, ptr @"CONTR_MSG_Double Request Use", ptr null }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_100, i32 2, i32 1, ptr @"CONTR_MSG_Request Leak", ptr null }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_108, i32 2, i32 1, ptr @"CONTR_MSG_Local Data Race - Local read", ptr null }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_118, i32 2, i32 1, ptr @"CONTR_MSG_Local Data Race - Local read by call", ptr null }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_126, i32 2, i32 1, ptr @"CONTR_MSG_Local Data Race - Local write", ptr null }, %ContractFormula_t { ptr @CONTRACT_CHILDREN_136, i32 2, i32 1, ptr @"CONTR_MSG_Local Data Race - Local write by call", ptr null }]
@CONTR_SCOPE_138 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_137, i32 7, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_FUNC_STR_MPI_Irecv = global [10 x i8] c"MPI_Irecv\00"
@CONTR_CALLTAGOP_139 = global %CallTagOp_t { ptr @CONTR_TAG_STR_mpi_init, ptr null, i32 0 }
@CONTR_SCOPECONDITIONS_140 = global [1 x %ContractFormula_t] [%ContractFormula_t { ptr null, i32 0, i32 9, ptr @"CONTR_MSG_Missing Initialization call", ptr @CONTR_CALLTAGOP_139 }]
@CONTR_SCOPE_141 = global %ContractFormula_t { ptr @CONTR_SCOPECONDITIONS_140, i32 1, i32 0, ptr @CONTR_SCOPE_STR_, ptr null }
@CONTR_FUNC_STR_MPI_Finalize = global [13 x i8] c"MPI_Finalize\00"
@CONTR_LIST_CONTRACTS = global [9 x %Contract_t] [%Contract_t { ptr null, ptr @CONTR_SCOPE_7, ptr @CoVer_AllocStack, ptr @CONTR_FUNC_STR_CoVer_AllocStack }, %Contract_t { ptr null, ptr @CONTR_SCOPE_10, ptr @CoVer_FreeStack, ptr @CONTR_FUNC_STR_CoVer_FreeStack }, %Contract_t { ptr null, ptr @CONTR_SCOPE_13, ptr @CoVer_RegisterGlobal, ptr @CONTR_FUNC_STR_CoVer_RegisterGlobal }, %Contract_t { ptr null, ptr @CONTR_SCOPE_16, ptr @MPI_Init, ptr @CONTR_FUNC_STR_MPI_Init }, %Contract_t { ptr @CONTR_SCOPE_19, ptr @CONTR_SCOPE_22, ptr @MPI_Comm_rank, ptr @CONTR_FUNC_STR_MPI_Comm_rank }, %Contract_t { ptr @CONTR_SCOPE_32, ptr @CONTR_SCOPE_67, ptr @MPI_Isend, ptr @CONTR_FUNC_STR_MPI_Isend }, %Contract_t { ptr @CONTR_SCOPE_74, ptr @CONTR_SCOPE_77, ptr @MPI_Wait, ptr @CONTR_FUNC_STR_MPI_Wait }, %Contract_t { ptr @CONTR_SCOPE_85, ptr @CONTR_SCOPE_138, ptr @MPI_Irecv, ptr @CONTR_FUNC_STR_MPI_Irecv }, %Contract_t { ptr @CONTR_SCOPE_141, ptr null, ptr @MPI_Finalize, ptr @CONTR_FUNC_STR_MPI_Finalize }]
@CONTR_DB = global %ContractDB_t { ptr @CONTR_LIST_CONTRACTS, i32 9, %TagsMap_t { ptr @CONTR_TAG_ARRAY_PTRS, ptr @CONTR_TAG_ARRAY_TAGS, i32 8 }, ptr @CONTR_LIST_REFERENCES, i32 20 }

; Function Attrs: nounwind uwtable
define i32 @main(i32 noundef %0, ptr noundef %1) #0 !dbg !132 {
  %argv_ptr = alloca ptr, align 8
  %argc_ptr = alloca i32, align 4
  store i32 %0, ptr %argc_ptr, align 4
  store ptr %1, ptr %argv_ptr, align 8
  call void @PPDCV_Initialize(ptr %argc_ptr, ptr %argv_ptr, ptr @CONTR_DB)
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca [2 x ptr], align 16
  %base_ptr = call ptr @llvm.frameaddress.p0(i32 0)
  %stack_ptr = call ptr @llvm.stacksave.p0()
  %base_int = ptrtoint ptr %base_ptr to i64
  %stack_int = ptrtoint ptr %stack_ptr to i64
  %stack_size = sub i64 %base_int, %stack_int
  %11 = inttoptr i64 %stack_size to ptr
  %12 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 false, ptr @CoVer_AllocStack, i32 0, i32 2, i32 16448, ptr %stack_ptr, i32 16448, ptr %11)
  call void @PPDCV_MemWCallback(i1 false, ptr %3)
  store i32 %0, ptr %3, align 4
    #dbg_declare(ptr %3, !138, !DIExpression(), !139)
  call void @PPDCV_MemWCallback(i1 false, ptr %4)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !140, !DIExpression(), !141)
    #dbg_declare(ptr %5, !142, !DIExpression(), !143)
    #dbg_declare(ptr %6, !144, !DIExpression(), !145)
  call void @PPDCV_MemWCallback(i1 false, ptr %6), !dbg !145
  store i32 1, ptr %6, align 4, !dbg !145
    #dbg_declare(ptr %7, !146, !DIExpression(), !147)
  call void @PPDCV_MemWCallback(i1 false, ptr %7), !dbg !147
  store i32 2, ptr %7, align 4, !dbg !147
    #dbg_declare(ptr %8, !148, !DIExpression(), !149)
  call void @PPDCV_MemWCallback(i1 false, ptr %8), !dbg !149
  store i32 0, ptr %8, align 4, !dbg !149
    #dbg_declare(ptr %9, !150, !DIExpression(), !151)
  call void @PPDCV_MemWCallback(i1 false, ptr %9), !dbg !151
  store i32 0, ptr %9, align 4, !dbg !151
    #dbg_declare(ptr %10, !152, !DIExpression(), !159)
  %13 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 false, ptr @MPI_Init, i32 32, i32 2, i32 16448, ptr %3, i32 16448, ptr %4), !dbg !160
  %14 = ptrtoint ptr %13 to i32, !dbg !160
  %15 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 false, ptr @MPI_Comm_rank, i32 32, i32 2, i32 16448, ptr @ompi_mpi_comm_world, i32 16448, ptr %5), !dbg !161
  %16 = ptrtoint ptr %15 to i32, !dbg !161
  call void @PPDCV_MemRCallback(i1 false, ptr %5), !dbg !162
  %17 = load i32, ptr %5, align 4, !dbg !162
  %18 = icmp eq i32 %17, 0, !dbg !164
  br i1 %18, label %19, label %38, !dbg !164

19:                                               ; preds = %2
  %20 = getelementptr inbounds [2 x ptr], ptr %10, i64 0, i64 0, !dbg !165
  %21 = inttoptr i32 1 to ptr
  %22 = inttoptr i32 1 to ptr
  %23 = inttoptr i32 0 to ptr
  %24 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 true, ptr @MPI_Isend, i32 32, i32 7, i32 16448, ptr %6, i32 8224, ptr %21, i32 16448, ptr @ompi_mpi_int, i32 8224, ptr %22, i32 8224, ptr %23, i32 16448, ptr @ompi_mpi_comm_world, i32 16448, ptr %20), !dbg !167
  %25 = ptrtoint ptr %24 to i32, !dbg !167
  call void @PPDCV_MemWCallback(i1 true, ptr %6), !dbg !168
  store i32 10, ptr %6, align 4, !dbg !168
  %26 = getelementptr inbounds [2 x ptr], ptr %10, i64 0, i64 1, !dbg !169
  %27 = inttoptr i32 1 to ptr
  %28 = inttoptr i32 1 to ptr
  %29 = inttoptr i32 1 to ptr
  %30 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 true, ptr @MPI_Isend, i32 32, i32 7, i32 16448, ptr %7, i32 8224, ptr %27, i32 16448, ptr @ompi_mpi_int, i32 8224, ptr %28, i32 8224, ptr %29, i32 16448, ptr @ompi_mpi_comm_world, i32 16448, ptr %26), !dbg !170
  %31 = ptrtoint ptr %30 to i32, !dbg !170
  %32 = getelementptr inbounds [2 x ptr], ptr %10, i64 0, i64 0, !dbg !171
  %33 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 false, ptr @MPI_Wait, i32 32, i32 2, i32 16448, ptr %32, i32 16448, ptr null), !dbg !172
  %34 = ptrtoint ptr %33 to i32, !dbg !172
  %35 = getelementptr inbounds [2 x ptr], ptr %10, i64 0, i64 1, !dbg !173
  %36 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 false, ptr @MPI_Wait, i32 32, i32 2, i32 16448, ptr %35, i32 16448, ptr null), !dbg !174
  %37 = ptrtoint ptr %36 to i32, !dbg !174
  br label %66, !dbg !175

38:                                               ; preds = %2
  call void @PPDCV_MemRCallback(i1 false, ptr %5), !dbg !176
  %39 = load i32, ptr %5, align 4, !dbg !176
  %40 = icmp eq i32 %39, 1, !dbg !178
  br i1 %40, label %41, label %65, !dbg !178

41:                                               ; preds = %38
  %42 = getelementptr inbounds [2 x ptr], ptr %10, i64 0, i64 0, !dbg !179
  %43 = inttoptr i32 1 to ptr
  %44 = inttoptr i32 0 to ptr
  %45 = inttoptr i32 0 to ptr
  %46 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 true, ptr @MPI_Irecv, i32 32, i32 7, i32 16448, ptr %8, i32 8224, ptr %43, i32 16448, ptr @ompi_mpi_int, i32 8224, ptr %44, i32 8224, ptr %45, i32 16448, ptr @ompi_mpi_comm_world, i32 16448, ptr %42), !dbg !181
  %47 = ptrtoint ptr %46 to i32, !dbg !181
  call void @PPDCV_MemRCallback(i1 true, ptr %8), !dbg !182
  %48 = load i32, ptr %8, align 4, !dbg !182
  %49 = call i32 (ptr, ...) @printf(ptr noundef @.str.13, i32 noundef %48), !dbg !183
  %50 = getelementptr inbounds [2 x ptr], ptr %10, i64 0, i64 1, !dbg !184
  %51 = inttoptr i32 1 to ptr
  %52 = inttoptr i32 0 to ptr
  %53 = inttoptr i32 1 to ptr
  %54 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 true, ptr @MPI_Irecv, i32 32, i32 7, i32 16448, ptr %9, i32 8224, ptr %51, i32 16448, ptr @ompi_mpi_int, i32 8224, ptr %52, i32 8224, ptr %53, i32 16448, ptr @ompi_mpi_comm_world, i32 16448, ptr %50), !dbg !185
  %55 = ptrtoint ptr %54 to i32, !dbg !185
  call void @PPDCV_MemWCallback(i1 true, ptr %9), !dbg !186
  store i32 5, ptr %9, align 4, !dbg !186
  %56 = getelementptr inbounds [2 x ptr], ptr %10, i64 0, i64 0, !dbg !187
  %57 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 false, ptr @MPI_Wait, i32 32, i32 2, i32 16448, ptr %56, i32 16448, ptr null), !dbg !188
  %58 = ptrtoint ptr %57 to i32, !dbg !188
  %59 = getelementptr inbounds [2 x ptr], ptr %10, i64 0, i64 1, !dbg !189
  %60 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 false, ptr @MPI_Wait, i32 32, i32 2, i32 16448, ptr %59, i32 16448, ptr null), !dbg !190
  %61 = ptrtoint ptr %60 to i32, !dbg !190
  call void @PPDCV_MemRCallback(i1 false, ptr %8), !dbg !191
  %62 = load i32, ptr %8, align 4, !dbg !191
  call void @PPDCV_MemRCallback(i1 true, ptr %9), !dbg !192
  %63 = load i32, ptr %9, align 4, !dbg !192
  %64 = call i32 (ptr, ...) @printf(ptr noundef @.str.14, i32 noundef %62, i32 noundef %63), !dbg !193
  br label %65, !dbg !194

65:                                               ; preds = %41, %38
  br label %66

66:                                               ; preds = %65, %19
  %67 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 false, ptr @MPI_Finalize, i32 32, i32 0), !dbg !195
  %68 = ptrtoint ptr %67 to i32, !dbg !195
  %69 = call ptr (i1, ptr, i32, i32, ...) @PPDCV_FunctionCallback(i1 false, ptr @CoVer_FreeStack, i32 0, i32 1, i32 16448, ptr %stack_ptr), !dbg !196
  ret i32 0, !dbg !196
}

declare i32 @MPI_Init(ptr noundef, ptr noundef) #1

declare i32 @MPI_Comm_rank(ptr noundef, ptr noundef) #1

declare i32 @MPI_Isend(ptr noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef) #1

declare i32 @MPI_Wait(ptr noundef, ptr noundef) #1

declare i32 @MPI_Irecv(ptr noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef) #1

declare i32 @printf(ptr noundef, ...) #1

declare i32 @MPI_Finalize() #1

; Function Attrs: nocallback nounwind willreturn
declare !dbg !197 void @CoVer_AllocStack(ptr, i64) #2

; Function Attrs: nocallback nounwind willreturn
declare !dbg !202 void @CoVer_FreeStack(ptr) #2

; Function Attrs: nocallback nounwind willreturn
declare !dbg !205 void @CoVer_RegisterGlobal(ptr, i64) #2

; Function Attrs: nocallback nounwind willreturn
declare !dbg !206 i32 @CoVer_FPointerAllocate(ptr, i64, i32, ...) #2

; Function Attrs: nocallback nounwind willreturn
declare !dbg !210 i32 @CoVer_FPointerDeallocate(ptr, i1, ptr, ptr, i32) #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn
declare ptr @llvm.stacksave.p0() #4

; Function Attrs: nocallback nounwind willreturn
declare extern_weak ptr @PPDCV_FunctionCallback(i1, ptr, i32, i32, ...) #2

; Function Attrs: nocallback nounwind willreturn
declare extern_weak void @PPDCV_MemRCallback(i1, ptr) #2

; Function Attrs: nocallback nounwind willreturn
declare extern_weak void @PPDCV_MemWCallback(i1, ptr) #2

; Function Attrs: nocallback nounwind willreturn
declare extern_weak void @PPDCV_Initialize(ptr, ptr, ptr) #2

attributes #0 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nocallback nounwind willreturn }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind willreturn }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!125, !126, !127, !128, !129, !130}
!llvm.ident = !{!131}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 14, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "/opt/cover/include/mpi_contracts.h", directory: "", checksumkind: CSK_MD5, checksum: "08913dc333b91cf984a3d7265c2b680c")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 5)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "ContractValueInfo_0", scope: !9, file: !2, line: 14, type: !41, isLocal: true, isDefinition: true)
!9 = distinct !DICompileUnit(language: DW_LANG_C11, file: !10, producer: "Ubuntu clang version 22.1.8 (++20260714015917+ca7933e47d3a-1~exp1~20260714135927.17)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !11, globals: !33, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/workspace/tests/multi-error/three-buffers.buggy.c", directory: "/workspace", checksumkind: CSK_MD5, checksum: "c851cff1def539b4e81fc3c604a2a4fe")
!11 = !{!12, !13, !17, !20}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "MPI_Comm", file: !14, line: 468, baseType: !15)
!14 = !DIFile(filename: "/usr/include/mpi.h", directory: "", checksumkind: CSK_MD5, checksum: "b5e12a4bb1dbf2cbd955d4636e6e9b89")
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DICompositeType(tag: DW_TAG_structure_type, name: "ompi_communicator_t", file: !14, line: 468, flags: DIFlagFwdDecl)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "MPI_Datatype", file: !14, line: 469, baseType: !18)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DICompositeType(tag: DW_TAG_structure_type, name: "ompi_datatype_t", file: !14, line: 469, flags: DIFlagFwdDecl)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "MPI_Status", file: !14, line: 477, baseType: !22)
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ompi_status_public_t", file: !14, line: 491, size: 192, elements: !23)
!23 = !{!24, !26, !27, !28, !29}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "MPI_SOURCE", scope: !22, file: !14, line: 494, baseType: !25, size: 32)
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "MPI_TAG", scope: !22, file: !14, line: 495, baseType: !25, size: 32, offset: 32)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "MPI_ERROR", scope: !22, file: !14, line: 496, baseType: !25, size: 32, offset: 64)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "_cancelled", scope: !22, file: !14, line: 501, baseType: !25, size: 32, offset: 96)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "_ucount", scope: !22, file: !14, line: 502, baseType: !30, size: 64, offset: 128)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !31, line: 18, baseType: !32)
!31 = !DIFile(filename: "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!32 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!33 = !{!0, !7, !34, !39, !49, !54, !56, !61, !63, !68, !70, !75, !77, !82, !84, !86, !88, !90, !92, !94, !96, !101, !103, !108, !110, !112, !114, !120}
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !2, line: 15, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 11)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "ContractValueInfo_1", scope: !9, file: !2, line: 15, type: !41, isLocal: true, isDefinition: true)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "ContractValuePair_t", file: !42, line: 20, baseType: !43)
!42 = !DIFile(filename: "/opt/cover/include/Contracts.h", directory: "", checksumkind: CSK_MD5, checksum: "3bcacd0b1d56ffe2909ee08041374d19")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ContractValuePair", file: !42, line: 17, size: 128, elements: !44)
!44 = !{!45, !48}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !43, file: !42, line: 18, baseType: !46, size: 64)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!47 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !43, file: !42, line: 19, baseType: !12, size: 64, offset: 64)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !2, line: 16, type: !51, isLocal: true, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 14)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "ContractValueInfo_2", scope: !9, file: !2, line: 16, type: !41, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !2, line: 17, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 15)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "ContractValueInfo_3", scope: !9, file: !2, line: 17, type: !41, isLocal: true, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !2, line: 18, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 12)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "ContractValueInfo_4", scope: !9, file: !2, line: 18, type: !41, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !2, line: 19, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 104, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 13)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(name: "ContractValueInfo_5", scope: !9, file: !2, line: 19, type: !41, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !2, line: 20, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 17)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(name: "ContractValueInfo_6", scope: !9, file: !2, line: 20, type: !41, isLocal: true, isDefinition: true)
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(scope: null, file: !2, line: 21, type: !65, isLocal: true, isDefinition: true)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(name: "ContractValueInfo_7", scope: !9, file: !2, line: 21, type: !41, isLocal: true, isDefinition: true)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !2, line: 22, type: !51, isLocal: true, isDefinition: true)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(name: "ContractValueInfo_8", scope: !9, file: !2, line: 22, type: !41, isLocal: true, isDefinition: true)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !2, line: 23, type: !58, isLocal: true, isDefinition: true)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(name: "ContractValueInfo_9", scope: !9, file: !2, line: 23, type: !41, isLocal: true, isDefinition: true)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !2, line: 24, type: !98, isLocal: true, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 144, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 18)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(name: "ContractValueInfo_10", scope: !9, file: !2, line: 24, type: !41, isLocal: true, isDefinition: true)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(scope: null, file: !2, line: 25, type: !105, isLocal: true, isDefinition: true)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !106)
!106 = !{!107}
!107 = !DISubrange(count: 20)
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(name: "ContractValueInfo_11", scope: !9, file: !2, line: 25, type: !41, isLocal: true, isDefinition: true)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !2, line: 26, type: !98, isLocal: true, isDefinition: true)
!112 = !DIGlobalVariableExpression(var: !113, expr: !DIExpression())
!113 = distinct !DIGlobalVariable(name: "ContractValueInfo_12", scope: !9, file: !2, line: 26, type: !41, isLocal: true, isDefinition: true)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !116, line: 25, type: !117, isLocal: true, isDefinition: true)
!116 = !DIFile(filename: "tests/multi-error/three-buffers.buggy.c", directory: "/workspace", checksumkind: CSK_MD5, checksum: "c851cff1def539b4e81fc3c604a2a4fe")
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 19)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !116, line: 30, type: !122, isLocal: true, isDefinition: true)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 224, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 28)
!125 = !{i32 7, !"Dwarf Version", i32 5}
!126 = !{i32 2, !"Debug Info Version", i32 3}
!127 = !{i32 1, !"wchar_size", i32 4}
!128 = !{i32 8, !"PIC Level", i32 2}
!129 = !{i32 7, !"uwtable", i32 2}
!130 = !{i32 7, !"frame-pointer", i32 2}
!131 = !{!"Ubuntu clang version 22.1.8 (++20260714015917+ca7933e47d3a-1~exp1~20260714135927.17)"}
!132 = distinct !DISubprogram(name: "main", scope: !116, file: !116, line: 9, type: !133, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !9, retainedNodes: !137)
!133 = !DISubroutineType(types: !134)
!134 = !{!25, !25, !135}
!135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !136, size: 64)
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!137 = !{}
!138 = !DILocalVariable(name: "argc", arg: 1, scope: !132, file: !116, line: 9, type: !25)
!139 = !DILocation(line: 9, column: 14, scope: !132)
!140 = !DILocalVariable(name: "argv", arg: 2, scope: !132, file: !116, line: 9, type: !135)
!141 = !DILocation(line: 9, column: 27, scope: !132)
!142 = !DILocalVariable(name: "rank", scope: !132, file: !116, line: 10, type: !25)
!143 = !DILocation(line: 10, column: 9, scope: !132)
!144 = !DILocalVariable(name: "a", scope: !132, file: !116, line: 11, type: !25)
!145 = !DILocation(line: 11, column: 9, scope: !132)
!146 = !DILocalVariable(name: "b", scope: !132, file: !116, line: 11, type: !25)
!147 = !DILocation(line: 11, column: 16, scope: !132)
!148 = !DILocalVariable(name: "c", scope: !132, file: !116, line: 11, type: !25)
!149 = !DILocation(line: 11, column: 23, scope: !132)
!150 = !DILocalVariable(name: "d", scope: !132, file: !116, line: 11, type: !25)
!151 = !DILocation(line: 11, column: 30, scope: !132)
!152 = !DILocalVariable(name: "req", scope: !132, file: !116, line: 12, type: !153)
!153 = !DICompositeType(tag: DW_TAG_array_type, baseType: !154, size: 128, elements: !157)
!154 = !DIDerivedType(tag: DW_TAG_typedef, name: "MPI_Request", file: !14, line: 475, baseType: !155)
!155 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 64)
!156 = !DICompositeType(tag: DW_TAG_structure_type, name: "ompi_request_t", file: !14, line: 475, flags: DIFlagFwdDecl)
!157 = !{!158}
!158 = !DISubrange(count: 2)
!159 = !DILocation(line: 12, column: 17, scope: !132)
!160 = !DILocation(line: 14, column: 5, scope: !132)
!161 = !DILocation(line: 15, column: 5, scope: !132)
!162 = !DILocation(line: 17, column: 9, scope: !163)
!163 = distinct !DILexicalBlock(scope: !132, file: !116, line: 17, column: 9)
!164 = !DILocation(line: 17, column: 14, scope: !163)
!165 = !DILocation(line: 18, column: 58, scope: !166)
!166 = distinct !DILexicalBlock(scope: !163, file: !116, line: 17, column: 20)
!167 = !DILocation(line: 18, column: 9, scope: !166)
!168 = !DILocation(line: 19, column: 11, scope: !166)
!169 = !DILocation(line: 20, column: 58, scope: !166)
!170 = !DILocation(line: 20, column: 9, scope: !166)
!171 = !DILocation(line: 21, column: 19, scope: !166)
!172 = !DILocation(line: 21, column: 9, scope: !166)
!173 = !DILocation(line: 22, column: 19, scope: !166)
!174 = !DILocation(line: 22, column: 9, scope: !166)
!175 = !DILocation(line: 23, column: 5, scope: !166)
!176 = !DILocation(line: 23, column: 16, scope: !177)
!177 = distinct !DILexicalBlock(scope: !163, file: !116, line: 23, column: 16)
!178 = !DILocation(line: 23, column: 21, scope: !177)
!179 = !DILocation(line: 24, column: 58, scope: !180)
!180 = distinct !DILexicalBlock(scope: !177, file: !116, line: 23, column: 27)
!181 = !DILocation(line: 24, column: 9, scope: !180)
!182 = !DILocation(line: 25, column: 39, scope: !180)
!183 = !DILocation(line: 25, column: 9, scope: !180)
!184 = !DILocation(line: 26, column: 58, scope: !180)
!185 = !DILocation(line: 26, column: 9, scope: !180)
!186 = !DILocation(line: 27, column: 11, scope: !180)
!187 = !DILocation(line: 28, column: 19, scope: !180)
!188 = !DILocation(line: 28, column: 9, scope: !180)
!189 = !DILocation(line: 29, column: 19, scope: !180)
!190 = !DILocation(line: 29, column: 9, scope: !180)
!191 = !DILocation(line: 30, column: 48, scope: !180)
!192 = !DILocation(line: 30, column: 51, scope: !180)
!193 = !DILocation(line: 30, column: 9, scope: !180)
!194 = !DILocation(line: 31, column: 5, scope: !180)
!195 = !DILocation(line: 33, column: 5, scope: !132)
!196 = !DILocation(line: 34, column: 5, scope: !132)
!197 = !DISubprogram(name: "CoVer_AllocStack", linkageName: "CoVer_AllocStack", scope: null, file: !10, type: !198, spFlags: 0)
!198 = !DISubroutineType(types: !199)
!199 = !{null, !200, !201}
!200 = !DIBasicType(name: "void*", size: 64, encoding: DW_ATE_decimal_float)
!201 = !DIBasicType(name: "int64_t", size: 64, encoding: DW_ATE_signed)
!202 = !DISubprogram(name: "CoVer_FreeStack", linkageName: "CoVer_FreeStack", scope: null, file: !10, type: !203, spFlags: 0)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !200}
!205 = !DISubprogram(name: "CoVer_RegisterGlobal", linkageName: "CoVer_RegisterGlobal", scope: null, file: !10, type: !198, spFlags: 0)
!206 = !DISubprogram(name: "CoVer_FPointerAllocate", linkageName: "CoVer_FPointerAllocate", scope: null, file: !10, type: !207, spFlags: 0)
!207 = !DISubroutineType(types: !208)
!208 = !{!209, !200, !201, !209}
!209 = !DIBasicType(name: "int32_t", size: 32, encoding: DW_ATE_signed)
!210 = !DISubprogram(name: "CoVer_FPointerDeallocate", linkageName: "CoVer_FPointerDeallocate", scope: null, file: !10, type: !211, spFlags: 0)
!211 = !DISubroutineType(types: !212)
!212 = !{!209, !200, !213, !200, !200, !209}
!213 = !DIBasicType(name: "bool", size: 1, encoding: DW_ATE_boolean)
