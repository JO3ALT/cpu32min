; ModuleID = 'case19_nested_if.faf15b2cfce3fb3-cgu.0'
source_filename = "case19_nested_if.faf15b2cfce3fb3-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_6ecfe7fd61c6b856b3754b8d8f5389d1 = private unnamed_addr constant <{ [62 x i8] }> <{ [62 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case19_nested_if.rs" }>, align 1
@alloc_39136f238bb08011e5fa966a9becd959 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_6ecfe7fd61c6b856b3754b8d8f5389d1, [16 x i8] c">\00\00\00\00\00\00\00\07\00\00\00\0C\00\00\00" }>, align 8

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %ok = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 4
  store i32 0, ptr %ok, align 4
  br label %bb1

bb1:                                              ; preds = %start
  %0 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 20, i32 10)
  %_6.0 = extractvalue { i32, i1 } %0, 0
  %_6.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_6.1, label %panic, label %bb2

bb2:                                              ; preds = %bb1
  %1 = icmp eq i32 %_6.0, 10
  br i1 %1, label %bb3, label %bb4

panic:                                            ; preds = %bb1
; invoke core::panicking::panic_const::panic_const_sub_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_sub_overflow17h350730e8c4195825E(ptr align 8 @alloc_39136f238bb08011e5fa966a9becd959) #4
          to label %unreachable unwind label %terminate

terminate:                                        ; preds = %panic
  %2 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
; call core::panicking::panic_cannot_unwind
  call void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() #5
  unreachable

unreachable:                                      ; preds = %panic
  unreachable

bb3:                                              ; preds = %bb2
  store i32 1, ptr %ok, align 4
  br label %bb4

bb4:                                              ; preds = %bb3, %bb2
  %_7 = load i32, ptr %ok, align 4
  %5 = icmp eq i32 %_7, 1
  br i1 %5, label %bb5, label %bb6

bb5:                                              ; preds = %bb4
  store i32 0, ptr %_0, align 4
  br label %bb7

bb6:                                              ; preds = %bb4
  store i32 19, ptr %_0, align 4
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %6 = load i32, ptr %_0, align 4
  ret i32 %6
}

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.ssub.with.overflow.i32(i32, i32) #1

; core::panicking::panic_const::panic_const_sub_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking11panic_const24panic_const_sub_overflow17h350730e8c4195825E(ptr align 8) unnamed_addr #2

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
