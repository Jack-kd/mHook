.class public final Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;
.super Ljava/lang/Object;
.source "FloatAnimation.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/animation/FloatAnimation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0005\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J0\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u0006H\u0002\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;",
        "",
        "()V",
        "scale",
        "",
        "a",
        "",
        "b",
        "c",
        "d",
        "e",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$scale(Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;DDDDD)F
    .locals 0

    .line 33
    invoke-direct/range {p0 .. p10}, Lcom/tamsiree/rxui/animation/FloatAnimation$Companion;->scale(DDDDD)F

    move-result p0

    return p0
.end method

.method private final scale(DDDDD)F
    .locals 0

    sub-double/2addr p1, p3

    sub-double/2addr p5, p3

    div-double/2addr p1, p5

    sub-double/2addr p9, p7

    mul-double/2addr p1, p9

    add-double/2addr p1, p7

    double-to-float p1, p1

    return p1
.end method
