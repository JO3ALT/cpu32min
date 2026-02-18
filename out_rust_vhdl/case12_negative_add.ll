; ModuleID = 'case12_negative_add.93dec805f4b909d8-cgu.0'
source_filename = "case12_negative_add.93dec805f4b909d8-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_1b51f0d23f23cb8b5f7ce2eb47cc242d = private unnamed_addr constant <{ [65 x i8] }> <{ [65 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case12_negative_add.rs" }>, align 1
@alloc_b9b6056e53a5c21493bf1f40b3c3f8e5 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_1b51f0d23f23cb8b5f7ce2eb47cc242d, [16 x i8] c"A\00\00\00\00\00\00\00\05\00\00\00\0D\00\00\00" }>, align 8

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %_0 = alloca [4 x i8], align 4
  %0 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 -10, i32 3)
  %_4.0 = extractvalue { i32, i1 } %0, 0
  %_4.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_4.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  %1 = icmp eq i32 %_4.0, -7
  br i1 %1, label %bb2, label %bb3

panic:                                            ; preds = %start
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_b9b6056e53a5c21493bf1f40b3c3f8e5) #4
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

bb2:                                              ; preds = %bb1
  store i32 0, ptr %_0, align 4
  br label %bb4

bb3:                                              ; preds = %bb1
  store i32 12, ptr %_0, align 4
  br label %bb4

bb4:                                              ; preds = %bb3, %bb2
  %5 = load i32, ptr %_0, align 4
  ret i32 %5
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
