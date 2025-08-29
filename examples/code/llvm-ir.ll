; comment
; ModuleID = 'example.c'
source_filename = "example.c"
target datalayout = "e-m:e-p270:32:32-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.Point = type { double, double }
%struct.Node = type { i32, ptr }

@MAX_COUNT = constant i32 10, align 4
@greeting = private unnamed_addr constant [14 x i8] c"Hello, world\0A\00", align 1
@counter = global i32 0, align 4
@ratio = global double 3.140000e-02

declare i32 @printf(ptr noundef, ...) #1
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg)

define dso_local i32 @square(i32 noundef %value) #0 {
entry:
  %result = mul nsw i32 %value, %value
  ret i32 %result
}

define dso_local i32 @process(ptr noundef %items, i32 noundef %count) #0 {
entry:
  %total = alloca i32, align 4
  %index = alloca i32, align 4
  store i32 0, ptr %total, align 4
  store i32 0, ptr %index, align 4
  br label %loop.cond

loop.cond:
  %i = load i32, ptr %index, align 4
  %cmp = icmp slt i32 %i, %count
  br i1 %cmp, label %loop.body, label %loop.end

loop.body:
  %idx = sext i32 %i to i64
  %ptr = getelementptr inbounds i32, ptr %items, i64 %idx
  %item = load i32, ptr %ptr, align 4
  %sq = call i32 @square(i32 noundef %item)
  %old = load i32, ptr %total, align 4
  %new = add nsw i32 %old, %sq
  store i32 %new, ptr %total, align 4
  %next = add nsw i32 %i, 1
  store i32 %next, ptr %index, align 4
  br label %loop.cond, !llvm.loop !0

loop.end:
  %final = load i32, ptr %total, align 4
  %sel = select i1 true, i32 %final, i32 -1
  %phi_example = phi i32 [ %sel, %loop.end ], [ 0, %entry ]
  %msg = call i32 (ptr, ...) @printf(ptr noundef @greeting)
  ret i32 %final
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" }
attributes #1 = { "no-trapping-math"="true" }

!llvm.module.flags = !{!2}
!0 = distinct !{!0, !1}
!1 = !{!"llvm.loop.mustprogress"}
!2 = !{i32 1, !"wchar_size", i32 4}
