; ModuleID = 'case05_bitwise.e93cd13caa66e5fe-cgu.0'
source_filename = "case05_bitwise.e93cd13caa66e5fe-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 {
start:
  %_0 = alloca [4 x i8], align 4
  br label %bb1

bb1:                                              ; preds = %start
  store i32 0, ptr %_0, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb1
  %0 = load i32, ptr %_0, align 4
  ret i32 %0

bb2:                                              ; No predecessors!
  store i32 5, ptr %_0, align 4
  br label %bb3
}

attributes #0 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }

!llvm.module.flags = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 2, !"RtLibUseGOT", i32 1}
!2 = !{!"rustc version 1.84.0 (9fc6b4312 2025-01-07)"}
