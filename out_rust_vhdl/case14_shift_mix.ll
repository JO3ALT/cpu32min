; ModuleID = 'case14_shift_mix.4b2b5b71eda7cafc-cgu.0'
source_filename = "case14_shift_mix.4b2b5b71eda7cafc-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %x = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 4
  store i32 1, ptr %x, align 4
  %0 = load i32, ptr %x, align 4
  %1 = shl i32 %0, 5
  store i32 %1, ptr %x, align 4
  %2 = load i32, ptr %x, align 4
  %3 = ashr i32 %2, 2
  store i32 %3, ptr %x, align 4
  %_6 = load i32, ptr %x, align 4
  %4 = icmp eq i32 %_6, 8
  br i1 %4, label %bb3, label %bb4

bb3:                                              ; preds = %start
  store i32 0, ptr %_0, align 4
  br label %bb5

bb4:                                              ; preds = %start
  store i32 14, ptr %_0, align 4
  br label %bb5

bb5:                                              ; preds = %bb4, %bb3
  %5 = load i32, ptr %_0, align 4
  ret i32 %5
}

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #0

attributes #0 = { nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }

!llvm.module.flags = !{!0, !1}
!llvm.ident = !{!2}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 2, !"RtLibUseGOT", i32 1}
!2 = !{!"rustc version 1.84.0 (9fc6b4312 2025-01-07)"}
