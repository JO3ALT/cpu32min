; ModuleID = 'case03_if_else.d0fdf5bc3ecd0ce8-cgu.0'
source_filename = "case03_if_else.d0fdf5bc3ecd0ce8-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 {
start:
  %y = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 4
  br label %bb2

bb2:                                              ; preds = %start
  store i32 2, ptr %y, align 4
  br label %bb3

bb3:                                              ; preds = %bb1, %bb2
  %_4 = load i32, ptr %y, align 4
  %0 = icmp eq i32 %_4, 2
  br i1 %0, label %bb4, label %bb5

bb1:                                              ; No predecessors!
  store i32 1, ptr %y, align 4
  br label %bb3

bb4:                                              ; preds = %bb3
  store i32 0, ptr %_0, align 4
  br label %bb6

bb5:                                              ; preds = %bb3
  store i32 3, ptr %_0, align 4
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %1 = load i32, ptr %_0, align 4
  ret i32 %1
}

attributes #0 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }

!llvm.module.flags = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 2, !"RtLibUseGOT", i32 1}
!2 = !{!"rustc version 1.84.0 (9fc6b4312 2025-01-07)"}
