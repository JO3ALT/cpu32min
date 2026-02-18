; ModuleID = 'case06_shift.6c08b77cfc196ce2-cgu.0'
source_filename = "case06_shift.6c08b77cfc196ce2-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %_0 = alloca [4 x i8], align 4
  br label %bb3

bb3:                                              ; preds = %start
  store i32 0, ptr %_0, align 4
  br label %bb5

bb5:                                              ; preds = %bb4, %bb3
  %0 = load i32, ptr %_0, align 4
  ret i32 %0

bb4:                                              ; No predecessors!
  store i32 6, ptr %_0, align 4
  br label %bb5
}

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #0

attributes #0 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }

!llvm.module.flags = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 2, !"RtLibUseGOT", i32 1}
!2 = !{!"rustc version 1.84.0 (9fc6b4312 2025-01-07)"}
