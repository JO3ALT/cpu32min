; ModuleID = 'case10_fib_iter.a9b20772e083e7b3-cgu.0'
source_filename = "case10_fib_iter.a9b20772e083e7b3-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_ad11287fb0d46c92e177a12fae4bcef5 = private unnamed_addr constant <{ [61 x i8] }> <{ [61 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case10_fib_iter.rs" }>, align 1
@alloc_a07bb5cb40ec9fb869ead83207ec2c45 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_ad11287fb0d46c92e177a12fae4bcef5, [16 x i8] c"=\00\00\00\00\00\00\00\08\00\00\00\11\00\00\00" }>, align 8
@alloc_832b5ae8fe548ac2b8d087a1bd97eb20 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_ad11287fb0d46c92e177a12fae4bcef5, [16 x i8] c"=\00\00\00\00\00\00\00\0B\00\00\00\09\00\00\00" }>, align 8

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %i = alloca [4 x i8], align 4
  %b = alloca [4 x i8], align 4
  %a = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 4
  store i32 0, ptr %a, align 4
  store i32 1, ptr %b, align 4
  store i32 0, ptr %i, align 4
  br label %bb1

bb1:                                              ; preds = %bb4, %start
  %_5 = load i32, ptr %i, align 4
  %_4 = icmp slt i32 %_5, 8
  br i1 %_4, label %bb2, label %bb5

bb5:                                              ; preds = %bb1
  %_13 = load i32, ptr %a, align 4
  %0 = icmp eq i32 %_13, 21
  br i1 %0, label %bb6, label %bb7

bb2:                                              ; preds = %bb1
  %_8 = load i32, ptr %a, align 4
  %_9 = load i32, ptr %b, align 4
  %1 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %_8, i32 %_9)
  %_10.0 = extractvalue { i32, i1 } %1, 0
  %_10.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_10.1, label %panic, label %bb3

bb6:                                              ; preds = %bb5
  store i32 0, ptr %_0, align 4
  br label %bb8

bb7:                                              ; preds = %bb5
  store i32 10, ptr %_0, align 4
  br label %bb8

bb8:                                              ; preds = %bb7, %bb6
  %2 = load i32, ptr %_0, align 4
  ret i32 %2

bb3:                                              ; preds = %bb2
  %_11 = load i32, ptr %b, align 4
  store i32 %_11, ptr %a, align 4
  store i32 %_10.0, ptr %b, align 4
  %3 = load i32, ptr %i, align 4
  %4 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %3, i32 1)
  %_12.0 = extractvalue { i32, i1 } %4, 0
  %_12.1 = extractvalue { i32, i1 } %4, 1
  br i1 %_12.1, label %panic1, label %bb4

panic:                                            ; preds = %bb2
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_a07bb5cb40ec9fb869ead83207ec2c45) #4
          to label %unreachable unwind label %terminate

terminate:                                        ; preds = %panic1, %panic
  %5 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %6 = extractvalue { ptr, i32 } %5, 0
  %7 = extractvalue { ptr, i32 } %5, 1
; call core::panicking::panic_cannot_unwind
  call void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() #5
  unreachable

unreachable:                                      ; preds = %panic1, %panic
  unreachable

bb4:                                              ; preds = %bb3
  store i32 %_12.0, ptr %i, align 4
  br label %bb1

panic1:                                           ; preds = %bb3
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_832b5ae8fe548ac2b8d087a1bd97eb20) #4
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
