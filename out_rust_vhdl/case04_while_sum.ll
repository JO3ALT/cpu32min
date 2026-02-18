; ModuleID = 'case04_while_sum.90e12eb06b93ed6a-cgu.0'
source_filename = "case04_while_sum.90e12eb06b93ed6a-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_2b58be3063e2b79dbcd3c2b8947708de = private unnamed_addr constant <{ [62 x i8] }> <{ [62 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case04_while_sum.rs" }>, align 1
@alloc_bd4f92655444966c5961f8032cada739 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2b58be3063e2b79dbcd3c2b8947708de, [16 x i8] c">\00\00\00\00\00\00\00\06\00\00\00\09\00\00\00" }>, align 8
@alloc_e0c413c0e7659d7c5754f59812cd7de5 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_2b58be3063e2b79dbcd3c2b8947708de, [16 x i8] c">\00\00\00\00\00\00\00\07\00\00\00\09\00\00\00" }>, align 8

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %s = alloca [4 x i8], align 4
  %i = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 4
  store i32 1, ptr %i, align 4
  store i32 0, ptr %s, align 4
  br label %bb1

bb1:                                              ; preds = %bb4, %start
  %_4 = load i32, ptr %i, align 4
  %_3 = icmp sle i32 %_4, 5
  br i1 %_3, label %bb2, label %bb5

bb5:                                              ; preds = %bb1
  %_8 = load i32, ptr %s, align 4
  %0 = icmp eq i32 %_8, 15
  br i1 %0, label %bb6, label %bb7

bb2:                                              ; preds = %bb1
  %_5 = load i32, ptr %i, align 4
  %1 = load i32, ptr %s, align 4
  %2 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %1, i32 %_5)
  %_6.0 = extractvalue { i32, i1 } %2, 0
  %_6.1 = extractvalue { i32, i1 } %2, 1
  br i1 %_6.1, label %panic, label %bb3

bb6:                                              ; preds = %bb5
  store i32 0, ptr %_0, align 4
  br label %bb8

bb7:                                              ; preds = %bb5
  store i32 4, ptr %_0, align 4
  br label %bb8

bb8:                                              ; preds = %bb7, %bb6
  %3 = load i32, ptr %_0, align 4
  ret i32 %3

bb3:                                              ; preds = %bb2
  store i32 %_6.0, ptr %s, align 4
  %4 = load i32, ptr %i, align 4
  %5 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %4, i32 1)
  %_7.0 = extractvalue { i32, i1 } %5, 0
  %_7.1 = extractvalue { i32, i1 } %5, 1
  br i1 %_7.1, label %panic1, label %bb4

panic:                                            ; preds = %bb2
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_bd4f92655444966c5961f8032cada739) #4
          to label %unreachable unwind label %terminate

terminate:                                        ; preds = %panic1, %panic
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
; call core::panicking::panic_cannot_unwind
  call void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() #5
  unreachable

unreachable:                                      ; preds = %panic1, %panic
  unreachable

bb4:                                              ; preds = %bb3
  store i32 %_7.0, ptr %i, align 4
  br label %bb1

panic1:                                           ; preds = %bb3
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_e0c413c0e7659d7c5754f59812cd7de5) #4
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
