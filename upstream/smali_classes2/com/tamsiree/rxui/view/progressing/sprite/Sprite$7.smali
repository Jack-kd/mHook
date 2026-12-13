.class final Lcom/tamsiree/rxui/view/progressing/sprite/Sprite$7;
.super Landroid/util/FloatProperty;
.source "Sprite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/FloatProperty<",
        "Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 96
    invoke-direct {p0, p1}, Landroid/util/FloatProperty;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public get(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)Ljava/lang/Float;
    .locals 0

    .line 104
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->getTranslateYPercentage()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 96
    check-cast p1, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite$7;->get(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)Ljava/lang/Float;

    move-result-object p1

    return-object p1
.end method

.method public setValue(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;F)V
    .locals 0

    .line 99
    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setTranslateYPercentage(F)V

    return-void
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;F)V
    .locals 0

    .line 96
    check-cast p1, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite$7;->setValue(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;F)V

    return-void
.end method
