; ModuleID = 'case11_mul_add_loop.c4ffe7a0e2b6b5a2-cgu.0'
source_filename = "case11_mul_add_loop.c4ffe7a0e2b6b5a2-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_7ba6375da741498024501023630a3265 = private unnamed_addr constant <{ [65 x i8] }> <{ [65 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case11_mul_add_loop.rs" }>, align 1
@alloc_4e9f6c009db9a84618cab1b72d3bdc86 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_7ba6375da741498024501023630a3265, [16 x i8] c"A\00\00\00\00\00\00\00\06\00\00\00\09\00\00\00" }>, align 8
@alloc_66e7f2d10ecd0e80616c8e2defe09907 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_7ba6375da741498024501023630a3265, [16 x i8] c"A\00\00\00\00\00\00\00\07\00\00\00\09\00\00\00" }>, align 8

; case11_mul_add_loop::mul_add
; Function Attrs: noinline nonlazybind uwtable
define internal i32 @_ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E(i32 %a, i32 %b) unnamed_addr #0 {
start:
  %i = alloca [4 x i8], align 4
  %r = alloca [4 x i8], align 4
  store i32 0, ptr %r, align 4
  store i32 0, ptr %i, align 4
  br label %bb1

bb1:                                              ; preds = %bb4, %start
  %_6 = load i32, ptr %i, align 4
  %_5 = icmp slt i32 %_6, %b
  br i1 %_5, label %bb2, label %bb5

bb5:                                              ; preds = %bb1
  %_0 = load i32, ptr %r, align 4
  ret i32 %_0

bb2:                                              ; preds = %bb1
  %0 = load i32, ptr %r, align 4
  %1 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %0, i32 %a)
  %_7.0 = extractvalue { i32, i1 } %1, 0
  %_7.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_7.1, label %panic, label %bb3

bb3:                                              ; preds = %bb2
  store i32 %_7.0, ptr %r, align 4
  %2 = load i32, ptr %i, align 4
  %3 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %2, i32 1)
  %_8.0 = extractvalue { i32, i1 } %3, 0
  %_8.1 = extractvalue { i32, i1 } %3, 1
  br i1 %_8.1, label %panic1, label %bb4

panic:                                            ; preds = %bb2
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_4e9f6c009db9a84618cab1b72d3bdc86) #5
  unreachable

bb4:                                              ; preds = %bb3
  store i32 %_8.0, ptr %i, align 4
  br label %bb1

panic1:                                           ; preds = %bb3
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_66e7f2d10ecd0e80616c8e2defe09907) #5
  unreachable
}

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #1 personality ptr @rust_eh_personality {
start:
  %_0 = alloca [4 x i8], align 4
; invoke case11_mul_add_loop::mul_add
  %r = invoke i32 @_ZN19case11_mul_add_loop7mul_add17hf6da7053d4d33214E(i32 6, i32 7)
          to label %bb1 unwind label %terminate

terminate:                                        ; preds = %start
  %0 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %1 = extractvalue { ptr, i32 } %0, 0
  %2 = extractvalue { ptr, i32 } %0, 1
; call core::panicking::panic_cannot_unwind
  call void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() #6
  unreachable

bb1:                                              ; preds = %start
  %3 = icmp eq i32 %r, 42
  br i1 %3, label %bb2, label %bb3

bb2:                                              ; preds = %bb1
  store i32 0, ptr %_0, align 4
  br label %bb4

bb3:                                              ; preds = %bb1
  store i32 11, ptr %_0, align 4
  br label %bb4

bb4:                                              ; preds = %bb3, %bb2
  %4 = load i32, ptr %_0, align 4
  ret i32 %4
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32) #2

; core::panicking::panic_const::panic_const_add_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8) unnamed_addr #3

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() unnamed_addr #4

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { noreturn }
attributes #6 = { cold noreturn nounwind }

!llvm.module.flags = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 2, !"RtLibUseGOT", i32 1}
!2 = !{!"rustc version 1.84.0 (9fc6b4312 2025-01-07)"}
