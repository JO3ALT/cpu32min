; ModuleID = 'case18_cmp_combo.8690ea85c1c90aa4-cgu.0'
source_filename = "case18_cmp_combo.8690ea85c1c90aa4-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_a371a47d5ac2b627d5f836dcc1136b06 = private unnamed_addr constant <{ [62 x i8] }> <{ [62 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case18_cmp_combo.rs" }>, align 1
@alloc_e5577c215505f24c6ea26c5cdb1b042c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a371a47d5ac2b627d5f836dcc1136b06, [16 x i8] c">\00\00\00\00\00\00\00\06\00\00\00\10\00\00\00" }>, align 8
@alloc_21a821fe75e57246bc05208b305fc912 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_a371a47d5ac2b627d5f836dcc1136b06, [16 x i8] c">\00\00\00\00\00\00\00\07\00\00\00\11\00\00\00" }>, align 8

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %r = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 4
  store i32 0, ptr %r, align 4
  br label %bb1

bb1:                                              ; preds = %start
  %0 = load i32, ptr %r, align 4
  %1 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %0, i32 1)
  %_5.0 = extractvalue { i32, i1 } %1, 0
  %_5.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_5.1, label %panic, label %bb2

bb2:                                              ; preds = %bb1
  store i32 %_5.0, ptr %r, align 4
  br label %bb3

panic:                                            ; preds = %bb1
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_e5577c215505f24c6ea26c5cdb1b042c) #4
          to label %unreachable unwind label %terminate

terminate:                                        ; preds = %panic1, %panic
  %2 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
; call core::panicking::panic_cannot_unwind
  call void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() #5
  unreachable

unreachable:                                      ; preds = %panic1, %panic
  unreachable

bb3:                                              ; preds = %bb2
  br label %bb4

bb4:                                              ; preds = %bb3
  %5 = load i32, ptr %r, align 4
  %6 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %5, i32 2)
  %_7.0 = extractvalue { i32, i1 } %6, 0
  %_7.1 = extractvalue { i32, i1 } %6, 1
  br i1 %_7.1, label %panic1, label %bb5

bb5:                                              ; preds = %bb4
  store i32 %_7.0, ptr %r, align 4
  br label %bb6

panic1:                                           ; preds = %bb4
; invoke core::panicking::panic_const::panic_const_add_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_add_overflow17h5a5f82b06563d133E(ptr align 8 @alloc_21a821fe75e57246bc05208b305fc912) #4
          to label %unreachable unwind label %terminate

bb6:                                              ; preds = %bb5
  %_8 = load i32, ptr %r, align 4
  %7 = icmp eq i32 %_8, 3
  br i1 %7, label %bb7, label %bb8

bb7:                                              ; preds = %bb6
  store i32 0, ptr %_0, align 4
  br label %bb9

bb8:                                              ; preds = %bb6
  store i32 18, ptr %_0, align 4
  br label %bb9

bb9:                                              ; preds = %bb8, %bb7
  %8 = load i32, ptr %_0, align 4
  ret i32 %8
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
