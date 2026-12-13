.class public final Lcom/tamsiree/rxui/animation/FloatAnimation;
.super Landroid/view/animation/Animation;
.source "FloatAnimation.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\'\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\tJ\u0018\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u0013H\u0014R\u000e\u0010\n\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/tamsiree/rxui/animation/FloatAnimation;",
        "Landroid/view/animation/Animation;",
        "path",
        "Landroid/graphics/Path;",
        "rotation",
        "",
        "parent",
        "Landroid/view/View;",
        "child",
        "(Landroid/graphics/Path;FLandroid/view/View;Landroid/view/View;)V",
        "mDistance",
        "mPm",
        "Landroid/graphics/PathMeasure;",
        "mRotation",
        "mView",
        "applyTransformation",
        "",
        "factor",
        "transformation",
        "Landroid/view/animation/Transformation;",
        "Companion",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;


# instance fields
.field private final mDistance:F

.field private final mPm:Landroid/graphics/PathMeasure;

.field private final mRotation:F

.field private final mView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxui/animation/FloatAnimation;->Companion:Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Path;FLandroid/view/View;Landroid/view/View;)V
    .locals 2

    const-string v0, "parent"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "child"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    .line 14
    new-instance v0, Landroid/graphics/PathMeasure;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V

    iput-object v0, p0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mPm:Landroid/graphics/PathMeasure;

    .line 40
    invoke-virtual {v0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mDistance:F

    .line 41
    iput-object p4, p0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mView:Landroid/view/View;

    .line 42
    iput p2, p0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mRotation:F

    const/4 p1, 0x2

    const/4 p2, 0x0

    .line 43
    invoke-virtual {p3, p1, p2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method protected applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "transformation"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-virtual {v2}, Landroid/view/animation/Transformation;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    .line 20
    iget-object v4, v0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mPm:Landroid/graphics/PathMeasure;

    iget v5, v0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mDistance:F

    mul-float/2addr v5, v1

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v3, v6}, Landroid/graphics/PathMeasure;->getMatrix(FLandroid/graphics/Matrix;I)Z

    .line 21
    iget-object v3, v0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mView:Landroid/view/View;

    iget v4, v0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mRotation:F

    mul-float/2addr v4, v1

    invoke-virtual {v3, v4}, Landroid/view/View;->setRotation(F)V

    const v3, 0x453b8000    # 3000.0f

    mul-float/2addr v3, v1

    const/high16 v4, 0x43480000    # 200.0f

    cmpg-float v4, v3, v4

    const/high16 v5, 0x3f800000    # 1.0f

    if-gez v4, :cond_0

    .line 24
    sget-object v6, Lcom/tamsiree/rxui/animation/FloatAnimation;->Companion:Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;

    float-to-double v7, v1

    const-wide v13, 0x3fc99999a0000000L    # 0.20000000298023224

    const-wide v15, 0x3ff19999a0000000L    # 1.100000023841858

    const-wide/16 v9, 0x0

    const-wide v11, 0x3fb1111120000000L    # 0.06666667014360428

    invoke-static/range {v6 .. v16}, Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;->access$scale(Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;DDDDD)F

    move-result v3

    goto :goto_0

    :cond_0
    const/high16 v4, 0x43960000    # 300.0f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1

    .line 26
    sget-object v6, Lcom/tamsiree/rxui/animation/FloatAnimation;->Companion:Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;

    float-to-double v7, v1

    const-wide v13, 0x3ff19999a0000000L    # 1.100000023841858

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    const-wide v9, 0x3fb1111120000000L    # 0.06666667014360428

    const-wide v11, 0x3fb99999a0000000L    # 0.10000000149011612

    invoke-static/range {v6 .. v16}, Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;->access$scale(Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;DDDDD)F

    move-result v3

    goto :goto_0

    :cond_1
    move v3, v5

    .line 28
    :goto_0
    iget-object v4, v0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mView:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setScaleX(F)V

    .line 29
    iget-object v4, v0, Lcom/tamsiree/rxui/animation/FloatAnimation;->mView:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setScaleY(F)V

    sub-float/2addr v5, v1

    .line 30
    invoke-virtual {v2, v5}, Landroid/view/animation/Transformation;->setAlpha(F)V

    return-void
.end method
