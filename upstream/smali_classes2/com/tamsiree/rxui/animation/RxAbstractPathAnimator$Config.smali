.class public final Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;
.super Ljava/lang/Object;
.source "RxAbstractPathAnimator.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Config"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u001b\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB\u0005\u00a2\u0006\u0002\u0010\u0002R\u0012\u0010\u0003\u001a\u00020\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0005\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007\"\u0004\u0008\u000c\u0010\tR\u001a\u0010\r\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u0007\"\u0004\u0008\u000f\u0010\tR\u0012\u0010\u0010\u001a\u00020\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0011\u001a\u00020\u00048\u0006@\u0006X\u0087\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0007\"\u0004\u0008\u0014\u0010\tR\u001a\u0010\u0015\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0007\"\u0004\u0008\u0017\u0010\tR\u001a\u0010\u0018\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u0007\"\u0004\u0008\u001a\u0010\tR\u001a\u0010\u001b\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u0007\"\u0004\u0008\u001d\u0010\t\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;",
        "",
        "()V",
        "animDuration",
        "",
        "animLength",
        "getAnimLength",
        "()I",
        "setAnimLength",
        "(I)V",
        "animLengthRand",
        "getAnimLengthRand",
        "setAnimLengthRand",
        "bezierFactor",
        "getBezierFactor",
        "setBezierFactor",
        "heartHeight",
        "heartWidth",
        "initX",
        "getInitX",
        "setInitX",
        "initY",
        "getInitY",
        "setInitY",
        "xPointFactor",
        "getXPointFactor",
        "setXPointFactor",
        "xRand",
        "getXRand",
        "setXRand",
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
.field public static final Companion:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;


# instance fields
.field public animDuration:I

.field private animLength:I

.field private animLengthRand:I

.field private bezierFactor:I

.field public heartHeight:I

.field public heartWidth:I

.field private initX:I

.field private initY:I

.field private xPointFactor:I

.field private xRand:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->Companion:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final fromTypeArray(Landroid/content/res/TypedArray;)Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->Companion:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config$Companion;->fromTypeArray(Landroid/content/res/TypedArray;)Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getAnimLength()I
    .locals 1

    .line 63
    iget v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->animLength:I

    return v0
.end method

.method public final getAnimLengthRand()I
    .locals 1

    .line 60
    iget v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->animLengthRand:I

    return v0
.end method

.method public final getBezierFactor()I
    .locals 1

    .line 61
    iget v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->bezierFactor:I

    return v0
.end method

.method public final getInitX()I
    .locals 1

    .line 57
    iget v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->initX:I

    return v0
.end method

.method public final getInitY()I
    .locals 1

    .line 58
    iget v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->initY:I

    return v0
.end method

.method public final getXPointFactor()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->xPointFactor:I

    return v0
.end method

.method public final getXRand()I
    .locals 1

    .line 59
    iget v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->xRand:I

    return v0
.end method

.method public final setAnimLength(I)V
    .locals 0

    .line 63
    iput p1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->animLength:I

    return-void
.end method

.method public final setAnimLengthRand(I)V
    .locals 0

    .line 60
    iput p1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->animLengthRand:I

    return-void
.end method

.method public final setBezierFactor(I)V
    .locals 0

    .line 61
    iput p1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->bezierFactor:I

    return-void
.end method

.method public final setInitX(I)V
    .locals 0

    .line 57
    iput p1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->initX:I

    return-void
.end method

.method public final setInitY(I)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->initY:I

    return-void
.end method

.method public final setXPointFactor(I)V
    .locals 0

    .line 62
    iput p1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->xPointFactor:I

    return-void
.end method

.method public final setXRand(I)V
    .locals 0

    .line 59
    iput p1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->xRand:I

    return-void
.end method
