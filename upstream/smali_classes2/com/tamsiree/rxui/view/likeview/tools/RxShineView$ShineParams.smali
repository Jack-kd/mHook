.class public Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;
.super Ljava/lang/Object;
.source "RxShineView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ShineParams"
.end annotation


# instance fields
.field public allowRandomColor:Z

.field public animDuration:J

.field public bigShineColor:I

.field public clickAnimDuration:J

.field public enableFlashing:Z

.field public shineCount:I

.field public shineDistanceMultiple:F

.field public shineSize:I

.field public shineTurnAngle:F

.field public smallShineColor:I

.field public smallShineOffsetAngle:F


# direct methods
.method public constructor <init>()V
    .locals 5

    .line 271
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 259
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->allowRandomColor:Z

    const-wide/16 v1, 0x5dc

    .line 260
    iput-wide v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->animDuration:J

    .line 261
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->bigShineColor:I

    const-wide/16 v1, 0xc8

    .line 262
    iput-wide v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->clickAnimDuration:J

    .line 263
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->enableFlashing:Z

    const/4 v1, 0x7

    .line 264
    iput v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineCount:I

    const/high16 v2, 0x41a00000    # 20.0f

    .line 265
    iput v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineTurnAngle:F

    const/high16 v3, 0x3fc00000    # 1.5f

    .line 266
    iput v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineDistanceMultiple:F

    .line 267
    iput v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineOffsetAngle:F

    .line 268
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineColor:I

    .line 269
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineSize:I

    .line 272
    sget-object v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const-string v3, "#FFFF99"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    aput v3, v2, v0

    .line 273
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const-string v2, "#FFCCCC"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    aput v2, v0, v3

    .line 274
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const-string v2, "#996699"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    aput v2, v0, v3

    .line 275
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const-string v2, "#FF6666"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x3

    aput v2, v0, v3

    .line 276
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const-string v2, "#FFFF66"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x4

    aput v2, v0, v3

    .line 277
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const-string v2, "#F44336"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x5

    aput v2, v0, v3

    .line 278
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const-string v2, "#666666"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x6

    aput v3, v0, v4

    .line 279
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const-string v3, "#CCCC00"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    aput v3, v0, v1

    .line 280
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const/16 v1, 0x8

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    .line 281
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const-string v1, "#999933"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x9

    aput v1, v0, v2

    return-void
.end method
