.class public final Lcom/tamsiree/rxkit/TBlurTool;
.super Ljava/lang/Object;
.source "TBlurTool.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTBlurTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TBlurTool.kt\ncom/tamsiree/rxkit/TBlurTool\n*L\n1#1,376:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\"\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u0004H\u0007J,\u0010\u000f\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u00042\u0006\u0010\u000e\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u0012\u001a\u00020\u0013H\u0007J\u0018\u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u000c\u001a\u00020\rH\u0007J \u0010\u0014\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0004H\u0007J\u001a\u0010\u0017\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0004H\u0007J\"\u0010\u0018\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u00062\u0006\u0010\u0012\u001a\u00020\u0013H\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/TBlurTool;",
        "",
        "()V",
        "BLUR_RADIUS",
        "",
        "SCALED_HEIGHT",
        "",
        "SCALED_WIDTH",
        "blur",
        "",
        "imageView",
        "Landroid/widget/ImageView;",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "radius",
        "fastBlur",
        "src",
        "scale",
        "recycle",
        "",
        "getBlurBitmap",
        "context",
        "Landroid/content/Context;",
        "renderScriptBlur",
        "stackBlur",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field private static final BLUR_RADIUS:F = 20.0f

.field public static final INSTANCE:Lcom/tamsiree/rxkit/TBlurTool;

.field private static final SCALED_HEIGHT:I = 0x64

.field private static final SCALED_WIDTH:I = 0x64


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    new-instance v0, Lcom/tamsiree/rxkit/TBlurTool;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/TBlurTool;-><init>()V

    sput-object v0, Lcom/tamsiree/rxkit/TBlurTool;->INSTANCE:Lcom/tamsiree/rxkit/TBlurTool;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final blur(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/tamsiree/rxkit/TBlurTool;->blur$default(Landroid/widget/ImageView;Landroid/graphics/Bitmap;FILjava/lang/Object;)V

    return-void
.end method

.method public static final blur(Landroid/widget/ImageView;Landroid/graphics/Bitmap;F)V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "imageView"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "imageView.context"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, p1, p2}, Lcom/tamsiree/rxkit/TBlurTool;->getBlurBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic blur$default(Landroid/widget/ImageView;Landroid/graphics/Bitmap;FILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_0

    const/high16 p2, 0x41a00000    # 20.0f

    .line 32
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/tamsiree/rxkit/TBlurTool;->blur(Landroid/widget/ImageView;Landroid/graphics/Bitmap;F)V

    return-void
.end method

.method public static final fastBlur(Landroid/graphics/Bitmap;FF)Landroid/graphics/Bitmap;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/16 v4, 0x8

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-static/range {v0 .. v5}, Lcom/tamsiree/rxkit/TBlurTool;->fastBlur$default(Landroid/graphics/Bitmap;FFZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static final fastBlur(Landroid/graphics/Bitmap;FFZ)Landroid/graphics/Bitmap;
    .locals 9
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "src"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxImageTool;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 94
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 95
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v3, v0

    mul-float/2addr v3, p1

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    float-to-int v3, v3

    int-to-float v5, v2

    mul-float/2addr v5, p1

    add-float/2addr v5, v4

    float-to-int v4, v5

    if-eqz v3, :cond_7

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    .line 101
    invoke-static {p0, v3, v4, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 102
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 103
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5}, Landroid/graphics/Canvas;-><init>()V

    .line 104
    new-instance v6, Landroid/graphics/PorterDuffColorFilter;

    const/4 v7, 0x0

    .line 105
    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    .line 104
    invoke-direct {v6, v7, v8}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    .line 106
    check-cast v6, Landroid/graphics/ColorFilter;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 107
    invoke-virtual {v5, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    if-nez v3, :cond_2

    .line 108
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    const/4 v6, 0x0

    invoke-virtual {v5, v3, v6, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 109
    invoke-static {v3, p2}, Lcom/tamsiree/rxkit/TBlurTool;->renderScriptBlur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v3

    if-nez p1, :cond_3

    return-object p2

    :cond_3
    if-nez p2, :cond_4

    .line 113
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_4
    invoke-static {p2, v0, v2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 114
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_5

    .line 115
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_5
    if-eqz p3, :cond_6

    .line 117
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_6

    .line 118
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_6
    return-object p1

    :cond_7
    :goto_0
    return-object v1
.end method

.method public static synthetic fastBlur$default(Landroid/graphics/Bitmap;FFZILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 0

    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 90
    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/tamsiree/rxkit/TBlurTool;->fastBlur(Landroid/graphics/Bitmap;FFZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static final getBlurBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v0, 0x41a00000    # 20.0f

    .line 38
    invoke-static {p0, p1, v0}, Lcom/tamsiree/rxkit/TBlurTool;->getBlurBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static final getBlurBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bitmap"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x64

    const/4 v1, 0x0

    .line 52
    invoke-static {p1, v0, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 54
    invoke-static {p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 57
    invoke-static {p0}, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;

    move-result-object p0

    .line 59
    invoke-static {p0}, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/renderscript/ScriptIntrinsicBlur;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicBlur;

    move-result-object v1

    .line 63
    invoke-static {p0, p1}, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;)Landroid/renderscript/Allocation;

    move-result-object p1

    .line 64
    invoke-static {p0, v0}, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;)Landroid/renderscript/Allocation;

    move-result-object p0

    .line 67
    invoke-virtual {v1, p2}, Landroid/renderscript/ScriptIntrinsicBlur;->setRadius(F)V

    .line 69
    invoke-virtual {v1, p1}, Landroid/renderscript/ScriptIntrinsicBlur;->setInput(Landroid/renderscript/Allocation;)V

    .line 71
    invoke-virtual {v1, p0}, Landroid/renderscript/ScriptIntrinsicBlur;->forEach(Landroid/renderscript/Allocation;)V

    .line 74
    invoke-virtual {p0, v0}, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V

    .line 75
    const-string p0, "outputBitmap"

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public static final renderScriptBlur(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .locals 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "src"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxImageTool;->isEmptyBitmap(Landroid/graphics/Bitmap;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 137
    :cond_0
    move-object v0, v1

    check-cast v0, Landroid/renderscript/RenderScript;

    .line 139
    :try_start_0
    invoke-static {}, Lcom/tamsiree/rxkit/RxTool;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;

    move-result-object v1

    .line 140
    const-string v0, "rs"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/renderscript/RenderScript$RSMessageHandler;

    invoke-direct {v0}, Landroid/renderscript/RenderScript$RSMessageHandler;-><init>()V

    invoke-virtual {v1, v0}, Landroid/renderscript/RenderScript;->setMessageHandler(Landroid/renderscript/RenderScript$RSMessageHandler;)V

    .line 141
    sget-object v0, Landroid/renderscript/Allocation$MipmapControl;->MIPMAP_NONE:Landroid/renderscript/Allocation$MipmapControl;

    const/4 v2, 0x1

    invoke-static {v1, p0, v0, v2}, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;Landroid/renderscript/Allocation$MipmapControl;I)Landroid/renderscript/Allocation;

    move-result-object v0

    .line 142
    const-string v2, "input"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/renderscript/Allocation;->getType()Landroid/renderscript/Type;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;)Landroid/renderscript/Allocation;

    move-result-object v2

    .line 143
    invoke-static {v1}, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/renderscript/ScriptIntrinsicBlur;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicBlur;

    move-result-object v3

    const/16 v4, 0x19

    int-to-float v4, v4

    cmpl-float v4, p1, v4

    if-lez v4, :cond_1

    const/high16 p1, 0x41c80000    # 25.0f

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    int-to-float v4, v4

    cmpg-float v4, p1, v4

    if-gtz v4, :cond_2

    const/high16 p1, 0x3f800000    # 1.0f

    .line 149
    :cond_2
    :goto_0
    invoke-virtual {v3, v0}, Landroid/renderscript/ScriptIntrinsicBlur;->setInput(Landroid/renderscript/Allocation;)V

    .line 150
    invoke-virtual {v3, p1}, Landroid/renderscript/ScriptIntrinsicBlur;->setRadius(F)V

    .line 151
    invoke-virtual {v3, v2}, Landroid/renderscript/ScriptIntrinsicBlur;->forEach(Landroid/renderscript/Allocation;)V

    .line 152
    invoke-virtual {v2, p0}, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 154
    invoke-virtual {v1}, Landroid/renderscript/RenderScript;->destroy()V

    return-object p0

    :catchall_0
    move-exception p0

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/renderscript/RenderScript;->destroy()V

    :cond_3
    throw p0
.end method

.method public static final stackBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    .locals 36
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    const-string v2, "src"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x1

    if-eqz p2, :cond_0

    goto :goto_0

    .line 172
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v3, "src.copy(src.config, true)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    move-object v4, v0

    if-ge v1, v2, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 177
    :cond_1
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    .line 178
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    mul-int v0, v7, v11

    .line 179
    new-array v5, v0, [I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move v10, v7

    .line 180
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    add-int/lit8 v3, v7, -0x1

    add-int/lit8 v6, v11, -0x1

    add-int v8, v1, v1

    add-int/lit8 v9, v8, 0x1

    .line 185
    new-array v10, v0, [I

    .line 186
    new-array v12, v0, [I

    .line 187
    new-array v0, v0, [I

    .line 198
    invoke-static {v7, v11}, Ljava/lang/Math;->max(II)I

    move-result v13

    new-array v13, v13, [I

    const/4 v14, 0x2

    add-int/2addr v8, v14

    shr-int/2addr v8, v2

    mul-int/2addr v8, v8

    mul-int/lit16 v15, v8, 0x100

    move/from16 v16, v2

    .line 201
    new-array v2, v15, [I

    move/from16 p0, v14

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v15, :cond_2

    .line 204
    div-int v17, v14, v8

    aput v17, v2, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 209
    :cond_2
    new-array v8, v9, [[I

    const/4 v14, 0x0

    :goto_2
    if-ge v14, v9, :cond_3

    const/4 v15, 0x3

    new-array v15, v15, [I

    aput-object v15, v8, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    :cond_3
    check-cast v8, [[I

    add-int/lit8 v14, v1, 0x1

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_3
    if-ge v15, v11, :cond_8

    move-object/from16 v19, v0

    neg-int v0, v1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    :goto_4
    const v29, 0xff00

    const/high16 v30, 0xff0000

    if-gt v0, v1, :cond_5

    move-object/from16 v31, v2

    move-object/from16 v32, v4

    const/4 v2, 0x0

    .line 234
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int v4, v17, v4

    aget v4, v5, v4

    add-int v33, v0, v1

    .line 235
    aget-object v33, v8, v33

    and-int v30, v4, v30

    shr-int/lit8 v30, v30, 0x10

    .line 236
    aput v30, v33, v2

    and-int v29, v4, v29

    shr-int/lit8 v29, v29, 0x8

    .line 237
    aput v29, v33, v16

    and-int/lit16 v4, v4, 0xff

    .line 238
    aput v4, v33, p0

    .line 239
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v4

    sub-int v4, v14, v4

    .line 240
    aget v29, v33, v2

    mul-int v2, v29, v4

    add-int v28, v28, v2

    .line 241
    aget v2, v33, v16

    mul-int v30, v2, v4

    add-int v20, v20, v30

    .line 242
    aget v30, v33, p0

    mul-int v4, v4, v30

    add-int v21, v21, v4

    if-lez v0, :cond_4

    add-int v25, v25, v29

    add-int v26, v26, v2

    add-int v27, v27, v30

    goto :goto_5

    :cond_4
    add-int v22, v22, v29

    add-int v23, v23, v2

    add-int v24, v24, v30

    :goto_5
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v2, v31

    move-object/from16 v4, v32

    goto :goto_4

    :cond_5
    move-object/from16 v31, v2

    move-object/from16 v32, v4

    move v2, v1

    const/4 v0, 0x0

    :goto_6
    if-ge v0, v7, :cond_7

    .line 257
    aget v4, v31, v28

    aput v4, v10, v17

    .line 258
    aget v4, v31, v20

    aput v4, v12, v17

    .line 259
    aget v4, v31, v21

    aput v4, v19, v17

    sub-int v28, v28, v22

    sub-int v20, v20, v23

    sub-int v21, v21, v24

    sub-int v4, v2, v1

    add-int/2addr v4, v9

    .line 264
    rem-int/2addr v4, v9

    aget-object v4, v8, v4

    const/16 v33, 0x0

    .line 265
    aget v34, v4, v33

    sub-int v22, v22, v34

    .line 266
    aget v33, v4, v16

    sub-int v23, v23, v33

    .line 267
    aget v33, v4, p0

    sub-int v24, v24, v33

    if-nez v15, :cond_6

    add-int v33, v0, v1

    move/from16 v34, v0

    add-int/lit8 v0, v33, 0x1

    .line 269
    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    aput v0, v13, v34

    goto :goto_7

    :cond_6
    move/from16 v34, v0

    .line 271
    :goto_7
    aget v0, v13, v34

    add-int v0, v18, v0

    aget v0, v5, v0

    and-int v33, v0, v30

    shr-int/lit8 v33, v33, 0x10

    const/16 v35, 0x0

    .line 272
    aput v33, v4, v35

    and-int v35, v0, v29

    shr-int/lit8 v35, v35, 0x8

    .line 273
    aput v35, v4, v16

    and-int/lit16 v0, v0, 0xff

    .line 274
    aput v0, v4, p0

    add-int v25, v25, v33

    add-int v26, v26, v35

    add-int v27, v27, v0

    add-int v28, v28, v25

    add-int v20, v20, v26

    add-int v21, v21, v27

    add-int/lit8 v2, v2, 0x1

    .line 281
    rem-int/2addr v2, v9

    .line 282
    rem-int v0, v2, v9

    aget-object v0, v8, v0

    const/16 v33, 0x0

    .line 283
    aget v4, v0, v33

    add-int v22, v22, v4

    .line 284
    aget v33, v0, v16

    add-int v23, v23, v33

    .line 285
    aget v0, v0, p0

    add-int v24, v24, v0

    sub-int v25, v25, v4

    sub-int v26, v26, v33

    sub-int v27, v27, v0

    add-int/lit8 v17, v17, 0x1

    add-int/lit8 v0, v34, 0x1

    goto :goto_6

    :cond_7
    add-int v18, v18, v7

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v19

    move-object/from16 v2, v31

    move-object/from16 v4, v32

    goto/16 :goto_3

    :cond_8
    move-object/from16 v19, v0

    move-object/from16 v31, v2

    move-object/from16 v32, v4

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v7, :cond_e

    neg-int v0, v1

    mul-int v3, v0, v7

    move/from16 v24, v2

    move v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    :goto_9
    if-gt v0, v1, :cond_b

    const/4 v1, 0x0

    .line 309
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v25

    add-int v25, v25, v24

    add-int v26, v0, p1

    .line 310
    aget-object v26, v8, v26

    .line 311
    aget v27, v10, v25

    aput v27, v26, v1

    .line 312
    aget v1, v12, v25

    aput v1, v26, v16

    .line 313
    aget v1, v19, v25

    aput v1, v26, p0

    .line 314
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sub-int v1, v14, v1

    .line 315
    aget v27, v10, v25

    mul-int v27, v27, v1

    add-int v23, v23, v27

    .line 316
    aget v27, v12, v25

    mul-int v27, v27, v1

    add-int v3, v3, v27

    .line 317
    aget v25, v19, v25

    mul-int v25, v25, v1

    add-int v4, v4, v25

    if-lez v0, :cond_9

    const/16 v33, 0x0

    .line 319
    aget v1, v26, v33

    add-int v20, v20, v1

    .line 320
    aget v1, v26, v16

    add-int v21, v21, v1

    .line 321
    aget v1, v26, p0

    add-int v22, v22, v1

    goto :goto_a

    :cond_9
    const/16 v33, 0x0

    .line 323
    aget v1, v26, v33

    add-int/2addr v15, v1

    .line 324
    aget v1, v26, v16

    add-int v17, v17, v1

    .line 325
    aget v1, v26, p0

    add-int v18, v18, v1

    :goto_a
    if-ge v0, v6, :cond_a

    add-int/2addr v2, v7

    :cond_a
    add-int/lit8 v0, v0, 0x1

    move/from16 v1, p1

    goto :goto_9

    :cond_b
    move/from16 v0, v23

    move/from16 v1, v24

    const/4 v2, 0x0

    move/from16 v23, p1

    :goto_b
    if-ge v2, v11, :cond_d

    const/high16 v25, -0x1000000

    .line 338
    aget v26, v5, v1

    and-int v25, v26, v25

    aget v26, v31, v0

    shl-int/lit8 v26, v26, 0x10

    or-int v25, v25, v26

    aget v26, v31, v3

    shl-int/lit8 v26, v26, 0x8

    or-int v25, v25, v26

    aget v26, v31, v4

    or-int v25, v25, v26

    aput v25, v5, v1

    sub-int/2addr v0, v15

    sub-int v3, v3, v17

    sub-int v4, v4, v18

    sub-int v25, v23, p1

    add-int v25, v25, v9

    .line 343
    rem-int v25, v25, v9

    aget-object v25, v8, v25

    const/16 v33, 0x0

    .line 344
    aget v26, v25, v33

    sub-int v15, v15, v26

    .line 345
    aget v26, v25, v16

    sub-int v17, v17, v26

    .line 346
    aget v26, v25, p0

    sub-int v18, v18, v26

    move/from16 v26, v0

    if-nez v24, :cond_c

    add-int v0, v2, v14

    .line 348
    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    mul-int/2addr v0, v7

    aput v0, v13, v2

    .line 350
    :cond_c
    aget v0, v13, v2

    add-int v0, v24, v0

    .line 351
    aget v27, v10, v0

    const/16 v33, 0x0

    aput v27, v25, v33

    .line 352
    aget v28, v12, v0

    aput v28, v25, v16

    .line 353
    aget v0, v19, v0

    aput v0, v25, p0

    add-int v20, v20, v27

    add-int v21, v21, v28

    add-int v22, v22, v0

    add-int v0, v26, v20

    add-int v3, v3, v21

    add-int v4, v4, v22

    add-int/lit8 v23, v23, 0x1

    .line 360
    rem-int v23, v23, v9

    .line 361
    aget-object v25, v8, v23

    const/16 v33, 0x0

    .line 362
    aget v26, v25, v33

    add-int v15, v15, v26

    .line 363
    aget v27, v25, v16

    add-int v17, v17, v27

    .line 364
    aget v25, v25, p0

    add-int v18, v18, v25

    sub-int v20, v20, v26

    sub-int v21, v21, v27

    sub-int v22, v22, v25

    add-int/2addr v1, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_d
    const/16 v33, 0x0

    add-int/lit8 v2, v24, 0x1

    move/from16 v1, p1

    goto/16 :goto_8

    :cond_e
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move v10, v7

    move-object/from16 v4, v32

    .line 373
    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v4
.end method
