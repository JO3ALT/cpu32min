; ModuleID = 'case13_sub_chain.3c1f9a76fb134708-cgu.0'
source_filename = "case13_sub_chain.3c1f9a76fb134708-cgu.0"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@alloc_25cbe194724a3a09500d503276fa8216 = private unnamed_addr constant <{ [62 x i8] }> <{ [62 x i8] c"/home/kamitani/llvm2cpu32/tests/rust_cases/case13_sub_chain.rs" }>, align 1
@alloc_ca42a4bfdafe34d152522112ccd68565 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_25cbe194724a3a09500d503276fa8216, [16 x i8] c">\00\00\00\00\00\00\00\04\00\00\00\05\00\00\00" }>, align 8
@alloc_d5ec92ce77d831354d3208d19c6ee01e = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_25cbe194724a3a09500d503276fa8216, [16 x i8] c">\00\00\00\00\00\00\00\05\00\00\00\05\00\00\00" }>, align 8
@alloc_7c1ef4a6fa5aa32ae2669176ea813208 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_25cbe194724a3a09500d503276fa8216, [16 x i8] c">\00\00\00\00\00\00\00\06\00\00\00\05\00\00\00" }>, align 8

; Function Attrs: nounwind nonlazybind uwtable
define i32 @main() unnamed_addr #0 personality ptr @rust_eh_personality {
start:
  %x = alloca [4 x i8], align 4
  %_0 = alloca [4 x i8], align 4
  store i32 100, ptr %x, align 4
  %0 = load i32, ptr %x, align 4
  %1 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %0, i32 30)
  %_2.0 = extractvalue { i32, i1 } %1, 0
  %_2.1 = extractvalue { i32, i1 } %1, 1
  br i1 %_2.1, label %panic, label %bb1

bb1:                                              ; preds = %start
  store i32 %_2.0, ptr %x, align 4
  %2 = load i32, ptr %x, align 4
  %3 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %2, i32 20)
  %_3.0 = extractvalue { i32, i1 } %3, 0
  %_3.1 = extractvalue { i32, i1 } %3, 1
  br i1 %_3.1, label %panic1, label %bb2

panic:                                            ; preds = %start
; invoke core::panicking::panic_const::panic_const_sub_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_sub_overflow17h350730e8c4195825E(ptr align 8 @alloc_ca42a4bfdafe34d152522112ccd68565) #4
          to label %unreachable unwind label %terminate

terminate:                                        ; preds = %panic2, %panic1, %panic
  %4 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %5 = extractvalue { ptr, i32 } %4, 0
  %6 = extractvalue { ptr, i32 } %4, 1
; call core::panicking::panic_cannot_unwind
  call void @_ZN4core9panicking19panic_cannot_unwind17h17e80b89bebc054fE() #5
  unreachable

unreachable:                                      ; preds = %panic2, %panic1, %panic
  unreachable

bb2:                                              ; preds = %bb1
  store i32 %_3.0, ptr %x, align 4
  %7 = load i32, ptr %x, align 4
  %8 = call { i32, i1 } @llvm.ssub.with.overflow.i32(i32 %7, i32 10)
  %_4.0 = extractvalue { i32, i1 } %8, 0
  %_4.1 = extractvalue { i32, i1 } %8, 1
  br i1 %_4.1, label %panic2, label %bb3

panic1:                                           ; preds = %bb1
; invoke core::panicking::panic_const::panic_const_sub_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_sub_overflow17h350730e8c4195825E(ptr align 8 @alloc_d5ec92ce77d831354d3208d19c6ee01e) #4
          to label %unreachable unwind label %terminate

bb3:                                              ; preds = %bb2
  store i32 %_4.0, ptr %x, align 4
  %_5 = load i32, ptr %x, align 4
  %9 = icmp eq i32 %_5, 40
  br i1 %9, label %bb4, label %bb5

panic2:                                           ; preds = %bb2
; invoke core::panicking::panic_const::panic_const_sub_overflow
  invoke void @_ZN4core9panicking11panic_const24panic_const_sub_overflow17h350730e8c4195825E(ptr align 8 @alloc_7c1ef4a6fa5aa32ae2669176ea813208) #4
          to label %unreachable unwind label %terminate

bb4:                                              ; preds = %bb3
  store i32 0, ptr %_0, align 4
  br label %bb6

bb5:                                              ; preds = %bb3
  store i32 13, ptr %_0, align 4
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %10 = load i32, ptr %_0, align 4
  ret i32 %10
}

; Function Attrs: nounwind nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.ssub.with.overflow.i32(i32, i32) #1

; core::panicking::panic_const::panic_const_sub_overflow
; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking11panic_const24panic_const_sub_overflow17h350730e8c4195825E(ptr align 8) unnamed_addr #2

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
