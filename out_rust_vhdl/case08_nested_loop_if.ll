; ModuleID = 'case08_nested_loop_if.7b514ab0c5f012af-cgu.0'
source_filename = "case08_nested_loop_if.7b514ab0c5f012af-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_a4d994f91b8e3e65cc9d5b1f5a759e6b = private unnamed_addr constant <{ [67 x i8] }> <{ [67 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case08_nested_loop_if.rs" }>, align 1
@alloc_a06760e2ce26295c0564845c4f72212c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a4d994f91b8e3e65cc9d5b1f5a759e6b, [16 x i8] c"C\00\00\00\00\00\00\00\07\00\00\00\0D\00\00\00" }>, align 8
@alloc_aa7ea94e52f0b28226953ffa977e2750 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a4d994f91b8e3e65cc9d5b1f5a759e6b, [16 x i8] c"C\00\00\00\00\00\00\00\09\00\00\00\0D\00\00\00" }>, align 8
@alloc_5e099ef62ca1c00773d92d77111bbff4 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a4d994f91b8e3e65cc9d5b1f5a759e6b, [16 x i8] c"C\00\00\00\00\00\00\00\0B\00\00\00\09\00\00\00" }>, align 8

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %acc = alloca [4 x i8], align 4
  %i = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 4
  store i32 0, ptr %i, align 4
  store i32 0, ptr %acc, align 4
  br label %bb1

bb1:                                              ; preds = %bb8, %start
  %_4 = load i32, ptr %i, align 4
  %_3 = icmp slt i32 %_4, 8
  br i1 %_3, label %bb2, label %bb9

bb9:                                              ; preds = %bb1
  %_11 = load i32, ptr %acc, align 4
  %0 = icmp eq i32 %_11, 8
  br i1 %0, label %bb10, label %bb11

bb2:                                              ; preds = %bb1
  %_6 = load i32, ptr %i, align 4
  %_5 = and i32 %_6, 1
  %1 = icmp eq i32 %_5, 0
  br i1 %1, label %bb3, label %bb5

bb10:                                             ; preds = %bb9
  store i32 0, ptr %_0, align 4
  br label %bb12

bb11:                                             ; preds = %bb9
  store i32 8, ptr %_0, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %2 = load i32, ptr %_0, align 4
  ret i32 %2

bb3:                                              ; preds = %bb2
  %_7 = load i32, ptr %i, align 4
  %3 = load i32, ptr %acc, align 4
  %4 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %3, i32 %_7)
  %_8.0 = extractvalue { i32, i1 } %4, 0
  %_8.1 = extractvalue { i32, i1 } %4, 1
  br i1 %_8.1, label %panic, label %bb4

bb5:                                              ; preds = %bb2
  %5 = load i32, ptr %acc, align 4
  %6 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %5, i32 1)
  %_9.0 = extractvalue { i32, i1 } %6, 0
  %_9.1 = extractvalue { i32, i1 } %6, 1
  br i1 %_9.1, label %panic1, label %bb6

bb4:                                              ; preds = %bb3
  store i32 %_8.0, ptr %acc, align 4
  br label %bb7

panic:                                            ; preds = %bb3
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_a06760e2ce26295c0564845c4f72212c) #4
          to label %unreachable unwind label %terminate

terminate:                                        ; preds = %panic2, %panic1, %panic
  %7 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
; call core::panicking::panic_cannot_unwind
  call void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() #5
  unreachable

unreachable:                                      ; preds = %panic2, %panic1, %panic
  unreachable

bb7:                                              ; preds = %bb6, %bb4
  %10 = load i32, ptr %i, align 4
  %11 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %10, i32 1)
  %_10.0 = extractvalue { i32, i1 } %11, 0
  %_10.1 = extractvalue { i32, i1 } %11, 1
  br i1 %_10.1, label %panic2, label %bb8

bb6:                                              ; preds = %bb5
  store i32 %_9.0, ptr %acc, align 4
  br label %bb7

panic1:                                           ; preds = %bb5
; invoke core::panicking::panic_const::panic_const_sub_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_sub_overflow17h350730e8c4195825E(ptr align 8 @alloc_aa7ea94e52f0b28226953ffa977e2750) #4
          to label %unreachable unwind label %terminate

bb8:                                              ; preds = %bb7
  store i32 %_10.0, ptr %i, align 4
  br label %bb1

panic2:                                           ; preds = %bb7
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_5e099ef62ca1c00773d92d77111bbff4) #4
          to label %unreachable unwind label %terminate
}

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32) #1

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8) unnamed_addr #2

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() unnamed_addr #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.ssub.with.overflow.i32(i32, i32) #1

; core::panicking::panic_const::panic_const_sub_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking11panic_const24panic_const_sub_overflow17h350730e8c4195825E(ptr align 8) unnamed_addr #2

attributes #0 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { noreturn }
attributes #5 = { cold noreturn nounwind }

!llvm.module.flags = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 2, !"RtLibUseGOT", i32 1}
!2 = !{!"rustc version 1.84.0 (9fc6b4312 2025-01-07)"}
