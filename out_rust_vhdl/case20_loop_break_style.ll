; ModuleID = 'case20_loop_break_style.909e3abd88cc4ac6-cgu.0'
source_filename = "case20_loop_break_style.909e3abd88cc4ac6-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_a56cb1dc51100ed5ef480ff0a36443f1 = private unnamed_addr constant <{ [69 x i8] }> <{ [69 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case20_loop_break_style.rs" }>, align 1
@alloc_9c36f76d698c2700b1caee7737617fc4 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a56cb1dc51100ed5ef480ff0a36443f1, [16 x i8] c"E\00\00\00\00\00\00\00\09\00\00\00\0D\00\00\00" }>, align 8
@alloc_2df5f5c7208113e97af4c63d72ee6ea4 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a56cb1dc51100ed5ef480ff0a36443f1, [16 x i8] c"E\00\00\00\00\00\00\00\0A\00\00\00\0D\00\00\00" }>, align 8

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %sum = alloca [4 x i8], align 4
  %i = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 4
  store i32 0, ptr %i, align 4
  store i32 0, ptr %sum, align 4
  br label %bb1

bb1:                                              ; preds = %bb6, %bb3, %start
  %_4 = load i32, ptr %i, align 4
  %_3 = icmp slt i32 %_4, 10
  br i1 %_3, label %bb2, label %bb7

bb7:                                              ; preds = %bb1
  %_9 = load i32, ptr %sum, align 4
  %0 = icmp eq i32 %_9, 21
  br i1 %0, label %bb8, label %bb9

bb2:                                              ; preds = %bb1
  %_5 = load i32, ptr %i, align 4
  %1 = icmp eq i32 %_5, 7
  br i1 %1, label %bb3, label %bb4

bb8:                                              ; preds = %bb7
  store i32 0, ptr %_0, align 4
  br label %bb10

bb9:                                              ; preds = %bb7
  store i32 20, ptr %_0, align 4
  br label %bb10

bb10:                                             ; preds = %bb9, %bb8
  %2 = load i32, ptr %_0, align 4
  ret i32 %2

bb3:                                              ; preds = %bb2
  store i32 10, ptr %i, align 4
  br label %bb1

bb4:                                              ; preds = %bb2
  %_6 = load i32, ptr %i, align 4
  %3 = load i32, ptr %sum, align 4
  %4 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %3, i32 %_6)
  %_7.0 = extractvalue { i32, i1 } %4, 0
  %_7.1 = extractvalue { i32, i1 } %4, 1
  br i1 %_7.1, label %panic, label %bb5

bb5:                                              ; preds = %bb4
  store i32 %_7.0, ptr %sum, align 4
  %5 = load i32, ptr %i, align 4
  %6 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %5, i32 1)
  %_8.0 = extractvalue { i32, i1 } %6, 0
  %_8.1 = extractvalue { i32, i1 } %6, 1
  br i1 %_8.1, label %panic1, label %bb6

panic:                                            ; preds = %bb4
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_9c36f76d698c2700b1caee7737617fc4) #4
          to label %unreachable unwind label %terminate

terminate:                                        ; preds = %panic1, %panic
  %7 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
; call core::panicking::panic_cannot_unwind
  call void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() #5
  unreachable

unreachable:                                      ; preds = %panic1, %panic
  unreachable

bb6:                                              ; preds = %bb5
  store i32 %_8.0, ptr %i, align 4
  br label %bb1

panic1:                                           ; preds = %bb5
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_2df5f5c7208113e97af4c63d72ee6ea4) #4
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
