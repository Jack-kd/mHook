.class public Lcom/tamsiree/rxui/view/progressing/style/FadingCircle;
.super Lcom/tamsiree/rxui/view/progressing/sprite/CircleLayoutContainer;
.source "FadingCircle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/progressing/style/FadingCircle$Dot;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progressing/sprite/CircleLayoutContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateChild()[Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
    .locals 5

    const/16 v0, 0xc

    .line 18
    new-array v1, v0, [Lcom/tamsiree/rxui/view/progressing/style/FadingCircle$Dot;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 20
    new-instance v3, Lcom/tamsiree/rxui/view/progressing/style/FadingCircle$Dot;

    invoke-direct {v3, p0}, Lcom/tamsiree/rxui/view/progressing/style/FadingCircle$Dot;-><init>(Lcom/tamsiree/rxui/view/progressing/style/FadingCircle;)V

    aput-object v3, v1, v2

    mul-int/lit8 v4, v2, 0x64

    add-int/lit16 v4, v4, -0x4b0

    .line 21
    invoke-virtual {v3, v4}, Lcom/tamsiree/rxui/view/progressing/style/FadingCircle$Dot;->setAnimationDelay(I)Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
