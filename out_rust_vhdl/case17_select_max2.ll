; ModuleID = 'case17_select_max2.fed8f023f1ee7ba8-cgu.0'
source_filename = "case17_select_max2.fed8f023f1ee7ba8-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; case17_select_max2::max2
; Function Attrs: noinline nonlazybind uwtable
define internal i32 @_ZN18case17_select_max24max217h43c8e605b8781bd7E(i32 %a, i32 %b) unnamed_addr #0 {
start:
  %_0 = alloca [4 x i8], align 4
  %_3 = icmp sgt i32 %a, %b
  br i1 %_3, label %bb1, label %bb2

bb2:                                              ; preds = %start
  store i32 %b, ptr %_0, align 4
  br label %bb3

bb1:                                              ; preds = %start
  store i32 %a, ptr %_0, align 4
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %0 = load i32, ptr %_0, align 4
  ret i32 %0
}

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #1 personality ptr @rust_eh_personality {
start:
  %_0 = alloca [4 x i8], align 4
; invoke case17_select_max2::max2
  %r = invoke i32 @_ZN18case17_select_max24max217h43c8e605b8781bd7E(i32 9, i32 4)
          to label %bb1 unwind label %terminate

terminate:                                        ; preds = %start
  %0 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %1 = extractvalue { ptr, i32 } %0, 0
  %2 = extractvalue { ptr, i32 } %0, 1
; call core::panicking::panic_cannot_unwind
  call void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() #3
  unreachable

bb1:                                              ; preds = %start
  %3 = icmp eq i32 %r, 9
  br i1 %3, label %bb2, label %bb3

bb2:                                              ; preds = %bb1
  store i32 0, ptr %_0, align 4
  br label %bb4

bb3:                                              ; preds = %bb1
  store i32 17, ptr %_0, align 4
  br label %bb4

bb4:                                              ; preds = %bb3, %bb2
  %4 = load i32, ptr %_0, align 4
  ret i32 %4
}

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; core::panicking::panic_cannot_unwind
; Function Attrs: cold minsize noinline noreturn nounwind nonlazybind optsize uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() unnamed_addr #2

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { cold minsize noinline noreturn nounwind nonlazybind optsize uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noreturn nounwind }

!llvm.module.flags = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 2, !"RtLibUseGOT", i32 1}
!2 = !{!"rustc version 1.84.0 (9fc6b4312 2025-01-07)"}
