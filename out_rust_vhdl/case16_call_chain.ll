; ModuleID = 'case16_call_chain.faa10411f2f9f83a-cgu.0'
source_filename = "case16_call_chain.faa10411f2f9f83a-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_975d5038ceb683a40827d7dbe8b1978f = private unnamed_addr constant <{ [63 x i8] }> <{ [63 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case16_call_chain.rs" }>, align 1
@alloc_ba3d3cfe410e803e5da5be9cfa1835ae = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_975d5038ceb683a40827d7dbe8b1978f, [16 x i8] c"?\00\00\00\00\00\00\00\02\00\00\00\19\00\00\00" }>, align 8

; case16_call_chain::inc
; Function Attrs: noinline nonlazybind uwtable
define internal i32 @_ZN17case16_call_chain3inc17h5f5b99867a397b6fE(i32 %x) unnamed_addr #0 {
start:
  %0 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %x, i32 1)
  %_2.0 = extractvalue { i32, i1 } %0, 0
  %_2.1 = extractvalue { i32, i1 } %0, 1
  br i1 %_2.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  ret i32 %_2.0

panic:                                            ; preds = %start
; call core::panicking::panic_const::panic_const_add_overflow
  call void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_ba3d3cfe410e803e5da5be9cfa1835ae) #5
  unreachable
}

; case16_call_chain::add2
; Function Attrs: noinline nonlazybind uwtable
define internal i32 @_ZN17case16_call_chain4add217hf3bd9463fd1d56cbE(i32 %x) unnamed_addr #0 {
start:
; call case16_call_chain::inc
  %_2 = call i32 @_ZN17case16_call_chain3inc17h5f5b99867a397b6fE(i32 %x)
; call case16_call_chain::inc
  %_0 = call i32 @_ZN17case16_call_chain3inc17h5f5b99867a397b6fE(i32 %_2)
  ret i32 %_0
}

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #1 personality ptr @rust_eh_personality {
start:
  %_0 = alloca [4 x i8], align 4
; invoke case16_call_chain::add2
  %r = invoke i32 @_ZN17case16_call_chain4add217hf3bd9463fd1d56cbE(i32 40)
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
  store i32 16, ptr %_0, align 4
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
