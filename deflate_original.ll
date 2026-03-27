; ModuleID = 'deflate.c'
source_filename = "deflate.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

%struct.config_s = type { i16, i16, i16, i16, i32 (%struct.internal_state*, i32)* }
%struct.internal_state = type { %struct.z_stream_s*, i32, i8*, i64, i8*, i64, i32, %struct.gz_header_s*, i64, i8, i32, i32, i32, i32, i8*, i64, i16*, i16*, i32, i32, i32, i32, i32, i64, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [573 x %struct.ct_data_s], [61 x %struct.ct_data_s], [39 x %struct.ct_data_s], %struct.tree_desc_s, %struct.tree_desc_s, %struct.tree_desc_s, [16 x i16], [573 x i32], i32, i32, [573 x i8], i8*, i32, i32, i16*, i64, i64, i32, i32, i16, i32, i64 }
%struct.z_stream_s = type { i8*, i32, i64, i8*, i32, i64, i8*, %struct.internal_state*, i8* (i8*, i32, i32)*, void (i8*, i8*)*, i8*, i32, i64, i64 }
%struct.gz_header_s = type { i32, i64, i32, i32, i8*, i32, i32, i8*, i32, i8*, i32, i32, i32 }
%struct.ct_data_s = type { %union.anon, %union.anon.0 }
%union.anon = type { i16 }
%union.anon.0 = type { i16 }
%struct.tree_desc_s = type { %struct.ct_data_s*, i32, %struct.static_tree_desc_s* }
%struct.static_tree_desc_s = type opaque

@deflate_copyright = dso_local local_unnamed_addr constant [69 x i8] c" deflate 1.2.11 Copyright 1995-2017 Jean-loup Gailly and Mark Adler \00", align 16
@z_errmsg = external local_unnamed_addr constant [10 x i8*], align 16
@configuration_table = internal unnamed_addr constant [10 x %struct.config_s] [%struct.config_s { i16 0, i16 0, i16 0, i16 0, i32 (%struct.internal_state*, i32)* @deflate_stored }, %struct.config_s { i16 4, i16 4, i16 8, i16 4, i32 (%struct.internal_state*, i32)* @deflate_fast }, %struct.config_s { i16 4, i16 5, i16 16, i16 8, i32 (%struct.internal_state*, i32)* @deflate_fast }, %struct.config_s { i16 4, i16 6, i16 32, i16 32, i32 (%struct.internal_state*, i32)* @deflate_fast }, %struct.config_s { i16 4, i16 4, i16 16, i16 16, i32 (%struct.internal_state*, i32)* @deflate_slow }, %struct.config_s { i16 8, i16 16, i16 32, i16 32, i32 (%struct.internal_state*, i32)* @deflate_slow }, %struct.config_s { i16 8, i16 16, i16 128, i16 128, i32 (%struct.internal_state*, i32)* @deflate_slow }, %struct.config_s { i16 8, i16 32, i16 128, i16 256, i32 (%struct.internal_state*, i32)* @deflate_slow }, %struct.config_s { i16 32, i16 128, i16 258, i16 1024, i32 (%struct.internal_state*, i32)* @deflate_slow }, %struct.config_s { i16 32, i16 258, i16 258, i16 4096, i32 (%struct.internal_state*, i32)* @deflate_slow }], align 16
@_length_code = external local_unnamed_addr constant [0 x i8], align 1
@_dist_code = external local_unnamed_addr constant [0 x i8], align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @deflateInit_(%struct.z_stream_s* noundef %0, i32 noundef %1, i8* noundef %2, i32 noundef %3) local_unnamed_addr #0 {
  %5 = tail call i32 @deflateInit2_(%struct.z_stream_s* noundef %0, i32 noundef %1, i32 noundef 8, i32 noundef 15, i32 noundef 8, i32 noundef 0, i8* noundef %2, i32 noundef %3)
  ret i32 %5
}

; Function Attrs: nounwind uwtable
define dso_local i32 @deflateInit2_(%struct.z_stream_s* noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i8* noundef readonly %6, i32 noundef %7) local_unnamed_addr #0 {
  %9 = icmp eq i8* %6, null
  br i1 %9, label %163, label %10

10:                                               ; preds = %8
  %11 = load i8, i8* %6, align 1, !tbaa !5
  %12 = icmp ne i8 %11, 49
  %13 = icmp ne i32 %7, 112
  %14 = or i1 %13, %12
  br i1 %14, label %163, label %15

15:                                               ; preds = %10
  %16 = icmp eq %struct.z_stream_s* %0, null
  br i1 %16, label %163, label %17

17:                                               ; preds = %15
  %18 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 6
  store i8* null, i8** %18, align 8, !tbaa !8
  %19 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %20 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %19, align 8, !tbaa !13
  %21 = icmp eq i8* (i8*, i32, i32)* %20, null
  br i1 %21, label %22, label %24

22:                                               ; preds = %17
  store i8* (i8*, i32, i32)* @zcalloc, i8* (i8*, i32, i32)** %19, align 8, !tbaa !13
  %23 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 10
  store i8* null, i8** %23, align 8, !tbaa !14
  br label %24

24:                                               ; preds = %22, %17
  %25 = phi i8* (i8*, i32, i32)* [ @zcalloc, %22 ], [ %20, %17 ]
  %26 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %27 = load void (i8*, i8*)*, void (i8*, i8*)** %26, align 8, !tbaa !15
  %28 = icmp eq void (i8*, i8*)* %27, null
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  store void (i8*, i8*)* @zcfree, void (i8*, i8*)** %26, align 8, !tbaa !15
  br label %30

30:                                               ; preds = %29, %24
  %31 = icmp eq i32 %1, -1
  %32 = select i1 %31, i32 6, i32 %1
  %33 = icmp slt i32 %3, 0
  br i1 %33, label %34, label %36

34:                                               ; preds = %30
  %35 = sub nsw i32 0, %3
  br label %40

36:                                               ; preds = %30
  %37 = icmp ugt i32 %3, 15
  br i1 %37, label %38, label %40

38:                                               ; preds = %36
  %39 = add nsw i32 %3, -16
  br label %40

40:                                               ; preds = %36, %38, %34
  %41 = phi i32 [ %35, %34 ], [ %39, %38 ], [ %3, %36 ]
  %42 = phi i1 [ true, %34 ], [ true, %38 ], [ false, %36 ]
  %43 = phi i32 [ 0, %34 ], [ 2, %38 ], [ 1, %36 ]
  %44 = add i32 %4, -10
  %45 = icmp ult i32 %44, -9
  %46 = icmp ne i32 %2, 8
  %47 = or i1 %46, %45
  %48 = icmp ult i32 %41, 8
  %49 = select i1 %47, i1 true, i1 %48
  %50 = icmp ugt i32 %41, 15
  %51 = select i1 %49, i1 true, i1 %50
  %52 = icmp ugt i32 %32, 9
  %53 = or i1 %52, %51
  %54 = icmp ugt i32 %5, 4
  %55 = or i1 %54, %53
  br i1 %55, label %163, label %56

56:                                               ; preds = %40
  %57 = icmp eq i32 %41, 8
  %58 = and i1 %57, %42
  br i1 %58, label %163, label %59

59:                                               ; preds = %56
  %60 = select i1 %57, i32 9, i32 %41
  %61 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 10
  %62 = load i8*, i8** %61, align 8, !tbaa !14
  %63 = tail call i8* %25(i8* noundef %62, i32 noundef 1, i32 noundef 5952) #10
  %64 = icmp eq i8* %63, null
  br i1 %64, label %163, label %65

65:                                               ; preds = %59
  %66 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %67 = bitcast %struct.internal_state** %66 to i8**
  store i8* %63, i8** %67, align 8, !tbaa !16
  %68 = bitcast i8* %63 to %struct.z_stream_s**
  store %struct.z_stream_s* %0, %struct.z_stream_s** %68, align 8, !tbaa !17
  %69 = getelementptr inbounds i8, i8* %63, i64 8
  %70 = bitcast i8* %69 to i32*
  store i32 42, i32* %70, align 8, !tbaa !21
  %71 = getelementptr inbounds i8, i8* %63, i64 48
  %72 = bitcast i8* %71 to i32*
  store i32 %43, i32* %72, align 8, !tbaa !22
  %73 = getelementptr inbounds i8, i8* %63, i64 56
  %74 = bitcast i8* %73 to %struct.gz_header_s**
  store %struct.gz_header_s* null, %struct.gz_header_s** %74, align 8, !tbaa !23
  %75 = getelementptr inbounds i8, i8* %63, i64 84
  %76 = bitcast i8* %75 to i32*
  store i32 %60, i32* %76, align 4, !tbaa !24
  %77 = shl nuw nsw i32 1, %60
  %78 = getelementptr inbounds i8, i8* %63, i64 80
  %79 = bitcast i8* %78 to i32*
  store i32 %77, i32* %79, align 8, !tbaa !25
  %80 = add nsw i32 %77, -1
  %81 = getelementptr inbounds i8, i8* %63, i64 88
  %82 = bitcast i8* %81 to i32*
  store i32 %80, i32* %82, align 8, !tbaa !26
  %83 = add nuw nsw i32 %4, 7
  %84 = getelementptr inbounds i8, i8* %63, i64 136
  %85 = bitcast i8* %84 to i32*
  store i32 %83, i32* %85, align 8, !tbaa !27
  %86 = shl nuw nsw i32 1, %83
  %87 = getelementptr inbounds i8, i8* %63, i64 132
  %88 = bitcast i8* %87 to i32*
  store i32 %86, i32* %88, align 4, !tbaa !28
  %89 = add nsw i32 %86, -1
  %90 = getelementptr inbounds i8, i8* %63, i64 140
  %91 = bitcast i8* %90 to i32*
  store i32 %89, i32* %91, align 4, !tbaa !29
  %92 = trunc i32 %4 to i8
  %93 = add nuw nsw i8 %92, 9
  %94 = udiv i8 %93, 3
  %95 = zext i8 %94 to i32
  %96 = getelementptr inbounds i8, i8* %63, i64 144
  %97 = bitcast i8* %96 to i32*
  store i32 %95, i32* %97, align 8, !tbaa !30
  %98 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %19, align 8, !tbaa !13
  %99 = load i8*, i8** %61, align 8, !tbaa !14
  %100 = tail call i8* %98(i8* noundef %99, i32 noundef %77, i32 noundef 2) #10
  %101 = getelementptr inbounds i8, i8* %63, i64 96
  %102 = bitcast i8* %101 to i8**
  store i8* %100, i8** %102, align 8, !tbaa !31
  %103 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %19, align 8, !tbaa !13
  %104 = load i8*, i8** %61, align 8, !tbaa !14
  %105 = load i32, i32* %79, align 8, !tbaa !25
  %106 = tail call i8* %103(i8* noundef %104, i32 noundef %105, i32 noundef 2) #10
  %107 = getelementptr inbounds i8, i8* %63, i64 112
  %108 = bitcast i8* %107 to i8**
  store i8* %106, i8** %108, align 8, !tbaa !32
  %109 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %19, align 8, !tbaa !13
  %110 = load i8*, i8** %61, align 8, !tbaa !14
  %111 = load i32, i32* %88, align 4, !tbaa !28
  %112 = tail call i8* %109(i8* noundef %110, i32 noundef %111, i32 noundef 2) #10
  %113 = getelementptr inbounds i8, i8* %63, i64 120
  %114 = bitcast i8* %113 to i16**
  %115 = bitcast i8* %113 to i8**
  store i8* %112, i8** %115, align 8, !tbaa !33
  %116 = getelementptr inbounds i8, i8* %63, i64 5944
  %117 = bitcast i8* %116 to i64*
  store i64 0, i64* %117, align 8, !tbaa !34
  %118 = add nuw nsw i32 %4, 6
  %119 = shl nuw nsw i32 1, %118
  %120 = getelementptr inbounds i8, i8* %63, i64 5896
  %121 = bitcast i8* %120 to i32*
  store i32 %119, i32* %121, align 8, !tbaa !35
  %122 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %19, align 8, !tbaa !13
  %123 = load i8*, i8** %61, align 8, !tbaa !14
  %124 = tail call i8* %122(i8* noundef %123, i32 noundef %119, i32 noundef 4) #10
  %125 = bitcast i8* %124 to i16*
  %126 = getelementptr inbounds i8, i8* %63, i64 16
  %127 = bitcast i8* %126 to i8**
  store i8* %124, i8** %127, align 8, !tbaa !36
  %128 = load i32, i32* %121, align 8, !tbaa !35
  %129 = zext i32 %128 to i64
  %130 = shl nuw nsw i64 %129, 2
  %131 = getelementptr inbounds i8, i8* %63, i64 24
  %132 = bitcast i8* %131 to i64*
  store i64 %130, i64* %132, align 8, !tbaa !37
  %133 = load i8*, i8** %102, align 8, !tbaa !31
  %134 = icmp eq i8* %133, null
  br i1 %134, label %144, label %135

135:                                              ; preds = %65
  %136 = bitcast i8* %107 to i16**
  %137 = load i16*, i16** %136, align 8, !tbaa !32
  %138 = icmp eq i16* %137, null
  br i1 %138, label %144, label %139

139:                                              ; preds = %135
  %140 = load i16*, i16** %114, align 8, !tbaa !33
  %141 = icmp eq i16* %140, null
  %142 = icmp eq i8* %124, null
  %143 = select i1 %141, i1 true, i1 %142
  br i1 %143, label %144, label %147

144:                                              ; preds = %139, %135, %65
  store i32 666, i32* %70, align 8, !tbaa !21
  %145 = load i8*, i8** getelementptr inbounds ([10 x i8*], [10 x i8*]* @z_errmsg, i64 0, i64 6), align 16, !tbaa !38
  store i8* %145, i8** %18, align 8, !tbaa !8
  %146 = tail call i32 @deflateEnd(%struct.z_stream_s* noundef nonnull %0)
  br label %163

147:                                              ; preds = %139
  %148 = lshr i32 %128, 1
  %149 = zext i32 %148 to i64
  %150 = getelementptr inbounds i16, i16* %125, i64 %149
  %151 = getelementptr inbounds i8, i8* %63, i64 5904
  %152 = bitcast i8* %151 to i16**
  store i16* %150, i16** %152, align 8, !tbaa !39
  %153 = mul nuw nsw i64 %129, 3
  %154 = getelementptr inbounds i8, i8* %124, i64 %153
  %155 = getelementptr inbounds i8, i8* %63, i64 5888
  %156 = bitcast i8* %155 to i8**
  store i8* %154, i8** %156, align 8, !tbaa !40
  %157 = getelementptr inbounds i8, i8* %63, i64 196
  %158 = bitcast i8* %157 to i32*
  store i32 %32, i32* %158, align 4, !tbaa !41
  %159 = getelementptr inbounds i8, i8* %63, i64 200
  %160 = bitcast i8* %159 to i32*
  store i32 %5, i32* %160, align 8, !tbaa !42
  %161 = getelementptr inbounds i8, i8* %63, i64 72
  store i8 8, i8* %161, align 8, !tbaa !43
  %162 = tail call i32 @deflateReset(%struct.z_stream_s* noundef nonnull %0)
  br label %163

163:                                              ; preds = %59, %40, %56, %15, %8, %10, %147, %144
  %164 = phi i32 [ -4, %144 ], [ %162, %147 ], [ -6, %10 ], [ -6, %8 ], [ -2, %15 ], [ -2, %56 ], [ -2, %40 ], [ -4, %59 ]
  ret i32 %164
}

declare i8* @zcalloc(i8* noundef, i32 noundef, i32 noundef) #1

declare void @zcfree(i8* noundef, i8* noundef) #1

; Function Attrs: nounwind uwtable
define dso_local i32 @deflateEnd(%struct.z_stream_s* noundef %0) local_unnamed_addr #0 {
  %2 = icmp eq %struct.z_stream_s* %0, null
  br i1 %2, label %72, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %5 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %4, align 8, !tbaa !13
  %6 = icmp eq i8* (i8*, i32, i32)* %5, null
  br i1 %6, label %72, label %7

7:                                                ; preds = %3
  %8 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %9 = load void (i8*, i8*)*, void (i8*, i8*)** %8, align 8, !tbaa !15
  %10 = icmp eq void (i8*, i8*)* %9, null
  br i1 %10, label %72, label %11

11:                                               ; preds = %7
  %12 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %13 = load %struct.internal_state*, %struct.internal_state** %12, align 8, !tbaa !16
  %14 = icmp eq %struct.internal_state* %13, null
  br i1 %14, label %72, label %15

15:                                               ; preds = %11
  %16 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 0
  %17 = load %struct.z_stream_s*, %struct.z_stream_s** %16, align 8, !tbaa !17
  %18 = icmp eq %struct.z_stream_s* %17, %0
  br i1 %18, label %19, label %72

19:                                               ; preds = %15
  %20 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 1
  %21 = load i32, i32* %20, align 8, !tbaa !21
  switch i32 %21, label %72 [
    i32 42, label %22
    i32 57, label %22
    i32 69, label %22
    i32 73, label %22
    i32 91, label %22
    i32 103, label %22
    i32 113, label %22
    i32 666, label %22
  ]

22:                                               ; preds = %19, %19, %19, %19, %19, %19, %19, %19
  %23 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 2
  %24 = load i8*, i8** %23, align 8, !tbaa !36
  %25 = icmp eq i8* %24, null
  br i1 %25, label %30, label %26

26:                                               ; preds = %22
  %27 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 10
  %28 = load i8*, i8** %27, align 8, !tbaa !14
  tail call void %9(i8* noundef %28, i8* noundef nonnull %24) #10
  %29 = load %struct.internal_state*, %struct.internal_state** %12, align 8, !tbaa !16
  br label %30

30:                                               ; preds = %26, %22
  %31 = phi %struct.internal_state* [ %29, %26 ], [ %13, %22 ]
  %32 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %31, i64 0, i32 17
  %33 = load i16*, i16** %32, align 8, !tbaa !33
  %34 = icmp eq i16* %33, null
  br i1 %34, label %41, label %35

35:                                               ; preds = %30
  %36 = load void (i8*, i8*)*, void (i8*, i8*)** %8, align 8, !tbaa !15
  %37 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 10
  %38 = load i8*, i8** %37, align 8, !tbaa !14
  %39 = bitcast i16* %33 to i8*
  tail call void %36(i8* noundef %38, i8* noundef nonnull %39) #10
  %40 = load %struct.internal_state*, %struct.internal_state** %12, align 8, !tbaa !16
  br label %41

41:                                               ; preds = %35, %30
  %42 = phi %struct.internal_state* [ %40, %35 ], [ %31, %30 ]
  %43 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %42, i64 0, i32 16
  %44 = load i16*, i16** %43, align 8, !tbaa !32
  %45 = icmp eq i16* %44, null
  br i1 %45, label %52, label %46

46:                                               ; preds = %41
  %47 = load void (i8*, i8*)*, void (i8*, i8*)** %8, align 8, !tbaa !15
  %48 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 10
  %49 = load i8*, i8** %48, align 8, !tbaa !14
  %50 = bitcast i16* %44 to i8*
  tail call void %47(i8* noundef %49, i8* noundef nonnull %50) #10
  %51 = load %struct.internal_state*, %struct.internal_state** %12, align 8, !tbaa !16
  br label %52

52:                                               ; preds = %46, %41
  %53 = phi %struct.internal_state* [ %51, %46 ], [ %42, %41 ]
  %54 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %53, i64 0, i32 14
  %55 = load i8*, i8** %54, align 8, !tbaa !31
  %56 = icmp eq i8* %55, null
  br i1 %56, label %57, label %59

57:                                               ; preds = %52
  %58 = bitcast %struct.internal_state* %53 to i8*
  br label %65

59:                                               ; preds = %52
  %60 = load void (i8*, i8*)*, void (i8*, i8*)** %8, align 8, !tbaa !15
  %61 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 10
  %62 = load i8*, i8** %61, align 8, !tbaa !14
  tail call void %60(i8* noundef %62, i8* noundef nonnull %55) #10
  %63 = bitcast %struct.internal_state** %12 to i8**
  %64 = load i8*, i8** %63, align 8, !tbaa !16
  br label %65

65:                                               ; preds = %57, %59
  %66 = phi i8* [ %64, %59 ], [ %58, %57 ]
  %67 = load void (i8*, i8*)*, void (i8*, i8*)** %8, align 8, !tbaa !15
  %68 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 10
  %69 = load i8*, i8** %68, align 8, !tbaa !14
  tail call void %67(i8* noundef %69, i8* noundef %66) #10
  store %struct.internal_state* null, %struct.internal_state** %12, align 8, !tbaa !16
  %70 = icmp eq i32 %21, 113
  %71 = select i1 %70, i32 -3, i32 0
  br label %72

72:                                               ; preds = %11, %15, %19, %1, %3, %7, %65
  %73 = phi i32 [ %71, %65 ], [ -2, %7 ], [ -2, %3 ], [ -2, %1 ], [ -2, %19 ], [ -2, %15 ], [ -2, %11 ]
  ret i32 %73
}

; Function Attrs: nounwind uwtable
define dso_local i32 @deflateReset(%struct.z_stream_s* noundef %0) local_unnamed_addr #0 {
  %2 = tail call i32 @deflateResetKeep(%struct.z_stream_s* noundef %0)
  %3 = icmp eq i32 %2, 0
  br i1 %3, label %4, label %48

4:                                                ; preds = %1
  %5 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %6 = load %struct.internal_state*, %struct.internal_state** %5, align 8, !tbaa !16
  %7 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 11
  %8 = load i32, i32* %7, align 8, !tbaa !25
  %9 = zext i32 %8 to i64
  %10 = shl nuw nsw i64 %9, 1
  %11 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 15
  store i64 %10, i64* %11, align 8, !tbaa !44
  %12 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 17
  %13 = load i16*, i16** %12, align 8, !tbaa !33
  %14 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 19
  %15 = load i32, i32* %14, align 4, !tbaa !28
  %16 = add i32 %15, -1
  %17 = zext i32 %16 to i64
  %18 = getelementptr inbounds i16, i16* %13, i64 %17
  store i16 0, i16* %18, align 2, !tbaa !45
  %19 = bitcast i16* %13 to i8*
  %20 = shl nuw nsw i64 %17, 1
  tail call void @llvm.memset.p0i8.i64(i8* align 1 %19, i8 0, i64 %20, i1 false) #10
  %21 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 33
  %22 = load i32, i32* %21, align 4, !tbaa !41
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %23, i32 1
  %25 = load i16, i16* %24, align 2, !tbaa !46
  %26 = zext i16 %25 to i32
  %27 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 32
  store i32 %26, i32* %27, align 8, !tbaa !48
  %28 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %23, i32 0
  %29 = load i16, i16* %28, align 16, !tbaa !49
  %30 = zext i16 %29 to i32
  %31 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 35
  store i32 %30, i32* %31, align 4, !tbaa !50
  %32 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %23, i32 2
  %33 = load i16, i16* %32, align 4, !tbaa !51
  %34 = zext i16 %33 to i32
  %35 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 36
  store i32 %34, i32* %35, align 8, !tbaa !52
  %36 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %23, i32 3
  %37 = load i16, i16* %36, align 2, !tbaa !53
  %38 = zext i16 %37 to i32
  %39 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 31
  store i32 %38, i32* %39, align 4, !tbaa !54
  %40 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 27
  store i32 0, i32* %40, align 4, !tbaa !55
  %41 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 23
  store i64 0, i64* %41, align 8, !tbaa !56
  %42 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 29
  store i32 0, i32* %42, align 4, !tbaa !57
  %43 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 55
  store i32 0, i32* %43, align 4, !tbaa !58
  %44 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 30
  store i32 2, i32* %44, align 8, !tbaa !59
  %45 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 24
  store i32 2, i32* %45, align 8, !tbaa !60
  %46 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 26
  store i32 0, i32* %46, align 8, !tbaa !61
  %47 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %6, i64 0, i32 18
  store i32 0, i32* %47, align 8, !tbaa !62
  br label %48

48:                                               ; preds = %4, %1
  ret i32 %2
}

; Function Attrs: nounwind uwtable
define dso_local i32 @deflateSetDictionary(%struct.z_stream_s* noundef %0, i8* noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq %struct.z_stream_s* %0, null
  br i1 %4, label %138, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %7 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %6, align 8, !tbaa !13
  %8 = icmp eq i8* (i8*, i32, i32)* %7, null
  br i1 %8, label %138, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %11 = load void (i8*, i8*)*, void (i8*, i8*)** %10, align 8, !tbaa !15
  %12 = icmp eq void (i8*, i8*)* %11, null
  br i1 %12, label %138, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %15 = load %struct.internal_state*, %struct.internal_state** %14, align 8, !tbaa !16
  %16 = icmp eq %struct.internal_state* %15, null
  br i1 %16, label %138, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 0
  %19 = load %struct.z_stream_s*, %struct.z_stream_s** %18, align 8, !tbaa !17
  %20 = icmp eq %struct.z_stream_s* %19, %0
  br i1 %20, label %21, label %138

21:                                               ; preds = %17
  %22 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 1
  %23 = load i32, i32* %22, align 8, !tbaa !21
  switch i32 %23, label %138 [
    i32 42, label %24
    i32 57, label %24
    i32 69, label %24
    i32 73, label %24
    i32 91, label %24
    i32 103, label %24
    i32 113, label %24
    i32 666, label %24
  ]

24:                                               ; preds = %21, %21, %21, %21, %21, %21, %21, %21
  %25 = icmp eq i8* %1, null
  br i1 %25, label %138, label %26

26:                                               ; preds = %24
  %27 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 6
  %28 = load i32, i32* %27, align 8, !tbaa !22
  switch i32 %28, label %35 [
    i32 2, label %138
    i32 1, label %29
  ]

29:                                               ; preds = %26
  %30 = icmp eq i32 %23, 42
  br i1 %30, label %31, label %138

31:                                               ; preds = %29
  %32 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 29
  %33 = load i32, i32* %32, align 4, !tbaa !57
  %34 = icmp eq i32 %33, 0
  br i1 %34, label %43, label %138

35:                                               ; preds = %26
  %36 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 29
  %37 = load i32, i32* %36, align 4, !tbaa !57
  %38 = icmp eq i32 %37, 0
  br i1 %38, label %39, label %138

39:                                               ; preds = %35
  store i32 0, i32* %27, align 8, !tbaa !22
  %40 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 11
  %41 = load i32, i32* %40, align 8, !tbaa !25
  %42 = icmp ugt i32 %41, %2
  br i1 %42, label %72, label %50

43:                                               ; preds = %31
  %44 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  %45 = load i64, i64* %44, align 8, !tbaa !63
  %46 = tail call i64 @adler32(i64 noundef %45, i8* noundef nonnull %1, i32 noundef %2) #10
  store i64 %46, i64* %44, align 8, !tbaa !63
  store i32 0, i32* %27, align 8, !tbaa !22
  %47 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 11
  %48 = load i32, i32* %47, align 8, !tbaa !25
  %49 = icmp ugt i32 %48, %2
  br i1 %49, label %72, label %66

50:                                               ; preds = %39
  %51 = icmp eq i32 %28, 0
  br i1 %51, label %52, label %66

52:                                               ; preds = %50
  %53 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 17
  %54 = load i16*, i16** %53, align 8, !tbaa !33
  %55 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 19
  %56 = load i32, i32* %55, align 4, !tbaa !28
  %57 = add i32 %56, -1
  %58 = zext i32 %57 to i64
  %59 = getelementptr inbounds i16, i16* %54, i64 %58
  store i16 0, i16* %59, align 2, !tbaa !45
  %60 = bitcast i16* %54 to i8*
  %61 = shl nuw nsw i64 %58, 1
  tail call void @llvm.memset.p0i8.i64(i8* align 1 %60, i8 0, i64 %61, i1 false)
  %62 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 27
  store i32 0, i32* %62, align 4, !tbaa !55
  %63 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 23
  store i64 0, i64* %63, align 8, !tbaa !56
  %64 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 55
  store i32 0, i32* %64, align 4, !tbaa !58
  %65 = load i32, i32* %40, align 8, !tbaa !25
  br label %66

66:                                               ; preds = %43, %52, %50
  %67 = phi i32* [ %36, %52 ], [ %36, %50 ], [ %32, %43 ]
  %68 = phi i32 [ %65, %52 ], [ %41, %50 ], [ %48, %43 ]
  %69 = sub i32 %2, %68
  %70 = zext i32 %69 to i64
  %71 = getelementptr inbounds i8, i8* %1, i64 %70
  br label %72

72:                                               ; preds = %43, %66, %39
  %73 = phi i32* [ %67, %66 ], [ %36, %39 ], [ %32, %43 ]
  %74 = phi i32 [ %68, %66 ], [ %2, %39 ], [ %2, %43 ]
  %75 = phi i8* [ %71, %66 ], [ %1, %39 ], [ %1, %43 ]
  %76 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 1
  %77 = load i32, i32* %76, align 8, !tbaa !64
  %78 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 0
  %79 = load i8*, i8** %78, align 8, !tbaa !65
  store i32 %74, i32* %76, align 8, !tbaa !64
  store i8* %75, i8** %78, align 8, !tbaa !65
  tail call fastcc void @fill_window(%struct.internal_state* noundef nonnull %15)
  %80 = load i32, i32* %73, align 4, !tbaa !57
  %81 = icmp ugt i32 %80, 2
  br i1 %81, label %82, label %127

82:                                               ; preds = %72
  %83 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 27
  %84 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 18
  %85 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 22
  %86 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 14
  %87 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 21
  %88 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 17
  %89 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 16
  %90 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 13
  br label %91

91:                                               ; preds = %82, %124
  %92 = phi i32 [ %80, %82 ], [ %125, %124 ]
  %93 = load i32, i32* %83, align 4, !tbaa !55
  %94 = add i32 %92, -2
  %95 = load i32, i32* %85, align 8, !tbaa !30
  %96 = load i8*, i8** %86, align 8, !tbaa !31
  %97 = load i32, i32* %87, align 4, !tbaa !29
  %98 = load i16*, i16** %88, align 8, !tbaa !33
  %99 = load i16*, i16** %89, align 8, !tbaa !32
  %100 = load i32, i32* %90, align 8, !tbaa !26
  %101 = load i32, i32* %84, align 8, !tbaa !62
  br label %102

102:                                              ; preds = %102, %91
  %103 = phi i32 [ %101, %91 ], [ %113, %102 ]
  %104 = phi i32 [ %93, %91 ], [ %121, %102 ]
  %105 = phi i32 [ %94, %91 ], [ %122, %102 ]
  %106 = shl i32 %103, %95
  %107 = add i32 %104, 2
  %108 = zext i32 %107 to i64
  %109 = getelementptr inbounds i8, i8* %96, i64 %108
  %110 = load i8, i8* %109, align 1, !tbaa !5
  %111 = zext i8 %110 to i32
  %112 = xor i32 %106, %111
  %113 = and i32 %112, %97
  store i32 %113, i32* %84, align 8, !tbaa !62
  %114 = zext i32 %113 to i64
  %115 = getelementptr inbounds i16, i16* %98, i64 %114
  %116 = load i16, i16* %115, align 2, !tbaa !45
  %117 = and i32 %100, %104
  %118 = zext i32 %117 to i64
  %119 = getelementptr inbounds i16, i16* %99, i64 %118
  store i16 %116, i16* %119, align 2, !tbaa !45
  %120 = trunc i32 %104 to i16
  store i16 %120, i16* %115, align 2, !tbaa !45
  %121 = add i32 %104, 1
  %122 = add i32 %105, -1
  %123 = icmp eq i32 %122, 0
  br i1 %123, label %124, label %102, !llvm.loop !66

124:                                              ; preds = %102
  store i32 %121, i32* %83, align 4, !tbaa !55
  store i32 2, i32* %73, align 4, !tbaa !57
  tail call fastcc void @fill_window(%struct.internal_state* noundef nonnull %15)
  %125 = load i32, i32* %73, align 4, !tbaa !57
  %126 = icmp ugt i32 %125, 2
  br i1 %126, label %91, label %127, !llvm.loop !68

127:                                              ; preds = %124, %72
  %128 = phi i32 [ %80, %72 ], [ %125, %124 ]
  %129 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 27
  %130 = load i32, i32* %129, align 4, !tbaa !55
  %131 = add i32 %130, %128
  store i32 %131, i32* %129, align 4, !tbaa !55
  %132 = zext i32 %131 to i64
  %133 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 23
  store i64 %132, i64* %133, align 8, !tbaa !56
  %134 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 55
  store i32 %128, i32* %134, align 4, !tbaa !58
  store i32 0, i32* %73, align 4, !tbaa !57
  %135 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 30
  store i32 2, i32* %135, align 8, !tbaa !59
  %136 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 24
  store i32 2, i32* %136, align 8, !tbaa !60
  %137 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 26
  store i32 0, i32* %137, align 8, !tbaa !61
  store i8* %79, i8** %78, align 8, !tbaa !65
  store i32 %77, i32* %76, align 8, !tbaa !64
  store i32 %28, i32* %27, align 8, !tbaa !22
  br label %138

138:                                              ; preds = %26, %13, %17, %21, %3, %5, %9, %35, %29, %31, %24, %127
  %139 = phi i32 [ 0, %127 ], [ -2, %24 ], [ -2, %31 ], [ -2, %29 ], [ -2, %26 ], [ -2, %35 ], [ -2, %9 ], [ -2, %5 ], [ -2, %3 ], [ -2, %21 ], [ -2, %17 ], [ -2, %13 ]
  ret i32 %139
}

declare i64 @adler32(i64 noundef, i8* noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: argmemonly mustprogress nofree nounwind willreturn writeonly
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #2

; Function Attrs: nounwind uwtable
define internal fastcc void @fill_window(%struct.internal_state* noundef %0) unnamed_addr #0 {
  %2 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 11
  %3 = load i32, i32* %2, align 8, !tbaa !25
  %4 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 15
  %5 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 29
  %6 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 27
  %7 = add i32 %3, -262
  %8 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 0
  %9 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 14
  %10 = zext i32 %3 to i64
  %11 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 28
  %12 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 23
  %13 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 19
  %14 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 17
  %15 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 16
  %16 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 55
  %17 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 18
  %18 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 22
  %19 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 21
  %20 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 13
  %21 = load i32, i32* %5, align 4, !tbaa !57
  br label %22

22:                                               ; preds = %242, %1
  %23 = phi i32 [ %243, %242 ], [ %3, %1 ]
  %24 = phi i32 [ %185, %242 ], [ %21, %1 ]
  %25 = load i64, i64* %4, align 8, !tbaa !44
  %26 = zext i32 %24 to i64
  %27 = load i32, i32* %6, align 4, !tbaa !55
  %28 = zext i32 %27 to i64
  %29 = add nuw nsw i64 %26, %28
  %30 = sub i64 %25, %29
  %31 = trunc i64 %30 to i32
  %32 = add i32 %7, %23
  %33 = icmp ult i32 %27, %32
  br i1 %33, label %142, label %34

34:                                               ; preds = %22
  %35 = load i8*, i8** %9, align 8, !tbaa !31
  %36 = getelementptr inbounds i8, i8* %35, i64 %10
  %37 = sub i32 %3, %31
  %38 = zext i32 %37 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %35, i8* align 1 %36, i64 %38, i1 false)
  %39 = load i32, i32* %11, align 8, !tbaa !69
  %40 = sub i32 %39, %3
  store i32 %40, i32* %11, align 8, !tbaa !69
  %41 = load i32, i32* %6, align 4, !tbaa !55
  %42 = sub i32 %41, %3
  store i32 %42, i32* %6, align 4, !tbaa !55
  %43 = load i64, i64* %12, align 8, !tbaa !56
  %44 = sub nsw i64 %43, %10
  store i64 %44, i64* %12, align 8, !tbaa !56
  %45 = load i32, i32* %2, align 8, !tbaa !25
  %46 = load i32, i32* %13, align 4, !tbaa !28
  %47 = load i16*, i16** %14, align 8, !tbaa !33
  %48 = zext i32 %46 to i64
  %49 = getelementptr inbounds i16, i16* %47, i64 %48
  %50 = add i32 %46, -1
  %51 = zext i32 %50 to i64
  %52 = add nuw nsw i64 %51, 1
  %53 = icmp ult i32 %50, 7
  br i1 %53, label %80, label %54

54:                                               ; preds = %34
  %55 = and i64 %52, 8589934584
  %56 = sub nsw i64 0, %55
  %57 = getelementptr i16, i16* %49, i64 %56
  %58 = trunc i64 %55 to i32
  %59 = sub i32 %46, %58
  %60 = insertelement <8 x i32> poison, i32 %45, i64 0
  %61 = shufflevector <8 x i32> %60, <8 x i32> poison, <8 x i32> zeroinitializer
  %62 = getelementptr i16, i16* %49, i64 -1
  %63 = getelementptr inbounds i16, i16* %62, i64 -7
  br label %64

64:                                               ; preds = %64, %54
  %65 = phi i64 [ 0, %54 ], [ %76, %64 ]
  %66 = sub i64 0, %65
  %67 = getelementptr inbounds i16, i16* %63, i64 %66
  %68 = bitcast i16* %67 to <8 x i16>*
  %69 = load <8 x i16>, <8 x i16>* %68, align 2, !tbaa !45
  %70 = shufflevector <8 x i16> %69, <8 x i16> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %71 = zext <8 x i16> %70 to <8 x i32>
  %72 = call <8 x i32> @llvm.usub.sat.v8i32(<8 x i32> %71, <8 x i32> %61)
  %73 = trunc <8 x i32> %72 to <8 x i16>
  %74 = shufflevector <8 x i16> %73, <8 x i16> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %75 = bitcast i16* %67 to <8 x i16>*
  store <8 x i16> %74, <8 x i16>* %75, align 2, !tbaa !45
  %76 = add nuw i64 %65, 8
  %77 = icmp eq i64 %76, %55
  br i1 %77, label %78, label %64, !llvm.loop !70

78:                                               ; preds = %64
  %79 = icmp eq i64 %52, %55
  br i1 %79, label %93, label %80

80:                                               ; preds = %34, %78
  %81 = phi i16* [ %49, %34 ], [ %57, %78 ]
  %82 = phi i32 [ %46, %34 ], [ %59, %78 ]
  br label %83

83:                                               ; preds = %80, %83
  %84 = phi i16* [ %86, %83 ], [ %81, %80 ]
  %85 = phi i32 [ %91, %83 ], [ %82, %80 ]
  %86 = getelementptr inbounds i16, i16* %84, i64 -1
  %87 = load i16, i16* %86, align 2, !tbaa !45
  %88 = zext i16 %87 to i32
  %89 = tail call i32 @llvm.usub.sat.i32(i32 %88, i32 %45) #10
  %90 = trunc i32 %89 to i16
  store i16 %90, i16* %86, align 2, !tbaa !45
  %91 = add i32 %85, -1
  %92 = icmp eq i32 %91, 0
  br i1 %92, label %93, label %83, !llvm.loop !72

93:                                               ; preds = %83, %78
  %94 = load i16*, i16** %15, align 8, !tbaa !32
  %95 = zext i32 %45 to i64
  %96 = getelementptr inbounds i16, i16* %94, i64 %95
  %97 = add i32 %45, -1
  %98 = zext i32 %97 to i64
  %99 = add nuw nsw i64 %98, 1
  %100 = icmp ult i32 %97, 7
  br i1 %100, label %127, label %101

101:                                              ; preds = %93
  %102 = and i64 %99, 8589934584
  %103 = sub nsw i64 0, %102
  %104 = getelementptr i16, i16* %96, i64 %103
  %105 = trunc i64 %102 to i32
  %106 = sub i32 %45, %105
  %107 = insertelement <8 x i32> poison, i32 %45, i64 0
  %108 = shufflevector <8 x i32> %107, <8 x i32> poison, <8 x i32> zeroinitializer
  %109 = getelementptr i16, i16* %96, i64 -1
  %110 = getelementptr inbounds i16, i16* %109, i64 -7
  br label %111

111:                                              ; preds = %111, %101
  %112 = phi i64 [ 0, %101 ], [ %123, %111 ]
  %113 = sub i64 0, %112
  %114 = getelementptr inbounds i16, i16* %110, i64 %113
  %115 = bitcast i16* %114 to <8 x i16>*
  %116 = load <8 x i16>, <8 x i16>* %115, align 2, !tbaa !45
  %117 = shufflevector <8 x i16> %116, <8 x i16> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %118 = zext <8 x i16> %117 to <8 x i32>
  %119 = call <8 x i32> @llvm.usub.sat.v8i32(<8 x i32> %118, <8 x i32> %108)
  %120 = trunc <8 x i32> %119 to <8 x i16>
  %121 = shufflevector <8 x i16> %120, <8 x i16> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %122 = bitcast i16* %114 to <8 x i16>*
  store <8 x i16> %121, <8 x i16>* %122, align 2, !tbaa !45
  %123 = add nuw i64 %112, 8
  %124 = icmp eq i64 %123, %102
  br i1 %124, label %125, label %111, !llvm.loop !74

125:                                              ; preds = %111
  %126 = icmp eq i64 %99, %102
  br i1 %126, label %140, label %127

127:                                              ; preds = %93, %125
  %128 = phi i16* [ %96, %93 ], [ %104, %125 ]
  %129 = phi i32 [ %45, %93 ], [ %106, %125 ]
  br label %130

130:                                              ; preds = %127, %130
  %131 = phi i16* [ %133, %130 ], [ %128, %127 ]
  %132 = phi i32 [ %138, %130 ], [ %129, %127 ]
  %133 = getelementptr inbounds i16, i16* %131, i64 -1
  %134 = load i16, i16* %133, align 2, !tbaa !45
  %135 = zext i16 %134 to i32
  %136 = tail call i32 @llvm.usub.sat.i32(i32 %135, i32 %45) #10
  %137 = trunc i32 %136 to i16
  store i16 %137, i16* %133, align 2, !tbaa !45
  %138 = add i32 %132, -1
  %139 = icmp eq i32 %138, 0
  br i1 %139, label %140, label %130, !llvm.loop !75

140:                                              ; preds = %130, %125
  %141 = add i32 %3, %31
  br label %142

142:                                              ; preds = %140, %22
  %143 = phi i32 [ %42, %140 ], [ %27, %22 ]
  %144 = phi i32 [ %141, %140 ], [ %31, %22 ]
  %145 = load %struct.z_stream_s*, %struct.z_stream_s** %8, align 8, !tbaa !17
  %146 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 1
  %147 = load i32, i32* %146, align 8, !tbaa !64
  %148 = icmp eq i32 %147, 0
  br i1 %148, label %244, label %149

149:                                              ; preds = %142
  %150 = load i8*, i8** %9, align 8, !tbaa !31
  %151 = zext i32 %143 to i64
  %152 = getelementptr inbounds i8, i8* %150, i64 %151
  %153 = load i32, i32* %5, align 4, !tbaa !57
  %154 = zext i32 %153 to i64
  %155 = getelementptr inbounds i8, i8* %152, i64 %154
  %156 = icmp ugt i32 %147, %144
  %157 = select i1 %156, i32 %144, i32 %147
  %158 = icmp eq i32 %157, 0
  br i1 %158, label %183, label %159

159:                                              ; preds = %149
  %160 = sub i32 %147, %157
  store i32 %160, i32* %146, align 8, !tbaa !64
  %161 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 0
  %162 = load i8*, i8** %161, align 8, !tbaa !65
  %163 = zext i32 %157 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %155, i8* align 1 %162, i64 %163, i1 false) #10
  %164 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 7
  %165 = load %struct.internal_state*, %struct.internal_state** %164, align 8, !tbaa !16
  %166 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %165, i64 0, i32 6
  %167 = load i32, i32* %166, align 8, !tbaa !22
  switch i32 %167, label %176 [
    i32 1, label %168
    i32 2, label %172
  ]

168:                                              ; preds = %159
  %169 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 12
  %170 = load i64, i64* %169, align 8, !tbaa !63
  %171 = tail call i64 @adler32(i64 noundef %170, i8* noundef %155, i32 noundef %157) #10
  store i64 %171, i64* %169, align 8, !tbaa !63
  br label %176

172:                                              ; preds = %159
  %173 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 12
  %174 = load i64, i64* %173, align 8, !tbaa !63
  %175 = tail call i64 @crc32(i64 noundef %174, i8* noundef %155, i32 noundef %157) #10
  store i64 %175, i64* %173, align 8, !tbaa !63
  br label %176

176:                                              ; preds = %172, %168, %159
  %177 = load i8*, i8** %161, align 8, !tbaa !65
  %178 = getelementptr inbounds i8, i8* %177, i64 %163
  store i8* %178, i8** %161, align 8, !tbaa !65
  %179 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 2
  %180 = load i64, i64* %179, align 8, !tbaa !76
  %181 = add i64 %180, %163
  store i64 %181, i64* %179, align 8, !tbaa !76
  %182 = load i32, i32* %5, align 4, !tbaa !57
  br label %183

183:                                              ; preds = %149, %176
  %184 = phi i32 [ %153, %149 ], [ %182, %176 ]
  %185 = add i32 %184, %157
  store i32 %185, i32* %5, align 4, !tbaa !57
  %186 = load i32, i32* %16, align 4, !tbaa !58
  %187 = add i32 %186, %185
  %188 = icmp ugt i32 %187, 2
  br i1 %188, label %189, label %235

189:                                              ; preds = %183
  %190 = load i32, i32* %6, align 4, !tbaa !55
  %191 = sub i32 %190, %186
  %192 = load i8*, i8** %9, align 8, !tbaa !31
  %193 = zext i32 %191 to i64
  %194 = getelementptr inbounds i8, i8* %192, i64 %193
  %195 = load i8, i8* %194, align 1, !tbaa !5
  %196 = zext i8 %195 to i32
  store i32 %196, i32* %17, align 8, !tbaa !62
  %197 = load i32, i32* %18, align 8, !tbaa !30
  %198 = shl i32 %196, %197
  %199 = add i32 %191, 1
  %200 = zext i32 %199 to i64
  %201 = getelementptr inbounds i8, i8* %192, i64 %200
  %202 = load i8, i8* %201, align 1, !tbaa !5
  %203 = zext i8 %202 to i32
  %204 = xor i32 %198, %203
  %205 = load i32, i32* %19, align 4, !tbaa !29
  %206 = and i32 %204, %205
  store i32 %206, i32* %17, align 8, !tbaa !62
  br label %207

207:                                              ; preds = %212, %189
  %208 = phi i32 [ %220, %212 ], [ %206, %189 ]
  %209 = phi i32 [ %232, %212 ], [ %186, %189 ]
  %210 = phi i32 [ %231, %212 ], [ %191, %189 ]
  %211 = icmp eq i32 %209, 0
  br i1 %211, label %235, label %212

212:                                              ; preds = %207
  %213 = shl i32 %208, %197
  %214 = add i32 %210, 2
  %215 = zext i32 %214 to i64
  %216 = getelementptr inbounds i8, i8* %192, i64 %215
  %217 = load i8, i8* %216, align 1, !tbaa !5
  %218 = zext i8 %217 to i32
  %219 = xor i32 %213, %218
  %220 = and i32 %219, %205
  store i32 %220, i32* %17, align 8, !tbaa !62
  %221 = load i16*, i16** %14, align 8, !tbaa !33
  %222 = zext i32 %220 to i64
  %223 = getelementptr inbounds i16, i16* %221, i64 %222
  %224 = load i16, i16* %223, align 2, !tbaa !45
  %225 = load i16*, i16** %15, align 8, !tbaa !32
  %226 = load i32, i32* %20, align 8, !tbaa !26
  %227 = and i32 %226, %210
  %228 = zext i32 %227 to i64
  %229 = getelementptr inbounds i16, i16* %225, i64 %228
  store i16 %224, i16* %229, align 2, !tbaa !45
  %230 = trunc i32 %210 to i16
  store i16 %230, i16* %223, align 2, !tbaa !45
  %231 = add i32 %210, 1
  %232 = add i32 %209, -1
  store i32 %232, i32* %16, align 4, !tbaa !58
  %233 = add i32 %232, %185
  %234 = icmp ult i32 %233, 3
  br i1 %234, label %235, label %207, !llvm.loop !77

235:                                              ; preds = %207, %212, %183
  %236 = icmp ult i32 %185, 262
  br i1 %236, label %237, label %244

237:                                              ; preds = %235
  %238 = load %struct.z_stream_s*, %struct.z_stream_s** %8, align 8, !tbaa !17
  %239 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %238, i64 0, i32 1
  %240 = load i32, i32* %239, align 8, !tbaa !64
  %241 = icmp eq i32 %240, 0
  br i1 %241, label %244, label %242, !llvm.loop !78

242:                                              ; preds = %237
  %243 = load i32, i32* %2, align 8, !tbaa !25
  br label %22

244:                                              ; preds = %235, %142, %237
  %245 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 58
  %246 = load i64, i64* %245, align 8, !tbaa !34
  %247 = load i64, i64* %4, align 8, !tbaa !44
  %248 = icmp ugt i64 %247, %246
  br i1 %248, label %249, label %278

249:                                              ; preds = %244
  %250 = load i32, i32* %6, align 4, !tbaa !55
  %251 = zext i32 %250 to i64
  %252 = load i32, i32* %5, align 4, !tbaa !57
  %253 = zext i32 %252 to i64
  %254 = add nuw nsw i64 %253, %251
  %255 = icmp ult i64 %246, %254
  br i1 %255, label %256, label %263

256:                                              ; preds = %249
  %257 = sub i64 %247, %254
  %258 = icmp ult i64 %257, 258
  %259 = select i1 %258, i64 %257, i64 258
  %260 = load i8*, i8** %9, align 8, !tbaa !31
  %261 = getelementptr inbounds i8, i8* %260, i64 %254
  tail call void @llvm.memset.p0i8.i64(i8* nonnull align 1 %261, i8 0, i64 %259, i1 false)
  %262 = add nuw nsw i64 %259, %254
  br label %276

263:                                              ; preds = %249
  %264 = add nuw nsw i64 %254, 258
  %265 = icmp ugt i64 %264, %246
  br i1 %265, label %266, label %278

266:                                              ; preds = %263
  %267 = sub i64 %264, %246
  %268 = sub i64 %247, %246
  %269 = icmp ugt i64 %267, %268
  %270 = select i1 %269, i64 %268, i64 %267
  %271 = load i8*, i8** %9, align 8, !tbaa !31
  %272 = getelementptr inbounds i8, i8* %271, i64 %246
  %273 = and i64 %270, 4294967295
  tail call void @llvm.memset.p0i8.i64(i8* align 1 %272, i8 0, i64 %273, i1 false)
  %274 = load i64, i64* %245, align 8, !tbaa !34
  %275 = add i64 %274, %270
  br label %276

276:                                              ; preds = %266, %256
  %277 = phi i64 [ %262, %256 ], [ %275, %266 ]
  store i64 %277, i64* %245, align 8, !tbaa !34
  br label %278

278:                                              ; preds = %276, %263, %244
  ret void
}

; Function Attrs: mustprogress nofree nosync nounwind uwtable willreturn
define dso_local i32 @deflateGetDictionary(%struct.z_stream_s* noundef readonly %0, i8* noundef writeonly %1, i32* noundef writeonly %2) local_unnamed_addr #3 {
  %4 = icmp eq %struct.z_stream_s* %0, null
  br i1 %4, label %50, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %7 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %6, align 8, !tbaa !13
  %8 = icmp eq i8* (i8*, i32, i32)* %7, null
  br i1 %8, label %50, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %11 = load void (i8*, i8*)*, void (i8*, i8*)** %10, align 8, !tbaa !15
  %12 = icmp eq void (i8*, i8*)* %11, null
  br i1 %12, label %50, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %15 = load %struct.internal_state*, %struct.internal_state** %14, align 8, !tbaa !16
  %16 = icmp eq %struct.internal_state* %15, null
  br i1 %16, label %50, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 0
  %19 = load %struct.z_stream_s*, %struct.z_stream_s** %18, align 8, !tbaa !17
  %20 = icmp eq %struct.z_stream_s* %19, %0
  br i1 %20, label %21, label %50

21:                                               ; preds = %17
  %22 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 1
  %23 = load i32, i32* %22, align 8, !tbaa !21
  switch i32 %23, label %50 [
    i32 42, label %24
    i32 57, label %24
    i32 69, label %24
    i32 73, label %24
    i32 91, label %24
    i32 103, label %24
    i32 113, label %24
    i32 666, label %24
  ]

24:                                               ; preds = %21, %21, %21, %21, %21, %21, %21, %21
  %25 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 27
  %26 = load i32, i32* %25, align 4, !tbaa !55
  %27 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 29
  %28 = load i32, i32* %27, align 4, !tbaa !57
  %29 = add i32 %28, %26
  %30 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 11
  %31 = load i32, i32* %30, align 8, !tbaa !25
  %32 = icmp ugt i32 %29, %31
  %33 = select i1 %32, i32 %31, i32 %29
  %34 = icmp ne i8* %1, null
  %35 = icmp ne i32 %33, 0
  %36 = select i1 %34, i1 %35, i1 false
  br i1 %36, label %37, label %47

37:                                               ; preds = %24
  %38 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 14
  %39 = load i8*, i8** %38, align 8, !tbaa !31
  %40 = zext i32 %26 to i64
  %41 = getelementptr inbounds i8, i8* %39, i64 %40
  %42 = zext i32 %28 to i64
  %43 = getelementptr inbounds i8, i8* %41, i64 %42
  %44 = zext i32 %33 to i64
  %45 = sub nsw i64 0, %44
  %46 = getelementptr inbounds i8, i8* %43, i64 %45
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 1 %1, i8* align 1 %46, i64 %44, i1 false)
  br label %47

47:                                               ; preds = %37, %24
  %48 = icmp eq i32* %2, null
  br i1 %48, label %50, label %49

49:                                               ; preds = %47
  store i32 %33, i32* %2, align 4, !tbaa !79
  br label %50

50:                                               ; preds = %13, %17, %21, %3, %5, %9, %47, %49
  %51 = phi i32 [ 0, %49 ], [ 0, %47 ], [ -2, %9 ], [ -2, %5 ], [ -2, %3 ], [ -2, %21 ], [ -2, %17 ], [ -2, %13 ]
  ret i32 %51
}

; Function Attrs: argmemonly mustprogress nofree nounwind willreturn
declare void @llvm.memcpy.p0i8.p0i8.i64(i8* noalias nocapture writeonly, i8* noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: nounwind uwtable
define dso_local i32 @deflateResetKeep(%struct.z_stream_s* noundef %0) local_unnamed_addr #0 {
  %2 = icmp eq %struct.z_stream_s* %0, null
  br i1 %2, label %50, label %3

3:                                                ; preds = %1
  %4 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %5 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %4, align 8, !tbaa !13
  %6 = icmp eq i8* (i8*, i32, i32)* %5, null
  br i1 %6, label %50, label %7

7:                                                ; preds = %3
  %8 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %9 = load void (i8*, i8*)*, void (i8*, i8*)** %8, align 8, !tbaa !15
  %10 = icmp eq void (i8*, i8*)* %9, null
  br i1 %10, label %50, label %11

11:                                               ; preds = %7
  %12 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %13 = load %struct.internal_state*, %struct.internal_state** %12, align 8, !tbaa !16
  %14 = icmp eq %struct.internal_state* %13, null
  br i1 %14, label %50, label %15

15:                                               ; preds = %11
  %16 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 0
  %17 = load %struct.z_stream_s*, %struct.z_stream_s** %16, align 8, !tbaa !17
  %18 = icmp eq %struct.z_stream_s* %17, %0
  br i1 %18, label %19, label %50

19:                                               ; preds = %15
  %20 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 1
  %21 = load i32, i32* %20, align 8, !tbaa !21
  switch i32 %21, label %50 [
    i32 42, label %22
    i32 57, label %22
    i32 69, label %22
    i32 73, label %22
    i32 91, label %22
    i32 103, label %22
    i32 113, label %22
    i32 666, label %22
  ]

22:                                               ; preds = %19, %19, %19, %19, %19, %19, %19, %19
  %23 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 5
  %24 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 2
  store i64 0, i64* %24, align 8, !tbaa !76
  %25 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 11
  %26 = bitcast i64* %23 to i8*
  call void @llvm.memset.p0i8.i64(i8* noundef nonnull align 8 dereferenceable(16) %26, i8 0, i64 16, i1 false)
  store i32 2, i32* %25, align 8, !tbaa !80
  %27 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 5
  store i64 0, i64* %27, align 8, !tbaa !81
  %28 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 2
  %29 = load i8*, i8** %28, align 8, !tbaa !36
  %30 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 4
  store i8* %29, i8** %30, align 8, !tbaa !82
  %31 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 6
  %32 = load i32, i32* %31, align 8, !tbaa !22
  %33 = icmp slt i32 %32, 0
  br i1 %33, label %34, label %36

34:                                               ; preds = %22
  %35 = sub nsw i32 0, %32
  store i32 %35, i32* %31, align 8, !tbaa !22
  br label %36

36:                                               ; preds = %34, %22
  %37 = phi i32 [ %35, %34 ], [ %32, %22 ]
  %38 = icmp eq i32 %37, 2
  %39 = icmp eq i32 %37, 0
  %40 = select i1 %39, i32 113, i32 42
  %41 = select i1 %38, i32 57, i32 %40
  store i32 %41, i32* %20, align 8, !tbaa !21
  br i1 %38, label %42, label %44

42:                                               ; preds = %36
  %43 = tail call i64 @crc32(i64 noundef 0, i8* noundef null, i32 noundef 0) #10
  br label %46

44:                                               ; preds = %36
  %45 = tail call i64 @adler32(i64 noundef 0, i8* noundef null, i32 noundef 0) #10
  br label %46

46:                                               ; preds = %44, %42
  %47 = phi i64 [ %43, %42 ], [ %45, %44 ]
  %48 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  store i64 %47, i64* %48, align 8, !tbaa !63
  %49 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %13, i64 0, i32 10
  store i32 0, i32* %49, align 4, !tbaa !83
  tail call void @_tr_init(%struct.internal_state* noundef nonnull %13) #10
  br label %50

50:                                               ; preds = %11, %15, %19, %1, %3, %7, %46
  %51 = phi i32 [ 0, %46 ], [ -2, %7 ], [ -2, %3 ], [ -2, %1 ], [ -2, %19 ], [ -2, %15 ], [ -2, %11 ]
  ret i32 %51
}

declare i64 @crc32(i64 noundef, i8* noundef, i32 noundef) local_unnamed_addr #1

declare void @_tr_init(%struct.internal_state* noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree norecurse nosync nounwind uwtable willreturn
define dso_local i32 @deflateSetHeader(%struct.z_stream_s* noundef readonly %0, %struct.gz_header_s* noundef %1) local_unnamed_addr #5 {
  %3 = icmp eq %struct.z_stream_s* %0, null
  br i1 %3, label %29, label %4

4:                                                ; preds = %2
  %5 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %6 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %5, align 8, !tbaa !13
  %7 = icmp eq i8* (i8*, i32, i32)* %6, null
  br i1 %7, label %29, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %10 = load void (i8*, i8*)*, void (i8*, i8*)** %9, align 8, !tbaa !15
  %11 = icmp eq void (i8*, i8*)* %10, null
  br i1 %11, label %29, label %12

12:                                               ; preds = %8
  %13 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %14 = load %struct.internal_state*, %struct.internal_state** %13, align 8, !tbaa !16
  %15 = icmp eq %struct.internal_state* %14, null
  br i1 %15, label %29, label %16

16:                                               ; preds = %12
  %17 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 0
  %18 = load %struct.z_stream_s*, %struct.z_stream_s** %17, align 8, !tbaa !17
  %19 = icmp eq %struct.z_stream_s* %18, %0
  br i1 %19, label %20, label %29

20:                                               ; preds = %16
  %21 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 1
  %22 = load i32, i32* %21, align 8, !tbaa !21
  switch i32 %22, label %29 [
    i32 42, label %23
    i32 57, label %23
    i32 69, label %23
    i32 73, label %23
    i32 91, label %23
    i32 103, label %23
    i32 113, label %23
    i32 666, label %23
  ]

23:                                               ; preds = %20, %20, %20, %20, %20, %20, %20, %20
  %24 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 6
  %25 = load i32, i32* %24, align 8, !tbaa !22
  %26 = icmp eq i32 %25, 2
  br i1 %26, label %27, label %29

27:                                               ; preds = %23
  %28 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 7
  store %struct.gz_header_s* %1, %struct.gz_header_s** %28, align 8, !tbaa !23
  br label %29

29:                                               ; preds = %12, %16, %20, %2, %4, %8, %23, %27
  %30 = phi i32 [ 0, %27 ], [ -2, %23 ], [ -2, %8 ], [ -2, %4 ], [ -2, %2 ], [ -2, %20 ], [ -2, %16 ], [ -2, %12 ]
  ret i32 %30
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind uwtable willreturn
define dso_local i32 @deflatePending(%struct.z_stream_s* noundef readonly %0, i32* noundef writeonly %1, i32* noundef writeonly %2) local_unnamed_addr #5 {
  %4 = icmp eq %struct.z_stream_s* %0, null
  br i1 %4, label %35, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %7 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %6, align 8, !tbaa !13
  %8 = icmp eq i8* (i8*, i32, i32)* %7, null
  br i1 %8, label %35, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %11 = load void (i8*, i8*)*, void (i8*, i8*)** %10, align 8, !tbaa !15
  %12 = icmp eq void (i8*, i8*)* %11, null
  br i1 %12, label %35, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %15 = load %struct.internal_state*, %struct.internal_state** %14, align 8, !tbaa !16
  %16 = icmp eq %struct.internal_state* %15, null
  br i1 %16, label %35, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 0
  %19 = load %struct.z_stream_s*, %struct.z_stream_s** %18, align 8, !tbaa !17
  %20 = icmp eq %struct.z_stream_s* %19, %0
  br i1 %20, label %21, label %35

21:                                               ; preds = %17
  %22 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 1
  %23 = load i32, i32* %22, align 8, !tbaa !21
  switch i32 %23, label %35 [
    i32 42, label %24
    i32 57, label %24
    i32 69, label %24
    i32 73, label %24
    i32 91, label %24
    i32 103, label %24
    i32 113, label %24
    i32 666, label %24
  ]

24:                                               ; preds = %21, %21, %21, %21, %21, %21, %21, %21
  %25 = icmp eq i32* %1, null
  br i1 %25, label %30, label %26

26:                                               ; preds = %24
  %27 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 5
  %28 = load i64, i64* %27, align 8, !tbaa !81
  %29 = trunc i64 %28 to i32
  store i32 %29, i32* %1, align 4, !tbaa !79
  br label %30

30:                                               ; preds = %26, %24
  %31 = icmp eq i32* %2, null
  br i1 %31, label %35, label %32

32:                                               ; preds = %30
  %33 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 57
  %34 = load i32, i32* %33, align 4, !tbaa !84
  store i32 %34, i32* %2, align 4, !tbaa !79
  br label %35

35:                                               ; preds = %13, %17, %21, %3, %5, %9, %30, %32
  %36 = phi i32 [ 0, %32 ], [ 0, %30 ], [ -2, %9 ], [ -2, %5 ], [ -2, %3 ], [ -2, %21 ], [ -2, %17 ], [ -2, %13 ]
  ret i32 %36
}

; Function Attrs: nounwind uwtable
define dso_local i32 @deflatePrime(%struct.z_stream_s* noundef readonly %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq %struct.z_stream_s* %0, null
  br i1 %4, label %53, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %7 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %6, align 8, !tbaa !13
  %8 = icmp eq i8* (i8*, i32, i32)* %7, null
  br i1 %8, label %53, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %11 = load void (i8*, i8*)*, void (i8*, i8*)** %10, align 8, !tbaa !15
  %12 = icmp eq void (i8*, i8*)* %11, null
  br i1 %12, label %53, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %15 = load %struct.internal_state*, %struct.internal_state** %14, align 8, !tbaa !16
  %16 = icmp eq %struct.internal_state* %15, null
  br i1 %16, label %53, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 0
  %19 = load %struct.z_stream_s*, %struct.z_stream_s** %18, align 8, !tbaa !17
  %20 = icmp eq %struct.z_stream_s* %19, %0
  br i1 %20, label %21, label %53

21:                                               ; preds = %17
  %22 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 1
  %23 = load i32, i32* %22, align 8, !tbaa !21
  switch i32 %23, label %53 [
    i32 42, label %24
    i32 57, label %24
    i32 69, label %24
    i32 73, label %24
    i32 91, label %24
    i32 103, label %24
    i32 113, label %24
    i32 666, label %24
  ]

24:                                               ; preds = %21, %21, %21, %21, %21, %21, %21, %21
  %25 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 51
  %26 = bitcast i16** %25 to i8**
  %27 = load i8*, i8** %26, align 8, !tbaa !39
  %28 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 4
  %29 = load i8*, i8** %28, align 8, !tbaa !82
  %30 = getelementptr inbounds i8, i8* %29, i64 2
  %31 = icmp ult i8* %27, %30
  br i1 %31, label %53, label %32

32:                                               ; preds = %24
  %33 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 57
  %34 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 56
  br label %35

35:                                               ; preds = %32, %35
  %36 = phi i32 [ %51, %35 ], [ %1, %32 ]
  %37 = phi i32 [ %50, %35 ], [ %2, %32 ]
  %38 = load i32, i32* %33, align 4, !tbaa !84
  %39 = sub nsw i32 16, %38
  %40 = icmp sgt i32 %39, %36
  %41 = select i1 %40, i32 %36, i32 %39
  %42 = shl nsw i32 -1, %41
  %43 = xor i32 %42, -1
  %44 = and i32 %37, %43
  %45 = shl i32 %44, %38
  %46 = load i16, i16* %34, align 8, !tbaa !85
  %47 = trunc i32 %45 to i16
  %48 = or i16 %46, %47
  store i16 %48, i16* %34, align 8, !tbaa !85
  %49 = add nsw i32 %41, %38
  store i32 %49, i32* %33, align 4, !tbaa !84
  tail call void @_tr_flush_bits(%struct.internal_state* noundef nonnull %15) #10
  %50 = ashr i32 %37, %41
  %51 = sub nsw i32 %36, %41
  %52 = icmp eq i32 %51, 0
  br i1 %52, label %53, label %35, !llvm.loop !86

53:                                               ; preds = %35, %13, %17, %21, %3, %5, %9, %24
  %54 = phi i32 [ -5, %24 ], [ -2, %9 ], [ -2, %5 ], [ -2, %3 ], [ -2, %21 ], [ -2, %17 ], [ -2, %13 ], [ 0, %35 ]
  ret i32 %54
}

declare void @_tr_flush_bits(%struct.internal_state* noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local i32 @deflateParams(%struct.z_stream_s* noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 {
  %4 = icmp eq %struct.z_stream_s* %0, null
  br i1 %4, label %103, label %5

5:                                                ; preds = %3
  %6 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %7 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %6, align 8, !tbaa !13
  %8 = icmp eq i8* (i8*, i32, i32)* %7, null
  br i1 %8, label %103, label %9

9:                                                ; preds = %5
  %10 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %11 = load void (i8*, i8*)*, void (i8*, i8*)** %10, align 8, !tbaa !15
  %12 = icmp eq void (i8*, i8*)* %11, null
  br i1 %12, label %103, label %13

13:                                               ; preds = %9
  %14 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %15 = load %struct.internal_state*, %struct.internal_state** %14, align 8, !tbaa !16
  %16 = icmp eq %struct.internal_state* %15, null
  br i1 %16, label %103, label %17

17:                                               ; preds = %13
  %18 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 0
  %19 = load %struct.z_stream_s*, %struct.z_stream_s** %18, align 8, !tbaa !17
  %20 = icmp eq %struct.z_stream_s* %19, %0
  br i1 %20, label %21, label %103

21:                                               ; preds = %17
  %22 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 1
  %23 = load i32, i32* %22, align 8, !tbaa !21
  switch i32 %23, label %103 [
    i32 42, label %24
    i32 57, label %24
    i32 69, label %24
    i32 73, label %24
    i32 91, label %24
    i32 103, label %24
    i32 113, label %24
    i32 666, label %24
  ]

24:                                               ; preds = %21, %21, %21, %21, %21, %21, %21, %21
  %25 = icmp eq i32 %1, -1
  %26 = select i1 %25, i32 6, i32 %1
  %27 = icmp ugt i32 %26, 9
  %28 = icmp ugt i32 %2, 4
  %29 = or i1 %28, %27
  br i1 %29, label %103, label %30

30:                                               ; preds = %24
  %31 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 33
  %32 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 34
  %33 = load i32, i32* %32, align 8, !tbaa !42
  %34 = icmp eq i32 %33, %2
  br i1 %34, label %35, label %44

35:                                               ; preds = %30
  %36 = load i32, i32* %31, align 4, !tbaa !41
  %37 = sext i32 %36 to i64
  %38 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %37, i32 4
  %39 = load i32 (%struct.internal_state*, i32)*, i32 (%struct.internal_state*, i32)** %38, align 8, !tbaa !87
  %40 = zext i32 %26 to i64
  %41 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %40, i32 4
  %42 = load i32 (%struct.internal_state*, i32)*, i32 (%struct.internal_state*, i32)** %41, align 8, !tbaa !87
  %43 = icmp eq i32 (%struct.internal_state*, i32)* %39, %42
  br i1 %43, label %55, label %44

44:                                               ; preds = %35, %30
  %45 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 58
  %46 = load i64, i64* %45, align 8, !tbaa !34
  %47 = icmp eq i64 %46, 0
  br i1 %47, label %55, label %48

48:                                               ; preds = %44
  %49 = tail call i32 @deflate(%struct.z_stream_s* noundef nonnull %0, i32 noundef 5)
  %50 = icmp eq i32 %49, -2
  br i1 %50, label %103, label %51

51:                                               ; preds = %48
  %52 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 4
  %53 = load i32, i32* %52, align 8, !tbaa !88
  %54 = icmp eq i32 %53, 0
  br i1 %54, label %103, label %55

55:                                               ; preds = %51, %44, %35
  %56 = load i32, i32* %31, align 4, !tbaa !41
  %57 = icmp eq i32 %56, %26
  br i1 %57, label %102, label %58

58:                                               ; preds = %55
  %59 = icmp eq i32 %56, 0
  br i1 %59, label %60, label %84

60:                                               ; preds = %58
  %61 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 54
  %62 = load i32, i32* %61, align 8, !tbaa !89
  switch i32 %62, label %71 [
    i32 0, label %84
    i32 1, label %63
  ]

63:                                               ; preds = %60
  tail call fastcc void @slide_hash(%struct.internal_state* noundef nonnull %15)
  %64 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 17
  %65 = bitcast i16** %64 to i8**
  %66 = load i8*, i8** %65, align 8, !tbaa !33
  %67 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 19
  %68 = load i32, i32* %67, align 4, !tbaa !28
  %69 = add i32 %68, -1
  %70 = zext i32 %69 to i64
  br label %80

71:                                               ; preds = %60
  %72 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 17
  %73 = load i16*, i16** %72, align 8, !tbaa !33
  %74 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 19
  %75 = load i32, i32* %74, align 4, !tbaa !28
  %76 = add i32 %75, -1
  %77 = zext i32 %76 to i64
  %78 = getelementptr inbounds i16, i16* %73, i64 %77
  store i16 0, i16* %78, align 2, !tbaa !45
  %79 = bitcast i16* %73 to i8*
  br label %80

80:                                               ; preds = %71, %63
  %81 = phi i64 [ %77, %71 ], [ %70, %63 ]
  %82 = phi i8* [ %79, %71 ], [ %66, %63 ]
  %83 = shl nuw nsw i64 %81, 1
  tail call void @llvm.memset.p0i8.i64(i8* align 1 %82, i8 0, i64 %83, i1 false)
  store i32 0, i32* %61, align 8, !tbaa !89
  br label %84

84:                                               ; preds = %60, %80, %58
  store i32 %26, i32* %31, align 4, !tbaa !41
  %85 = zext i32 %26 to i64
  %86 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %85, i32 1
  %87 = load i16, i16* %86, align 2, !tbaa !46
  %88 = zext i16 %87 to i32
  %89 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 32
  store i32 %88, i32* %89, align 8, !tbaa !48
  %90 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %85, i32 0
  %91 = load i16, i16* %90, align 16, !tbaa !49
  %92 = zext i16 %91 to i32
  %93 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 35
  store i32 %92, i32* %93, align 4, !tbaa !50
  %94 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %85, i32 2
  %95 = load i16, i16* %94, align 4, !tbaa !51
  %96 = zext i16 %95 to i32
  %97 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 36
  store i32 %96, i32* %97, align 8, !tbaa !52
  %98 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %85, i32 3
  %99 = load i16, i16* %98, align 2, !tbaa !53
  %100 = zext i16 %99 to i32
  %101 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %15, i64 0, i32 31
  store i32 %100, i32* %101, align 4, !tbaa !54
  br label %102

102:                                              ; preds = %84, %55
  store i32 %2, i32* %32, align 8, !tbaa !42
  br label %103

103:                                              ; preds = %48, %13, %17, %21, %3, %5, %9, %24, %51, %102
  %104 = phi i32 [ 0, %102 ], [ -5, %51 ], [ -2, %24 ], [ -2, %9 ], [ -2, %5 ], [ -2, %3 ], [ -2, %21 ], [ -2, %17 ], [ -2, %13 ], [ -2, %48 ]
  ret i32 %104
}

; Function Attrs: nounwind uwtable
define dso_local i32 @deflate(%struct.z_stream_s* noundef %0, i32 noundef %1) local_unnamed_addr #0 {
  %3 = icmp eq %struct.z_stream_s* %0, null
  br i1 %3, label %910, label %4

4:                                                ; preds = %2
  %5 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %6 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %5, align 8, !tbaa !13
  %7 = icmp eq i8* (i8*, i32, i32)* %6, null
  br i1 %7, label %910, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %10 = load void (i8*, i8*)*, void (i8*, i8*)** %9, align 8, !tbaa !15
  %11 = icmp eq void (i8*, i8*)* %10, null
  br i1 %11, label %910, label %12

12:                                               ; preds = %8
  %13 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %14 = load %struct.internal_state*, %struct.internal_state** %13, align 8, !tbaa !16
  %15 = icmp eq %struct.internal_state* %14, null
  br i1 %15, label %910, label %16

16:                                               ; preds = %12
  %17 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 0
  %18 = load %struct.z_stream_s*, %struct.z_stream_s** %17, align 8, !tbaa !17
  %19 = icmp eq %struct.z_stream_s* %18, %0
  br i1 %19, label %20, label %910

20:                                               ; preds = %16
  %21 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 1
  %22 = load i32, i32* %21, align 8, !tbaa !21
  switch i32 %22, label %910 [
    i32 42, label %23
    i32 57, label %23
    i32 69, label %23
    i32 73, label %23
    i32 91, label %23
    i32 103, label %23
    i32 113, label %23
    i32 666, label %23
  ]

23:                                               ; preds = %20, %20, %20, %20, %20, %20, %20, %20
  %24 = icmp ugt i32 %1, 5
  br i1 %24, label %910, label %25

25:                                               ; preds = %23
  %26 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 3
  %27 = load i8*, i8** %26, align 8, !tbaa !90
  %28 = icmp eq i8* %27, null
  br i1 %28, label %41, label %29

29:                                               ; preds = %25
  %30 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 1
  %31 = load i32, i32* %30, align 8, !tbaa !64
  %32 = icmp eq i32 %31, 0
  br i1 %32, label %37, label %33

33:                                               ; preds = %29
  %34 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 0
  %35 = load i8*, i8** %34, align 8, !tbaa !65
  %36 = icmp eq i8* %35, null
  br i1 %36, label %41, label %37

37:                                               ; preds = %33, %29
  %38 = icmp eq i32 %22, 666
  %39 = icmp ne i32 %1, 4
  %40 = and i1 %39, %38
  br i1 %40, label %41, label %44

41:                                               ; preds = %37, %33, %25
  %42 = load i8*, i8** getelementptr inbounds ([10 x i8*], [10 x i8*]* @z_errmsg, i64 0, i64 4), align 16, !tbaa !38
  %43 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 6
  store i8* %42, i8** %43, align 8, !tbaa !8
  br label %910

44:                                               ; preds = %37
  %45 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 4
  %46 = load i32, i32* %45, align 8, !tbaa !88
  %47 = icmp eq i32 %46, 0
  br i1 %47, label %48, label %51

48:                                               ; preds = %44
  %49 = load i8*, i8** getelementptr inbounds ([10 x i8*], [10 x i8*]* @z_errmsg, i64 0, i64 7), align 8, !tbaa !38
  %50 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 6
  store i8* %49, i8** %50, align 8, !tbaa !8
  br label %910

51:                                               ; preds = %44
  %52 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 10
  %53 = load i32, i32* %52, align 4, !tbaa !83
  store i32 %1, i32* %52, align 4, !tbaa !83
  %54 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 5
  %55 = load i64, i64* %54, align 8, !tbaa !81
  %56 = icmp eq i64 %55, 0
  br i1 %56, label %91, label %57

57:                                               ; preds = %51
  tail call void @_tr_flush_bits(%struct.internal_state* noundef nonnull %14) #10
  %58 = load i64, i64* %54, align 8, !tbaa !81
  %59 = trunc i64 %58 to i32
  %60 = load i32, i32* %45, align 8, !tbaa !88
  %61 = icmp ult i32 %60, %59
  %62 = select i1 %61, i32 %60, i32 %59
  %63 = icmp eq i32 %62, 0
  br i1 %63, label %84, label %64

64:                                               ; preds = %57
  %65 = load i8*, i8** %26, align 8, !tbaa !90
  %66 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 4
  %67 = load i8*, i8** %66, align 8, !tbaa !82
  %68 = zext i32 %62 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %65, i8* align 1 %67, i64 %68, i1 false) #10
  %69 = load i8*, i8** %26, align 8, !tbaa !90
  %70 = getelementptr inbounds i8, i8* %69, i64 %68
  store i8* %70, i8** %26, align 8, !tbaa !90
  %71 = load i8*, i8** %66, align 8, !tbaa !82
  %72 = getelementptr inbounds i8, i8* %71, i64 %68
  store i8* %72, i8** %66, align 8, !tbaa !82
  %73 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 5
  %74 = load i64, i64* %73, align 8, !tbaa !91
  %75 = add i64 %74, %68
  store i64 %75, i64* %73, align 8, !tbaa !91
  %76 = load i32, i32* %45, align 8, !tbaa !88
  %77 = sub i32 %76, %62
  store i32 %77, i32* %45, align 8, !tbaa !88
  %78 = load i64, i64* %54, align 8, !tbaa !81
  %79 = sub i64 %78, %68
  store i64 %79, i64* %54, align 8, !tbaa !81
  %80 = icmp eq i64 %79, 0
  br i1 %80, label %81, label %84

81:                                               ; preds = %64
  %82 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %83 = load i8*, i8** %82, align 8, !tbaa !36
  store i8* %83, i8** %66, align 8, !tbaa !82
  br label %84

84:                                               ; preds = %57, %64, %81
  %85 = phi i64 [ %58, %57 ], [ %79, %64 ], [ 0, %81 ]
  %86 = phi i32 [ %60, %57 ], [ %77, %64 ], [ %77, %81 ]
  %87 = icmp eq i32 %86, 0
  br i1 %87, label %90, label %88

88:                                               ; preds = %84
  %89 = load i32, i32* %21, align 8, !tbaa !21
  br label %106

90:                                               ; preds = %84
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

91:                                               ; preds = %51
  br i1 %32, label %92, label %106

92:                                               ; preds = %91
  %93 = shl nuw nsw i32 %1, 1
  %94 = icmp ugt i32 %1, 4
  %95 = select i1 %94, i32 -9, i32 0
  %96 = add nsw i32 %95, %93
  %97 = shl nsw i32 %53, 1
  %98 = icmp sgt i32 %53, 4
  %99 = select i1 %98, i32 -9, i32 0
  %100 = add i32 %99, %97
  %101 = icmp sle i32 %96, %100
  %102 = and i1 %39, %101
  br i1 %102, label %103, label %106

103:                                              ; preds = %92
  %104 = load i8*, i8** getelementptr inbounds ([10 x i8*], [10 x i8*]* @z_errmsg, i64 0, i64 7), align 8, !tbaa !38
  %105 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 6
  store i8* %104, i8** %105, align 8, !tbaa !8
  br label %910

106:                                              ; preds = %88, %91, %92
  %107 = phi i64 [ %85, %88 ], [ 0, %91 ], [ 0, %92 ]
  %108 = phi i32 [ %89, %88 ], [ %22, %91 ], [ %22, %92 ]
  switch i32 %108, label %191 [
    i32 666, label %109
    i32 42, label %115
  ]

109:                                              ; preds = %106
  %110 = load i32, i32* %30, align 8, !tbaa !64
  %111 = icmp eq i32 %110, 0
  br i1 %111, label %744, label %112

112:                                              ; preds = %109
  %113 = load i8*, i8** getelementptr inbounds ([10 x i8*], [10 x i8*]* @z_errmsg, i64 0, i64 7), align 8, !tbaa !38
  %114 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 6
  store i8* %113, i8** %114, align 8, !tbaa !8
  br label %910

115:                                              ; preds = %106
  %116 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 12
  %117 = load i32, i32* %116, align 4, !tbaa !24
  %118 = shl i32 %117, 12
  %119 = add i32 %118, -30720
  %120 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 34
  %121 = load i32, i32* %120, align 8, !tbaa !42
  %122 = icmp sgt i32 %121, 1
  br i1 %122, label %132, label %123

123:                                              ; preds = %115
  %124 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 33
  %125 = load i32, i32* %124, align 4, !tbaa !41
  %126 = icmp slt i32 %125, 2
  br i1 %126, label %132, label %127

127:                                              ; preds = %123
  %128 = icmp ult i32 %125, 6
  br i1 %128, label %132, label %129

129:                                              ; preds = %127
  %130 = icmp eq i32 %125, 6
  %131 = select i1 %130, i32 128, i32 192
  br label %132

132:                                              ; preds = %129, %127, %115, %123
  %133 = phi i32 [ 0, %123 ], [ 0, %115 ], [ 64, %127 ], [ %131, %129 ]
  %134 = or i32 %133, %119
  %135 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 27
  %136 = load i32, i32* %135, align 4, !tbaa !55
  %137 = icmp eq i32 %136, 0
  %138 = or i32 %134, 32
  %139 = select i1 %137, i32 %134, i32 %138
  %140 = urem i32 %139, 31
  %141 = or i32 %140, %139
  %142 = lshr i32 %139, 8
  %143 = trunc i32 %142 to i8
  %144 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %145 = load i8*, i8** %144, align 8, !tbaa !36
  %146 = add i64 %107, 1
  store i64 %146, i64* %54, align 8, !tbaa !81
  %147 = getelementptr inbounds i8, i8* %145, i64 %107
  store i8 %143, i8* %147, align 1, !tbaa !5
  %148 = trunc i32 %141 to i8
  %149 = xor i8 %148, 31
  %150 = load i8*, i8** %144, align 8, !tbaa !36
  %151 = load i64, i64* %54, align 8, !tbaa !81
  %152 = add i64 %151, 1
  store i64 %152, i64* %54, align 8, !tbaa !81
  %153 = getelementptr inbounds i8, i8* %150, i64 %151
  store i8 %149, i8* %153, align 1, !tbaa !5
  %154 = load i32, i32* %135, align 4, !tbaa !55
  %155 = icmp eq i32 %154, 0
  br i1 %155, label %183, label %156

156:                                              ; preds = %132
  %157 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  %158 = load i64, i64* %157, align 8, !tbaa !63
  %159 = lshr i64 %158, 16
  %160 = lshr i64 %158, 24
  %161 = trunc i64 %160 to i8
  %162 = load i8*, i8** %144, align 8, !tbaa !36
  %163 = load i64, i64* %54, align 8, !tbaa !81
  %164 = add i64 %163, 1
  store i64 %164, i64* %54, align 8, !tbaa !81
  %165 = getelementptr inbounds i8, i8* %162, i64 %163
  store i8 %161, i8* %165, align 1, !tbaa !5
  %166 = trunc i64 %159 to i8
  %167 = load i8*, i8** %144, align 8, !tbaa !36
  %168 = load i64, i64* %54, align 8, !tbaa !81
  %169 = add i64 %168, 1
  store i64 %169, i64* %54, align 8, !tbaa !81
  %170 = getelementptr inbounds i8, i8* %167, i64 %168
  store i8 %166, i8* %170, align 1, !tbaa !5
  %171 = load i64, i64* %157, align 8, !tbaa !63
  %172 = trunc i64 %171 to i8
  %173 = lshr i64 %171, 8
  %174 = trunc i64 %173 to i8
  %175 = load i8*, i8** %144, align 8, !tbaa !36
  %176 = load i64, i64* %54, align 8, !tbaa !81
  %177 = add i64 %176, 1
  store i64 %177, i64* %54, align 8, !tbaa !81
  %178 = getelementptr inbounds i8, i8* %175, i64 %176
  store i8 %174, i8* %178, align 1, !tbaa !5
  %179 = load i8*, i8** %144, align 8, !tbaa !36
  %180 = load i64, i64* %54, align 8, !tbaa !81
  %181 = add i64 %180, 1
  store i64 %181, i64* %54, align 8, !tbaa !81
  %182 = getelementptr inbounds i8, i8* %179, i64 %180
  store i8 %172, i8* %182, align 1, !tbaa !5
  br label %183

183:                                              ; preds = %156, %132
  %184 = tail call i64 @adler32(i64 noundef 0, i8* noundef null, i32 noundef 0) #10
  %185 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  store i64 %184, i64* %185, align 8, !tbaa !63
  store i32 113, i32* %21, align 8, !tbaa !21
  tail call fastcc void @flush_pending(%struct.z_stream_s* noundef nonnull %0)
  %186 = load i64, i64* %54, align 8, !tbaa !81
  %187 = icmp eq i64 %186, 0
  br i1 %187, label %188, label %190

188:                                              ; preds = %183
  %189 = load i32, i32* %21, align 8, !tbaa !21
  br label %191

190:                                              ; preds = %183
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

191:                                              ; preds = %188, %106
  %192 = phi i32 [ %108, %106 ], [ %189, %188 ]
  %193 = icmp eq i32 %192, 57
  br i1 %193, label %194, label %382

194:                                              ; preds = %191
  %195 = tail call i64 @crc32(i64 noundef 0, i8* noundef null, i32 noundef 0) #10
  %196 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  store i64 %195, i64* %196, align 8, !tbaa !63
  %197 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %198 = load i8*, i8** %197, align 8, !tbaa !36
  %199 = load i64, i64* %54, align 8, !tbaa !81
  %200 = add i64 %199, 1
  store i64 %200, i64* %54, align 8, !tbaa !81
  %201 = getelementptr inbounds i8, i8* %198, i64 %199
  store i8 31, i8* %201, align 1, !tbaa !5
  %202 = load i8*, i8** %197, align 8, !tbaa !36
  %203 = load i64, i64* %54, align 8, !tbaa !81
  %204 = add i64 %203, 1
  store i64 %204, i64* %54, align 8, !tbaa !81
  %205 = getelementptr inbounds i8, i8* %202, i64 %203
  store i8 -117, i8* %205, align 1, !tbaa !5
  %206 = load i8*, i8** %197, align 8, !tbaa !36
  %207 = load i64, i64* %54, align 8, !tbaa !81
  %208 = add i64 %207, 1
  store i64 %208, i64* %54, align 8, !tbaa !81
  %209 = getelementptr inbounds i8, i8* %206, i64 %207
  store i8 8, i8* %209, align 1, !tbaa !5
  %210 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 7
  %211 = load %struct.gz_header_s*, %struct.gz_header_s** %210, align 8, !tbaa !23
  %212 = icmp eq %struct.gz_header_s* %211, null
  br i1 %212, label %213, label %259

213:                                              ; preds = %194
  %214 = load i8*, i8** %197, align 8, !tbaa !36
  %215 = load i64, i64* %54, align 8, !tbaa !81
  %216 = add i64 %215, 1
  store i64 %216, i64* %54, align 8, !tbaa !81
  %217 = getelementptr inbounds i8, i8* %214, i64 %215
  store i8 0, i8* %217, align 1, !tbaa !5
  %218 = load i8*, i8** %197, align 8, !tbaa !36
  %219 = load i64, i64* %54, align 8, !tbaa !81
  %220 = add i64 %219, 1
  store i64 %220, i64* %54, align 8, !tbaa !81
  %221 = getelementptr inbounds i8, i8* %218, i64 %219
  store i8 0, i8* %221, align 1, !tbaa !5
  %222 = load i8*, i8** %197, align 8, !tbaa !36
  %223 = load i64, i64* %54, align 8, !tbaa !81
  %224 = add i64 %223, 1
  store i64 %224, i64* %54, align 8, !tbaa !81
  %225 = getelementptr inbounds i8, i8* %222, i64 %223
  store i8 0, i8* %225, align 1, !tbaa !5
  %226 = load i8*, i8** %197, align 8, !tbaa !36
  %227 = load i64, i64* %54, align 8, !tbaa !81
  %228 = add i64 %227, 1
  store i64 %228, i64* %54, align 8, !tbaa !81
  %229 = getelementptr inbounds i8, i8* %226, i64 %227
  store i8 0, i8* %229, align 1, !tbaa !5
  %230 = load i8*, i8** %197, align 8, !tbaa !36
  %231 = load i64, i64* %54, align 8, !tbaa !81
  %232 = add i64 %231, 1
  store i64 %232, i64* %54, align 8, !tbaa !81
  %233 = getelementptr inbounds i8, i8* %230, i64 %231
  store i8 0, i8* %233, align 1, !tbaa !5
  %234 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 33
  %235 = load i32, i32* %234, align 4, !tbaa !41
  %236 = icmp eq i32 %235, 9
  br i1 %236, label %244, label %237

237:                                              ; preds = %213
  %238 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 34
  %239 = load i32, i32* %238, align 8, !tbaa !42
  %240 = icmp sgt i32 %239, 1
  %241 = icmp slt i32 %235, 2
  %242 = select i1 %240, i1 true, i1 %241
  %243 = select i1 %242, i8 4, i8 0
  br label %244

244:                                              ; preds = %213, %237
  %245 = phi i8 [ %243, %237 ], [ 2, %213 ]
  %246 = load i8*, i8** %197, align 8, !tbaa !36
  %247 = load i64, i64* %54, align 8, !tbaa !81
  %248 = add i64 %247, 1
  store i64 %248, i64* %54, align 8, !tbaa !81
  %249 = getelementptr inbounds i8, i8* %246, i64 %247
  store i8 %245, i8* %249, align 1, !tbaa !5
  %250 = load i8*, i8** %197, align 8, !tbaa !36
  %251 = load i64, i64* %54, align 8, !tbaa !81
  %252 = add i64 %251, 1
  store i64 %252, i64* %54, align 8, !tbaa !81
  %253 = getelementptr inbounds i8, i8* %250, i64 %251
  store i8 3, i8* %253, align 1, !tbaa !5
  store i32 113, i32* %21, align 8, !tbaa !21
  tail call fastcc void @flush_pending(%struct.z_stream_s* noundef nonnull %0)
  %254 = load i64, i64* %54, align 8, !tbaa !81
  %255 = icmp eq i64 %254, 0
  br i1 %255, label %256, label %258

256:                                              ; preds = %244
  %257 = load i32, i32* %21, align 8, !tbaa !21
  br label %382

258:                                              ; preds = %244
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

259:                                              ; preds = %194
  %260 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %211, i64 0, i32 0
  %261 = load i32, i32* %260, align 8, !tbaa !92
  %262 = icmp ne i32 %261, 0
  %263 = zext i1 %262 to i8
  %264 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %211, i64 0, i32 11
  %265 = load i32, i32* %264, align 4, !tbaa !94
  %266 = icmp eq i32 %265, 0
  %267 = select i1 %266, i8 0, i8 2
  %268 = or i8 %267, %263
  %269 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %211, i64 0, i32 4
  %270 = load i8*, i8** %269, align 8, !tbaa !95
  %271 = icmp eq i8* %270, null
  %272 = select i1 %271, i8 0, i8 4
  %273 = or i8 %268, %272
  %274 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %211, i64 0, i32 7
  %275 = load i8*, i8** %274, align 8, !tbaa !96
  %276 = icmp eq i8* %275, null
  %277 = select i1 %276, i8 0, i8 8
  %278 = or i8 %273, %277
  %279 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %211, i64 0, i32 9
  %280 = load i8*, i8** %279, align 8, !tbaa !97
  %281 = icmp eq i8* %280, null
  %282 = select i1 %281, i8 0, i8 16
  %283 = or i8 %278, %282
  %284 = load i8*, i8** %197, align 8, !tbaa !36
  %285 = load i64, i64* %54, align 8, !tbaa !81
  %286 = add i64 %285, 1
  store i64 %286, i64* %54, align 8, !tbaa !81
  %287 = getelementptr inbounds i8, i8* %284, i64 %285
  store i8 %283, i8* %287, align 1, !tbaa !5
  %288 = load %struct.gz_header_s*, %struct.gz_header_s** %210, align 8, !tbaa !23
  %289 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %288, i64 0, i32 1
  %290 = load i64, i64* %289, align 8, !tbaa !98
  %291 = trunc i64 %290 to i8
  %292 = load i8*, i8** %197, align 8, !tbaa !36
  %293 = load i64, i64* %54, align 8, !tbaa !81
  %294 = add i64 %293, 1
  store i64 %294, i64* %54, align 8, !tbaa !81
  %295 = getelementptr inbounds i8, i8* %292, i64 %293
  store i8 %291, i8* %295, align 1, !tbaa !5
  %296 = load %struct.gz_header_s*, %struct.gz_header_s** %210, align 8, !tbaa !23
  %297 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %296, i64 0, i32 1
  %298 = load i64, i64* %297, align 8, !tbaa !98
  %299 = lshr i64 %298, 8
  %300 = trunc i64 %299 to i8
  %301 = load i8*, i8** %197, align 8, !tbaa !36
  %302 = load i64, i64* %54, align 8, !tbaa !81
  %303 = add i64 %302, 1
  store i64 %303, i64* %54, align 8, !tbaa !81
  %304 = getelementptr inbounds i8, i8* %301, i64 %302
  store i8 %300, i8* %304, align 1, !tbaa !5
  %305 = load %struct.gz_header_s*, %struct.gz_header_s** %210, align 8, !tbaa !23
  %306 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %305, i64 0, i32 1
  %307 = load i64, i64* %306, align 8, !tbaa !98
  %308 = lshr i64 %307, 16
  %309 = trunc i64 %308 to i8
  %310 = load i8*, i8** %197, align 8, !tbaa !36
  %311 = load i64, i64* %54, align 8, !tbaa !81
  %312 = add i64 %311, 1
  store i64 %312, i64* %54, align 8, !tbaa !81
  %313 = getelementptr inbounds i8, i8* %310, i64 %311
  store i8 %309, i8* %313, align 1, !tbaa !5
  %314 = load %struct.gz_header_s*, %struct.gz_header_s** %210, align 8, !tbaa !23
  %315 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %314, i64 0, i32 1
  %316 = load i64, i64* %315, align 8, !tbaa !98
  %317 = lshr i64 %316, 24
  %318 = trunc i64 %317 to i8
  %319 = load i8*, i8** %197, align 8, !tbaa !36
  %320 = load i64, i64* %54, align 8, !tbaa !81
  %321 = add i64 %320, 1
  store i64 %321, i64* %54, align 8, !tbaa !81
  %322 = getelementptr inbounds i8, i8* %319, i64 %320
  store i8 %318, i8* %322, align 1, !tbaa !5
  %323 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 33
  %324 = load i32, i32* %323, align 4, !tbaa !41
  %325 = icmp eq i32 %324, 9
  br i1 %325, label %333, label %326

326:                                              ; preds = %259
  %327 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 34
  %328 = load i32, i32* %327, align 8, !tbaa !42
  %329 = icmp sgt i32 %328, 1
  %330 = icmp slt i32 %324, 2
  %331 = select i1 %329, i1 true, i1 %330
  %332 = select i1 %331, i8 4, i8 0
  br label %333

333:                                              ; preds = %259, %326
  %334 = phi i8 [ %332, %326 ], [ 2, %259 ]
  %335 = load i8*, i8** %197, align 8, !tbaa !36
  %336 = load i64, i64* %54, align 8, !tbaa !81
  %337 = add i64 %336, 1
  store i64 %337, i64* %54, align 8, !tbaa !81
  %338 = getelementptr inbounds i8, i8* %335, i64 %336
  store i8 %334, i8* %338, align 1, !tbaa !5
  %339 = load %struct.gz_header_s*, %struct.gz_header_s** %210, align 8, !tbaa !23
  %340 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %339, i64 0, i32 3
  %341 = load i32, i32* %340, align 4, !tbaa !99
  %342 = trunc i32 %341 to i8
  %343 = load i8*, i8** %197, align 8, !tbaa !36
  %344 = load i64, i64* %54, align 8, !tbaa !81
  %345 = add i64 %344, 1
  store i64 %345, i64* %54, align 8, !tbaa !81
  %346 = getelementptr inbounds i8, i8* %343, i64 %344
  store i8 %342, i8* %346, align 1, !tbaa !5
  %347 = load %struct.gz_header_s*, %struct.gz_header_s** %210, align 8, !tbaa !23
  %348 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %347, i64 0, i32 4
  %349 = load i8*, i8** %348, align 8, !tbaa !95
  %350 = icmp eq i8* %349, null
  br i1 %350, label %369, label %351

351:                                              ; preds = %333
  %352 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %347, i64 0, i32 5
  %353 = load i32, i32* %352, align 8, !tbaa !100
  %354 = trunc i32 %353 to i8
  %355 = load i8*, i8** %197, align 8, !tbaa !36
  %356 = load i64, i64* %54, align 8, !tbaa !81
  %357 = add i64 %356, 1
  store i64 %357, i64* %54, align 8, !tbaa !81
  %358 = getelementptr inbounds i8, i8* %355, i64 %356
  store i8 %354, i8* %358, align 1, !tbaa !5
  %359 = load %struct.gz_header_s*, %struct.gz_header_s** %210, align 8, !tbaa !23
  %360 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %359, i64 0, i32 5
  %361 = load i32, i32* %360, align 8, !tbaa !100
  %362 = lshr i32 %361, 8
  %363 = trunc i32 %362 to i8
  %364 = load i8*, i8** %197, align 8, !tbaa !36
  %365 = load i64, i64* %54, align 8, !tbaa !81
  %366 = add i64 %365, 1
  store i64 %366, i64* %54, align 8, !tbaa !81
  %367 = getelementptr inbounds i8, i8* %364, i64 %365
  store i8 %363, i8* %367, align 1, !tbaa !5
  %368 = load %struct.gz_header_s*, %struct.gz_header_s** %210, align 8, !tbaa !23
  br label %369

369:                                              ; preds = %351, %333
  %370 = phi %struct.gz_header_s* [ %368, %351 ], [ %347, %333 ]
  %371 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %370, i64 0, i32 11
  %372 = load i32, i32* %371, align 4, !tbaa !94
  %373 = icmp eq i32 %372, 0
  br i1 %373, label %380, label %374

374:                                              ; preds = %369
  %375 = load i64, i64* %196, align 8, !tbaa !63
  %376 = load i8*, i8** %197, align 8, !tbaa !36
  %377 = load i64, i64* %54, align 8, !tbaa !81
  %378 = trunc i64 %377 to i32
  %379 = tail call i64 @crc32(i64 noundef %375, i8* noundef %376, i32 noundef %378) #10
  store i64 %379, i64* %196, align 8, !tbaa !63
  br label %380

380:                                              ; preds = %369, %374
  %381 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 8
  store i64 0, i64* %381, align 8, !tbaa !101
  store i32 69, i32* %21, align 8, !tbaa !21
  br label %384

382:                                              ; preds = %256, %191
  %383 = phi i32 [ %257, %256 ], [ %192, %191 ]
  switch i32 %383, label %741 [
    i32 69, label %384
    i32 73, label %511
    i32 91, label %608
    i32 103, label %704
  ]

384:                                              ; preds = %382, %380
  %385 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 7
  %386 = load %struct.gz_header_s*, %struct.gz_header_s** %385, align 8, !tbaa !23
  %387 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %386, i64 0, i32 4
  %388 = load i8*, i8** %387, align 8, !tbaa !95
  %389 = icmp eq i8* %388, null
  br i1 %389, label %510, label %390

390:                                              ; preds = %384
  %391 = load i64, i64* %54, align 8, !tbaa !81
  %392 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %386, i64 0, i32 5
  %393 = load i32, i32* %392, align 8, !tbaa !100
  %394 = and i32 %393, 65535
  %395 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 8
  %396 = load i64, i64* %395, align 8, !tbaa !101
  %397 = trunc i64 %396 to i32
  %398 = sub i32 %394, %397
  %399 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 3
  %400 = zext i32 %398 to i64
  %401 = add i64 %391, %400
  %402 = load i64, i64* %399, align 8, !tbaa !37
  %403 = icmp ugt i64 %401, %402
  br i1 %403, label %404, label %484

404:                                              ; preds = %390
  %405 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %406 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  %407 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 5
  br label %408

408:                                              ; preds = %473, %404
  %409 = phi i64 [ %396, %404 ], [ %477, %473 ]
  %410 = phi i8* [ %388, %404 ], [ %476, %473 ]
  %411 = phi i64 [ %402, %404 ], [ %471, %473 ]
  %412 = phi i64 [ %391, %404 ], [ 0, %473 ]
  %413 = phi i32 [ %398, %404 ], [ %469, %473 ]
  %414 = sub i64 %411, %412
  %415 = trunc i64 %414 to i32
  %416 = load i8*, i8** %405, align 8, !tbaa !36
  %417 = getelementptr inbounds i8, i8* %416, i64 %412
  %418 = getelementptr inbounds i8, i8* %410, i64 %409
  %419 = and i64 %414, 4294967295
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %417, i8* align 1 %418, i64 %419, i1 false)
  %420 = load i64, i64* %399, align 8, !tbaa !37
  store i64 %420, i64* %54, align 8, !tbaa !81
  %421 = load %struct.gz_header_s*, %struct.gz_header_s** %385, align 8, !tbaa !23
  %422 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %421, i64 0, i32 11
  %423 = load i32, i32* %422, align 4, !tbaa !94
  %424 = icmp ne i32 %423, 0
  %425 = icmp ugt i64 %420, %412
  %426 = select i1 %424, i1 %425, i1 false
  br i1 %426, label %427, label %434

427:                                              ; preds = %408
  %428 = load i64, i64* %406, align 8, !tbaa !63
  %429 = load i8*, i8** %405, align 8, !tbaa !36
  %430 = getelementptr inbounds i8, i8* %429, i64 %412
  %431 = sub i64 %420, %412
  %432 = trunc i64 %431 to i32
  %433 = tail call i64 @crc32(i64 noundef %428, i8* noundef %430, i32 noundef %432) #10
  store i64 %433, i64* %406, align 8, !tbaa !63
  br label %434

434:                                              ; preds = %427, %408
  %435 = load i64, i64* %395, align 8, !tbaa !101
  %436 = add i64 %435, %419
  store i64 %436, i64* %395, align 8, !tbaa !101
  %437 = load %struct.internal_state*, %struct.internal_state** %13, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %437) #10
  %438 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %437, i64 0, i32 5
  %439 = load i64, i64* %438, align 8, !tbaa !81
  %440 = trunc i64 %439 to i32
  %441 = load i32, i32* %45, align 8, !tbaa !88
  %442 = icmp ult i32 %441, %440
  %443 = select i1 %442, i32 %441, i32 %440
  %444 = icmp eq i32 %443, 0
  br i1 %444, label %464, label %445

445:                                              ; preds = %434
  %446 = load i8*, i8** %26, align 8, !tbaa !90
  %447 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %437, i64 0, i32 4
  %448 = load i8*, i8** %447, align 8, !tbaa !82
  %449 = zext i32 %443 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %446, i8* align 1 %448, i64 %449, i1 false) #10
  %450 = load i8*, i8** %26, align 8, !tbaa !90
  %451 = getelementptr inbounds i8, i8* %450, i64 %449
  store i8* %451, i8** %26, align 8, !tbaa !90
  %452 = load i8*, i8** %447, align 8, !tbaa !82
  %453 = getelementptr inbounds i8, i8* %452, i64 %449
  store i8* %453, i8** %447, align 8, !tbaa !82
  %454 = load i64, i64* %407, align 8, !tbaa !91
  %455 = add i64 %454, %449
  store i64 %455, i64* %407, align 8, !tbaa !91
  %456 = load i32, i32* %45, align 8, !tbaa !88
  %457 = sub i32 %456, %443
  store i32 %457, i32* %45, align 8, !tbaa !88
  %458 = load i64, i64* %438, align 8, !tbaa !81
  %459 = sub i64 %458, %449
  store i64 %459, i64* %438, align 8, !tbaa !81
  %460 = icmp eq i64 %459, 0
  br i1 %460, label %461, label %464

461:                                              ; preds = %445
  %462 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %437, i64 0, i32 2
  %463 = load i8*, i8** %462, align 8, !tbaa !36
  store i8* %463, i8** %447, align 8, !tbaa !82
  br label %464

464:                                              ; preds = %434, %445, %461
  %465 = load i64, i64* %54, align 8, !tbaa !81
  %466 = icmp eq i64 %465, 0
  br i1 %466, label %468, label %467

467:                                              ; preds = %464
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

468:                                              ; preds = %464
  %469 = sub i32 %413, %415
  %470 = zext i32 %469 to i64
  %471 = load i64, i64* %399, align 8, !tbaa !37
  %472 = icmp ult i64 %471, %470
  br i1 %472, label %473, label %478

473:                                              ; preds = %468
  %474 = load %struct.gz_header_s*, %struct.gz_header_s** %385, align 8, !tbaa !23
  %475 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %474, i64 0, i32 4
  %476 = load i8*, i8** %475, align 8, !tbaa !95
  %477 = load i64, i64* %395, align 8, !tbaa !101
  br label %408

478:                                              ; preds = %468
  %479 = zext i32 %469 to i64
  %480 = load %struct.gz_header_s*, %struct.gz_header_s** %385, align 8, !tbaa !23
  %481 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %480, i64 0, i32 4
  %482 = load i8*, i8** %481, align 8, !tbaa !95
  %483 = load i64, i64* %395, align 8, !tbaa !101
  br label %484

484:                                              ; preds = %478, %390
  %485 = phi i64 [ %479, %478 ], [ %400, %390 ]
  %486 = phi i64 [ %483, %478 ], [ %396, %390 ]
  %487 = phi i8* [ %482, %478 ], [ %388, %390 ]
  %488 = phi i64 [ 0, %478 ], [ %391, %390 ]
  %489 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %490 = load i8*, i8** %489, align 8, !tbaa !36
  %491 = getelementptr inbounds i8, i8* %490, i64 %488
  %492 = getelementptr inbounds i8, i8* %487, i64 %486
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %491, i8* align 1 %492, i64 %485, i1 false)
  %493 = load i64, i64* %54, align 8, !tbaa !81
  %494 = add i64 %493, %485
  store i64 %494, i64* %54, align 8, !tbaa !81
  %495 = load %struct.gz_header_s*, %struct.gz_header_s** %385, align 8, !tbaa !23
  %496 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %495, i64 0, i32 11
  %497 = load i32, i32* %496, align 4, !tbaa !94
  %498 = icmp ne i32 %497, 0
  %499 = icmp ugt i64 %494, %488
  %500 = select i1 %498, i1 %499, i1 false
  br i1 %500, label %501, label %509

501:                                              ; preds = %484
  %502 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  %503 = load i64, i64* %502, align 8, !tbaa !63
  %504 = load i8*, i8** %489, align 8, !tbaa !36
  %505 = getelementptr inbounds i8, i8* %504, i64 %488
  %506 = sub i64 %494, %488
  %507 = trunc i64 %506 to i32
  %508 = tail call i64 @crc32(i64 noundef %503, i8* noundef %505, i32 noundef %507) #10
  store i64 %508, i64* %502, align 8, !tbaa !63
  br label %509

509:                                              ; preds = %484, %501
  store i64 0, i64* %395, align 8, !tbaa !101
  br label %510

510:                                              ; preds = %384, %509
  store i32 73, i32* %21, align 8, !tbaa !21
  br label %511

511:                                              ; preds = %382, %510
  %512 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 7
  %513 = load %struct.gz_header_s*, %struct.gz_header_s** %512, align 8, !tbaa !23
  %514 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %513, i64 0, i32 7
  %515 = load i8*, i8** %514, align 8, !tbaa !96
  %516 = icmp eq i8* %515, null
  br i1 %516, label %607, label %517

517:                                              ; preds = %511
  %518 = load i64, i64* %54, align 8, !tbaa !81
  %519 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 3
  %520 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  %521 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %522 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 5
  %523 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 8
  br label %524

524:                                              ; preds = %589, %517
  %525 = phi i64 [ %518, %517 ], [ %590, %589 ]
  %526 = phi i64 [ %518, %517 ], [ %577, %589 ]
  %527 = load i64, i64* %519, align 8, !tbaa !37
  %528 = icmp eq i64 %525, %527
  br i1 %528, label %529, label %575

529:                                              ; preds = %524
  %530 = load %struct.gz_header_s*, %struct.gz_header_s** %512, align 8, !tbaa !23
  %531 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %530, i64 0, i32 11
  %532 = load i32, i32* %531, align 4, !tbaa !94
  %533 = icmp ne i32 %532, 0
  %534 = icmp ugt i64 %525, %526
  %535 = select i1 %533, i1 %534, i1 false
  br i1 %535, label %536, label %543

536:                                              ; preds = %529
  %537 = load i64, i64* %520, align 8, !tbaa !63
  %538 = load i8*, i8** %521, align 8, !tbaa !36
  %539 = getelementptr inbounds i8, i8* %538, i64 %526
  %540 = sub i64 %525, %526
  %541 = trunc i64 %540 to i32
  %542 = tail call i64 @crc32(i64 noundef %537, i8* noundef %539, i32 noundef %541) #10
  store i64 %542, i64* %520, align 8, !tbaa !63
  br label %543

543:                                              ; preds = %536, %529
  %544 = load %struct.internal_state*, %struct.internal_state** %13, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %544) #10
  %545 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %544, i64 0, i32 5
  %546 = load i64, i64* %545, align 8, !tbaa !81
  %547 = trunc i64 %546 to i32
  %548 = load i32, i32* %45, align 8, !tbaa !88
  %549 = icmp ult i32 %548, %547
  %550 = select i1 %549, i32 %548, i32 %547
  %551 = icmp eq i32 %550, 0
  br i1 %551, label %571, label %552

552:                                              ; preds = %543
  %553 = load i8*, i8** %26, align 8, !tbaa !90
  %554 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %544, i64 0, i32 4
  %555 = load i8*, i8** %554, align 8, !tbaa !82
  %556 = zext i32 %550 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %553, i8* align 1 %555, i64 %556, i1 false) #10
  %557 = load i8*, i8** %26, align 8, !tbaa !90
  %558 = getelementptr inbounds i8, i8* %557, i64 %556
  store i8* %558, i8** %26, align 8, !tbaa !90
  %559 = load i8*, i8** %554, align 8, !tbaa !82
  %560 = getelementptr inbounds i8, i8* %559, i64 %556
  store i8* %560, i8** %554, align 8, !tbaa !82
  %561 = load i64, i64* %522, align 8, !tbaa !91
  %562 = add i64 %561, %556
  store i64 %562, i64* %522, align 8, !tbaa !91
  %563 = load i32, i32* %45, align 8, !tbaa !88
  %564 = sub i32 %563, %550
  store i32 %564, i32* %45, align 8, !tbaa !88
  %565 = load i64, i64* %545, align 8, !tbaa !81
  %566 = sub i64 %565, %556
  store i64 %566, i64* %545, align 8, !tbaa !81
  %567 = icmp eq i64 %566, 0
  br i1 %567, label %568, label %571

568:                                              ; preds = %552
  %569 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %544, i64 0, i32 2
  %570 = load i8*, i8** %569, align 8, !tbaa !36
  store i8* %570, i8** %554, align 8, !tbaa !82
  br label %571

571:                                              ; preds = %543, %552, %568
  %572 = load i64, i64* %54, align 8, !tbaa !81
  %573 = icmp eq i64 %572, 0
  br i1 %573, label %575, label %574

574:                                              ; preds = %571
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

575:                                              ; preds = %571, %524
  %576 = phi i64 [ %525, %524 ], [ 0, %571 ]
  %577 = phi i64 [ %526, %524 ], [ 0, %571 ]
  %578 = load %struct.gz_header_s*, %struct.gz_header_s** %512, align 8, !tbaa !23
  %579 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %578, i64 0, i32 7
  %580 = load i8*, i8** %579, align 8, !tbaa !96
  %581 = load i64, i64* %523, align 8, !tbaa !101
  %582 = add i64 %581, 1
  store i64 %582, i64* %523, align 8, !tbaa !101
  %583 = getelementptr inbounds i8, i8* %580, i64 %581
  %584 = load i8, i8* %583, align 1, !tbaa !5
  %585 = load i8*, i8** %521, align 8, !tbaa !36
  %586 = add i64 %576, 1
  store i64 %586, i64* %54, align 8, !tbaa !81
  %587 = getelementptr inbounds i8, i8* %585, i64 %576
  store i8 %584, i8* %587, align 1, !tbaa !5
  %588 = icmp eq i8 %584, 0
  br i1 %588, label %591, label %589, !llvm.loop !102

589:                                              ; preds = %575
  %590 = load i64, i64* %54, align 8, !tbaa !81
  br label %524

591:                                              ; preds = %575
  %592 = load %struct.gz_header_s*, %struct.gz_header_s** %512, align 8, !tbaa !23
  %593 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %592, i64 0, i32 11
  %594 = load i32, i32* %593, align 4, !tbaa !94
  %595 = icmp eq i32 %594, 0
  br i1 %595, label %606, label %596

596:                                              ; preds = %591
  %597 = load i64, i64* %54, align 8, !tbaa !81
  %598 = icmp ugt i64 %597, %577
  br i1 %598, label %599, label %606

599:                                              ; preds = %596
  %600 = load i64, i64* %520, align 8, !tbaa !63
  %601 = load i8*, i8** %521, align 8, !tbaa !36
  %602 = getelementptr inbounds i8, i8* %601, i64 %577
  %603 = sub i64 %597, %577
  %604 = trunc i64 %603 to i32
  %605 = tail call i64 @crc32(i64 noundef %600, i8* noundef %602, i32 noundef %604) #10
  store i64 %605, i64* %520, align 8, !tbaa !63
  br label %606

606:                                              ; preds = %599, %596, %591
  store i64 0, i64* %523, align 8, !tbaa !101
  br label %607

607:                                              ; preds = %511, %606
  store i32 91, i32* %21, align 8, !tbaa !21
  br label %608

608:                                              ; preds = %382, %607
  %609 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 7
  %610 = load %struct.gz_header_s*, %struct.gz_header_s** %609, align 8, !tbaa !23
  %611 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %610, i64 0, i32 9
  %612 = load i8*, i8** %611, align 8, !tbaa !97
  %613 = icmp eq i8* %612, null
  br i1 %613, label %703, label %614

614:                                              ; preds = %608
  %615 = load i64, i64* %54, align 8, !tbaa !81
  %616 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 3
  %617 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  %618 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %619 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 5
  %620 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 8
  br label %621

621:                                              ; preds = %686, %614
  %622 = phi i64 [ %615, %614 ], [ %687, %686 ]
  %623 = phi i64 [ %615, %614 ], [ %674, %686 ]
  %624 = load i64, i64* %616, align 8, !tbaa !37
  %625 = icmp eq i64 %622, %624
  br i1 %625, label %626, label %672

626:                                              ; preds = %621
  %627 = load %struct.gz_header_s*, %struct.gz_header_s** %609, align 8, !tbaa !23
  %628 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %627, i64 0, i32 11
  %629 = load i32, i32* %628, align 4, !tbaa !94
  %630 = icmp ne i32 %629, 0
  %631 = icmp ugt i64 %622, %623
  %632 = select i1 %630, i1 %631, i1 false
  br i1 %632, label %633, label %640

633:                                              ; preds = %626
  %634 = load i64, i64* %617, align 8, !tbaa !63
  %635 = load i8*, i8** %618, align 8, !tbaa !36
  %636 = getelementptr inbounds i8, i8* %635, i64 %623
  %637 = sub i64 %622, %623
  %638 = trunc i64 %637 to i32
  %639 = tail call i64 @crc32(i64 noundef %634, i8* noundef %636, i32 noundef %638) #10
  store i64 %639, i64* %617, align 8, !tbaa !63
  br label %640

640:                                              ; preds = %633, %626
  %641 = load %struct.internal_state*, %struct.internal_state** %13, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %641) #10
  %642 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %641, i64 0, i32 5
  %643 = load i64, i64* %642, align 8, !tbaa !81
  %644 = trunc i64 %643 to i32
  %645 = load i32, i32* %45, align 8, !tbaa !88
  %646 = icmp ult i32 %645, %644
  %647 = select i1 %646, i32 %645, i32 %644
  %648 = icmp eq i32 %647, 0
  br i1 %648, label %668, label %649

649:                                              ; preds = %640
  %650 = load i8*, i8** %26, align 8, !tbaa !90
  %651 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %641, i64 0, i32 4
  %652 = load i8*, i8** %651, align 8, !tbaa !82
  %653 = zext i32 %647 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %650, i8* align 1 %652, i64 %653, i1 false) #10
  %654 = load i8*, i8** %26, align 8, !tbaa !90
  %655 = getelementptr inbounds i8, i8* %654, i64 %653
  store i8* %655, i8** %26, align 8, !tbaa !90
  %656 = load i8*, i8** %651, align 8, !tbaa !82
  %657 = getelementptr inbounds i8, i8* %656, i64 %653
  store i8* %657, i8** %651, align 8, !tbaa !82
  %658 = load i64, i64* %619, align 8, !tbaa !91
  %659 = add i64 %658, %653
  store i64 %659, i64* %619, align 8, !tbaa !91
  %660 = load i32, i32* %45, align 8, !tbaa !88
  %661 = sub i32 %660, %647
  store i32 %661, i32* %45, align 8, !tbaa !88
  %662 = load i64, i64* %642, align 8, !tbaa !81
  %663 = sub i64 %662, %653
  store i64 %663, i64* %642, align 8, !tbaa !81
  %664 = icmp eq i64 %663, 0
  br i1 %664, label %665, label %668

665:                                              ; preds = %649
  %666 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %641, i64 0, i32 2
  %667 = load i8*, i8** %666, align 8, !tbaa !36
  store i8* %667, i8** %651, align 8, !tbaa !82
  br label %668

668:                                              ; preds = %640, %649, %665
  %669 = load i64, i64* %54, align 8, !tbaa !81
  %670 = icmp eq i64 %669, 0
  br i1 %670, label %672, label %671

671:                                              ; preds = %668
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

672:                                              ; preds = %668, %621
  %673 = phi i64 [ %622, %621 ], [ 0, %668 ]
  %674 = phi i64 [ %623, %621 ], [ 0, %668 ]
  %675 = load %struct.gz_header_s*, %struct.gz_header_s** %609, align 8, !tbaa !23
  %676 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %675, i64 0, i32 9
  %677 = load i8*, i8** %676, align 8, !tbaa !97
  %678 = load i64, i64* %620, align 8, !tbaa !101
  %679 = add i64 %678, 1
  store i64 %679, i64* %620, align 8, !tbaa !101
  %680 = getelementptr inbounds i8, i8* %677, i64 %678
  %681 = load i8, i8* %680, align 1, !tbaa !5
  %682 = load i8*, i8** %618, align 8, !tbaa !36
  %683 = add i64 %673, 1
  store i64 %683, i64* %54, align 8, !tbaa !81
  %684 = getelementptr inbounds i8, i8* %682, i64 %673
  store i8 %681, i8* %684, align 1, !tbaa !5
  %685 = icmp eq i8 %681, 0
  br i1 %685, label %688, label %686, !llvm.loop !103

686:                                              ; preds = %672
  %687 = load i64, i64* %54, align 8, !tbaa !81
  br label %621

688:                                              ; preds = %672
  %689 = load %struct.gz_header_s*, %struct.gz_header_s** %609, align 8, !tbaa !23
  %690 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %689, i64 0, i32 11
  %691 = load i32, i32* %690, align 4, !tbaa !94
  %692 = icmp eq i32 %691, 0
  br i1 %692, label %703, label %693

693:                                              ; preds = %688
  %694 = load i64, i64* %54, align 8, !tbaa !81
  %695 = icmp ugt i64 %694, %674
  br i1 %695, label %696, label %703

696:                                              ; preds = %693
  %697 = load i64, i64* %617, align 8, !tbaa !63
  %698 = load i8*, i8** %618, align 8, !tbaa !36
  %699 = getelementptr inbounds i8, i8* %698, i64 %674
  %700 = sub i64 %694, %674
  %701 = trunc i64 %700 to i32
  %702 = tail call i64 @crc32(i64 noundef %697, i8* noundef %699, i32 noundef %701) #10
  store i64 %702, i64* %617, align 8, !tbaa !63
  br label %703

703:                                              ; preds = %608, %688, %693, %696
  store i32 103, i32* %21, align 8, !tbaa !21
  br label %704

704:                                              ; preds = %382, %703
  %705 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 7
  %706 = load %struct.gz_header_s*, %struct.gz_header_s** %705, align 8, !tbaa !23
  %707 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %706, i64 0, i32 11
  %708 = load i32, i32* %707, align 4, !tbaa !94
  %709 = icmp eq i32 %708, 0
  br i1 %709, label %737, label %710

710:                                              ; preds = %704
  %711 = load i64, i64* %54, align 8, !tbaa !81
  %712 = add i64 %711, 2
  %713 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 3
  %714 = load i64, i64* %713, align 8, !tbaa !37
  %715 = icmp ugt i64 %712, %714
  br i1 %715, label %716, label %720

716:                                              ; preds = %710
  tail call fastcc void @flush_pending(%struct.z_stream_s* noundef nonnull %0)
  %717 = load i64, i64* %54, align 8, !tbaa !81
  %718 = icmp eq i64 %717, 0
  br i1 %718, label %720, label %719

719:                                              ; preds = %716
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

720:                                              ; preds = %716, %710
  %721 = phi i64 [ 0, %716 ], [ %711, %710 ]
  %722 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  %723 = load i64, i64* %722, align 8, !tbaa !63
  %724 = trunc i64 %723 to i8
  %725 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %726 = load i8*, i8** %725, align 8, !tbaa !36
  %727 = add i64 %721, 1
  store i64 %727, i64* %54, align 8, !tbaa !81
  %728 = getelementptr inbounds i8, i8* %726, i64 %721
  store i8 %724, i8* %728, align 1, !tbaa !5
  %729 = load i64, i64* %722, align 8, !tbaa !63
  %730 = lshr i64 %729, 8
  %731 = trunc i64 %730 to i8
  %732 = load i8*, i8** %725, align 8, !tbaa !36
  %733 = load i64, i64* %54, align 8, !tbaa !81
  %734 = add i64 %733, 1
  store i64 %734, i64* %54, align 8, !tbaa !81
  %735 = getelementptr inbounds i8, i8* %732, i64 %733
  store i8 %731, i8* %735, align 1, !tbaa !5
  %736 = tail call i64 @crc32(i64 noundef 0, i8* noundef null, i32 noundef 0) #10
  store i64 %736, i64* %722, align 8, !tbaa !63
  br label %737

737:                                              ; preds = %720, %704
  store i32 113, i32* %21, align 8, !tbaa !21
  tail call fastcc void @flush_pending(%struct.z_stream_s* noundef nonnull %0)
  %738 = load i64, i64* %54, align 8, !tbaa !81
  %739 = icmp eq i64 %738, 0
  br i1 %739, label %741, label %740

740:                                              ; preds = %737
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

741:                                              ; preds = %382, %737
  %742 = load i32, i32* %30, align 8, !tbaa !64
  %743 = icmp eq i32 %742, 0
  br i1 %743, label %744, label %753

744:                                              ; preds = %109, %741
  %745 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 29
  %746 = load i32, i32* %745, align 4, !tbaa !57
  %747 = icmp eq i32 %746, 0
  br i1 %747, label %748, label %753

748:                                              ; preds = %744
  %749 = icmp eq i32 %1, 0
  br i1 %749, label %810, label %750

750:                                              ; preds = %748
  %751 = load i32, i32* %21, align 8, !tbaa !21
  %752 = icmp eq i32 %751, 666
  br i1 %752, label %810, label %753

753:                                              ; preds = %750, %744, %741
  %754 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 33
  %755 = load i32, i32* %754, align 4, !tbaa !41
  %756 = icmp eq i32 %755, 0
  br i1 %756, label %757, label %759

757:                                              ; preds = %753
  %758 = tail call i32 @deflate_stored(%struct.internal_state* noundef nonnull %14, i32 noundef %1)
  br label %771

759:                                              ; preds = %753
  %760 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 34
  %761 = load i32, i32* %760, align 8, !tbaa !42
  switch i32 %761, label %766 [
    i32 2, label %762
    i32 3, label %764
  ]

762:                                              ; preds = %759
  %763 = tail call fastcc i32 @deflate_huff(%struct.internal_state* noundef nonnull %14, i32 noundef %1)
  br label %771

764:                                              ; preds = %759
  %765 = tail call fastcc i32 @deflate_rle(%struct.internal_state* noundef nonnull %14, i32 noundef %1)
  br label %771

766:                                              ; preds = %759
  %767 = sext i32 %755 to i64
  %768 = getelementptr inbounds [10 x %struct.config_s], [10 x %struct.config_s]* @configuration_table, i64 0, i64 %767, i32 4
  %769 = load i32 (%struct.internal_state*, i32)*, i32 (%struct.internal_state*, i32)** %768, align 8, !tbaa !87
  %770 = tail call i32 %769(%struct.internal_state* noundef nonnull %14, i32 noundef %1) #10
  br label %771

771:                                              ; preds = %762, %766, %764, %757
  %772 = phi i32 [ %758, %757 ], [ %763, %762 ], [ %765, %764 ], [ %770, %766 ]
  %773 = and i32 %772, -2
  %774 = icmp eq i32 %773, 2
  br i1 %774, label %775, label %776

775:                                              ; preds = %771
  store i32 666, i32* %21, align 8, !tbaa !21
  br label %776

776:                                              ; preds = %771, %775
  %777 = and i32 %772, -3
  %778 = icmp eq i32 %777, 0
  br i1 %778, label %779, label %783

779:                                              ; preds = %776
  %780 = load i32, i32* %45, align 8, !tbaa !88
  %781 = icmp eq i32 %780, 0
  br i1 %781, label %782, label %910

782:                                              ; preds = %779
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

783:                                              ; preds = %776
  %784 = icmp eq i32 %772, 1
  br i1 %784, label %785, label %810

785:                                              ; preds = %783
  switch i32 %1, label %787 [
    i32 1, label %786
    i32 5, label %806
  ]

786:                                              ; preds = %785
  tail call void @_tr_align(%struct.internal_state* noundef nonnull %14) #10
  br label %806

787:                                              ; preds = %785
  tail call void @_tr_stored_block(%struct.internal_state* noundef nonnull %14, i8* noundef null, i64 noundef 0, i32 noundef 0) #10
  %788 = icmp eq i32 %1, 3
  br i1 %788, label %789, label %806

789:                                              ; preds = %787
  %790 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 17
  %791 = load i16*, i16** %790, align 8, !tbaa !33
  %792 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 19
  %793 = load i32, i32* %792, align 4, !tbaa !28
  %794 = add i32 %793, -1
  %795 = zext i32 %794 to i64
  %796 = getelementptr inbounds i16, i16* %791, i64 %795
  store i16 0, i16* %796, align 2, !tbaa !45
  %797 = bitcast i16* %791 to i8*
  %798 = shl nuw nsw i64 %795, 1
  tail call void @llvm.memset.p0i8.i64(i8* align 1 %797, i8 0, i64 %798, i1 false)
  %799 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 29
  %800 = load i32, i32* %799, align 4, !tbaa !57
  %801 = icmp eq i32 %800, 0
  br i1 %801, label %802, label %806

802:                                              ; preds = %789
  %803 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 27
  store i32 0, i32* %803, align 4, !tbaa !55
  %804 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 23
  store i64 0, i64* %804, align 8, !tbaa !56
  %805 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 55
  store i32 0, i32* %805, align 4, !tbaa !58
  br label %806

806:                                              ; preds = %785, %789, %802, %787, %786
  tail call fastcc void @flush_pending(%struct.z_stream_s* noundef nonnull %0)
  %807 = load i32, i32* %45, align 8, !tbaa !88
  %808 = icmp eq i32 %807, 0
  br i1 %808, label %809, label %810

809:                                              ; preds = %806
  store i32 -1, i32* %52, align 4, !tbaa !83
  br label %910

810:                                              ; preds = %806, %783, %750, %748
  br i1 %39, label %910, label %811

811:                                              ; preds = %810
  %812 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 6
  %813 = load i32, i32* %812, align 8, !tbaa !22
  %814 = icmp slt i32 %813, 1
  br i1 %814, label %910, label %815

815:                                              ; preds = %811
  %816 = icmp eq i32 %813, 2
  %817 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 12
  %818 = load i64, i64* %817, align 8, !tbaa !63
  br i1 %816, label %819, label %875

819:                                              ; preds = %815
  %820 = trunc i64 %818 to i8
  %821 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %822 = load i8*, i8** %821, align 8, !tbaa !36
  %823 = load i64, i64* %54, align 8, !tbaa !81
  %824 = add i64 %823, 1
  store i64 %824, i64* %54, align 8, !tbaa !81
  %825 = getelementptr inbounds i8, i8* %822, i64 %823
  store i8 %820, i8* %825, align 1, !tbaa !5
  %826 = load i64, i64* %817, align 8, !tbaa !63
  %827 = lshr i64 %826, 8
  %828 = trunc i64 %827 to i8
  %829 = load i8*, i8** %821, align 8, !tbaa !36
  %830 = load i64, i64* %54, align 8, !tbaa !81
  %831 = add i64 %830, 1
  store i64 %831, i64* %54, align 8, !tbaa !81
  %832 = getelementptr inbounds i8, i8* %829, i64 %830
  store i8 %828, i8* %832, align 1, !tbaa !5
  %833 = load i64, i64* %817, align 8, !tbaa !63
  %834 = lshr i64 %833, 16
  %835 = trunc i64 %834 to i8
  %836 = load i8*, i8** %821, align 8, !tbaa !36
  %837 = load i64, i64* %54, align 8, !tbaa !81
  %838 = add i64 %837, 1
  store i64 %838, i64* %54, align 8, !tbaa !81
  %839 = getelementptr inbounds i8, i8* %836, i64 %837
  store i8 %835, i8* %839, align 1, !tbaa !5
  %840 = load i64, i64* %817, align 8, !tbaa !63
  %841 = lshr i64 %840, 24
  %842 = trunc i64 %841 to i8
  %843 = load i8*, i8** %821, align 8, !tbaa !36
  %844 = load i64, i64* %54, align 8, !tbaa !81
  %845 = add i64 %844, 1
  store i64 %845, i64* %54, align 8, !tbaa !81
  %846 = getelementptr inbounds i8, i8* %843, i64 %844
  store i8 %842, i8* %846, align 1, !tbaa !5
  %847 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 2
  %848 = load i64, i64* %847, align 8, !tbaa !76
  %849 = trunc i64 %848 to i8
  %850 = load i8*, i8** %821, align 8, !tbaa !36
  %851 = load i64, i64* %54, align 8, !tbaa !81
  %852 = add i64 %851, 1
  store i64 %852, i64* %54, align 8, !tbaa !81
  %853 = getelementptr inbounds i8, i8* %850, i64 %851
  store i8 %849, i8* %853, align 1, !tbaa !5
  %854 = load i64, i64* %847, align 8, !tbaa !76
  %855 = lshr i64 %854, 8
  %856 = trunc i64 %855 to i8
  %857 = load i8*, i8** %821, align 8, !tbaa !36
  %858 = load i64, i64* %54, align 8, !tbaa !81
  %859 = add i64 %858, 1
  store i64 %859, i64* %54, align 8, !tbaa !81
  %860 = getelementptr inbounds i8, i8* %857, i64 %858
  store i8 %856, i8* %860, align 1, !tbaa !5
  %861 = load i64, i64* %847, align 8, !tbaa !76
  %862 = lshr i64 %861, 16
  %863 = trunc i64 %862 to i8
  %864 = load i8*, i8** %821, align 8, !tbaa !36
  %865 = load i64, i64* %54, align 8, !tbaa !81
  %866 = add i64 %865, 1
  store i64 %866, i64* %54, align 8, !tbaa !81
  %867 = getelementptr inbounds i8, i8* %864, i64 %865
  store i8 %863, i8* %867, align 1, !tbaa !5
  %868 = load i64, i64* %847, align 8, !tbaa !76
  %869 = lshr i64 %868, 24
  %870 = trunc i64 %869 to i8
  %871 = load i8*, i8** %821, align 8, !tbaa !36
  %872 = load i64, i64* %54, align 8, !tbaa !81
  %873 = add i64 %872, 1
  store i64 %873, i64* %54, align 8, !tbaa !81
  %874 = getelementptr inbounds i8, i8* %871, i64 %872
  store i8 %870, i8* %874, align 1, !tbaa !5
  br label %901

875:                                              ; preds = %815
  %876 = lshr i64 %818, 16
  %877 = lshr i64 %818, 24
  %878 = trunc i64 %877 to i8
  %879 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %880 = load i8*, i8** %879, align 8, !tbaa !36
  %881 = load i64, i64* %54, align 8, !tbaa !81
  %882 = add i64 %881, 1
  store i64 %882, i64* %54, align 8, !tbaa !81
  %883 = getelementptr inbounds i8, i8* %880, i64 %881
  store i8 %878, i8* %883, align 1, !tbaa !5
  %884 = trunc i64 %876 to i8
  %885 = load i8*, i8** %879, align 8, !tbaa !36
  %886 = load i64, i64* %54, align 8, !tbaa !81
  %887 = add i64 %886, 1
  store i64 %887, i64* %54, align 8, !tbaa !81
  %888 = getelementptr inbounds i8, i8* %885, i64 %886
  store i8 %884, i8* %888, align 1, !tbaa !5
  %889 = load i64, i64* %817, align 8, !tbaa !63
  %890 = trunc i64 %889 to i8
  %891 = lshr i64 %889, 8
  %892 = trunc i64 %891 to i8
  %893 = load i8*, i8** %879, align 8, !tbaa !36
  %894 = load i64, i64* %54, align 8, !tbaa !81
  %895 = add i64 %894, 1
  store i64 %895, i64* %54, align 8, !tbaa !81
  %896 = getelementptr inbounds i8, i8* %893, i64 %894
  store i8 %892, i8* %896, align 1, !tbaa !5
  %897 = load i8*, i8** %879, align 8, !tbaa !36
  %898 = load i64, i64* %54, align 8, !tbaa !81
  %899 = add i64 %898, 1
  store i64 %899, i64* %54, align 8, !tbaa !81
  %900 = getelementptr inbounds i8, i8* %897, i64 %898
  store i8 %890, i8* %900, align 1, !tbaa !5
  br label %901

901:                                              ; preds = %875, %819
  tail call fastcc void @flush_pending(%struct.z_stream_s* noundef nonnull %0)
  %902 = load i32, i32* %812, align 8, !tbaa !22
  %903 = icmp sgt i32 %902, 0
  br i1 %903, label %904, label %906

904:                                              ; preds = %901
  %905 = sub nsw i32 0, %902
  store i32 %905, i32* %812, align 8, !tbaa !22
  br label %906

906:                                              ; preds = %904, %901
  %907 = load i64, i64* %54, align 8, !tbaa !81
  %908 = icmp eq i64 %907, 0
  %909 = zext i1 %908 to i32
  br label %910

910:                                              ; preds = %12, %16, %20, %2, %4, %8, %467, %190, %779, %811, %810, %782, %809, %671, %574, %23, %906, %740, %719, %258, %112, %103, %90, %48, %41
  %911 = phi i32 [ -2, %41 ], [ -5, %48 ], [ 0, %90 ], [ -5, %112 ], [ 0, %258 ], [ 0, %719 ], [ 0, %740 ], [ %909, %906 ], [ 0, %574 ], [ 0, %190 ], [ -5, %103 ], [ -2, %23 ], [ 0, %671 ], [ 0, %809 ], [ 0, %782 ], [ 0, %810 ], [ 1, %811 ], [ 0, %779 ], [ 0, %467 ], [ -2, %8 ], [ -2, %4 ], [ -2, %2 ], [ -2, %20 ], [ -2, %16 ], [ -2, %12 ]
  ret i32 %911
}

; Function Attrs: nofree nosync nounwind uwtable
define internal fastcc void @slide_hash(%struct.internal_state* nocapture noundef readonly %0) unnamed_addr #6 {
  %2 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 11
  %3 = load i32, i32* %2, align 8, !tbaa !25
  %4 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 19
  %5 = load i32, i32* %4, align 4, !tbaa !28
  %6 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 17
  %7 = load i16*, i16** %6, align 8, !tbaa !33
  %8 = zext i32 %5 to i64
  %9 = getelementptr inbounds i16, i16* %7, i64 %8
  %10 = add i32 %5, -1
  %11 = zext i32 %10 to i64
  %12 = add nuw nsw i64 %11, 1
  %13 = icmp ult i32 %10, 7
  br i1 %13, label %40, label %14

14:                                               ; preds = %1
  %15 = and i64 %12, 8589934584
  %16 = sub nsw i64 0, %15
  %17 = getelementptr i16, i16* %9, i64 %16
  %18 = trunc i64 %15 to i32
  %19 = sub i32 %5, %18
  %20 = insertelement <8 x i32> poison, i32 %3, i64 0
  %21 = shufflevector <8 x i32> %20, <8 x i32> poison, <8 x i32> zeroinitializer
  %22 = getelementptr i16, i16* %9, i64 -1
  %23 = getelementptr inbounds i16, i16* %22, i64 -7
  br label %24

24:                                               ; preds = %24, %14
  %25 = phi i64 [ 0, %14 ], [ %36, %24 ]
  %26 = sub i64 0, %25
  %27 = getelementptr inbounds i16, i16* %23, i64 %26
  %28 = bitcast i16* %27 to <8 x i16>*
  %29 = load <8 x i16>, <8 x i16>* %28, align 2, !tbaa !45
  %30 = shufflevector <8 x i16> %29, <8 x i16> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %31 = zext <8 x i16> %30 to <8 x i32>
  %32 = call <8 x i32> @llvm.usub.sat.v8i32(<8 x i32> %31, <8 x i32> %21)
  %33 = trunc <8 x i32> %32 to <8 x i16>
  %34 = shufflevector <8 x i16> %33, <8 x i16> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %35 = bitcast i16* %27 to <8 x i16>*
  store <8 x i16> %34, <8 x i16>* %35, align 2, !tbaa !45
  %36 = add nuw i64 %25, 8
  %37 = icmp eq i64 %36, %15
  br i1 %37, label %38, label %24, !llvm.loop !104

38:                                               ; preds = %24
  %39 = icmp eq i64 %12, %15
  br i1 %39, label %53, label %40

40:                                               ; preds = %1, %38
  %41 = phi i16* [ %9, %1 ], [ %17, %38 ]
  %42 = phi i32 [ %5, %1 ], [ %19, %38 ]
  br label %43

43:                                               ; preds = %40, %43
  %44 = phi i16* [ %46, %43 ], [ %41, %40 ]
  %45 = phi i32 [ %51, %43 ], [ %42, %40 ]
  %46 = getelementptr inbounds i16, i16* %44, i64 -1
  %47 = load i16, i16* %46, align 2, !tbaa !45
  %48 = zext i16 %47 to i32
  %49 = tail call i32 @llvm.usub.sat.i32(i32 %48, i32 %3)
  %50 = trunc i32 %49 to i16
  store i16 %50, i16* %46, align 2, !tbaa !45
  %51 = add i32 %45, -1
  %52 = icmp eq i32 %51, 0
  br i1 %52, label %53, label %43, !llvm.loop !105

53:                                               ; preds = %43, %38
  %54 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 16
  %55 = load i16*, i16** %54, align 8, !tbaa !32
  %56 = zext i32 %3 to i64
  %57 = getelementptr inbounds i16, i16* %55, i64 %56
  %58 = add i32 %3, -1
  %59 = zext i32 %58 to i64
  %60 = add nuw nsw i64 %59, 1
  %61 = icmp ult i32 %58, 7
  br i1 %61, label %88, label %62

62:                                               ; preds = %53
  %63 = and i64 %60, 8589934584
  %64 = sub nsw i64 0, %63
  %65 = getelementptr i16, i16* %57, i64 %64
  %66 = trunc i64 %63 to i32
  %67 = sub i32 %3, %66
  %68 = insertelement <8 x i32> poison, i32 %3, i64 0
  %69 = shufflevector <8 x i32> %68, <8 x i32> poison, <8 x i32> zeroinitializer
  %70 = getelementptr i16, i16* %57, i64 -1
  %71 = getelementptr inbounds i16, i16* %70, i64 -7
  br label %72

72:                                               ; preds = %72, %62
  %73 = phi i64 [ 0, %62 ], [ %84, %72 ]
  %74 = sub i64 0, %73
  %75 = getelementptr inbounds i16, i16* %71, i64 %74
  %76 = bitcast i16* %75 to <8 x i16>*
  %77 = load <8 x i16>, <8 x i16>* %76, align 2, !tbaa !45
  %78 = shufflevector <8 x i16> %77, <8 x i16> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %79 = zext <8 x i16> %78 to <8 x i32>
  %80 = call <8 x i32> @llvm.usub.sat.v8i32(<8 x i32> %79, <8 x i32> %69)
  %81 = trunc <8 x i32> %80 to <8 x i16>
  %82 = shufflevector <8 x i16> %81, <8 x i16> poison, <8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>
  %83 = bitcast i16* %75 to <8 x i16>*
  store <8 x i16> %82, <8 x i16>* %83, align 2, !tbaa !45
  %84 = add nuw i64 %73, 8
  %85 = icmp eq i64 %84, %63
  br i1 %85, label %86, label %72, !llvm.loop !106

86:                                               ; preds = %72
  %87 = icmp eq i64 %60, %63
  br i1 %87, label %101, label %88

88:                                               ; preds = %53, %86
  %89 = phi i16* [ %57, %53 ], [ %65, %86 ]
  %90 = phi i32 [ %3, %53 ], [ %67, %86 ]
  br label %91

91:                                               ; preds = %88, %91
  %92 = phi i16* [ %94, %91 ], [ %89, %88 ]
  %93 = phi i32 [ %99, %91 ], [ %90, %88 ]
  %94 = getelementptr inbounds i16, i16* %92, i64 -1
  %95 = load i16, i16* %94, align 2, !tbaa !45
  %96 = zext i16 %95 to i32
  %97 = tail call i32 @llvm.usub.sat.i32(i32 %96, i32 %3)
  %98 = trunc i32 %97 to i16
  store i16 %98, i16* %94, align 2, !tbaa !45
  %99 = add i32 %93, -1
  %100 = icmp eq i32 %99, 0
  br i1 %100, label %101, label %91, !llvm.loop !107

101:                                              ; preds = %91, %86
  ret void
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind uwtable willreturn
define dso_local i32 @deflateTune(%struct.z_stream_s* noundef readonly %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #5 {
  %6 = icmp eq %struct.z_stream_s* %0, null
  br i1 %6, label %31, label %7

7:                                                ; preds = %5
  %8 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %9 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %8, align 8, !tbaa !13
  %10 = icmp eq i8* (i8*, i32, i32)* %9, null
  br i1 %10, label %31, label %11

11:                                               ; preds = %7
  %12 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %13 = load void (i8*, i8*)*, void (i8*, i8*)** %12, align 8, !tbaa !15
  %14 = icmp eq void (i8*, i8*)* %13, null
  br i1 %14, label %31, label %15

15:                                               ; preds = %11
  %16 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %17 = load %struct.internal_state*, %struct.internal_state** %16, align 8, !tbaa !16
  %18 = icmp eq %struct.internal_state* %17, null
  br i1 %18, label %31, label %19

19:                                               ; preds = %15
  %20 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %17, i64 0, i32 0
  %21 = load %struct.z_stream_s*, %struct.z_stream_s** %20, align 8, !tbaa !17
  %22 = icmp eq %struct.z_stream_s* %21, %0
  br i1 %22, label %23, label %31

23:                                               ; preds = %19
  %24 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %17, i64 0, i32 1
  %25 = load i32, i32* %24, align 8, !tbaa !21
  switch i32 %25, label %31 [
    i32 42, label %26
    i32 57, label %26
    i32 69, label %26
    i32 73, label %26
    i32 91, label %26
    i32 103, label %26
    i32 113, label %26
    i32 666, label %26
  ]

26:                                               ; preds = %23, %23, %23, %23, %23, %23, %23, %23
  %27 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %17, i64 0, i32 35
  store i32 %1, i32* %27, align 4, !tbaa !50
  %28 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %17, i64 0, i32 32
  store i32 %2, i32* %28, align 8, !tbaa !48
  %29 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %17, i64 0, i32 36
  store i32 %3, i32* %29, align 8, !tbaa !52
  %30 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %17, i64 0, i32 31
  store i32 %4, i32* %30, align 4, !tbaa !54
  br label %31

31:                                               ; preds = %15, %19, %23, %5, %7, %11, %26
  %32 = phi i32 [ 0, %26 ], [ -2, %11 ], [ -2, %7 ], [ -2, %5 ], [ -2, %23 ], [ -2, %19 ], [ -2, %15 ]
  ret i32 %32
}

; Function Attrs: nofree norecurse nosync nounwind readonly uwtable
define dso_local i64 @deflateBound(%struct.z_stream_s* noundef readonly %0, i64 noundef %1) local_unnamed_addr #7 {
  %3 = add i64 %1, 7
  %4 = lshr i64 %3, 3
  %5 = add i64 %4, %1
  %6 = add i64 %1, 63
  %7 = lshr i64 %6, 6
  %8 = add i64 %5, %7
  %9 = add i64 %8, 5
  %10 = icmp eq %struct.z_stream_s* %0, null
  br i1 %10, label %30, label %11

11:                                               ; preds = %2
  %12 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %13 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %12, align 8, !tbaa !13
  %14 = icmp eq i8* (i8*, i32, i32)* %13, null
  br i1 %14, label %30, label %15

15:                                               ; preds = %11
  %16 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 9
  %17 = load void (i8*, i8*)*, void (i8*, i8*)** %16, align 8, !tbaa !15
  %18 = icmp eq void (i8*, i8*)* %17, null
  br i1 %18, label %30, label %19

19:                                               ; preds = %15
  %20 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %21 = load %struct.internal_state*, %struct.internal_state** %20, align 8, !tbaa !16
  %22 = icmp eq %struct.internal_state* %21, null
  br i1 %22, label %30, label %23

23:                                               ; preds = %19
  %24 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %21, i64 0, i32 0
  %25 = load %struct.z_stream_s*, %struct.z_stream_s** %24, align 8, !tbaa !17
  %26 = icmp eq %struct.z_stream_s* %25, %0
  br i1 %26, label %27, label %30

27:                                               ; preds = %23
  %28 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %21, i64 0, i32 1
  %29 = load i32, i32* %28, align 8, !tbaa !21
  switch i32 %29, label %30 [
    i32 42, label %32
    i32 57, label %32
    i32 69, label %32
    i32 73, label %32
    i32 91, label %32
    i32 103, label %32
    i32 113, label %32
    i32 666, label %32
  ]

30:                                               ; preds = %15, %11, %2, %27, %23, %19
  %31 = add i64 %8, 11
  br label %105

32:                                               ; preds = %27, %27, %27, %27, %27, %27, %27, %27
  %33 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %21, i64 0, i32 6
  %34 = load i32, i32* %33, align 8, !tbaa !22
  switch i32 %34, label %85 [
    i32 0, label %86
    i32 1, label %35
    i32 2, label %40
  ]

35:                                               ; preds = %32
  %36 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %21, i64 0, i32 27
  %37 = load i32, i32* %36, align 4, !tbaa !55
  %38 = icmp eq i32 %37, 0
  %39 = select i1 %38, i64 6, i64 10
  br label %86

40:                                               ; preds = %32
  %41 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %21, i64 0, i32 7
  %42 = load %struct.gz_header_s*, %struct.gz_header_s** %41, align 8, !tbaa !23
  %43 = icmp eq %struct.gz_header_s* %42, null
  br i1 %43, label %86, label %44

44:                                               ; preds = %40
  %45 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %42, i64 0, i32 4
  %46 = load i8*, i8** %45, align 8, !tbaa !95
  %47 = icmp eq i8* %46, null
  br i1 %47, label %54, label %48

48:                                               ; preds = %44
  %49 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %42, i64 0, i32 5
  %50 = load i32, i32* %49, align 8, !tbaa !100
  %51 = add i32 %50, 2
  %52 = zext i32 %51 to i64
  %53 = add nuw nsw i64 %52, 18
  br label %54

54:                                               ; preds = %48, %44
  %55 = phi i64 [ %53, %48 ], [ 18, %44 ]
  %56 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %42, i64 0, i32 7
  %57 = load i8*, i8** %56, align 8, !tbaa !96
  %58 = icmp eq i8* %57, null
  br i1 %58, label %66, label %59

59:                                               ; preds = %54, %59
  %60 = phi i64 [ %62, %59 ], [ %55, %54 ]
  %61 = phi i8* [ %63, %59 ], [ %57, %54 ]
  %62 = add i64 %60, 1
  %63 = getelementptr inbounds i8, i8* %61, i64 1
  %64 = load i8, i8* %61, align 1, !tbaa !5
  %65 = icmp eq i8 %64, 0
  br i1 %65, label %66, label %59, !llvm.loop !108

66:                                               ; preds = %59, %54
  %67 = phi i64 [ %55, %54 ], [ %62, %59 ]
  %68 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %42, i64 0, i32 9
  %69 = load i8*, i8** %68, align 8, !tbaa !97
  %70 = icmp eq i8* %69, null
  br i1 %70, label %78, label %71

71:                                               ; preds = %66, %71
  %72 = phi i64 [ %74, %71 ], [ %67, %66 ]
  %73 = phi i8* [ %75, %71 ], [ %69, %66 ]
  %74 = add i64 %72, 1
  %75 = getelementptr inbounds i8, i8* %73, i64 1
  %76 = load i8, i8* %73, align 1, !tbaa !5
  %77 = icmp eq i8 %76, 0
  br i1 %77, label %78, label %71, !llvm.loop !109

78:                                               ; preds = %71, %66
  %79 = phi i64 [ %67, %66 ], [ %74, %71 ]
  %80 = getelementptr inbounds %struct.gz_header_s, %struct.gz_header_s* %42, i64 0, i32 11
  %81 = load i32, i32* %80, align 4, !tbaa !94
  %82 = icmp eq i32 %81, 0
  %83 = add i64 %79, 2
  %84 = select i1 %82, i64 %79, i64 %83
  br label %86

85:                                               ; preds = %32
  br label %86

86:                                               ; preds = %32, %40, %78, %85, %35
  %87 = phi i64 [ 6, %85 ], [ %84, %78 ], [ 18, %40 ], [ %39, %35 ], [ 0, %32 ]
  %88 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %21, i64 0, i32 12
  %89 = load i32, i32* %88, align 4, !tbaa !24
  %90 = icmp eq i32 %89, 15
  br i1 %90, label %91, label %95

91:                                               ; preds = %86
  %92 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %21, i64 0, i32 20
  %93 = load i32, i32* %92, align 8, !tbaa !27
  %94 = icmp eq i32 %93, 15
  br i1 %94, label %97, label %95

95:                                               ; preds = %91, %86
  %96 = add i64 %9, %87
  br label %105

97:                                               ; preds = %91
  %98 = lshr i64 %1, 12
  %99 = lshr i64 %1, 14
  %100 = lshr i64 %1, 25
  %101 = add i64 %3, %98
  %102 = add i64 %101, %99
  %103 = add i64 %102, %100
  %104 = add i64 %103, %87
  br label %105

105:                                              ; preds = %97, %95, %30
  %106 = phi i64 [ %31, %30 ], [ %96, %95 ], [ %104, %97 ]
  ret i64 %106
}

; Function Attrs: nounwind uwtable
define internal fastcc void @flush_pending(%struct.z_stream_s* nocapture noundef %0) unnamed_addr #0 {
  %2 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %3 = load %struct.internal_state*, %struct.internal_state** %2, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %3) #10
  %4 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %3, i64 0, i32 5
  %5 = load i64, i64* %4, align 8, !tbaa !81
  %6 = trunc i64 %5 to i32
  %7 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 4
  %8 = load i32, i32* %7, align 8, !tbaa !88
  %9 = icmp ult i32 %8, %6
  %10 = select i1 %9, i32 %8, i32 %6
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %33, label %12

12:                                               ; preds = %1
  %13 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 3
  %14 = load i8*, i8** %13, align 8, !tbaa !90
  %15 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %3, i64 0, i32 4
  %16 = load i8*, i8** %15, align 8, !tbaa !82
  %17 = zext i32 %10 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %14, i8* align 1 %16, i64 %17, i1 false)
  %18 = load i8*, i8** %13, align 8, !tbaa !90
  %19 = getelementptr inbounds i8, i8* %18, i64 %17
  store i8* %19, i8** %13, align 8, !tbaa !90
  %20 = load i8*, i8** %15, align 8, !tbaa !82
  %21 = getelementptr inbounds i8, i8* %20, i64 %17
  store i8* %21, i8** %15, align 8, !tbaa !82
  %22 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 5
  %23 = load i64, i64* %22, align 8, !tbaa !91
  %24 = add i64 %23, %17
  store i64 %24, i64* %22, align 8, !tbaa !91
  %25 = load i32, i32* %7, align 8, !tbaa !88
  %26 = sub i32 %25, %10
  store i32 %26, i32* %7, align 8, !tbaa !88
  %27 = load i64, i64* %4, align 8, !tbaa !81
  %28 = sub i64 %27, %17
  store i64 %28, i64* %4, align 8, !tbaa !81
  %29 = icmp eq i64 %28, 0
  br i1 %29, label %30, label %33

30:                                               ; preds = %12
  %31 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %3, i64 0, i32 2
  %32 = load i8*, i8** %31, align 8, !tbaa !36
  store i8* %32, i8** %15, align 8, !tbaa !82
  br label %33

33:                                               ; preds = %12, %30, %1
  ret void
}

; Function Attrs: nounwind uwtable
define internal i32 @deflate_stored(%struct.internal_state* noundef %0, i32 noundef %1) #0 {
  %3 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 3
  %4 = load i64, i64* %3, align 8, !tbaa !37
  %5 = add i64 %4, -5
  %6 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 11
  %7 = load i32, i32* %6, align 8, !tbaa !25
  %8 = zext i32 %7 to i64
  %9 = icmp ugt i64 %5, %8
  %10 = select i1 %9, i64 %8, i64 %5
  %11 = trunc i64 %10 to i32
  %12 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 0
  %13 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %14 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %13, i64 0, i32 1
  %15 = load i32, i32* %14, align 8, !tbaa !64
  %16 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 57
  %17 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 27
  %18 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 23
  %19 = icmp ne i32 %1, 4
  %20 = icmp eq i32 %1, 0
  %21 = icmp eq i32 %1, 4
  %22 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 2
  %23 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 5
  %24 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 14
  br label %25

25:                                               ; preds = %191, %2
  %26 = phi %struct.z_stream_s* [ %13, %2 ], [ %192, %191 ]
  %27 = load i32, i32* %16, align 4, !tbaa !84
  %28 = add nsw i32 %27, 42
  %29 = ashr i32 %28, 3
  %30 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %26, i64 0, i32 4
  %31 = load i32, i32* %30, align 8, !tbaa !88
  %32 = icmp ult i32 %31, %29
  br i1 %32, label %193, label %33

33:                                               ; preds = %25
  %34 = sub i32 %31, %29
  %35 = load i32, i32* %17, align 4, !tbaa !55
  %36 = load i64, i64* %18, align 8, !tbaa !56
  %37 = trunc i64 %36 to i32
  %38 = sub i32 %35, %37
  %39 = zext i32 %38 to i64
  %40 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %26, i64 0, i32 1
  %41 = load i32, i32* %40, align 8, !tbaa !64
  %42 = zext i32 %41 to i64
  %43 = add nuw nsw i64 %39, %42
  %44 = icmp ult i64 %43, 65535
  %45 = add i32 %38, %41
  %46 = select i1 %44, i32 %45, i32 65535
  %47 = icmp ugt i32 %46, %34
  %48 = select i1 %47, i32 %34, i32 %46
  %49 = icmp ult i32 %48, %11
  br i1 %49, label %50, label %57

50:                                               ; preds = %33
  %51 = icmp eq i32 %48, 0
  %52 = and i1 %19, %51
  %53 = or i1 %20, %52
  %54 = xor i1 %53, true
  %55 = icmp eq i32 %48, %45
  %56 = select i1 %54, i1 %55, i1 false
  br i1 %56, label %57, label %193

57:                                               ; preds = %50, %33
  %58 = icmp eq i32 %48, %45
  %59 = select i1 %21, i1 %58, i1 false
  %60 = zext i1 %59 to i32
  tail call void @_tr_stored_block(%struct.internal_state* noundef nonnull %0, i8* noundef null, i64 noundef 0, i32 noundef %60) #10
  %61 = trunc i32 %48 to i8
  %62 = load i8*, i8** %22, align 8, !tbaa !36
  %63 = load i64, i64* %23, align 8, !tbaa !81
  %64 = add i64 %63, -4
  %65 = getelementptr inbounds i8, i8* %62, i64 %64
  store i8 %61, i8* %65, align 1, !tbaa !5
  %66 = lshr i32 %48, 8
  %67 = trunc i32 %66 to i8
  %68 = load i8*, i8** %22, align 8, !tbaa !36
  %69 = load i64, i64* %23, align 8, !tbaa !81
  %70 = add i64 %69, -3
  %71 = getelementptr inbounds i8, i8* %68, i64 %70
  store i8 %67, i8* %71, align 1, !tbaa !5
  %72 = xor i32 %48, -1
  %73 = trunc i32 %72 to i8
  %74 = load i8*, i8** %22, align 8, !tbaa !36
  %75 = load i64, i64* %23, align 8, !tbaa !81
  %76 = add i64 %75, -2
  %77 = getelementptr inbounds i8, i8* %74, i64 %76
  store i8 %73, i8* %77, align 1, !tbaa !5
  %78 = lshr i32 %72, 8
  %79 = trunc i32 %78 to i8
  %80 = load i8*, i8** %22, align 8, !tbaa !36
  %81 = load i64, i64* %23, align 8, !tbaa !81
  %82 = add i64 %81, -1
  %83 = getelementptr inbounds i8, i8* %80, i64 %82
  store i8 %79, i8* %83, align 1, !tbaa !5
  %84 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %85 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %84, i64 0, i32 7
  %86 = load %struct.internal_state*, %struct.internal_state** %85, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %86) #10
  %87 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %86, i64 0, i32 5
  %88 = load i64, i64* %87, align 8, !tbaa !81
  %89 = trunc i64 %88 to i32
  %90 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %84, i64 0, i32 4
  %91 = load i32, i32* %90, align 8, !tbaa !88
  %92 = icmp ult i32 %91, %89
  %93 = select i1 %92, i32 %91, i32 %89
  %94 = icmp eq i32 %93, 0
  br i1 %94, label %116, label %95

95:                                               ; preds = %57
  %96 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %84, i64 0, i32 3
  %97 = load i8*, i8** %96, align 8, !tbaa !90
  %98 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %86, i64 0, i32 4
  %99 = load i8*, i8** %98, align 8, !tbaa !82
  %100 = zext i32 %93 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %97, i8* align 1 %99, i64 %100, i1 false) #10
  %101 = load i8*, i8** %96, align 8, !tbaa !90
  %102 = getelementptr inbounds i8, i8* %101, i64 %100
  store i8* %102, i8** %96, align 8, !tbaa !90
  %103 = load i8*, i8** %98, align 8, !tbaa !82
  %104 = getelementptr inbounds i8, i8* %103, i64 %100
  store i8* %104, i8** %98, align 8, !tbaa !82
  %105 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %84, i64 0, i32 5
  %106 = load i64, i64* %105, align 8, !tbaa !91
  %107 = add i64 %106, %100
  store i64 %107, i64* %105, align 8, !tbaa !91
  %108 = load i32, i32* %90, align 8, !tbaa !88
  %109 = sub i32 %108, %93
  store i32 %109, i32* %90, align 8, !tbaa !88
  %110 = load i64, i64* %87, align 8, !tbaa !81
  %111 = sub i64 %110, %100
  store i64 %111, i64* %87, align 8, !tbaa !81
  %112 = icmp eq i64 %111, 0
  br i1 %112, label %113, label %116

113:                                              ; preds = %95
  %114 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %86, i64 0, i32 2
  %115 = load i8*, i8** %114, align 8, !tbaa !36
  store i8* %115, i8** %98, align 8, !tbaa !82
  br label %116

116:                                              ; preds = %57, %95, %113
  %117 = icmp eq i32 %38, 0
  br i1 %117, label %141, label %118

118:                                              ; preds = %116
  %119 = icmp ugt i32 %38, %48
  %120 = select i1 %119, i32 %48, i32 %38
  %121 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %122 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %121, i64 0, i32 3
  %123 = load i8*, i8** %122, align 8, !tbaa !90
  %124 = load i8*, i8** %24, align 8, !tbaa !31
  %125 = load i64, i64* %18, align 8, !tbaa !56
  %126 = getelementptr inbounds i8, i8* %124, i64 %125
  %127 = zext i32 %120 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %123, i8* align 1 %126, i64 %127, i1 false)
  %128 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %129 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %128, i64 0, i32 3
  %130 = load i8*, i8** %129, align 8, !tbaa !90
  %131 = getelementptr inbounds i8, i8* %130, i64 %127
  store i8* %131, i8** %129, align 8, !tbaa !90
  %132 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %128, i64 0, i32 4
  %133 = load i32, i32* %132, align 8, !tbaa !88
  %134 = sub i32 %133, %120
  store i32 %134, i32* %132, align 8, !tbaa !88
  %135 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %128, i64 0, i32 5
  %136 = load i64, i64* %135, align 8, !tbaa !91
  %137 = add i64 %136, %127
  store i64 %137, i64* %135, align 8, !tbaa !91
  %138 = load i64, i64* %18, align 8, !tbaa !56
  %139 = add nsw i64 %138, %127
  store i64 %139, i64* %18, align 8, !tbaa !56
  %140 = sub i32 %48, %120
  br label %141

141:                                              ; preds = %118, %116
  %142 = phi i32 [ %140, %118 ], [ %48, %116 ]
  %143 = icmp eq i32 %142, 0
  br i1 %143, label %191, label %144

144:                                              ; preds = %141
  %145 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %146 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 3
  %147 = load i8*, i8** %146, align 8, !tbaa !90
  %148 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 1
  %149 = load i32, i32* %148, align 8, !tbaa !64
  %150 = icmp ugt i32 %149, %142
  %151 = select i1 %150, i32 %142, i32 %149
  %152 = icmp eq i32 %151, 0
  br i1 %152, label %179, label %153

153:                                              ; preds = %144
  %154 = sub i32 %149, %151
  store i32 %154, i32* %148, align 8, !tbaa !64
  %155 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 0
  %156 = load i8*, i8** %155, align 8, !tbaa !65
  %157 = zext i32 %151 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %147, i8* align 1 %156, i64 %157, i1 false) #10
  %158 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 7
  %159 = load %struct.internal_state*, %struct.internal_state** %158, align 8, !tbaa !16
  %160 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %159, i64 0, i32 6
  %161 = load i32, i32* %160, align 8, !tbaa !22
  switch i32 %161, label %170 [
    i32 1, label %162
    i32 2, label %166
  ]

162:                                              ; preds = %153
  %163 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 12
  %164 = load i64, i64* %163, align 8, !tbaa !63
  %165 = tail call i64 @adler32(i64 noundef %164, i8* noundef %147, i32 noundef %151) #10
  store i64 %165, i64* %163, align 8, !tbaa !63
  br label %170

166:                                              ; preds = %153
  %167 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 12
  %168 = load i64, i64* %167, align 8, !tbaa !63
  %169 = tail call i64 @crc32(i64 noundef %168, i8* noundef %147, i32 noundef %151) #10
  store i64 %169, i64* %167, align 8, !tbaa !63
  br label %170

170:                                              ; preds = %166, %162, %153
  %171 = load i8*, i8** %155, align 8, !tbaa !65
  %172 = getelementptr inbounds i8, i8* %171, i64 %157
  store i8* %172, i8** %155, align 8, !tbaa !65
  %173 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %145, i64 0, i32 2
  %174 = load i64, i64* %173, align 8, !tbaa !76
  %175 = add i64 %174, %157
  store i64 %175, i64* %173, align 8, !tbaa !76
  %176 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %177 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %176, i64 0, i32 3
  %178 = load i8*, i8** %177, align 8, !tbaa !90
  br label %179

179:                                              ; preds = %144, %170
  %180 = phi i8* [ %147, %144 ], [ %178, %170 ]
  %181 = phi %struct.z_stream_s* [ %145, %144 ], [ %176, %170 ]
  %182 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %181, i64 0, i32 3
  %183 = zext i32 %142 to i64
  %184 = getelementptr inbounds i8, i8* %180, i64 %183
  store i8* %184, i8** %182, align 8, !tbaa !90
  %185 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %181, i64 0, i32 4
  %186 = load i32, i32* %185, align 8, !tbaa !88
  %187 = sub i32 %186, %142
  store i32 %187, i32* %185, align 8, !tbaa !88
  %188 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %181, i64 0, i32 5
  %189 = load i64, i64* %188, align 8, !tbaa !91
  %190 = add i64 %189, %183
  store i64 %190, i64* %188, align 8, !tbaa !91
  br label %191

191:                                              ; preds = %141, %179
  %192 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  br i1 %59, label %193, label %25, !llvm.loop !110

193:                                              ; preds = %50, %25, %191
  %194 = phi %struct.z_stream_s* [ %192, %191 ], [ %26, %25 ], [ %26, %50 ]
  %195 = phi i1 [ false, %191 ], [ true, %25 ], [ true, %50 ]
  %196 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %194, i64 0, i32 1
  %197 = load i32, i32* %196, align 8, !tbaa !64
  %198 = sub i32 %15, %197
  %199 = icmp eq i32 %198, 0
  br i1 %199, label %200, label %203

200:                                              ; preds = %193
  %201 = load i32, i32* %17, align 4, !tbaa !55
  %202 = zext i32 %201 to i64
  br label %257

203:                                              ; preds = %193
  %204 = load i32, i32* %6, align 8, !tbaa !25
  %205 = icmp ult i32 %198, %204
  br i1 %205, label %215, label %206

206:                                              ; preds = %203
  %207 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 54
  store i32 2, i32* %207, align 8, !tbaa !89
  %208 = load i8*, i8** %24, align 8, !tbaa !31
  %209 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %194, i64 0, i32 0
  %210 = load i8*, i8** %209, align 8, !tbaa !65
  %211 = zext i32 %204 to i64
  %212 = sub nsw i64 0, %211
  %213 = getelementptr inbounds i8, i8* %210, i64 %212
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %208, i8* align 1 %213, i64 %211, i1 false)
  %214 = load i32, i32* %6, align 8, !tbaa !25
  store i32 %214, i32* %17, align 4, !tbaa !55
  br label %247

215:                                              ; preds = %203
  %216 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 15
  %217 = load i64, i64* %216, align 8, !tbaa !44
  %218 = load i32, i32* %17, align 4, !tbaa !55
  %219 = zext i32 %218 to i64
  %220 = sub i64 %217, %219
  %221 = zext i32 %198 to i64
  %222 = icmp ugt i64 %220, %221
  br i1 %222, label %234, label %223

223:                                              ; preds = %215
  %224 = sub i32 %218, %204
  store i32 %224, i32* %17, align 4, !tbaa !55
  %225 = load i8*, i8** %24, align 8, !tbaa !31
  %226 = zext i32 %204 to i64
  %227 = getelementptr inbounds i8, i8* %225, i64 %226
  %228 = zext i32 %224 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %225, i8* nonnull align 1 %227, i64 %228, i1 false)
  %229 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 54
  %230 = load i32, i32* %229, align 8, !tbaa !89
  %231 = icmp ult i32 %230, 2
  br i1 %231, label %232, label %234

232:                                              ; preds = %223
  %233 = add nuw nsw i32 %230, 1
  store i32 %233, i32* %229, align 8, !tbaa !89
  br label %234

234:                                              ; preds = %223, %232, %215
  %235 = load i8*, i8** %24, align 8, !tbaa !31
  %236 = load i32, i32* %17, align 4, !tbaa !55
  %237 = zext i32 %236 to i64
  %238 = getelementptr inbounds i8, i8* %235, i64 %237
  %239 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %240 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %239, i64 0, i32 0
  %241 = load i8*, i8** %240, align 8, !tbaa !65
  %242 = sub nsw i64 0, %221
  %243 = getelementptr inbounds i8, i8* %241, i64 %242
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %238, i8* align 1 %243, i64 %221, i1 false)
  %244 = load i32, i32* %17, align 4, !tbaa !55
  %245 = add i32 %244, %198
  store i32 %245, i32* %17, align 4, !tbaa !55
  %246 = load i32, i32* %6, align 8, !tbaa !25
  br label %247

247:                                              ; preds = %234, %206
  %248 = phi i32 [ %246, %234 ], [ %214, %206 ]
  %249 = phi i32 [ %245, %234 ], [ %214, %206 ]
  %250 = zext i32 %249 to i64
  store i64 %250, i64* %18, align 8, !tbaa !56
  %251 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 55
  %252 = load i32, i32* %251, align 4, !tbaa !58
  %253 = sub i32 %248, %252
  %254 = icmp ugt i32 %198, %253
  %255 = select i1 %254, i32 %253, i32 %198
  %256 = add i32 %255, %252
  store i32 %256, i32* %251, align 4, !tbaa !58
  br label %257

257:                                              ; preds = %200, %247
  %258 = phi i64 [ %202, %200 ], [ %250, %247 ]
  %259 = phi i32 [ %201, %200 ], [ %249, %247 ]
  %260 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 58
  %261 = load i64, i64* %260, align 8, !tbaa !34
  %262 = icmp ult i64 %261, %258
  br i1 %262, label %263, label %264

263:                                              ; preds = %257
  store i64 %258, i64* %260, align 8, !tbaa !34
  br label %264

264:                                              ; preds = %263, %257
  br i1 %195, label %265, label %437

265:                                              ; preds = %264
  %266 = icmp ne i32 %1, 0
  %267 = and i32 %1, -5
  %268 = icmp ne i32 %267, 0
  %269 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %270 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %269, i64 0, i32 1
  %271 = load i32, i32* %270, align 8, !tbaa !64
  %272 = icmp eq i32 %271, 0
  %273 = select i1 %268, i1 %272, i1 false
  br i1 %273, label %274, label %283

274:                                              ; preds = %265
  %275 = load i64, i64* %18, align 8, !tbaa !56
  %276 = icmp eq i64 %275, %258
  br i1 %276, label %437, label %277

277:                                              ; preds = %274
  %278 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 15
  %279 = load i64, i64* %278, align 8, !tbaa !44
  %280 = xor i64 %258, -1
  %281 = add i64 %279, %280
  %282 = trunc i64 %281 to i32
  br label %312

283:                                              ; preds = %265
  %284 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 15
  %285 = load i64, i64* %284, align 8, !tbaa !44
  %286 = xor i64 %258, -1
  %287 = add i64 %285, %286
  %288 = trunc i64 %287 to i32
  %289 = icmp ugt i32 %271, %288
  br i1 %289, label %290, label %312

290:                                              ; preds = %283
  %291 = load i64, i64* %18, align 8, !tbaa !56
  %292 = load i32, i32* %6, align 8, !tbaa !25
  %293 = zext i32 %292 to i64
  %294 = icmp slt i64 %291, %293
  br i1 %294, label %312, label %295

295:                                              ; preds = %290
  %296 = sub nsw i64 %291, %293
  store i64 %296, i64* %18, align 8, !tbaa !56
  %297 = sub i32 %259, %292
  store i32 %297, i32* %17, align 4, !tbaa !55
  %298 = load i8*, i8** %24, align 8, !tbaa !31
  %299 = getelementptr inbounds i8, i8* %298, i64 %293
  %300 = zext i32 %297 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %298, i8* align 1 %299, i64 %300, i1 false)
  %301 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 54
  %302 = load i32, i32* %301, align 8, !tbaa !89
  %303 = icmp ult i32 %302, 2
  br i1 %303, label %304, label %306

304:                                              ; preds = %295
  %305 = add nuw nsw i32 %302, 1
  store i32 %305, i32* %301, align 8, !tbaa !89
  br label %306

306:                                              ; preds = %304, %295
  %307 = load i32, i32* %6, align 8, !tbaa !25
  %308 = add i32 %307, %288
  %309 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %310 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %309, i64 0, i32 1
  %311 = load i32, i32* %310, align 8, !tbaa !64
  br label %312

312:                                              ; preds = %277, %306, %290, %283
  %313 = phi i32 [ %311, %306 ], [ %271, %290 ], [ %271, %283 ], [ 0, %277 ]
  %314 = phi %struct.z_stream_s* [ %309, %306 ], [ %269, %290 ], [ %269, %283 ], [ %269, %277 ]
  %315 = phi i32 [ %308, %306 ], [ %288, %290 ], [ %288, %283 ], [ %282, %277 ]
  %316 = icmp ugt i32 %315, %313
  %317 = select i1 %316, i32 %313, i32 %315
  %318 = icmp eq i32 %317, 0
  br i1 %318, label %319, label %321

319:                                              ; preds = %312
  %320 = load i32, i32* %17, align 4, !tbaa !55
  br label %351

321:                                              ; preds = %312
  %322 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %314, i64 0, i32 1
  %323 = load i8*, i8** %24, align 8, !tbaa !31
  %324 = load i32, i32* %17, align 4, !tbaa !55
  %325 = zext i32 %324 to i64
  %326 = getelementptr inbounds i8, i8* %323, i64 %325
  %327 = sub i32 %313, %317
  store i32 %327, i32* %322, align 8, !tbaa !64
  %328 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %314, i64 0, i32 0
  %329 = load i8*, i8** %328, align 8, !tbaa !65
  %330 = zext i32 %317 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %326, i8* align 1 %329, i64 %330, i1 false) #10
  %331 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %314, i64 0, i32 7
  %332 = load %struct.internal_state*, %struct.internal_state** %331, align 8, !tbaa !16
  %333 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %332, i64 0, i32 6
  %334 = load i32, i32* %333, align 8, !tbaa !22
  switch i32 %334, label %343 [
    i32 1, label %335
    i32 2, label %339
  ]

335:                                              ; preds = %321
  %336 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %314, i64 0, i32 12
  %337 = load i64, i64* %336, align 8, !tbaa !63
  %338 = tail call i64 @adler32(i64 noundef %337, i8* noundef %326, i32 noundef %317) #10
  store i64 %338, i64* %336, align 8, !tbaa !63
  br label %343

339:                                              ; preds = %321
  %340 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %314, i64 0, i32 12
  %341 = load i64, i64* %340, align 8, !tbaa !63
  %342 = tail call i64 @crc32(i64 noundef %341, i8* noundef %326, i32 noundef %317) #10
  store i64 %342, i64* %340, align 8, !tbaa !63
  br label %343

343:                                              ; preds = %339, %335, %321
  %344 = load i8*, i8** %328, align 8, !tbaa !65
  %345 = getelementptr inbounds i8, i8* %344, i64 %330
  store i8* %345, i8** %328, align 8, !tbaa !65
  %346 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %314, i64 0, i32 2
  %347 = load i64, i64* %346, align 8, !tbaa !76
  %348 = add i64 %347, %330
  store i64 %348, i64* %346, align 8, !tbaa !76
  %349 = load i32, i32* %17, align 4, !tbaa !55
  %350 = add i32 %349, %317
  store i32 %350, i32* %17, align 4, !tbaa !55
  br label %351

351:                                              ; preds = %319, %343
  %352 = phi i32 [ %320, %319 ], [ %350, %343 ]
  %353 = load i64, i64* %260, align 8, !tbaa !34
  %354 = zext i32 %352 to i64
  %355 = icmp ult i64 %353, %354
  br i1 %355, label %356, label %357

356:                                              ; preds = %351
  store i64 %354, i64* %260, align 8, !tbaa !34
  br label %357

357:                                              ; preds = %356, %351
  %358 = load i32, i32* %16, align 4, !tbaa !84
  %359 = add nsw i32 %358, 42
  %360 = ashr i32 %359, 3
  %361 = load i64, i64* %3, align 8, !tbaa !37
  %362 = zext i32 %360 to i64
  %363 = sub i64 %361, %362
  %364 = icmp ult i64 %363, 65535
  %365 = select i1 %364, i64 %363, i64 65535
  %366 = trunc i64 %365 to i32
  %367 = load i32, i32* %6, align 8, !tbaa !25
  %368 = icmp ult i32 %367, %366
  %369 = select i1 %368, i32 %367, i32 %366
  %370 = load i64, i64* %18, align 8, !tbaa !56
  %371 = trunc i64 %370 to i32
  %372 = sub i32 %352, %371
  %373 = icmp ult i32 %372, %369
  br i1 %373, label %374, label %385

374:                                              ; preds = %357
  %375 = icmp ne i32 %372, 0
  %376 = or i1 %21, %375
  %377 = and i1 %266, %376
  br i1 %377, label %378, label %437

378:                                              ; preds = %374
  %379 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %380 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %379, i64 0, i32 1
  %381 = load i32, i32* %380, align 8, !tbaa !64
  %382 = icmp ne i32 %381, 0
  %383 = icmp ugt i32 %372, %366
  %384 = select i1 %382, i1 true, i1 %383
  br i1 %384, label %437, label %385

385:                                              ; preds = %378, %357
  %386 = icmp ugt i32 %372, %366
  %387 = select i1 %386, i32 %366, i32 %372
  br i1 %21, label %388, label %395

388:                                              ; preds = %385
  %389 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %390 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %389, i64 0, i32 1
  %391 = load i32, i32* %390, align 8, !tbaa !64
  %392 = icmp eq i32 %391, 0
  %393 = icmp ule i32 %372, %366
  %394 = select i1 %392, i1 %393, i1 false
  br label %395

395:                                              ; preds = %388, %385
  %396 = phi i1 [ false, %385 ], [ %394, %388 ]
  %397 = zext i1 %396 to i32
  %398 = load i8*, i8** %24, align 8, !tbaa !31
  %399 = getelementptr inbounds i8, i8* %398, i64 %370
  %400 = zext i32 %387 to i64
  tail call void @_tr_stored_block(%struct.internal_state* noundef nonnull %0, i8* noundef %399, i64 noundef %400, i32 noundef %397) #10
  %401 = load i64, i64* %18, align 8, !tbaa !56
  %402 = add nsw i64 %401, %400
  store i64 %402, i64* %18, align 8, !tbaa !56
  %403 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %404 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %403, i64 0, i32 7
  %405 = load %struct.internal_state*, %struct.internal_state** %404, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %405) #10
  %406 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %405, i64 0, i32 5
  %407 = load i64, i64* %406, align 8, !tbaa !81
  %408 = trunc i64 %407 to i32
  %409 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %403, i64 0, i32 4
  %410 = load i32, i32* %409, align 8, !tbaa !88
  %411 = icmp ult i32 %410, %408
  %412 = select i1 %411, i32 %410, i32 %408
  %413 = icmp eq i32 %412, 0
  br i1 %413, label %435, label %414

414:                                              ; preds = %395
  %415 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %403, i64 0, i32 3
  %416 = load i8*, i8** %415, align 8, !tbaa !90
  %417 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %405, i64 0, i32 4
  %418 = load i8*, i8** %417, align 8, !tbaa !82
  %419 = zext i32 %412 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %416, i8* align 1 %418, i64 %419, i1 false) #10
  %420 = load i8*, i8** %415, align 8, !tbaa !90
  %421 = getelementptr inbounds i8, i8* %420, i64 %419
  store i8* %421, i8** %415, align 8, !tbaa !90
  %422 = load i8*, i8** %417, align 8, !tbaa !82
  %423 = getelementptr inbounds i8, i8* %422, i64 %419
  store i8* %423, i8** %417, align 8, !tbaa !82
  %424 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %403, i64 0, i32 5
  %425 = load i64, i64* %424, align 8, !tbaa !91
  %426 = add i64 %425, %419
  store i64 %426, i64* %424, align 8, !tbaa !91
  %427 = load i32, i32* %409, align 8, !tbaa !88
  %428 = sub i32 %427, %412
  store i32 %428, i32* %409, align 8, !tbaa !88
  %429 = load i64, i64* %406, align 8, !tbaa !81
  %430 = sub i64 %429, %419
  store i64 %430, i64* %406, align 8, !tbaa !81
  %431 = icmp eq i64 %430, 0
  br i1 %431, label %432, label %435

432:                                              ; preds = %414
  %433 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %405, i64 0, i32 2
  %434 = load i8*, i8** %433, align 8, !tbaa !36
  store i8* %434, i8** %417, align 8, !tbaa !82
  br label %435

435:                                              ; preds = %395, %414, %432
  %436 = select i1 %396, i32 2, i32 0
  br label %437

437:                                              ; preds = %378, %435, %374, %274, %264
  %438 = phi i32 [ 3, %264 ], [ 1, %274 ], [ %436, %435 ], [ 0, %378 ], [ 0, %374 ]
  ret i32 %438
}

; Function Attrs: nounwind uwtable
define internal fastcc i32 @deflate_huff(%struct.internal_state* noundef %0, i32 noundef %1) unnamed_addr #0 {
  %3 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 29
  %4 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 24
  %5 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 14
  %6 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 27
  %7 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 51
  %8 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 50
  %9 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 48
  %10 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 49
  %11 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 23
  %12 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 0
  br label %13

13:                                               ; preds = %96, %2
  %14 = load i32, i32* %3, align 4, !tbaa !57
  %15 = icmp eq i32 %14, 0
  br i1 %15, label %16, label %21

16:                                               ; preds = %13
  tail call fastcc void @fill_window(%struct.internal_state* noundef nonnull %0)
  %17 = load i32, i32* %3, align 4, !tbaa !57
  %18 = icmp eq i32 %17, 0
  br i1 %18, label %19, label %21

19:                                               ; preds = %16
  %20 = icmp eq i32 %1, 0
  br i1 %20, label %207, label %97

21:                                               ; preds = %16, %13
  store i32 0, i32* %4, align 8, !tbaa !60
  %22 = load i8*, i8** %5, align 8, !tbaa !31
  %23 = load i32, i32* %6, align 4, !tbaa !55
  %24 = zext i32 %23 to i64
  %25 = getelementptr inbounds i8, i8* %22, i64 %24
  %26 = load i8, i8* %25, align 1, !tbaa !5
  %27 = load i16*, i16** %7, align 8, !tbaa !39
  %28 = load i32, i32* %8, align 4, !tbaa !111
  %29 = zext i32 %28 to i64
  %30 = getelementptr inbounds i16, i16* %27, i64 %29
  store i16 0, i16* %30, align 2, !tbaa !45
  %31 = load i8*, i8** %9, align 8, !tbaa !40
  %32 = add i32 %28, 1
  store i32 %32, i32* %8, align 4, !tbaa !111
  %33 = getelementptr inbounds i8, i8* %31, i64 %29
  store i8 %26, i8* %33, align 1, !tbaa !5
  %34 = zext i8 %26 to i64
  %35 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 37, i64 %34, i32 0, i32 0
  %36 = load i16, i16* %35, align 4, !tbaa !5
  %37 = add i16 %36, 1
  store i16 %37, i16* %35, align 4, !tbaa !5
  %38 = load i32, i32* %8, align 4, !tbaa !111
  %39 = load i32, i32* %10, align 8, !tbaa !35
  %40 = add i32 %39, -1
  %41 = icmp eq i32 %38, %40
  %42 = load i32, i32* %3, align 4, !tbaa !57
  %43 = add i32 %42, -1
  store i32 %43, i32* %3, align 4, !tbaa !57
  %44 = load i32, i32* %6, align 4, !tbaa !55
  %45 = add i32 %44, 1
  store i32 %45, i32* %6, align 4, !tbaa !55
  br i1 %41, label %46, label %96

46:                                               ; preds = %21
  %47 = load i64, i64* %11, align 8, !tbaa !56
  %48 = icmp sgt i64 %47, -1
  br i1 %48, label %49, label %53

49:                                               ; preds = %46
  %50 = load i8*, i8** %5, align 8, !tbaa !31
  %51 = and i64 %47, 4294967295
  %52 = getelementptr inbounds i8, i8* %50, i64 %51
  br label %53

53:                                               ; preds = %46, %49
  %54 = phi i8* [ %52, %49 ], [ null, %46 ]
  %55 = zext i32 %45 to i64
  %56 = sub nsw i64 %55, %47
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %54, i64 noundef %56, i32 noundef 0) #10
  %57 = load i32, i32* %6, align 4, !tbaa !55
  %58 = zext i32 %57 to i64
  store i64 %58, i64* %11, align 8, !tbaa !56
  %59 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %60 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %59, i64 0, i32 7
  %61 = load %struct.internal_state*, %struct.internal_state** %60, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %61) #10
  %62 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %61, i64 0, i32 5
  %63 = load i64, i64* %62, align 8, !tbaa !81
  %64 = trunc i64 %63 to i32
  %65 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %59, i64 0, i32 4
  %66 = load i32, i32* %65, align 8, !tbaa !88
  %67 = icmp ult i32 %66, %64
  %68 = select i1 %67, i32 %66, i32 %64
  %69 = icmp eq i32 %68, 0
  br i1 %69, label %91, label %70

70:                                               ; preds = %53
  %71 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %59, i64 0, i32 3
  %72 = load i8*, i8** %71, align 8, !tbaa !90
  %73 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %61, i64 0, i32 4
  %74 = load i8*, i8** %73, align 8, !tbaa !82
  %75 = zext i32 %68 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %72, i8* align 1 %74, i64 %75, i1 false) #10
  %76 = load i8*, i8** %71, align 8, !tbaa !90
  %77 = getelementptr inbounds i8, i8* %76, i64 %75
  store i8* %77, i8** %71, align 8, !tbaa !90
  %78 = load i8*, i8** %73, align 8, !tbaa !82
  %79 = getelementptr inbounds i8, i8* %78, i64 %75
  store i8* %79, i8** %73, align 8, !tbaa !82
  %80 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %59, i64 0, i32 5
  %81 = load i64, i64* %80, align 8, !tbaa !91
  %82 = add i64 %81, %75
  store i64 %82, i64* %80, align 8, !tbaa !91
  %83 = load i32, i32* %65, align 8, !tbaa !88
  %84 = sub i32 %83, %68
  store i32 %84, i32* %65, align 8, !tbaa !88
  %85 = load i64, i64* %62, align 8, !tbaa !81
  %86 = sub i64 %85, %75
  store i64 %86, i64* %62, align 8, !tbaa !81
  %87 = icmp eq i64 %86, 0
  br i1 %87, label %88, label %91

88:                                               ; preds = %70
  %89 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %61, i64 0, i32 2
  %90 = load i8*, i8** %89, align 8, !tbaa !36
  store i8* %90, i8** %73, align 8, !tbaa !82
  br label %91

91:                                               ; preds = %53, %70, %88
  %92 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %93 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %92, i64 0, i32 4
  %94 = load i32, i32* %93, align 8, !tbaa !88
  %95 = icmp eq i32 %94, 0
  br i1 %95, label %207, label %96

96:                                               ; preds = %91, %21
  br label %13

97:                                               ; preds = %19
  %98 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 55
  store i32 0, i32* %98, align 4, !tbaa !58
  %99 = icmp eq i32 %1, 4
  br i1 %99, label %100, label %152

100:                                              ; preds = %97
  %101 = load i64, i64* %11, align 8, !tbaa !56
  %102 = icmp sgt i64 %101, -1
  br i1 %102, label %103, label %107

103:                                              ; preds = %100
  %104 = load i8*, i8** %5, align 8, !tbaa !31
  %105 = and i64 %101, 4294967295
  %106 = getelementptr inbounds i8, i8* %104, i64 %105
  br label %107

107:                                              ; preds = %100, %103
  %108 = phi i8* [ %106, %103 ], [ null, %100 ]
  %109 = load i32, i32* %6, align 4, !tbaa !55
  %110 = zext i32 %109 to i64
  %111 = sub nsw i64 %110, %101
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %108, i64 noundef %111, i32 noundef 1) #10
  %112 = load i32, i32* %6, align 4, !tbaa !55
  %113 = zext i32 %112 to i64
  store i64 %113, i64* %11, align 8, !tbaa !56
  %114 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %115 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %114, i64 0, i32 7
  %116 = load %struct.internal_state*, %struct.internal_state** %115, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %116) #10
  %117 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %116, i64 0, i32 5
  %118 = load i64, i64* %117, align 8, !tbaa !81
  %119 = trunc i64 %118 to i32
  %120 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %114, i64 0, i32 4
  %121 = load i32, i32* %120, align 8, !tbaa !88
  %122 = icmp ult i32 %121, %119
  %123 = select i1 %122, i32 %121, i32 %119
  %124 = icmp eq i32 %123, 0
  br i1 %124, label %146, label %125

125:                                              ; preds = %107
  %126 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %114, i64 0, i32 3
  %127 = load i8*, i8** %126, align 8, !tbaa !90
  %128 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %116, i64 0, i32 4
  %129 = load i8*, i8** %128, align 8, !tbaa !82
  %130 = zext i32 %123 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %127, i8* align 1 %129, i64 %130, i1 false) #10
  %131 = load i8*, i8** %126, align 8, !tbaa !90
  %132 = getelementptr inbounds i8, i8* %131, i64 %130
  store i8* %132, i8** %126, align 8, !tbaa !90
  %133 = load i8*, i8** %128, align 8, !tbaa !82
  %134 = getelementptr inbounds i8, i8* %133, i64 %130
  store i8* %134, i8** %128, align 8, !tbaa !82
  %135 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %114, i64 0, i32 5
  %136 = load i64, i64* %135, align 8, !tbaa !91
  %137 = add i64 %136, %130
  store i64 %137, i64* %135, align 8, !tbaa !91
  %138 = load i32, i32* %120, align 8, !tbaa !88
  %139 = sub i32 %138, %123
  store i32 %139, i32* %120, align 8, !tbaa !88
  %140 = load i64, i64* %117, align 8, !tbaa !81
  %141 = sub i64 %140, %130
  store i64 %141, i64* %117, align 8, !tbaa !81
  %142 = icmp eq i64 %141, 0
  br i1 %142, label %143, label %146

143:                                              ; preds = %125
  %144 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %116, i64 0, i32 2
  %145 = load i8*, i8** %144, align 8, !tbaa !36
  store i8* %145, i8** %128, align 8, !tbaa !82
  br label %146

146:                                              ; preds = %107, %125, %143
  %147 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %148 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %147, i64 0, i32 4
  %149 = load i32, i32* %148, align 8, !tbaa !88
  %150 = icmp eq i32 %149, 0
  %151 = select i1 %150, i32 2, i32 3
  br label %207

152:                                              ; preds = %97
  %153 = load i32, i32* %8, align 4, !tbaa !111
  %154 = icmp eq i32 %153, 0
  br i1 %154, label %206, label %155

155:                                              ; preds = %152
  %156 = load i64, i64* %11, align 8, !tbaa !56
  %157 = icmp sgt i64 %156, -1
  br i1 %157, label %158, label %162

158:                                              ; preds = %155
  %159 = load i8*, i8** %5, align 8, !tbaa !31
  %160 = and i64 %156, 4294967295
  %161 = getelementptr inbounds i8, i8* %159, i64 %160
  br label %162

162:                                              ; preds = %155, %158
  %163 = phi i8* [ %161, %158 ], [ null, %155 ]
  %164 = load i32, i32* %6, align 4, !tbaa !55
  %165 = zext i32 %164 to i64
  %166 = sub nsw i64 %165, %156
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %163, i64 noundef %166, i32 noundef 0) #10
  %167 = load i32, i32* %6, align 4, !tbaa !55
  %168 = zext i32 %167 to i64
  store i64 %168, i64* %11, align 8, !tbaa !56
  %169 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %170 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %169, i64 0, i32 7
  %171 = load %struct.internal_state*, %struct.internal_state** %170, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %171) #10
  %172 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %171, i64 0, i32 5
  %173 = load i64, i64* %172, align 8, !tbaa !81
  %174 = trunc i64 %173 to i32
  %175 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %169, i64 0, i32 4
  %176 = load i32, i32* %175, align 8, !tbaa !88
  %177 = icmp ult i32 %176, %174
  %178 = select i1 %177, i32 %176, i32 %174
  %179 = icmp eq i32 %178, 0
  br i1 %179, label %201, label %180

180:                                              ; preds = %162
  %181 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %169, i64 0, i32 3
  %182 = load i8*, i8** %181, align 8, !tbaa !90
  %183 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %171, i64 0, i32 4
  %184 = load i8*, i8** %183, align 8, !tbaa !82
  %185 = zext i32 %178 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %182, i8* align 1 %184, i64 %185, i1 false) #10
  %186 = load i8*, i8** %181, align 8, !tbaa !90
  %187 = getelementptr inbounds i8, i8* %186, i64 %185
  store i8* %187, i8** %181, align 8, !tbaa !90
  %188 = load i8*, i8** %183, align 8, !tbaa !82
  %189 = getelementptr inbounds i8, i8* %188, i64 %185
  store i8* %189, i8** %183, align 8, !tbaa !82
  %190 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %169, i64 0, i32 5
  %191 = load i64, i64* %190, align 8, !tbaa !91
  %192 = add i64 %191, %185
  store i64 %192, i64* %190, align 8, !tbaa !91
  %193 = load i32, i32* %175, align 8, !tbaa !88
  %194 = sub i32 %193, %178
  store i32 %194, i32* %175, align 8, !tbaa !88
  %195 = load i64, i64* %172, align 8, !tbaa !81
  %196 = sub i64 %195, %185
  store i64 %196, i64* %172, align 8, !tbaa !81
  %197 = icmp eq i64 %196, 0
  br i1 %197, label %198, label %201

198:                                              ; preds = %180
  %199 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %171, i64 0, i32 2
  %200 = load i8*, i8** %199, align 8, !tbaa !36
  store i8* %200, i8** %183, align 8, !tbaa !82
  br label %201

201:                                              ; preds = %162, %180, %198
  %202 = load %struct.z_stream_s*, %struct.z_stream_s** %12, align 8, !tbaa !17
  %203 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %202, i64 0, i32 4
  %204 = load i32, i32* %203, align 8, !tbaa !88
  %205 = icmp eq i32 %204, 0
  br i1 %205, label %207, label %206

206:                                              ; preds = %201, %152
  br label %207

207:                                              ; preds = %91, %201, %146, %19, %206
  %208 = phi i32 [ 1, %206 ], [ 0, %19 ], [ %151, %146 ], [ 0, %201 ], [ 0, %91 ]
  ret i32 %208
}

; Function Attrs: nounwind uwtable
define internal fastcc i32 @deflate_rle(%struct.internal_state* noundef %0, i32 noundef %1) unnamed_addr #0 {
  %3 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 29
  %4 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 24
  %5 = icmp eq i32 %1, 0
  %6 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 27
  %7 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 14
  %8 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 51
  %9 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 50
  %10 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 48
  %11 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 49
  %12 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 23
  %13 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 0
  br label %14

14:                                               ; preds = %145, %2
  %15 = load i32, i32* %3, align 4, !tbaa !57
  %16 = icmp ult i32 %15, 259
  br i1 %16, label %18, label %17

17:                                               ; preds = %14
  store i32 0, i32* %4, align 8, !tbaa !60
  br label %28

18:                                               ; preds = %14
  tail call fastcc void @fill_window(%struct.internal_state* noundef nonnull %0)
  %19 = load i32, i32* %3, align 4, !tbaa !57
  %20 = icmp ult i32 %19, 259
  %21 = and i1 %5, %20
  br i1 %21, label %332, label %22

22:                                               ; preds = %18
  %23 = icmp eq i32 %19, 0
  br i1 %23, label %222, label %24

24:                                               ; preds = %22
  store i32 0, i32* %4, align 8, !tbaa !60
  %25 = icmp ugt i32 %19, 2
  br i1 %25, label %28, label %26

26:                                               ; preds = %24
  %27 = load i32, i32* %6, align 4, !tbaa !55
  br label %146

28:                                               ; preds = %17, %24
  %29 = phi i32 [ %15, %17 ], [ %19, %24 ]
  %30 = load i32, i32* %6, align 4, !tbaa !55
  %31 = icmp eq i32 %30, 0
  br i1 %31, label %146, label %32

32:                                               ; preds = %28
  %33 = load i8*, i8** %7, align 8, !tbaa !31
  %34 = zext i32 %30 to i64
  %35 = getelementptr inbounds i8, i8* %33, i64 %34
  %36 = getelementptr inbounds i8, i8* %35, i64 -1
  %37 = load i8, i8* %36, align 1, !tbaa !5
  %38 = load i8, i8* %35, align 1, !tbaa !5
  %39 = icmp eq i8 %37, %38
  br i1 %39, label %40, label %146

40:                                               ; preds = %32
  %41 = getelementptr inbounds i8, i8* %35, i64 1
  %42 = load i8, i8* %41, align 1, !tbaa !5
  %43 = icmp eq i8 %37, %42
  br i1 %43, label %44, label %146

44:                                               ; preds = %40
  %45 = getelementptr inbounds i8, i8* %35, i64 2
  %46 = load i8, i8* %45, align 1, !tbaa !5
  %47 = icmp eq i8 %37, %46
  br i1 %47, label %48, label %146

48:                                               ; preds = %44
  %49 = getelementptr inbounds i8, i8* %35, i64 258
  br label %50

50:                                               ; preds = %80, %48
  %51 = phi i64 [ 2, %48 ], [ %81, %80 ]
  %52 = getelementptr inbounds i8, i8* %35, i64 %51
  %53 = getelementptr inbounds i8, i8* %52, i64 1
  %54 = load i8, i8* %53, align 1, !tbaa !5
  %55 = icmp eq i8 %37, %54
  br i1 %55, label %56, label %87

56:                                               ; preds = %50
  %57 = getelementptr inbounds i8, i8* %52, i64 2
  %58 = load i8, i8* %57, align 1, !tbaa !5
  %59 = icmp eq i8 %37, %58
  br i1 %59, label %60, label %89

60:                                               ; preds = %56
  %61 = getelementptr inbounds i8, i8* %52, i64 3
  %62 = load i8, i8* %61, align 1, !tbaa !5
  %63 = icmp eq i8 %37, %62
  br i1 %63, label %64, label %91

64:                                               ; preds = %60
  %65 = getelementptr inbounds i8, i8* %52, i64 4
  %66 = load i8, i8* %65, align 1, !tbaa !5
  %67 = icmp eq i8 %37, %66
  br i1 %67, label %68, label %93

68:                                               ; preds = %64
  %69 = getelementptr inbounds i8, i8* %52, i64 5
  %70 = load i8, i8* %69, align 1, !tbaa !5
  %71 = icmp eq i8 %37, %70
  br i1 %71, label %72, label %95

72:                                               ; preds = %68
  %73 = getelementptr inbounds i8, i8* %52, i64 6
  %74 = load i8, i8* %73, align 1, !tbaa !5
  %75 = icmp eq i8 %37, %74
  br i1 %75, label %76, label %97

76:                                               ; preds = %72
  %77 = getelementptr inbounds i8, i8* %52, i64 7
  %78 = load i8, i8* %77, align 1, !tbaa !5
  %79 = icmp eq i8 %37, %78
  br i1 %79, label %80, label %99

80:                                               ; preds = %76
  %81 = add nuw nsw i64 %51, 8
  %82 = getelementptr inbounds i8, i8* %35, i64 %81
  %83 = load i8, i8* %82, align 1, !tbaa !5
  %84 = icmp eq i8 %37, %83
  %85 = icmp ult i64 %51, 250
  %86 = select i1 %84, i1 %85, i1 false
  br i1 %86, label %50, label %101, !llvm.loop !112

87:                                               ; preds = %50
  %88 = getelementptr inbounds i8, i8* %52, i64 1
  br label %103

89:                                               ; preds = %56
  %90 = getelementptr inbounds i8, i8* %52, i64 2
  br label %103

91:                                               ; preds = %60
  %92 = getelementptr inbounds i8, i8* %52, i64 3
  br label %103

93:                                               ; preds = %64
  %94 = getelementptr inbounds i8, i8* %52, i64 4
  br label %103

95:                                               ; preds = %68
  %96 = getelementptr inbounds i8, i8* %52, i64 5
  br label %103

97:                                               ; preds = %72
  %98 = getelementptr inbounds i8, i8* %52, i64 6
  br label %103

99:                                               ; preds = %76
  %100 = getelementptr inbounds i8, i8* %52, i64 7
  br label %103

101:                                              ; preds = %80
  %102 = getelementptr inbounds i8, i8* %35, i64 %81
  br label %103

103:                                              ; preds = %101, %99, %97, %95, %93, %91, %89, %87
  %104 = phi i8* [ %88, %87 ], [ %90, %89 ], [ %92, %91 ], [ %94, %93 ], [ %96, %95 ], [ %98, %97 ], [ %100, %99 ], [ %102, %101 ]
  %105 = ptrtoint i8* %49 to i64
  %106 = ptrtoint i8* %104 to i64
  %107 = sub i64 %106, %105
  %108 = trunc i64 %107 to i32
  %109 = add i32 %108, 258
  %110 = icmp ugt i32 %109, %29
  %111 = select i1 %110, i32 %29, i32 %109
  store i32 %111, i32* %4, align 8
  %112 = icmp ugt i32 %111, 2
  br i1 %112, label %113, label %146

113:                                              ; preds = %103
  %114 = trunc i32 %111 to i8
  %115 = add i8 %114, -3
  %116 = load i16*, i16** %8, align 8, !tbaa !39
  %117 = load i32, i32* %9, align 4, !tbaa !111
  %118 = zext i32 %117 to i64
  %119 = getelementptr inbounds i16, i16* %116, i64 %118
  store i16 1, i16* %119, align 2, !tbaa !45
  %120 = load i8*, i8** %10, align 8, !tbaa !40
  %121 = add i32 %117, 1
  store i32 %121, i32* %9, align 4, !tbaa !111
  %122 = getelementptr inbounds i8, i8* %120, i64 %118
  store i8 %115, i8* %122, align 1, !tbaa !5
  %123 = zext i8 %115 to i64
  %124 = getelementptr inbounds [0 x i8], [0 x i8]* @_length_code, i64 0, i64 %123
  %125 = load i8, i8* %124, align 1, !tbaa !5
  %126 = zext i8 %125 to i64
  %127 = add nuw nsw i64 %126, 257
  %128 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 37, i64 %127, i32 0, i32 0
  %129 = load i16, i16* %128, align 4, !tbaa !5
  %130 = add i16 %129, 1
  store i16 %130, i16* %128, align 4, !tbaa !5
  %131 = load i8, i8* getelementptr inbounds ([0 x i8], [0 x i8]* @_dist_code, i64 0, i64 0), align 1, !tbaa !5
  %132 = zext i8 %131 to i64
  %133 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 38, i64 %132, i32 0, i32 0
  %134 = load i16, i16* %133, align 4, !tbaa !5
  %135 = add i16 %134, 1
  store i16 %135, i16* %133, align 4, !tbaa !5
  %136 = load i32, i32* %9, align 4, !tbaa !111
  %137 = load i32, i32* %11, align 8, !tbaa !35
  %138 = add i32 %137, -1
  %139 = icmp eq i32 %136, %138
  %140 = load i32, i32* %4, align 8, !tbaa !60
  %141 = load i32, i32* %3, align 4, !tbaa !57
  %142 = sub i32 %141, %140
  store i32 %142, i32* %3, align 4, !tbaa !57
  %143 = load i32, i32* %6, align 4, !tbaa !55
  %144 = add i32 %143, %140
  store i32 %144, i32* %6, align 4, !tbaa !55
  store i32 0, i32* %4, align 8, !tbaa !60
  br i1 %139, label %171, label %145

145:                                              ; preds = %113, %217, %146
  br label %14

146:                                              ; preds = %32, %40, %44, %28, %26, %103
  %147 = phi i32 [ %27, %26 ], [ %30, %103 ], [ 0, %28 ], [ %30, %44 ], [ %30, %40 ], [ %30, %32 ]
  %148 = load i8*, i8** %7, align 8, !tbaa !31
  %149 = zext i32 %147 to i64
  %150 = getelementptr inbounds i8, i8* %148, i64 %149
  %151 = load i8, i8* %150, align 1, !tbaa !5
  %152 = load i16*, i16** %8, align 8, !tbaa !39
  %153 = load i32, i32* %9, align 4, !tbaa !111
  %154 = zext i32 %153 to i64
  %155 = getelementptr inbounds i16, i16* %152, i64 %154
  store i16 0, i16* %155, align 2, !tbaa !45
  %156 = load i8*, i8** %10, align 8, !tbaa !40
  %157 = add i32 %153, 1
  store i32 %157, i32* %9, align 4, !tbaa !111
  %158 = getelementptr inbounds i8, i8* %156, i64 %154
  store i8 %151, i8* %158, align 1, !tbaa !5
  %159 = zext i8 %151 to i64
  %160 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 37, i64 %159, i32 0, i32 0
  %161 = load i16, i16* %160, align 4, !tbaa !5
  %162 = add i16 %161, 1
  store i16 %162, i16* %160, align 4, !tbaa !5
  %163 = load i32, i32* %9, align 4, !tbaa !111
  %164 = load i32, i32* %11, align 8, !tbaa !35
  %165 = add i32 %164, -1
  %166 = icmp eq i32 %163, %165
  %167 = load i32, i32* %3, align 4, !tbaa !57
  %168 = add i32 %167, -1
  store i32 %168, i32* %3, align 4, !tbaa !57
  %169 = load i32, i32* %6, align 4, !tbaa !55
  %170 = add i32 %169, 1
  store i32 %170, i32* %6, align 4, !tbaa !55
  br i1 %166, label %171, label %145

171:                                              ; preds = %113, %146
  %172 = phi i32 [ %144, %113 ], [ %170, %146 ]
  %173 = load i64, i64* %12, align 8, !tbaa !56
  %174 = icmp sgt i64 %173, -1
  br i1 %174, label %175, label %179

175:                                              ; preds = %171
  %176 = load i8*, i8** %7, align 8, !tbaa !31
  %177 = and i64 %173, 4294967295
  %178 = getelementptr inbounds i8, i8* %176, i64 %177
  br label %179

179:                                              ; preds = %171, %175
  %180 = phi i8* [ %178, %175 ], [ null, %171 ]
  %181 = zext i32 %172 to i64
  %182 = sub nsw i64 %181, %173
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %180, i64 noundef %182, i32 noundef 0) #10
  %183 = load i32, i32* %6, align 4, !tbaa !55
  %184 = zext i32 %183 to i64
  store i64 %184, i64* %12, align 8, !tbaa !56
  %185 = load %struct.z_stream_s*, %struct.z_stream_s** %13, align 8, !tbaa !17
  %186 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %185, i64 0, i32 7
  %187 = load %struct.internal_state*, %struct.internal_state** %186, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %187) #10
  %188 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %187, i64 0, i32 5
  %189 = load i64, i64* %188, align 8, !tbaa !81
  %190 = trunc i64 %189 to i32
  %191 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %185, i64 0, i32 4
  %192 = load i32, i32* %191, align 8, !tbaa !88
  %193 = icmp ult i32 %192, %190
  %194 = select i1 %193, i32 %192, i32 %190
  %195 = icmp eq i32 %194, 0
  br i1 %195, label %217, label %196

196:                                              ; preds = %179
  %197 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %185, i64 0, i32 3
  %198 = load i8*, i8** %197, align 8, !tbaa !90
  %199 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %187, i64 0, i32 4
  %200 = load i8*, i8** %199, align 8, !tbaa !82
  %201 = zext i32 %194 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %198, i8* align 1 %200, i64 %201, i1 false) #10
  %202 = load i8*, i8** %197, align 8, !tbaa !90
  %203 = getelementptr inbounds i8, i8* %202, i64 %201
  store i8* %203, i8** %197, align 8, !tbaa !90
  %204 = load i8*, i8** %199, align 8, !tbaa !82
  %205 = getelementptr inbounds i8, i8* %204, i64 %201
  store i8* %205, i8** %199, align 8, !tbaa !82
  %206 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %185, i64 0, i32 5
  %207 = load i64, i64* %206, align 8, !tbaa !91
  %208 = add i64 %207, %201
  store i64 %208, i64* %206, align 8, !tbaa !91
  %209 = load i32, i32* %191, align 8, !tbaa !88
  %210 = sub i32 %209, %194
  store i32 %210, i32* %191, align 8, !tbaa !88
  %211 = load i64, i64* %188, align 8, !tbaa !81
  %212 = sub i64 %211, %201
  store i64 %212, i64* %188, align 8, !tbaa !81
  %213 = icmp eq i64 %212, 0
  br i1 %213, label %214, label %217

214:                                              ; preds = %196
  %215 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %187, i64 0, i32 2
  %216 = load i8*, i8** %215, align 8, !tbaa !36
  store i8* %216, i8** %199, align 8, !tbaa !82
  br label %217

217:                                              ; preds = %179, %196, %214
  %218 = load %struct.z_stream_s*, %struct.z_stream_s** %13, align 8, !tbaa !17
  %219 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %218, i64 0, i32 4
  %220 = load i32, i32* %219, align 8, !tbaa !88
  %221 = icmp eq i32 %220, 0
  br i1 %221, label %332, label %145

222:                                              ; preds = %22
  %223 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 55
  store i32 0, i32* %223, align 4, !tbaa !58
  %224 = icmp eq i32 %1, 4
  br i1 %224, label %225, label %277

225:                                              ; preds = %222
  %226 = load i64, i64* %12, align 8, !tbaa !56
  %227 = icmp sgt i64 %226, -1
  br i1 %227, label %228, label %232

228:                                              ; preds = %225
  %229 = load i8*, i8** %7, align 8, !tbaa !31
  %230 = and i64 %226, 4294967295
  %231 = getelementptr inbounds i8, i8* %229, i64 %230
  br label %232

232:                                              ; preds = %225, %228
  %233 = phi i8* [ %231, %228 ], [ null, %225 ]
  %234 = load i32, i32* %6, align 4, !tbaa !55
  %235 = zext i32 %234 to i64
  %236 = sub nsw i64 %235, %226
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %233, i64 noundef %236, i32 noundef 1) #10
  %237 = load i32, i32* %6, align 4, !tbaa !55
  %238 = zext i32 %237 to i64
  store i64 %238, i64* %12, align 8, !tbaa !56
  %239 = load %struct.z_stream_s*, %struct.z_stream_s** %13, align 8, !tbaa !17
  %240 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %239, i64 0, i32 7
  %241 = load %struct.internal_state*, %struct.internal_state** %240, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %241) #10
  %242 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %241, i64 0, i32 5
  %243 = load i64, i64* %242, align 8, !tbaa !81
  %244 = trunc i64 %243 to i32
  %245 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %239, i64 0, i32 4
  %246 = load i32, i32* %245, align 8, !tbaa !88
  %247 = icmp ult i32 %246, %244
  %248 = select i1 %247, i32 %246, i32 %244
  %249 = icmp eq i32 %248, 0
  br i1 %249, label %271, label %250

250:                                              ; preds = %232
  %251 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %239, i64 0, i32 3
  %252 = load i8*, i8** %251, align 8, !tbaa !90
  %253 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %241, i64 0, i32 4
  %254 = load i8*, i8** %253, align 8, !tbaa !82
  %255 = zext i32 %248 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %252, i8* align 1 %254, i64 %255, i1 false) #10
  %256 = load i8*, i8** %251, align 8, !tbaa !90
  %257 = getelementptr inbounds i8, i8* %256, i64 %255
  store i8* %257, i8** %251, align 8, !tbaa !90
  %258 = load i8*, i8** %253, align 8, !tbaa !82
  %259 = getelementptr inbounds i8, i8* %258, i64 %255
  store i8* %259, i8** %253, align 8, !tbaa !82
  %260 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %239, i64 0, i32 5
  %261 = load i64, i64* %260, align 8, !tbaa !91
  %262 = add i64 %261, %255
  store i64 %262, i64* %260, align 8, !tbaa !91
  %263 = load i32, i32* %245, align 8, !tbaa !88
  %264 = sub i32 %263, %248
  store i32 %264, i32* %245, align 8, !tbaa !88
  %265 = load i64, i64* %242, align 8, !tbaa !81
  %266 = sub i64 %265, %255
  store i64 %266, i64* %242, align 8, !tbaa !81
  %267 = icmp eq i64 %266, 0
  br i1 %267, label %268, label %271

268:                                              ; preds = %250
  %269 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %241, i64 0, i32 2
  %270 = load i8*, i8** %269, align 8, !tbaa !36
  store i8* %270, i8** %253, align 8, !tbaa !82
  br label %271

271:                                              ; preds = %232, %250, %268
  %272 = load %struct.z_stream_s*, %struct.z_stream_s** %13, align 8, !tbaa !17
  %273 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %272, i64 0, i32 4
  %274 = load i32, i32* %273, align 8, !tbaa !88
  %275 = icmp eq i32 %274, 0
  %276 = select i1 %275, i32 2, i32 3
  br label %332

277:                                              ; preds = %222
  %278 = load i32, i32* %9, align 4, !tbaa !111
  %279 = icmp eq i32 %278, 0
  br i1 %279, label %331, label %280

280:                                              ; preds = %277
  %281 = load i64, i64* %12, align 8, !tbaa !56
  %282 = icmp sgt i64 %281, -1
  br i1 %282, label %283, label %287

283:                                              ; preds = %280
  %284 = load i8*, i8** %7, align 8, !tbaa !31
  %285 = and i64 %281, 4294967295
  %286 = getelementptr inbounds i8, i8* %284, i64 %285
  br label %287

287:                                              ; preds = %280, %283
  %288 = phi i8* [ %286, %283 ], [ null, %280 ]
  %289 = load i32, i32* %6, align 4, !tbaa !55
  %290 = zext i32 %289 to i64
  %291 = sub nsw i64 %290, %281
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %288, i64 noundef %291, i32 noundef 0) #10
  %292 = load i32, i32* %6, align 4, !tbaa !55
  %293 = zext i32 %292 to i64
  store i64 %293, i64* %12, align 8, !tbaa !56
  %294 = load %struct.z_stream_s*, %struct.z_stream_s** %13, align 8, !tbaa !17
  %295 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %294, i64 0, i32 7
  %296 = load %struct.internal_state*, %struct.internal_state** %295, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %296) #10
  %297 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %296, i64 0, i32 5
  %298 = load i64, i64* %297, align 8, !tbaa !81
  %299 = trunc i64 %298 to i32
  %300 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %294, i64 0, i32 4
  %301 = load i32, i32* %300, align 8, !tbaa !88
  %302 = icmp ult i32 %301, %299
  %303 = select i1 %302, i32 %301, i32 %299
  %304 = icmp eq i32 %303, 0
  br i1 %304, label %326, label %305

305:                                              ; preds = %287
  %306 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %294, i64 0, i32 3
  %307 = load i8*, i8** %306, align 8, !tbaa !90
  %308 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %296, i64 0, i32 4
  %309 = load i8*, i8** %308, align 8, !tbaa !82
  %310 = zext i32 %303 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %307, i8* align 1 %309, i64 %310, i1 false) #10
  %311 = load i8*, i8** %306, align 8, !tbaa !90
  %312 = getelementptr inbounds i8, i8* %311, i64 %310
  store i8* %312, i8** %306, align 8, !tbaa !90
  %313 = load i8*, i8** %308, align 8, !tbaa !82
  %314 = getelementptr inbounds i8, i8* %313, i64 %310
  store i8* %314, i8** %308, align 8, !tbaa !82
  %315 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %294, i64 0, i32 5
  %316 = load i64, i64* %315, align 8, !tbaa !91
  %317 = add i64 %316, %310
  store i64 %317, i64* %315, align 8, !tbaa !91
  %318 = load i32, i32* %300, align 8, !tbaa !88
  %319 = sub i32 %318, %303
  store i32 %319, i32* %300, align 8, !tbaa !88
  %320 = load i64, i64* %297, align 8, !tbaa !81
  %321 = sub i64 %320, %310
  store i64 %321, i64* %297, align 8, !tbaa !81
  %322 = icmp eq i64 %321, 0
  br i1 %322, label %323, label %326

323:                                              ; preds = %305
  %324 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %296, i64 0, i32 2
  %325 = load i8*, i8** %324, align 8, !tbaa !36
  store i8* %325, i8** %308, align 8, !tbaa !82
  br label %326

326:                                              ; preds = %287, %305, %323
  %327 = load %struct.z_stream_s*, %struct.z_stream_s** %13, align 8, !tbaa !17
  %328 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %327, i64 0, i32 4
  %329 = load i32, i32* %328, align 8, !tbaa !88
  %330 = icmp eq i32 %329, 0
  br i1 %330, label %332, label %331

331:                                              ; preds = %326, %277
  br label %332

332:                                              ; preds = %217, %18, %326, %271, %331
  %333 = phi i32 [ 1, %331 ], [ %276, %271 ], [ 0, %326 ], [ 0, %18 ], [ 0, %217 ]
  ret i32 %333
}

declare void @_tr_align(%struct.internal_state* noundef) local_unnamed_addr #1

declare void @_tr_stored_block(%struct.internal_state* noundef, i8* noundef, i64 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nounwind uwtable
define dso_local i32 @deflateCopy(%struct.z_stream_s* noundef %0, %struct.z_stream_s* noundef readonly %1) local_unnamed_addr #0 {
  %3 = icmp eq %struct.z_stream_s* %1, null
  br i1 %3, label %141, label %4

4:                                                ; preds = %2
  %5 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %1, i64 0, i32 8
  %6 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %5, align 8, !tbaa !13
  %7 = icmp eq i8* (i8*, i32, i32)* %6, null
  br i1 %7, label %141, label %8

8:                                                ; preds = %4
  %9 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %1, i64 0, i32 9
  %10 = load void (i8*, i8*)*, void (i8*, i8*)** %9, align 8, !tbaa !15
  %11 = icmp eq void (i8*, i8*)* %10, null
  br i1 %11, label %141, label %12

12:                                               ; preds = %8
  %13 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %1, i64 0, i32 7
  %14 = load %struct.internal_state*, %struct.internal_state** %13, align 8, !tbaa !16
  %15 = icmp eq %struct.internal_state* %14, null
  br i1 %15, label %141, label %16

16:                                               ; preds = %12
  %17 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 0
  %18 = load %struct.z_stream_s*, %struct.z_stream_s** %17, align 8, !tbaa !17
  %19 = icmp eq %struct.z_stream_s* %18, %1
  br i1 %19, label %20, label %141

20:                                               ; preds = %16
  %21 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 1
  %22 = load i32, i32* %21, align 8, !tbaa !21
  switch i32 %22, label %141 [
    i32 42, label %23
    i32 57, label %23
    i32 69, label %23
    i32 73, label %23
    i32 91, label %23
    i32 103, label %23
    i32 113, label %23
    i32 666, label %23
  ]

23:                                               ; preds = %20, %20, %20, %20, %20, %20, %20, %20
  %24 = icmp eq %struct.z_stream_s* %0, null
  br i1 %24, label %141, label %25

25:                                               ; preds = %23
  %26 = bitcast %struct.z_stream_s* %0 to i8*
  %27 = bitcast %struct.z_stream_s* %1 to i8*
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* noundef nonnull align 1 dereferenceable(112) %26, i8* noundef nonnull align 1 dereferenceable(112) %27, i64 112, i1 false)
  %28 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 8
  %29 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %28, align 8, !tbaa !13
  %30 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 10
  %31 = load i8*, i8** %30, align 8, !tbaa !14
  %32 = tail call i8* %29(i8* noundef %31, i32 noundef 1, i32 noundef 5952) #10
  %33 = icmp eq i8* %32, null
  br i1 %33, label %141, label %34

34:                                               ; preds = %25
  %35 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %0, i64 0, i32 7
  %36 = bitcast %struct.internal_state** %35 to i8**
  store i8* %32, i8** %36, align 8, !tbaa !16
  %37 = bitcast %struct.internal_state* %14 to i8*
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* noundef nonnull align 1 dereferenceable(5952) %32, i8* noundef nonnull align 1 dereferenceable(5952) %37, i64 5952, i1 false)
  %38 = bitcast i8* %32 to %struct.z_stream_s**
  store %struct.z_stream_s* %0, %struct.z_stream_s** %38, align 8, !tbaa !17
  %39 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %28, align 8, !tbaa !13
  %40 = load i8*, i8** %30, align 8, !tbaa !14
  %41 = getelementptr inbounds i8, i8* %32, i64 80
  %42 = bitcast i8* %41 to i32*
  %43 = load i32, i32* %42, align 8, !tbaa !25
  %44 = tail call i8* %39(i8* noundef %40, i32 noundef %43, i32 noundef 2) #10
  %45 = getelementptr inbounds i8, i8* %32, i64 96
  %46 = bitcast i8* %45 to i8**
  store i8* %44, i8** %46, align 8, !tbaa !31
  %47 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %28, align 8, !tbaa !13
  %48 = load i8*, i8** %30, align 8, !tbaa !14
  %49 = load i32, i32* %42, align 8, !tbaa !25
  %50 = tail call i8* %47(i8* noundef %48, i32 noundef %49, i32 noundef 2) #10
  %51 = getelementptr inbounds i8, i8* %32, i64 112
  %52 = bitcast i8* %51 to i8**
  store i8* %50, i8** %52, align 8, !tbaa !32
  %53 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %28, align 8, !tbaa !13
  %54 = load i8*, i8** %30, align 8, !tbaa !14
  %55 = getelementptr inbounds i8, i8* %32, i64 132
  %56 = bitcast i8* %55 to i32*
  %57 = load i32, i32* %56, align 4, !tbaa !28
  %58 = tail call i8* %53(i8* noundef %54, i32 noundef %57, i32 noundef 2) #10
  %59 = getelementptr inbounds i8, i8* %32, i64 120
  %60 = bitcast i8* %59 to i16**
  %61 = bitcast i8* %59 to i8**
  store i8* %58, i8** %61, align 8, !tbaa !33
  %62 = load i8* (i8*, i32, i32)*, i8* (i8*, i32, i32)** %28, align 8, !tbaa !13
  %63 = load i8*, i8** %30, align 8, !tbaa !14
  %64 = getelementptr inbounds i8, i8* %32, i64 5896
  %65 = bitcast i8* %64 to i32*
  %66 = load i32, i32* %65, align 8, !tbaa !35
  %67 = tail call i8* %62(i8* noundef %63, i32 noundef %66, i32 noundef 4) #10
  %68 = bitcast i8* %67 to i16*
  %69 = getelementptr inbounds i8, i8* %32, i64 16
  %70 = bitcast i8* %69 to i8**
  store i8* %67, i8** %70, align 8, !tbaa !36
  %71 = load i8*, i8** %46, align 8, !tbaa !31
  %72 = icmp eq i8* %71, null
  br i1 %72, label %82, label %73

73:                                               ; preds = %34
  %74 = bitcast i8* %51 to i16**
  %75 = load i16*, i16** %74, align 8, !tbaa !32
  %76 = icmp eq i16* %75, null
  br i1 %76, label %82, label %77

77:                                               ; preds = %73
  %78 = load i16*, i16** %60, align 8, !tbaa !33
  %79 = icmp eq i16* %78, null
  %80 = icmp eq i8* %67, null
  %81 = select i1 %79, i1 true, i1 %80
  br i1 %81, label %82, label %84

82:                                               ; preds = %77, %73, %34
  %83 = tail call i32 @deflateEnd(%struct.z_stream_s* noundef nonnull %0)
  br label %141

84:                                               ; preds = %77
  %85 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 14
  %86 = load i8*, i8** %85, align 8, !tbaa !31
  %87 = load i32, i32* %42, align 8, !tbaa !25
  %88 = shl i32 %87, 1
  %89 = zext i32 %88 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* nonnull align 1 %71, i8* align 1 %86, i64 %89, i1 false)
  %90 = load i8*, i8** %52, align 8, !tbaa !32
  %91 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 16
  %92 = bitcast i16** %91 to i8**
  %93 = load i8*, i8** %92, align 8, !tbaa !32
  %94 = load i32, i32* %42, align 8, !tbaa !25
  %95 = zext i32 %94 to i64
  %96 = shl nuw nsw i64 %95, 1
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %90, i8* align 1 %93, i64 %96, i1 false)
  %97 = load i8*, i8** %61, align 8, !tbaa !33
  %98 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 17
  %99 = bitcast i16** %98 to i8**
  %100 = load i8*, i8** %99, align 8, !tbaa !33
  %101 = load i32, i32* %56, align 4, !tbaa !28
  %102 = zext i32 %101 to i64
  %103 = shl nuw nsw i64 %102, 1
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %97, i8* align 1 %100, i64 %103, i1 false)
  %104 = load i8*, i8** %70, align 8, !tbaa !36
  %105 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 2
  %106 = load i8*, i8** %105, align 8, !tbaa !36
  %107 = getelementptr inbounds i8, i8* %32, i64 24
  %108 = bitcast i8* %107 to i64*
  %109 = load i64, i64* %108, align 8, !tbaa !37
  %110 = and i64 %109, 4294967295
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %104, i8* align 1 %106, i64 %110, i1 false)
  %111 = load i8*, i8** %70, align 8, !tbaa !36
  %112 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %14, i64 0, i32 4
  %113 = load i8*, i8** %112, align 8, !tbaa !82
  %114 = load i8*, i8** %105, align 8, !tbaa !36
  %115 = ptrtoint i8* %113 to i64
  %116 = ptrtoint i8* %114 to i64
  %117 = sub i64 %115, %116
  %118 = getelementptr inbounds i8, i8* %111, i64 %117
  %119 = getelementptr inbounds i8, i8* %32, i64 32
  %120 = bitcast i8* %119 to i8**
  store i8* %118, i8** %120, align 8, !tbaa !82
  %121 = load i32, i32* %65, align 8, !tbaa !35
  %122 = lshr i32 %121, 1
  %123 = zext i32 %122 to i64
  %124 = getelementptr inbounds i16, i16* %68, i64 %123
  %125 = getelementptr inbounds i8, i8* %32, i64 5904
  %126 = bitcast i8* %125 to i16**
  store i16* %124, i16** %126, align 8, !tbaa !39
  %127 = zext i32 %121 to i64
  %128 = mul nuw nsw i64 %127, 3
  %129 = getelementptr inbounds i8, i8* %111, i64 %128
  %130 = getelementptr inbounds i8, i8* %32, i64 5888
  %131 = bitcast i8* %130 to i8**
  store i8* %129, i8** %131, align 8, !tbaa !40
  %132 = getelementptr inbounds i8, i8* %32, i64 212
  %133 = getelementptr inbounds i8, i8* %32, i64 2904
  %134 = bitcast i8* %133 to i8**
  store i8* %132, i8** %134, align 8, !tbaa !113
  %135 = getelementptr inbounds i8, i8* %32, i64 2504
  %136 = getelementptr inbounds i8, i8* %32, i64 2928
  %137 = bitcast i8* %136 to i8**
  store i8* %135, i8** %137, align 8, !tbaa !114
  %138 = getelementptr inbounds i8, i8* %32, i64 2748
  %139 = getelementptr inbounds i8, i8* %32, i64 2952
  %140 = bitcast i8* %139 to i8**
  store i8* %138, i8** %140, align 8, !tbaa !115
  br label %141

141:                                              ; preds = %12, %16, %20, %2, %4, %8, %25, %23, %84, %82
  %142 = phi i32 [ -4, %82 ], [ 0, %84 ], [ -2, %23 ], [ -4, %25 ], [ -2, %8 ], [ -2, %4 ], [ -2, %2 ], [ -2, %20 ], [ -2, %16 ], [ -2, %12 ]
  ret i32 %142
}

; Function Attrs: nounwind uwtable
define internal i32 @deflate_fast(%struct.internal_state* noundef %0, i32 noundef %1) #0 {
  %3 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 29
  %4 = icmp eq i32 %1, 0
  %5 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 18
  %6 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 22
  %7 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 14
  %8 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 27
  %9 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 21
  %10 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 17
  %11 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 16
  %12 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 13
  %13 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 11
  %14 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 24
  %15 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 51
  %16 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 50
  %17 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 48
  %18 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 49
  %19 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 28
  %20 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 32
  %21 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 23
  %22 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 0
  br label %23

23:                                               ; preds = %169, %2
  %24 = load i32, i32* %3, align 4, !tbaa !57
  %25 = icmp ult i32 %24, 262
  br i1 %25, label %26, label %34

26:                                               ; preds = %23
  tail call fastcc void @fill_window(%struct.internal_state* noundef nonnull %0)
  %27 = load i32, i32* %3, align 4, !tbaa !57
  %28 = icmp ult i32 %27, 262
  %29 = and i1 %4, %28
  br i1 %29, label %357, label %30

30:                                               ; preds = %26
  %31 = icmp eq i32 %27, 0
  br i1 %31, label %246, label %32

32:                                               ; preds = %30
  %33 = icmp ugt i32 %27, 2
  br i1 %33, label %34, label %67

34:                                               ; preds = %23, %32
  %35 = load i32, i32* %5, align 8, !tbaa !62
  %36 = load i32, i32* %6, align 8, !tbaa !30
  %37 = shl i32 %35, %36
  %38 = load i8*, i8** %7, align 8, !tbaa !31
  %39 = load i32, i32* %8, align 4, !tbaa !55
  %40 = add i32 %39, 2
  %41 = zext i32 %40 to i64
  %42 = getelementptr inbounds i8, i8* %38, i64 %41
  %43 = load i8, i8* %42, align 1, !tbaa !5
  %44 = zext i8 %43 to i32
  %45 = xor i32 %37, %44
  %46 = load i32, i32* %9, align 4, !tbaa !29
  %47 = and i32 %45, %46
  store i32 %47, i32* %5, align 8, !tbaa !62
  %48 = load i16*, i16** %10, align 8, !tbaa !33
  %49 = zext i32 %47 to i64
  %50 = getelementptr inbounds i16, i16* %48, i64 %49
  %51 = load i16, i16* %50, align 2, !tbaa !45
  %52 = load i16*, i16** %11, align 8, !tbaa !32
  %53 = load i32, i32* %12, align 8, !tbaa !26
  %54 = and i32 %53, %39
  %55 = zext i32 %54 to i64
  %56 = getelementptr inbounds i16, i16* %52, i64 %55
  store i16 %51, i16* %56, align 2, !tbaa !45
  %57 = zext i16 %51 to i32
  %58 = trunc i32 %39 to i16
  store i16 %58, i16* %50, align 2, !tbaa !45
  %59 = icmp eq i16 %51, 0
  br i1 %59, label %67, label %60

60:                                               ; preds = %34
  %61 = sub i32 %39, %57
  %62 = load i32, i32* %13, align 8, !tbaa !25
  %63 = add i32 %62, -262
  %64 = icmp ugt i32 %61, %63
  br i1 %64, label %67, label %65

65:                                               ; preds = %60
  %66 = tail call fastcc i32 @longest_match(%struct.internal_state* noundef nonnull %0, i32 noundef %57)
  store i32 %66, i32* %14, align 8, !tbaa !60
  br label %69

67:                                               ; preds = %34, %60, %32
  %68 = load i32, i32* %14, align 8, !tbaa !60
  br label %69

69:                                               ; preds = %67, %65
  %70 = phi i32 [ %68, %67 ], [ %66, %65 ]
  %71 = icmp ugt i32 %70, 2
  br i1 %71, label %72, label %170

72:                                               ; preds = %69
  %73 = trunc i32 %70 to i8
  %74 = add i8 %73, -3
  %75 = load i32, i32* %8, align 4, !tbaa !55
  %76 = load i32, i32* %19, align 8, !tbaa !69
  %77 = sub i32 %75, %76
  %78 = trunc i32 %77 to i16
  %79 = load i16*, i16** %15, align 8, !tbaa !39
  %80 = load i32, i32* %16, align 4, !tbaa !111
  %81 = zext i32 %80 to i64
  %82 = getelementptr inbounds i16, i16* %79, i64 %81
  store i16 %78, i16* %82, align 2, !tbaa !45
  %83 = load i8*, i8** %17, align 8, !tbaa !40
  %84 = add i32 %80, 1
  store i32 %84, i32* %16, align 4, !tbaa !111
  %85 = getelementptr inbounds i8, i8* %83, i64 %81
  store i8 %74, i8* %85, align 1, !tbaa !5
  %86 = add i16 %78, -1
  %87 = zext i8 %74 to i64
  %88 = getelementptr inbounds [0 x i8], [0 x i8]* @_length_code, i64 0, i64 %87
  %89 = load i8, i8* %88, align 1, !tbaa !5
  %90 = zext i8 %89 to i64
  %91 = add nuw nsw i64 %90, 257
  %92 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 37, i64 %91, i32 0, i32 0
  %93 = load i16, i16* %92, align 4, !tbaa !5
  %94 = add i16 %93, 1
  store i16 %94, i16* %92, align 4, !tbaa !5
  %95 = icmp ult i16 %86, 256
  %96 = lshr i16 %86, 7
  %97 = add nuw nsw i16 %96, 256
  %98 = select i1 %95, i16 %86, i16 %97
  %99 = zext i16 %98 to i64
  %100 = getelementptr inbounds [0 x i8], [0 x i8]* @_dist_code, i64 0, i64 %99
  %101 = load i8, i8* %100, align 1, !tbaa !5
  %102 = zext i8 %101 to i64
  %103 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 38, i64 %102, i32 0, i32 0
  %104 = load i16, i16* %103, align 4, !tbaa !5
  %105 = add i16 %104, 1
  store i16 %105, i16* %103, align 4, !tbaa !5
  %106 = load i32, i32* %16, align 4, !tbaa !111
  %107 = load i32, i32* %18, align 8, !tbaa !35
  %108 = add i32 %107, -1
  %109 = icmp eq i32 %106, %108
  %110 = load i32, i32* %14, align 8, !tbaa !60
  %111 = load i32, i32* %3, align 4, !tbaa !57
  %112 = sub i32 %111, %110
  store i32 %112, i32* %3, align 4, !tbaa !57
  %113 = load i32, i32* %20, align 8, !tbaa !48
  %114 = icmp ule i32 %110, %113
  %115 = icmp ugt i32 %112, 2
  %116 = select i1 %114, i1 %115, i1 false
  br i1 %116, label %117, label %151

117:                                              ; preds = %72
  %118 = add i32 %110, -1
  store i32 %118, i32* %14, align 8, !tbaa !60
  %119 = load i32, i32* %6, align 8, !tbaa !30
  %120 = load i8*, i8** %7, align 8, !tbaa !31
  %121 = load i32, i32* %9, align 4, !tbaa !29
  %122 = load i16*, i16** %10, align 8, !tbaa !33
  %123 = load i16*, i16** %11, align 8, !tbaa !32
  %124 = load i32, i32* %12, align 8, !tbaa !26
  %125 = load i32, i32* %8, align 4, !tbaa !55
  %126 = load i32, i32* %5, align 8, !tbaa !62
  br label %127

127:                                              ; preds = %127, %117
  %128 = phi i32 [ %147, %127 ], [ %118, %117 ]
  %129 = phi i32 [ %139, %127 ], [ %126, %117 ]
  %130 = phi i32 [ %131, %127 ], [ %125, %117 ]
  %131 = add i32 %130, 1
  store i32 %131, i32* %8, align 4, !tbaa !55
  %132 = shl i32 %129, %119
  %133 = add i32 %130, 3
  %134 = zext i32 %133 to i64
  %135 = getelementptr inbounds i8, i8* %120, i64 %134
  %136 = load i8, i8* %135, align 1, !tbaa !5
  %137 = zext i8 %136 to i32
  %138 = xor i32 %132, %137
  %139 = and i32 %138, %121
  store i32 %139, i32* %5, align 8, !tbaa !62
  %140 = zext i32 %139 to i64
  %141 = getelementptr inbounds i16, i16* %122, i64 %140
  %142 = load i16, i16* %141, align 2, !tbaa !45
  %143 = and i32 %124, %131
  %144 = zext i32 %143 to i64
  %145 = getelementptr inbounds i16, i16* %123, i64 %144
  store i16 %142, i16* %145, align 2, !tbaa !45
  %146 = trunc i32 %131 to i16
  store i16 %146, i16* %141, align 2, !tbaa !45
  %147 = add i32 %128, -1
  store i32 %147, i32* %14, align 8, !tbaa !60
  %148 = icmp eq i32 %147, 0
  br i1 %148, label %149, label %127, !llvm.loop !116

149:                                              ; preds = %127
  %150 = add i32 %130, 2
  store i32 %150, i32* %8, align 4, !tbaa !55
  br i1 %109, label %195, label %169

151:                                              ; preds = %72
  %152 = load i32, i32* %8, align 4, !tbaa !55
  %153 = add i32 %152, %110
  store i32 %153, i32* %8, align 4, !tbaa !55
  store i32 0, i32* %14, align 8, !tbaa !60
  %154 = load i8*, i8** %7, align 8, !tbaa !31
  %155 = zext i32 %153 to i64
  %156 = getelementptr inbounds i8, i8* %154, i64 %155
  %157 = load i8, i8* %156, align 1, !tbaa !5
  %158 = zext i8 %157 to i32
  store i32 %158, i32* %5, align 8, !tbaa !62
  %159 = load i32, i32* %6, align 8, !tbaa !30
  %160 = shl i32 %158, %159
  %161 = add i32 %153, 1
  %162 = zext i32 %161 to i64
  %163 = getelementptr inbounds i8, i8* %154, i64 %162
  %164 = load i8, i8* %163, align 1, !tbaa !5
  %165 = zext i8 %164 to i32
  %166 = xor i32 %160, %165
  %167 = load i32, i32* %9, align 4, !tbaa !29
  %168 = and i32 %166, %167
  store i32 %168, i32* %5, align 8, !tbaa !62
  br i1 %109, label %195, label %169

169:                                              ; preds = %151, %149, %241, %170
  br label %23

170:                                              ; preds = %69
  %171 = load i8*, i8** %7, align 8, !tbaa !31
  %172 = load i32, i32* %8, align 4, !tbaa !55
  %173 = zext i32 %172 to i64
  %174 = getelementptr inbounds i8, i8* %171, i64 %173
  %175 = load i8, i8* %174, align 1, !tbaa !5
  %176 = load i16*, i16** %15, align 8, !tbaa !39
  %177 = load i32, i32* %16, align 4, !tbaa !111
  %178 = zext i32 %177 to i64
  %179 = getelementptr inbounds i16, i16* %176, i64 %178
  store i16 0, i16* %179, align 2, !tbaa !45
  %180 = load i8*, i8** %17, align 8, !tbaa !40
  %181 = add i32 %177, 1
  store i32 %181, i32* %16, align 4, !tbaa !111
  %182 = getelementptr inbounds i8, i8* %180, i64 %178
  store i8 %175, i8* %182, align 1, !tbaa !5
  %183 = zext i8 %175 to i64
  %184 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 37, i64 %183, i32 0, i32 0
  %185 = load i16, i16* %184, align 4, !tbaa !5
  %186 = add i16 %185, 1
  store i16 %186, i16* %184, align 4, !tbaa !5
  %187 = load i32, i32* %16, align 4, !tbaa !111
  %188 = load i32, i32* %18, align 8, !tbaa !35
  %189 = add i32 %188, -1
  %190 = icmp eq i32 %187, %189
  %191 = load i32, i32* %3, align 4, !tbaa !57
  %192 = add i32 %191, -1
  store i32 %192, i32* %3, align 4, !tbaa !57
  %193 = load i32, i32* %8, align 4, !tbaa !55
  %194 = add i32 %193, 1
  store i32 %194, i32* %8, align 4, !tbaa !55
  br i1 %190, label %195, label %169

195:                                              ; preds = %151, %149, %170
  %196 = phi i32 [ %153, %151 ], [ %150, %149 ], [ %194, %170 ]
  %197 = load i64, i64* %21, align 8, !tbaa !56
  %198 = icmp sgt i64 %197, -1
  br i1 %198, label %199, label %203

199:                                              ; preds = %195
  %200 = load i8*, i8** %7, align 8, !tbaa !31
  %201 = and i64 %197, 4294967295
  %202 = getelementptr inbounds i8, i8* %200, i64 %201
  br label %203

203:                                              ; preds = %195, %199
  %204 = phi i8* [ %202, %199 ], [ null, %195 ]
  %205 = zext i32 %196 to i64
  %206 = sub nsw i64 %205, %197
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %204, i64 noundef %206, i32 noundef 0) #10
  %207 = load i32, i32* %8, align 4, !tbaa !55
  %208 = zext i32 %207 to i64
  store i64 %208, i64* %21, align 8, !tbaa !56
  %209 = load %struct.z_stream_s*, %struct.z_stream_s** %22, align 8, !tbaa !17
  %210 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %209, i64 0, i32 7
  %211 = load %struct.internal_state*, %struct.internal_state** %210, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %211) #10
  %212 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %211, i64 0, i32 5
  %213 = load i64, i64* %212, align 8, !tbaa !81
  %214 = trunc i64 %213 to i32
  %215 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %209, i64 0, i32 4
  %216 = load i32, i32* %215, align 8, !tbaa !88
  %217 = icmp ult i32 %216, %214
  %218 = select i1 %217, i32 %216, i32 %214
  %219 = icmp eq i32 %218, 0
  br i1 %219, label %241, label %220

220:                                              ; preds = %203
  %221 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %209, i64 0, i32 3
  %222 = load i8*, i8** %221, align 8, !tbaa !90
  %223 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %211, i64 0, i32 4
  %224 = load i8*, i8** %223, align 8, !tbaa !82
  %225 = zext i32 %218 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %222, i8* align 1 %224, i64 %225, i1 false) #10
  %226 = load i8*, i8** %221, align 8, !tbaa !90
  %227 = getelementptr inbounds i8, i8* %226, i64 %225
  store i8* %227, i8** %221, align 8, !tbaa !90
  %228 = load i8*, i8** %223, align 8, !tbaa !82
  %229 = getelementptr inbounds i8, i8* %228, i64 %225
  store i8* %229, i8** %223, align 8, !tbaa !82
  %230 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %209, i64 0, i32 5
  %231 = load i64, i64* %230, align 8, !tbaa !91
  %232 = add i64 %231, %225
  store i64 %232, i64* %230, align 8, !tbaa !91
  %233 = load i32, i32* %215, align 8, !tbaa !88
  %234 = sub i32 %233, %218
  store i32 %234, i32* %215, align 8, !tbaa !88
  %235 = load i64, i64* %212, align 8, !tbaa !81
  %236 = sub i64 %235, %225
  store i64 %236, i64* %212, align 8, !tbaa !81
  %237 = icmp eq i64 %236, 0
  br i1 %237, label %238, label %241

238:                                              ; preds = %220
  %239 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %211, i64 0, i32 2
  %240 = load i8*, i8** %239, align 8, !tbaa !36
  store i8* %240, i8** %223, align 8, !tbaa !82
  br label %241

241:                                              ; preds = %203, %220, %238
  %242 = load %struct.z_stream_s*, %struct.z_stream_s** %22, align 8, !tbaa !17
  %243 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %242, i64 0, i32 4
  %244 = load i32, i32* %243, align 8, !tbaa !88
  %245 = icmp eq i32 %244, 0
  br i1 %245, label %357, label %169

246:                                              ; preds = %30
  %247 = load i32, i32* %8, align 4, !tbaa !55
  %248 = icmp ult i32 %247, 2
  %249 = select i1 %248, i32 %247, i32 2
  %250 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 55
  store i32 %249, i32* %250, align 4, !tbaa !58
  %251 = icmp eq i32 %1, 4
  br i1 %251, label %252, label %303

252:                                              ; preds = %246
  %253 = load i64, i64* %21, align 8, !tbaa !56
  %254 = icmp sgt i64 %253, -1
  br i1 %254, label %255, label %259

255:                                              ; preds = %252
  %256 = load i8*, i8** %7, align 8, !tbaa !31
  %257 = and i64 %253, 4294967295
  %258 = getelementptr inbounds i8, i8* %256, i64 %257
  br label %259

259:                                              ; preds = %252, %255
  %260 = phi i8* [ %258, %255 ], [ null, %252 ]
  %261 = zext i32 %247 to i64
  %262 = sub nsw i64 %261, %253
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %260, i64 noundef %262, i32 noundef 1) #10
  %263 = load i32, i32* %8, align 4, !tbaa !55
  %264 = zext i32 %263 to i64
  store i64 %264, i64* %21, align 8, !tbaa !56
  %265 = load %struct.z_stream_s*, %struct.z_stream_s** %22, align 8, !tbaa !17
  %266 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %265, i64 0, i32 7
  %267 = load %struct.internal_state*, %struct.internal_state** %266, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %267) #10
  %268 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %267, i64 0, i32 5
  %269 = load i64, i64* %268, align 8, !tbaa !81
  %270 = trunc i64 %269 to i32
  %271 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %265, i64 0, i32 4
  %272 = load i32, i32* %271, align 8, !tbaa !88
  %273 = icmp ult i32 %272, %270
  %274 = select i1 %273, i32 %272, i32 %270
  %275 = icmp eq i32 %274, 0
  br i1 %275, label %297, label %276

276:                                              ; preds = %259
  %277 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %265, i64 0, i32 3
  %278 = load i8*, i8** %277, align 8, !tbaa !90
  %279 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %267, i64 0, i32 4
  %280 = load i8*, i8** %279, align 8, !tbaa !82
  %281 = zext i32 %274 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %278, i8* align 1 %280, i64 %281, i1 false) #10
  %282 = load i8*, i8** %277, align 8, !tbaa !90
  %283 = getelementptr inbounds i8, i8* %282, i64 %281
  store i8* %283, i8** %277, align 8, !tbaa !90
  %284 = load i8*, i8** %279, align 8, !tbaa !82
  %285 = getelementptr inbounds i8, i8* %284, i64 %281
  store i8* %285, i8** %279, align 8, !tbaa !82
  %286 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %265, i64 0, i32 5
  %287 = load i64, i64* %286, align 8, !tbaa !91
  %288 = add i64 %287, %281
  store i64 %288, i64* %286, align 8, !tbaa !91
  %289 = load i32, i32* %271, align 8, !tbaa !88
  %290 = sub i32 %289, %274
  store i32 %290, i32* %271, align 8, !tbaa !88
  %291 = load i64, i64* %268, align 8, !tbaa !81
  %292 = sub i64 %291, %281
  store i64 %292, i64* %268, align 8, !tbaa !81
  %293 = icmp eq i64 %292, 0
  br i1 %293, label %294, label %297

294:                                              ; preds = %276
  %295 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %267, i64 0, i32 2
  %296 = load i8*, i8** %295, align 8, !tbaa !36
  store i8* %296, i8** %279, align 8, !tbaa !82
  br label %297

297:                                              ; preds = %259, %276, %294
  %298 = load %struct.z_stream_s*, %struct.z_stream_s** %22, align 8, !tbaa !17
  %299 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %298, i64 0, i32 4
  %300 = load i32, i32* %299, align 8, !tbaa !88
  %301 = icmp eq i32 %300, 0
  %302 = select i1 %301, i32 2, i32 3
  br label %357

303:                                              ; preds = %246
  %304 = load i32, i32* %16, align 4, !tbaa !111
  %305 = icmp eq i32 %304, 0
  br i1 %305, label %356, label %306

306:                                              ; preds = %303
  %307 = load i64, i64* %21, align 8, !tbaa !56
  %308 = icmp sgt i64 %307, -1
  br i1 %308, label %309, label %313

309:                                              ; preds = %306
  %310 = load i8*, i8** %7, align 8, !tbaa !31
  %311 = and i64 %307, 4294967295
  %312 = getelementptr inbounds i8, i8* %310, i64 %311
  br label %313

313:                                              ; preds = %306, %309
  %314 = phi i8* [ %312, %309 ], [ null, %306 ]
  %315 = zext i32 %247 to i64
  %316 = sub nsw i64 %315, %307
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %314, i64 noundef %316, i32 noundef 0) #10
  %317 = load i32, i32* %8, align 4, !tbaa !55
  %318 = zext i32 %317 to i64
  store i64 %318, i64* %21, align 8, !tbaa !56
  %319 = load %struct.z_stream_s*, %struct.z_stream_s** %22, align 8, !tbaa !17
  %320 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %319, i64 0, i32 7
  %321 = load %struct.internal_state*, %struct.internal_state** %320, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %321) #10
  %322 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %321, i64 0, i32 5
  %323 = load i64, i64* %322, align 8, !tbaa !81
  %324 = trunc i64 %323 to i32
  %325 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %319, i64 0, i32 4
  %326 = load i32, i32* %325, align 8, !tbaa !88
  %327 = icmp ult i32 %326, %324
  %328 = select i1 %327, i32 %326, i32 %324
  %329 = icmp eq i32 %328, 0
  br i1 %329, label %351, label %330

330:                                              ; preds = %313
  %331 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %319, i64 0, i32 3
  %332 = load i8*, i8** %331, align 8, !tbaa !90
  %333 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %321, i64 0, i32 4
  %334 = load i8*, i8** %333, align 8, !tbaa !82
  %335 = zext i32 %328 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %332, i8* align 1 %334, i64 %335, i1 false) #10
  %336 = load i8*, i8** %331, align 8, !tbaa !90
  %337 = getelementptr inbounds i8, i8* %336, i64 %335
  store i8* %337, i8** %331, align 8, !tbaa !90
  %338 = load i8*, i8** %333, align 8, !tbaa !82
  %339 = getelementptr inbounds i8, i8* %338, i64 %335
  store i8* %339, i8** %333, align 8, !tbaa !82
  %340 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %319, i64 0, i32 5
  %341 = load i64, i64* %340, align 8, !tbaa !91
  %342 = add i64 %341, %335
  store i64 %342, i64* %340, align 8, !tbaa !91
  %343 = load i32, i32* %325, align 8, !tbaa !88
  %344 = sub i32 %343, %328
  store i32 %344, i32* %325, align 8, !tbaa !88
  %345 = load i64, i64* %322, align 8, !tbaa !81
  %346 = sub i64 %345, %335
  store i64 %346, i64* %322, align 8, !tbaa !81
  %347 = icmp eq i64 %346, 0
  br i1 %347, label %348, label %351

348:                                              ; preds = %330
  %349 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %321, i64 0, i32 2
  %350 = load i8*, i8** %349, align 8, !tbaa !36
  store i8* %350, i8** %333, align 8, !tbaa !82
  br label %351

351:                                              ; preds = %313, %330, %348
  %352 = load %struct.z_stream_s*, %struct.z_stream_s** %22, align 8, !tbaa !17
  %353 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %352, i64 0, i32 4
  %354 = load i32, i32* %353, align 8, !tbaa !88
  %355 = icmp eq i32 %354, 0
  br i1 %355, label %357, label %356

356:                                              ; preds = %351, %303
  br label %357

357:                                              ; preds = %241, %26, %351, %297, %356
  %358 = phi i32 [ 1, %356 ], [ %302, %297 ], [ 0, %351 ], [ 0, %26 ], [ 0, %241 ]
  ret i32 %358
}

; Function Attrs: nounwind uwtable
define internal i32 @deflate_slow(%struct.internal_state* noundef %0, i32 noundef %1) #0 {
  %3 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 29
  %4 = icmp eq i32 %1, 0
  %5 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 24
  %6 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 30
  %7 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 28
  %8 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 25
  %9 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 18
  %10 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 22
  %11 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 14
  %12 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 27
  %13 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 21
  %14 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 17
  %15 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 16
  %16 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 13
  %17 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 32
  %18 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 11
  %19 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 34
  %20 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 51
  %21 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 50
  %22 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 48
  %23 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 49
  %24 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 26
  %25 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 23
  %26 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 0
  br label %27

27:                                               ; preds = %181, %2
  %28 = load i32, i32* %3, align 4, !tbaa !57
  %29 = icmp ult i32 %28, 262
  br i1 %29, label %30, label %41

30:                                               ; preds = %27
  tail call fastcc void @fill_window(%struct.internal_state* noundef nonnull %0)
  %31 = load i32, i32* %3, align 4, !tbaa !57
  %32 = icmp ult i32 %31, 262
  %33 = and i1 %4, %32
  br i1 %33, label %449, label %34

34:                                               ; preds = %30
  %35 = icmp eq i32 %31, 0
  br i1 %35, label %317, label %36

36:                                               ; preds = %34
  %37 = icmp ugt i32 %31, 2
  br i1 %37, label %41, label %38

38:                                               ; preds = %36
  %39 = load i32, i32* %5, align 8, !tbaa !60
  store i32 %39, i32* %6, align 8, !tbaa !59
  %40 = load i32, i32* %7, align 8, !tbaa !69
  store i32 %40, i32* %8, align 4, !tbaa !117
  store i32 2, i32* %5, align 8, !tbaa !60
  br label %94

41:                                               ; preds = %27, %36
  %42 = load i32, i32* %9, align 8, !tbaa !62
  %43 = load i32, i32* %10, align 8, !tbaa !30
  %44 = shl i32 %42, %43
  %45 = load i8*, i8** %11, align 8, !tbaa !31
  %46 = load i32, i32* %12, align 4, !tbaa !55
  %47 = add i32 %46, 2
  %48 = zext i32 %47 to i64
  %49 = getelementptr inbounds i8, i8* %45, i64 %48
  %50 = load i8, i8* %49, align 1, !tbaa !5
  %51 = zext i8 %50 to i32
  %52 = xor i32 %44, %51
  %53 = load i32, i32* %13, align 4, !tbaa !29
  %54 = and i32 %52, %53
  store i32 %54, i32* %9, align 8, !tbaa !62
  %55 = load i16*, i16** %14, align 8, !tbaa !33
  %56 = zext i32 %54 to i64
  %57 = getelementptr inbounds i16, i16* %55, i64 %56
  %58 = load i16, i16* %57, align 2, !tbaa !45
  %59 = load i16*, i16** %15, align 8, !tbaa !32
  %60 = load i32, i32* %16, align 8, !tbaa !26
  %61 = and i32 %60, %46
  %62 = zext i32 %61 to i64
  %63 = getelementptr inbounds i16, i16* %59, i64 %62
  store i16 %58, i16* %63, align 2, !tbaa !45
  %64 = zext i16 %58 to i32
  %65 = trunc i32 %46 to i16
  store i16 %65, i16* %57, align 2, !tbaa !45
  %66 = load i32, i32* %5, align 8, !tbaa !60
  store i32 %66, i32* %6, align 8, !tbaa !59
  %67 = load i32, i32* %7, align 8, !tbaa !69
  store i32 %67, i32* %8, align 4, !tbaa !117
  store i32 2, i32* %5, align 8, !tbaa !60
  %68 = icmp eq i16 %58, 0
  br i1 %68, label %94, label %69

69:                                               ; preds = %41
  %70 = load i32, i32* %17, align 8, !tbaa !48
  %71 = icmp ult i32 %66, %70
  br i1 %71, label %72, label %91

72:                                               ; preds = %69
  %73 = sub i32 %46, %64
  %74 = load i32, i32* %18, align 8, !tbaa !25
  %75 = add i32 %74, -262
  %76 = icmp ugt i32 %73, %75
  br i1 %76, label %91, label %77

77:                                               ; preds = %72
  %78 = tail call fastcc i32 @longest_match(%struct.internal_state* noundef nonnull %0, i32 noundef %64)
  store i32 %78, i32* %5, align 8, !tbaa !60
  %79 = icmp ult i32 %78, 6
  br i1 %79, label %80, label %91

80:                                               ; preds = %77
  %81 = load i32, i32* %19, align 8, !tbaa !42
  %82 = icmp eq i32 %81, 1
  br i1 %82, label %90, label %83

83:                                               ; preds = %80
  %84 = icmp eq i32 %78, 3
  br i1 %84, label %85, label %91

85:                                               ; preds = %83
  %86 = load i32, i32* %12, align 4, !tbaa !55
  %87 = load i32, i32* %7, align 8, !tbaa !69
  %88 = sub i32 %86, %87
  %89 = icmp ugt i32 %88, 4096
  br i1 %89, label %90, label %91

90:                                               ; preds = %85, %80
  store i32 2, i32* %5, align 8, !tbaa !60
  br label %91

91:                                               ; preds = %69, %72, %90, %85, %83, %77
  %92 = phi i32 [ 2, %69 ], [ 2, %72 ], [ 2, %90 ], [ 3, %85 ], [ %78, %83 ], [ %78, %77 ]
  %93 = load i32, i32* %6, align 8, !tbaa !59
  br label %94

94:                                               ; preds = %91, %38, %41
  %95 = phi i32 [ %93, %91 ], [ %39, %38 ], [ %66, %41 ]
  %96 = phi i32 [ %92, %91 ], [ 2, %38 ], [ 2, %41 ]
  %97 = icmp ult i32 %95, 3
  %98 = icmp ugt i32 %96, %95
  %99 = select i1 %97, i1 true, i1 %98
  br i1 %99, label %232, label %100

100:                                              ; preds = %94
  %101 = load i32, i32* %12, align 4, !tbaa !55
  %102 = load i32, i32* %3, align 4, !tbaa !57
  %103 = add i32 %101, -3
  %104 = add i32 %103, %102
  %105 = trunc i32 %95 to i8
  %106 = add i8 %105, -3
  %107 = load i32, i32* %8, align 4, !tbaa !117
  %108 = xor i32 %107, -1
  %109 = add i32 %101, %108
  %110 = trunc i32 %109 to i16
  %111 = load i16*, i16** %20, align 8, !tbaa !39
  %112 = load i32, i32* %21, align 4, !tbaa !111
  %113 = zext i32 %112 to i64
  %114 = getelementptr inbounds i16, i16* %111, i64 %113
  store i16 %110, i16* %114, align 2, !tbaa !45
  %115 = load i8*, i8** %22, align 8, !tbaa !40
  %116 = add i32 %112, 1
  store i32 %116, i32* %21, align 4, !tbaa !111
  %117 = getelementptr inbounds i8, i8* %115, i64 %113
  store i8 %106, i8* %117, align 1, !tbaa !5
  %118 = add i16 %110, -1
  %119 = zext i8 %106 to i64
  %120 = getelementptr inbounds [0 x i8], [0 x i8]* @_length_code, i64 0, i64 %119
  %121 = load i8, i8* %120, align 1, !tbaa !5
  %122 = zext i8 %121 to i64
  %123 = add nuw nsw i64 %122, 257
  %124 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 37, i64 %123, i32 0, i32 0
  %125 = load i16, i16* %124, align 4, !tbaa !5
  %126 = add i16 %125, 1
  store i16 %126, i16* %124, align 4, !tbaa !5
  %127 = icmp ult i16 %118, 256
  %128 = lshr i16 %118, 7
  %129 = add nuw nsw i16 %128, 256
  %130 = select i1 %127, i16 %118, i16 %129
  %131 = zext i16 %130 to i64
  %132 = getelementptr inbounds [0 x i8], [0 x i8]* @_dist_code, i64 0, i64 %131
  %133 = load i8, i8* %132, align 1, !tbaa !5
  %134 = zext i8 %133 to i64
  %135 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 38, i64 %134, i32 0, i32 0
  %136 = load i16, i16* %135, align 4, !tbaa !5
  %137 = add i16 %136, 1
  store i16 %137, i16* %135, align 4, !tbaa !5
  %138 = load i32, i32* %21, align 4, !tbaa !111
  %139 = load i32, i32* %23, align 8, !tbaa !35
  %140 = add i32 %139, -1
  %141 = load i32, i32* %6, align 8, !tbaa !59
  %142 = load i32, i32* %3, align 4, !tbaa !57
  %143 = sub i32 1, %141
  %144 = add i32 %143, %142
  store i32 %144, i32* %3, align 4, !tbaa !57
  %145 = add i32 %141, -2
  store i32 %145, i32* %6, align 8, !tbaa !59
  %146 = load i32, i32* %12, align 4, !tbaa !55
  br label %147

147:                                              ; preds = %175, %100
  %148 = phi i32 [ %176, %175 ], [ %145, %100 ]
  %149 = phi i32 [ %150, %175 ], [ %146, %100 ]
  %150 = add i32 %149, 1
  store i32 %150, i32* %12, align 4, !tbaa !55
  %151 = icmp ugt i32 %150, %104
  br i1 %151, label %175, label %152

152:                                              ; preds = %147
  %153 = load i32, i32* %9, align 8, !tbaa !62
  %154 = load i32, i32* %10, align 8, !tbaa !30
  %155 = shl i32 %153, %154
  %156 = load i8*, i8** %11, align 8, !tbaa !31
  %157 = add i32 %149, 3
  %158 = zext i32 %157 to i64
  %159 = getelementptr inbounds i8, i8* %156, i64 %158
  %160 = load i8, i8* %159, align 1, !tbaa !5
  %161 = zext i8 %160 to i32
  %162 = xor i32 %155, %161
  %163 = load i32, i32* %13, align 4, !tbaa !29
  %164 = and i32 %162, %163
  store i32 %164, i32* %9, align 8, !tbaa !62
  %165 = load i16*, i16** %14, align 8, !tbaa !33
  %166 = zext i32 %164 to i64
  %167 = getelementptr inbounds i16, i16* %165, i64 %166
  %168 = load i16, i16* %167, align 2, !tbaa !45
  %169 = load i16*, i16** %15, align 8, !tbaa !32
  %170 = load i32, i32* %16, align 8, !tbaa !26
  %171 = and i32 %170, %150
  %172 = zext i32 %171 to i64
  %173 = getelementptr inbounds i16, i16* %169, i64 %172
  store i16 %168, i16* %173, align 2, !tbaa !45
  %174 = trunc i32 %150 to i16
  store i16 %174, i16* %167, align 2, !tbaa !45
  br label %175

175:                                              ; preds = %147, %152
  %176 = add i32 %148, -1
  store i32 %176, i32* %6, align 8, !tbaa !59
  %177 = icmp eq i32 %176, 0
  br i1 %177, label %178, label %147, !llvm.loop !118

178:                                              ; preds = %175
  %179 = icmp eq i32 %138, %140
  store i32 0, i32* %24, align 8, !tbaa !61
  store i32 2, i32* %5, align 8, !tbaa !60
  %180 = add i32 %149, 2
  store i32 %180, i32* %12, align 4, !tbaa !55
  br i1 %179, label %182, label %181

181:                                              ; preds = %178, %227, %312, %303
  br label %27

182:                                              ; preds = %178
  %183 = load i64, i64* %25, align 8, !tbaa !56
  %184 = icmp sgt i64 %183, -1
  br i1 %184, label %185, label %189

185:                                              ; preds = %182
  %186 = load i8*, i8** %11, align 8, !tbaa !31
  %187 = and i64 %183, 4294967295
  %188 = getelementptr inbounds i8, i8* %186, i64 %187
  br label %189

189:                                              ; preds = %182, %185
  %190 = phi i8* [ %188, %185 ], [ null, %182 ]
  %191 = zext i32 %180 to i64
  %192 = sub nsw i64 %191, %183
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %190, i64 noundef %192, i32 noundef 0) #10
  %193 = load i32, i32* %12, align 4, !tbaa !55
  %194 = zext i32 %193 to i64
  store i64 %194, i64* %25, align 8, !tbaa !56
  %195 = load %struct.z_stream_s*, %struct.z_stream_s** %26, align 8, !tbaa !17
  %196 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %195, i64 0, i32 7
  %197 = load %struct.internal_state*, %struct.internal_state** %196, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %197) #10
  %198 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %197, i64 0, i32 5
  %199 = load i64, i64* %198, align 8, !tbaa !81
  %200 = trunc i64 %199 to i32
  %201 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %195, i64 0, i32 4
  %202 = load i32, i32* %201, align 8, !tbaa !88
  %203 = icmp ult i32 %202, %200
  %204 = select i1 %203, i32 %202, i32 %200
  %205 = icmp eq i32 %204, 0
  br i1 %205, label %227, label %206

206:                                              ; preds = %189
  %207 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %195, i64 0, i32 3
  %208 = load i8*, i8** %207, align 8, !tbaa !90
  %209 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %197, i64 0, i32 4
  %210 = load i8*, i8** %209, align 8, !tbaa !82
  %211 = zext i32 %204 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %208, i8* align 1 %210, i64 %211, i1 false) #10
  %212 = load i8*, i8** %207, align 8, !tbaa !90
  %213 = getelementptr inbounds i8, i8* %212, i64 %211
  store i8* %213, i8** %207, align 8, !tbaa !90
  %214 = load i8*, i8** %209, align 8, !tbaa !82
  %215 = getelementptr inbounds i8, i8* %214, i64 %211
  store i8* %215, i8** %209, align 8, !tbaa !82
  %216 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %195, i64 0, i32 5
  %217 = load i64, i64* %216, align 8, !tbaa !91
  %218 = add i64 %217, %211
  store i64 %218, i64* %216, align 8, !tbaa !91
  %219 = load i32, i32* %201, align 8, !tbaa !88
  %220 = sub i32 %219, %204
  store i32 %220, i32* %201, align 8, !tbaa !88
  %221 = load i64, i64* %198, align 8, !tbaa !81
  %222 = sub i64 %221, %211
  store i64 %222, i64* %198, align 8, !tbaa !81
  %223 = icmp eq i64 %222, 0
  br i1 %223, label %224, label %227

224:                                              ; preds = %206
  %225 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %197, i64 0, i32 2
  %226 = load i8*, i8** %225, align 8, !tbaa !36
  store i8* %226, i8** %209, align 8, !tbaa !82
  br label %227

227:                                              ; preds = %189, %206, %224
  %228 = load %struct.z_stream_s*, %struct.z_stream_s** %26, align 8, !tbaa !17
  %229 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %228, i64 0, i32 4
  %230 = load i32, i32* %229, align 8, !tbaa !88
  %231 = icmp eq i32 %230, 0
  br i1 %231, label %449, label %181

232:                                              ; preds = %94
  %233 = load i32, i32* %24, align 8, !tbaa !61
  %234 = icmp eq i32 %233, 0
  br i1 %234, label %312, label %235

235:                                              ; preds = %232
  %236 = load i8*, i8** %11, align 8, !tbaa !31
  %237 = load i32, i32* %12, align 4, !tbaa !55
  %238 = add i32 %237, -1
  %239 = zext i32 %238 to i64
  %240 = getelementptr inbounds i8, i8* %236, i64 %239
  %241 = load i8, i8* %240, align 1, !tbaa !5
  %242 = load i16*, i16** %20, align 8, !tbaa !39
  %243 = load i32, i32* %21, align 4, !tbaa !111
  %244 = zext i32 %243 to i64
  %245 = getelementptr inbounds i16, i16* %242, i64 %244
  store i16 0, i16* %245, align 2, !tbaa !45
  %246 = load i8*, i8** %22, align 8, !tbaa !40
  %247 = add i32 %243, 1
  store i32 %247, i32* %21, align 4, !tbaa !111
  %248 = getelementptr inbounds i8, i8* %246, i64 %244
  store i8 %241, i8* %248, align 1, !tbaa !5
  %249 = zext i8 %241 to i64
  %250 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 37, i64 %249, i32 0, i32 0
  %251 = load i16, i16* %250, align 4, !tbaa !5
  %252 = add i16 %251, 1
  store i16 %252, i16* %250, align 4, !tbaa !5
  %253 = load i32, i32* %21, align 4, !tbaa !111
  %254 = load i32, i32* %23, align 8, !tbaa !35
  %255 = add i32 %254, -1
  %256 = icmp eq i32 %253, %255
  br i1 %256, label %257, label %303

257:                                              ; preds = %235
  %258 = load i64, i64* %25, align 8, !tbaa !56
  %259 = icmp sgt i64 %258, -1
  br i1 %259, label %260, label %264

260:                                              ; preds = %257
  %261 = load i8*, i8** %11, align 8, !tbaa !31
  %262 = and i64 %258, 4294967295
  %263 = getelementptr inbounds i8, i8* %261, i64 %262
  br label %264

264:                                              ; preds = %257, %260
  %265 = phi i8* [ %263, %260 ], [ null, %257 ]
  %266 = load i32, i32* %12, align 4, !tbaa !55
  %267 = zext i32 %266 to i64
  %268 = sub nsw i64 %267, %258
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %265, i64 noundef %268, i32 noundef 0) #10
  %269 = load i32, i32* %12, align 4, !tbaa !55
  %270 = zext i32 %269 to i64
  store i64 %270, i64* %25, align 8, !tbaa !56
  %271 = load %struct.z_stream_s*, %struct.z_stream_s** %26, align 8, !tbaa !17
  %272 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %271, i64 0, i32 7
  %273 = load %struct.internal_state*, %struct.internal_state** %272, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %273) #10
  %274 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %273, i64 0, i32 5
  %275 = load i64, i64* %274, align 8, !tbaa !81
  %276 = trunc i64 %275 to i32
  %277 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %271, i64 0, i32 4
  %278 = load i32, i32* %277, align 8, !tbaa !88
  %279 = icmp ult i32 %278, %276
  %280 = select i1 %279, i32 %278, i32 %276
  %281 = icmp eq i32 %280, 0
  br i1 %281, label %303, label %282

282:                                              ; preds = %264
  %283 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %271, i64 0, i32 3
  %284 = load i8*, i8** %283, align 8, !tbaa !90
  %285 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %273, i64 0, i32 4
  %286 = load i8*, i8** %285, align 8, !tbaa !82
  %287 = zext i32 %280 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %284, i8* align 1 %286, i64 %287, i1 false) #10
  %288 = load i8*, i8** %283, align 8, !tbaa !90
  %289 = getelementptr inbounds i8, i8* %288, i64 %287
  store i8* %289, i8** %283, align 8, !tbaa !90
  %290 = load i8*, i8** %285, align 8, !tbaa !82
  %291 = getelementptr inbounds i8, i8* %290, i64 %287
  store i8* %291, i8** %285, align 8, !tbaa !82
  %292 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %271, i64 0, i32 5
  %293 = load i64, i64* %292, align 8, !tbaa !91
  %294 = add i64 %293, %287
  store i64 %294, i64* %292, align 8, !tbaa !91
  %295 = load i32, i32* %277, align 8, !tbaa !88
  %296 = sub i32 %295, %280
  store i32 %296, i32* %277, align 8, !tbaa !88
  %297 = load i64, i64* %274, align 8, !tbaa !81
  %298 = sub i64 %297, %287
  store i64 %298, i64* %274, align 8, !tbaa !81
  %299 = icmp eq i64 %298, 0
  br i1 %299, label %300, label %303

300:                                              ; preds = %282
  %301 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %273, i64 0, i32 2
  %302 = load i8*, i8** %301, align 8, !tbaa !36
  store i8* %302, i8** %285, align 8, !tbaa !82
  br label %303

303:                                              ; preds = %300, %282, %264, %235
  %304 = load i32, i32* %12, align 4, !tbaa !55
  %305 = add i32 %304, 1
  store i32 %305, i32* %12, align 4, !tbaa !55
  %306 = load i32, i32* %3, align 4, !tbaa !57
  %307 = add i32 %306, -1
  store i32 %307, i32* %3, align 4, !tbaa !57
  %308 = load %struct.z_stream_s*, %struct.z_stream_s** %26, align 8, !tbaa !17
  %309 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %308, i64 0, i32 4
  %310 = load i32, i32* %309, align 8, !tbaa !88
  %311 = icmp eq i32 %310, 0
  br i1 %311, label %449, label %181

312:                                              ; preds = %232
  store i32 1, i32* %24, align 8, !tbaa !61
  %313 = load i32, i32* %12, align 4, !tbaa !55
  %314 = add i32 %313, 1
  store i32 %314, i32* %12, align 4, !tbaa !55
  %315 = load i32, i32* %3, align 4, !tbaa !57
  %316 = add i32 %315, -1
  store i32 %316, i32* %3, align 4, !tbaa !57
  br label %181

317:                                              ; preds = %34
  %318 = load i32, i32* %24, align 8, !tbaa !61
  %319 = icmp eq i32 %318, 0
  br i1 %319, label %338, label %320

320:                                              ; preds = %317
  %321 = load i8*, i8** %11, align 8, !tbaa !31
  %322 = load i32, i32* %12, align 4, !tbaa !55
  %323 = add i32 %322, -1
  %324 = zext i32 %323 to i64
  %325 = getelementptr inbounds i8, i8* %321, i64 %324
  %326 = load i8, i8* %325, align 1, !tbaa !5
  %327 = load i16*, i16** %20, align 8, !tbaa !39
  %328 = load i32, i32* %21, align 4, !tbaa !111
  %329 = zext i32 %328 to i64
  %330 = getelementptr inbounds i16, i16* %327, i64 %329
  store i16 0, i16* %330, align 2, !tbaa !45
  %331 = load i8*, i8** %22, align 8, !tbaa !40
  %332 = add i32 %328, 1
  store i32 %332, i32* %21, align 4, !tbaa !111
  %333 = getelementptr inbounds i8, i8* %331, i64 %329
  store i8 %326, i8* %333, align 1, !tbaa !5
  %334 = zext i8 %326 to i64
  %335 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 37, i64 %334, i32 0, i32 0
  %336 = load i16, i16* %335, align 4, !tbaa !5
  %337 = add i16 %336, 1
  store i16 %337, i16* %335, align 4, !tbaa !5
  store i32 0, i32* %24, align 8, !tbaa !61
  br label %338

338:                                              ; preds = %320, %317
  %339 = load i32, i32* %12, align 4, !tbaa !55
  %340 = icmp ult i32 %339, 2
  %341 = select i1 %340, i32 %339, i32 2
  %342 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 55
  store i32 %341, i32* %342, align 4, !tbaa !58
  %343 = icmp eq i32 %1, 4
  br i1 %343, label %344, label %395

344:                                              ; preds = %338
  %345 = load i64, i64* %25, align 8, !tbaa !56
  %346 = icmp sgt i64 %345, -1
  br i1 %346, label %347, label %351

347:                                              ; preds = %344
  %348 = load i8*, i8** %11, align 8, !tbaa !31
  %349 = and i64 %345, 4294967295
  %350 = getelementptr inbounds i8, i8* %348, i64 %349
  br label %351

351:                                              ; preds = %344, %347
  %352 = phi i8* [ %350, %347 ], [ null, %344 ]
  %353 = zext i32 %339 to i64
  %354 = sub nsw i64 %353, %345
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %352, i64 noundef %354, i32 noundef 1) #10
  %355 = load i32, i32* %12, align 4, !tbaa !55
  %356 = zext i32 %355 to i64
  store i64 %356, i64* %25, align 8, !tbaa !56
  %357 = load %struct.z_stream_s*, %struct.z_stream_s** %26, align 8, !tbaa !17
  %358 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %357, i64 0, i32 7
  %359 = load %struct.internal_state*, %struct.internal_state** %358, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %359) #10
  %360 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %359, i64 0, i32 5
  %361 = load i64, i64* %360, align 8, !tbaa !81
  %362 = trunc i64 %361 to i32
  %363 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %357, i64 0, i32 4
  %364 = load i32, i32* %363, align 8, !tbaa !88
  %365 = icmp ult i32 %364, %362
  %366 = select i1 %365, i32 %364, i32 %362
  %367 = icmp eq i32 %366, 0
  br i1 %367, label %389, label %368

368:                                              ; preds = %351
  %369 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %357, i64 0, i32 3
  %370 = load i8*, i8** %369, align 8, !tbaa !90
  %371 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %359, i64 0, i32 4
  %372 = load i8*, i8** %371, align 8, !tbaa !82
  %373 = zext i32 %366 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %370, i8* align 1 %372, i64 %373, i1 false) #10
  %374 = load i8*, i8** %369, align 8, !tbaa !90
  %375 = getelementptr inbounds i8, i8* %374, i64 %373
  store i8* %375, i8** %369, align 8, !tbaa !90
  %376 = load i8*, i8** %371, align 8, !tbaa !82
  %377 = getelementptr inbounds i8, i8* %376, i64 %373
  store i8* %377, i8** %371, align 8, !tbaa !82
  %378 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %357, i64 0, i32 5
  %379 = load i64, i64* %378, align 8, !tbaa !91
  %380 = add i64 %379, %373
  store i64 %380, i64* %378, align 8, !tbaa !91
  %381 = load i32, i32* %363, align 8, !tbaa !88
  %382 = sub i32 %381, %366
  store i32 %382, i32* %363, align 8, !tbaa !88
  %383 = load i64, i64* %360, align 8, !tbaa !81
  %384 = sub i64 %383, %373
  store i64 %384, i64* %360, align 8, !tbaa !81
  %385 = icmp eq i64 %384, 0
  br i1 %385, label %386, label %389

386:                                              ; preds = %368
  %387 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %359, i64 0, i32 2
  %388 = load i8*, i8** %387, align 8, !tbaa !36
  store i8* %388, i8** %371, align 8, !tbaa !82
  br label %389

389:                                              ; preds = %351, %368, %386
  %390 = load %struct.z_stream_s*, %struct.z_stream_s** %26, align 8, !tbaa !17
  %391 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %390, i64 0, i32 4
  %392 = load i32, i32* %391, align 8, !tbaa !88
  %393 = icmp eq i32 %392, 0
  %394 = select i1 %393, i32 2, i32 3
  br label %449

395:                                              ; preds = %338
  %396 = load i32, i32* %21, align 4, !tbaa !111
  %397 = icmp eq i32 %396, 0
  br i1 %397, label %448, label %398

398:                                              ; preds = %395
  %399 = load i64, i64* %25, align 8, !tbaa !56
  %400 = icmp sgt i64 %399, -1
  br i1 %400, label %401, label %405

401:                                              ; preds = %398
  %402 = load i8*, i8** %11, align 8, !tbaa !31
  %403 = and i64 %399, 4294967295
  %404 = getelementptr inbounds i8, i8* %402, i64 %403
  br label %405

405:                                              ; preds = %398, %401
  %406 = phi i8* [ %404, %401 ], [ null, %398 ]
  %407 = zext i32 %339 to i64
  %408 = sub nsw i64 %407, %399
  tail call void @_tr_flush_block(%struct.internal_state* noundef nonnull %0, i8* noundef %406, i64 noundef %408, i32 noundef 0) #10
  %409 = load i32, i32* %12, align 4, !tbaa !55
  %410 = zext i32 %409 to i64
  store i64 %410, i64* %25, align 8, !tbaa !56
  %411 = load %struct.z_stream_s*, %struct.z_stream_s** %26, align 8, !tbaa !17
  %412 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %411, i64 0, i32 7
  %413 = load %struct.internal_state*, %struct.internal_state** %412, align 8, !tbaa !16
  tail call void @_tr_flush_bits(%struct.internal_state* noundef %413) #10
  %414 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %413, i64 0, i32 5
  %415 = load i64, i64* %414, align 8, !tbaa !81
  %416 = trunc i64 %415 to i32
  %417 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %411, i64 0, i32 4
  %418 = load i32, i32* %417, align 8, !tbaa !88
  %419 = icmp ult i32 %418, %416
  %420 = select i1 %419, i32 %418, i32 %416
  %421 = icmp eq i32 %420, 0
  br i1 %421, label %443, label %422

422:                                              ; preds = %405
  %423 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %411, i64 0, i32 3
  %424 = load i8*, i8** %423, align 8, !tbaa !90
  %425 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %413, i64 0, i32 4
  %426 = load i8*, i8** %425, align 8, !tbaa !82
  %427 = zext i32 %420 to i64
  tail call void @llvm.memcpy.p0i8.p0i8.i64(i8* align 1 %424, i8* align 1 %426, i64 %427, i1 false) #10
  %428 = load i8*, i8** %423, align 8, !tbaa !90
  %429 = getelementptr inbounds i8, i8* %428, i64 %427
  store i8* %429, i8** %423, align 8, !tbaa !90
  %430 = load i8*, i8** %425, align 8, !tbaa !82
  %431 = getelementptr inbounds i8, i8* %430, i64 %427
  store i8* %431, i8** %425, align 8, !tbaa !82
  %432 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %411, i64 0, i32 5
  %433 = load i64, i64* %432, align 8, !tbaa !91
  %434 = add i64 %433, %427
  store i64 %434, i64* %432, align 8, !tbaa !91
  %435 = load i32, i32* %417, align 8, !tbaa !88
  %436 = sub i32 %435, %420
  store i32 %436, i32* %417, align 8, !tbaa !88
  %437 = load i64, i64* %414, align 8, !tbaa !81
  %438 = sub i64 %437, %427
  store i64 %438, i64* %414, align 8, !tbaa !81
  %439 = icmp eq i64 %438, 0
  br i1 %439, label %440, label %443

440:                                              ; preds = %422
  %441 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %413, i64 0, i32 2
  %442 = load i8*, i8** %441, align 8, !tbaa !36
  store i8* %442, i8** %425, align 8, !tbaa !82
  br label %443

443:                                              ; preds = %405, %422, %440
  %444 = load %struct.z_stream_s*, %struct.z_stream_s** %26, align 8, !tbaa !17
  %445 = getelementptr inbounds %struct.z_stream_s, %struct.z_stream_s* %444, i64 0, i32 4
  %446 = load i32, i32* %445, align 8, !tbaa !88
  %447 = icmp eq i32 %446, 0
  br i1 %447, label %449, label %448

448:                                              ; preds = %443, %395
  br label %449

449:                                              ; preds = %303, %227, %30, %443, %389, %448
  %450 = phi i32 [ 1, %448 ], [ %394, %389 ], [ 0, %443 ], [ 0, %30 ], [ 0, %227 ], [ 0, %303 ]
  ret i32 %450
}

; Function Attrs: nofree norecurse nosync nounwind uwtable
define internal fastcc i32 @longest_match(%struct.internal_state* nocapture noundef %0, i32 noundef %1) unnamed_addr #8 {
  %3 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 31
  %4 = load i32, i32* %3, align 4, !tbaa !54
  %5 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 14
  %6 = load i8*, i8** %5, align 8, !tbaa !31
  %7 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 27
  %8 = load i32, i32* %7, align 4, !tbaa !55
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds i8, i8* %6, i64 %9
  %11 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 30
  %12 = load i32, i32* %11, align 8, !tbaa !59
  %13 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 36
  %14 = load i32, i32* %13, align 8, !tbaa !52
  %15 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 11
  %16 = load i32, i32* %15, align 8, !tbaa !25
  %17 = add i32 %16, -262
  %18 = tail call i32 @llvm.usub.sat.i32(i32 %8, i32 %17)
  %19 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 16
  %20 = load i16*, i16** %19, align 8, !tbaa !32
  %21 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 13
  %22 = load i32, i32* %21, align 8, !tbaa !26
  %23 = getelementptr inbounds i8, i8* %10, i64 258
  %24 = add nsw i32 %12, -1
  %25 = sext i32 %24 to i64
  %26 = getelementptr inbounds i8, i8* %10, i64 %25
  %27 = load i8, i8* %26, align 1, !tbaa !5
  %28 = sext i32 %12 to i64
  %29 = getelementptr inbounds i8, i8* %10, i64 %28
  %30 = load i8, i8* %29, align 1, !tbaa !5
  %31 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 35
  %32 = load i32, i32* %31, align 4, !tbaa !50
  %33 = icmp ult i32 %12, %32
  %34 = lshr i32 %4, 2
  %35 = select i1 %33, i32 %4, i32 %34
  %36 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 29
  %37 = load i32, i32* %36, align 4, !tbaa !57
  %38 = icmp ugt i32 %14, %37
  %39 = select i1 %38, i32 %37, i32 %14
  %40 = getelementptr inbounds %struct.internal_state, %struct.internal_state* %0, i64 0, i32 28
  %41 = getelementptr inbounds i8, i8* %10, i64 1
  %42 = ptrtoint i8* %23 to i64
  br label %43

43:                                               ; preds = %160, %2
  %44 = phi i32 [ %12, %2 ], [ %161, %160 ]
  %45 = phi i32 [ %35, %2 ], [ %170, %160 ]
  %46 = phi i32 [ %1, %2 ], [ %168, %160 ]
  %47 = phi i8 [ %27, %2 ], [ %162, %160 ]
  %48 = phi i8 [ %30, %2 ], [ %163, %160 ]
  %49 = zext i32 %46 to i64
  %50 = getelementptr inbounds i8, i8* %6, i64 %49
  %51 = sext i32 %44 to i64
  %52 = getelementptr inbounds i8, i8* %50, i64 %51
  %53 = load i8, i8* %52, align 1, !tbaa !5
  %54 = icmp eq i8 %53, %48
  br i1 %54, label %55, label %160

55:                                               ; preds = %43
  %56 = add nsw i32 %44, -1
  %57 = sext i32 %56 to i64
  %58 = getelementptr inbounds i8, i8* %50, i64 %57
  %59 = load i8, i8* %58, align 1, !tbaa !5
  %60 = icmp eq i8 %59, %47
  br i1 %60, label %61, label %160

61:                                               ; preds = %55
  %62 = load i8, i8* %50, align 1, !tbaa !5
  %63 = load i8, i8* %10, align 1, !tbaa !5
  %64 = icmp eq i8 %62, %63
  br i1 %64, label %65, label %160

65:                                               ; preds = %61
  %66 = getelementptr inbounds i8, i8* %50, i64 1
  %67 = load i8, i8* %66, align 1, !tbaa !5
  %68 = load i8, i8* %41, align 1, !tbaa !5
  %69 = icmp eq i8 %67, %68
  br i1 %69, label %70, label %160

70:                                               ; preds = %65
  %71 = getelementptr inbounds i8, i8* %66, i64 1
  br label %72

72:                                               ; preds = %117, %70
  %73 = phi i8* [ %71, %70 ], [ %121, %117 ]
  %74 = phi i64 [ 2, %70 ], [ %118, %117 ]
  %75 = getelementptr inbounds i8, i8* %10, i64 %74
  %76 = getelementptr inbounds i8, i8* %75, i64 1
  %77 = load i8, i8* %76, align 1, !tbaa !5
  %78 = getelementptr inbounds i8, i8* %73, i64 1
  %79 = load i8, i8* %78, align 1, !tbaa !5
  %80 = icmp eq i8 %77, %79
  br i1 %80, label %81, label %140

81:                                               ; preds = %72
  %82 = getelementptr inbounds i8, i8* %75, i64 2
  %83 = load i8, i8* %82, align 1, !tbaa !5
  %84 = getelementptr inbounds i8, i8* %73, i64 2
  %85 = load i8, i8* %84, align 1, !tbaa !5
  %86 = icmp eq i8 %83, %85
  br i1 %86, label %87, label %138

87:                                               ; preds = %81
  %88 = getelementptr inbounds i8, i8* %75, i64 3
  %89 = load i8, i8* %88, align 1, !tbaa !5
  %90 = getelementptr inbounds i8, i8* %73, i64 3
  %91 = load i8, i8* %90, align 1, !tbaa !5
  %92 = icmp eq i8 %89, %91
  br i1 %92, label %93, label %136

93:                                               ; preds = %87
  %94 = getelementptr inbounds i8, i8* %75, i64 4
  %95 = load i8, i8* %94, align 1, !tbaa !5
  %96 = getelementptr inbounds i8, i8* %73, i64 4
  %97 = load i8, i8* %96, align 1, !tbaa !5
  %98 = icmp eq i8 %95, %97
  br i1 %98, label %99, label %134

99:                                               ; preds = %93
  %100 = getelementptr inbounds i8, i8* %75, i64 5
  %101 = load i8, i8* %100, align 1, !tbaa !5
  %102 = getelementptr inbounds i8, i8* %73, i64 5
  %103 = load i8, i8* %102, align 1, !tbaa !5
  %104 = icmp eq i8 %101, %103
  br i1 %104, label %105, label %132

105:                                              ; preds = %99
  %106 = getelementptr inbounds i8, i8* %75, i64 6
  %107 = load i8, i8* %106, align 1, !tbaa !5
  %108 = getelementptr inbounds i8, i8* %73, i64 6
  %109 = load i8, i8* %108, align 1, !tbaa !5
  %110 = icmp eq i8 %107, %109
  br i1 %110, label %111, label %130

111:                                              ; preds = %105
  %112 = getelementptr inbounds i8, i8* %75, i64 7
  %113 = load i8, i8* %112, align 1, !tbaa !5
  %114 = getelementptr inbounds i8, i8* %73, i64 7
  %115 = load i8, i8* %114, align 1, !tbaa !5
  %116 = icmp eq i8 %113, %115
  br i1 %116, label %117, label %128

117:                                              ; preds = %111
  %118 = add nuw nsw i64 %74, 8
  %119 = getelementptr inbounds i8, i8* %10, i64 %118
  %120 = load i8, i8* %119, align 1, !tbaa !5
  %121 = getelementptr inbounds i8, i8* %73, i64 8
  %122 = load i8, i8* %121, align 1, !tbaa !5
  %123 = icmp eq i8 %120, %122
  %124 = icmp ult i64 %74, 250
  %125 = select i1 %123, i1 %124, i1 false
  br i1 %125, label %72, label %126, !llvm.loop !119

126:                                              ; preds = %117
  %127 = getelementptr inbounds i8, i8* %10, i64 %118
  br label %142

128:                                              ; preds = %111
  %129 = getelementptr inbounds i8, i8* %75, i64 7
  br label %142

130:                                              ; preds = %105
  %131 = getelementptr inbounds i8, i8* %75, i64 6
  br label %142

132:                                              ; preds = %99
  %133 = getelementptr inbounds i8, i8* %75, i64 5
  br label %142

134:                                              ; preds = %93
  %135 = getelementptr inbounds i8, i8* %75, i64 4
  br label %142

136:                                              ; preds = %87
  %137 = getelementptr inbounds i8, i8* %75, i64 3
  br label %142

138:                                              ; preds = %81
  %139 = getelementptr inbounds i8, i8* %75, i64 2
  br label %142

140:                                              ; preds = %72
  %141 = getelementptr inbounds i8, i8* %75, i64 1
  br label %142

142:                                              ; preds = %140, %138, %136, %134, %132, %130, %128, %126
  %143 = phi i8* [ %127, %126 ], [ %129, %128 ], [ %131, %130 ], [ %133, %132 ], [ %135, %134 ], [ %137, %136 ], [ %139, %138 ], [ %141, %140 ]
  %144 = ptrtoint i8* %143 to i64
  %145 = sub i64 %144, %42
  %146 = trunc i64 %145 to i32
  %147 = add i32 %146, 258
  %148 = icmp sgt i32 %147, %44
  br i1 %148, label %149, label %160

149:                                              ; preds = %142
  store i32 %46, i32* %40, align 8, !tbaa !69
  %150 = icmp slt i32 %147, %39
  br i1 %150, label %151, label %173

151:                                              ; preds = %149
  %152 = shl i64 %145, 32
  %153 = add i64 %152, 1103806595072
  %154 = ashr exact i64 %153, 32
  %155 = getelementptr inbounds i8, i8* %10, i64 %154
  %156 = load i8, i8* %155, align 1, !tbaa !5
  %157 = sext i32 %147 to i64
  %158 = getelementptr inbounds i8, i8* %10, i64 %157
  %159 = load i8, i8* %158, align 1, !tbaa !5
  br label %160

160:                                              ; preds = %142, %151, %43, %55, %61, %65
  %161 = phi i32 [ %44, %43 ], [ %44, %55 ], [ %44, %61 ], [ %44, %65 ], [ %147, %151 ], [ %44, %142 ]
  %162 = phi i8 [ %47, %43 ], [ %47, %55 ], [ %47, %61 ], [ %47, %65 ], [ %156, %151 ], [ %47, %142 ]
  %163 = phi i8 [ %48, %43 ], [ %48, %55 ], [ %48, %61 ], [ %48, %65 ], [ %159, %151 ], [ %48, %142 ]
  %164 = and i32 %46, %22
  %165 = zext i32 %164 to i64
  %166 = getelementptr inbounds i16, i16* %20, i64 %165
  %167 = load i16, i16* %166, align 2, !tbaa !45
  %168 = zext i16 %167 to i32
  %169 = icmp uge i32 %18, %168
  %170 = add i32 %45, -1
  %171 = icmp eq i32 %170, 0
  %172 = select i1 %169, i1 true, i1 %171
  br i1 %172, label %173, label %43, !llvm.loop !120

173:                                              ; preds = %160, %149
  %174 = phi i32 [ %161, %160 ], [ %147, %149 ]
  %175 = icmp ugt i32 %174, %37
  %176 = select i1 %175, i32 %37, i32 %174
  ret i32 %176
}

declare void @_tr_flush_block(%struct.internal_state* noundef, i8* noundef, i64 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare i32 @llvm.usub.sat.i32(i32, i32) #9

; Function Attrs: nofree nosync nounwind readnone speculatable willreturn
declare <8 x i32> @llvm.usub.sat.v8i32(<8 x i32>, <8 x i32>) #9

attributes #0 = { nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="none" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { argmemonly mustprogress nofree nounwind willreturn writeonly }
attributes #3 = { mustprogress nofree nosync nounwind uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { argmemonly mustprogress nofree nounwind willreturn }
attributes #5 = { mustprogress nofree norecurse nosync nounwind uwtable willreturn "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nofree nosync nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { nofree norecurse nosync nounwind readonly uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { nofree norecurse nosync nounwind uwtable "frame-pointer"="none" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { nofree nosync nounwind readnone speculatable willreturn }
attributes #10 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{!"Ubuntu clang version 14.0.0-1ubuntu1.1"}
!5 = !{!6, !6, i64 0}
!6 = !{!"omnipotent char", !7, i64 0}
!7 = !{!"Simple C/C++ TBAA"}
!8 = !{!9, !10, i64 48}
!9 = !{!"z_stream_s", !10, i64 0, !11, i64 8, !12, i64 16, !10, i64 24, !11, i64 32, !12, i64 40, !10, i64 48, !10, i64 56, !10, i64 64, !10, i64 72, !10, i64 80, !11, i64 88, !12, i64 96, !12, i64 104}
!10 = !{!"any pointer", !6, i64 0}
!11 = !{!"int", !6, i64 0}
!12 = !{!"long", !6, i64 0}
!13 = !{!9, !10, i64 64}
!14 = !{!9, !10, i64 80}
!15 = !{!9, !10, i64 72}
!16 = !{!9, !10, i64 56}
!17 = !{!18, !10, i64 0}
!18 = !{!"internal_state", !10, i64 0, !11, i64 8, !10, i64 16, !12, i64 24, !10, i64 32, !12, i64 40, !11, i64 48, !10, i64 56, !12, i64 64, !6, i64 72, !11, i64 76, !11, i64 80, !11, i64 84, !11, i64 88, !10, i64 96, !12, i64 104, !10, i64 112, !10, i64 120, !11, i64 128, !11, i64 132, !11, i64 136, !11, i64 140, !11, i64 144, !12, i64 152, !11, i64 160, !11, i64 164, !11, i64 168, !11, i64 172, !11, i64 176, !11, i64 180, !11, i64 184, !11, i64 188, !11, i64 192, !11, i64 196, !11, i64 200, !11, i64 204, !11, i64 208, !6, i64 212, !6, i64 2504, !6, i64 2748, !19, i64 2904, !19, i64 2928, !19, i64 2952, !6, i64 2976, !6, i64 3008, !11, i64 5300, !11, i64 5304, !6, i64 5308, !10, i64 5888, !11, i64 5896, !11, i64 5900, !10, i64 5904, !12, i64 5912, !12, i64 5920, !11, i64 5928, !11, i64 5932, !20, i64 5936, !11, i64 5940, !12, i64 5944}
!19 = !{!"tree_desc_s", !10, i64 0, !11, i64 8, !10, i64 16}
!20 = !{!"short", !6, i64 0}
!21 = !{!18, !11, i64 8}
!22 = !{!18, !11, i64 48}
!23 = !{!18, !10, i64 56}
!24 = !{!18, !11, i64 84}
!25 = !{!18, !11, i64 80}
!26 = !{!18, !11, i64 88}
!27 = !{!18, !11, i64 136}
!28 = !{!18, !11, i64 132}
!29 = !{!18, !11, i64 140}
!30 = !{!18, !11, i64 144}
!31 = !{!18, !10, i64 96}
!32 = !{!18, !10, i64 112}
!33 = !{!18, !10, i64 120}
!34 = !{!18, !12, i64 5944}
!35 = !{!18, !11, i64 5896}
!36 = !{!18, !10, i64 16}
!37 = !{!18, !12, i64 24}
!38 = !{!10, !10, i64 0}
!39 = !{!18, !10, i64 5904}
!40 = !{!18, !10, i64 5888}
!41 = !{!18, !11, i64 196}
!42 = !{!18, !11, i64 200}
!43 = !{!18, !6, i64 72}
!44 = !{!18, !12, i64 104}
!45 = !{!20, !20, i64 0}
!46 = !{!47, !20, i64 2}
!47 = !{!"config_s", !20, i64 0, !20, i64 2, !20, i64 4, !20, i64 6, !10, i64 8}
!48 = !{!18, !11, i64 192}
!49 = !{!47, !20, i64 0}
!50 = !{!18, !11, i64 204}
!51 = !{!47, !20, i64 4}
!52 = !{!18, !11, i64 208}
!53 = !{!47, !20, i64 6}
!54 = !{!18, !11, i64 188}
!55 = !{!18, !11, i64 172}
!56 = !{!18, !12, i64 152}
!57 = !{!18, !11, i64 180}
!58 = !{!18, !11, i64 5932}
!59 = !{!18, !11, i64 184}
!60 = !{!18, !11, i64 160}
!61 = !{!18, !11, i64 168}
!62 = !{!18, !11, i64 128}
!63 = !{!9, !12, i64 96}
!64 = !{!9, !11, i64 8}
!65 = !{!9, !10, i64 0}
!66 = distinct !{!66, !67}
!67 = !{!"llvm.loop.mustprogress"}
!68 = distinct !{!68, !67}
!69 = !{!18, !11, i64 176}
!70 = distinct !{!70, !67, !71}
!71 = !{!"llvm.loop.isvectorized", i32 1}
!72 = distinct !{!72, !67, !73, !71}
!73 = !{!"llvm.loop.unroll.runtime.disable"}
!74 = distinct !{!74, !67, !71}
!75 = distinct !{!75, !67, !73, !71}
!76 = !{!9, !12, i64 16}
!77 = distinct !{!77, !67}
!78 = distinct !{!78, !67}
!79 = !{!11, !11, i64 0}
!80 = !{!9, !11, i64 88}
!81 = !{!18, !12, i64 40}
!82 = !{!18, !10, i64 32}
!83 = !{!18, !11, i64 76}
!84 = !{!18, !11, i64 5940}
!85 = !{!18, !20, i64 5936}
!86 = distinct !{!86, !67}
!87 = !{!47, !10, i64 8}
!88 = !{!9, !11, i64 32}
!89 = !{!18, !11, i64 5928}
!90 = !{!9, !10, i64 24}
!91 = !{!9, !12, i64 40}
!92 = !{!93, !11, i64 0}
!93 = !{!"gz_header_s", !11, i64 0, !12, i64 8, !11, i64 16, !11, i64 20, !10, i64 24, !11, i64 32, !11, i64 36, !10, i64 40, !11, i64 48, !10, i64 56, !11, i64 64, !11, i64 68, !11, i64 72}
!94 = !{!93, !11, i64 68}
!95 = !{!93, !10, i64 24}
!96 = !{!93, !10, i64 40}
!97 = !{!93, !10, i64 56}
!98 = !{!93, !12, i64 8}
!99 = !{!93, !11, i64 20}
!100 = !{!93, !11, i64 32}
!101 = !{!18, !12, i64 64}
!102 = distinct !{!102, !67}
!103 = distinct !{!103, !67}
!104 = distinct !{!104, !67, !71}
!105 = distinct !{!105, !67, !73, !71}
!106 = distinct !{!106, !67, !71}
!107 = distinct !{!107, !67, !73, !71}
!108 = distinct !{!108, !67}
!109 = distinct !{!109, !67}
!110 = distinct !{!110, !67}
!111 = !{!18, !11, i64 5900}
!112 = distinct !{!112, !67}
!113 = !{!18, !10, i64 2904}
!114 = !{!18, !10, i64 2928}
!115 = !{!18, !10, i64 2952}
!116 = distinct !{!116, !67}
!117 = !{!18, !11, i64 164}
!118 = distinct !{!118, !67}
!119 = distinct !{!119, !67}
!120 = distinct !{!120, !67}
