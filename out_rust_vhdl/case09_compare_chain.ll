; ModuleID = 'case09_compare_chain.be4b99c8a1875319-cgu.0'
source_filename = "case09_compare_chain.be4b99c8a1875319-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; case09_compare_chain::max3
; Function Attrs: noinline nonlazybind uwtable
define internal i32 @_ZN20case09_compare_chain4max317hfd52d7a276cee42fE(i32 %a, i32 %b, i32 %c) unnamed_addr #0 {
start:
  %m = alloca [4 x i8], align 4
  store i32 %a, ptr %m, align 4
  %_6 = load i32, ptr %m, align 4
  %_5 = icmp sgt i32 %b, %_6
  br i1 %_5, label %bb1, label %bb2

bb2:                                              ; preds = %bb1, %start
  %_8 = load i32, ptr %m, align 4
  %_7 = icmp sgt i32 %c, %_8
  br i1 %_7, label %bb3, label %bb4

bb1:                                              ; preds = %start
  store i32 %b, ptr %m, align 4
  br label %bb2

bb4:                                              ; preds = %bb3, %bb2
  %_0 = load i32, ptr %m, align 4
  ret i32 %_0

bb3:                                              ; preds = %bb2
  store i32 %c, ptr %m, align 4
  br label %bb4
}

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #1 personality ptr @rust_eh_personality {
start:
  %_0 = alloca [4 x i8], align 4
; invoke case09_compare_chain::max3
  %r = invoke i32 @_ZN20case09_compare_chain4max317hfd52d7a276cee42fE(i32 7, i32 9, i32 8)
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
  store i32 9, ptr %_0, align 4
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
