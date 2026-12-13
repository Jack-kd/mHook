.class final Lcom/tamsiree/rxui/view/progressing/sprite/Sprite$5;
.super Landroid/util/IntProperty;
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
        "Landroid/util/IntProperty<",
        "Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Landroid/util/IntProperty;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public get(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)Ljava/lang/Integer;
    .locals 0

    .line 82
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->getTranslateY()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 74
    check-cast p1, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite$5;->get(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public setValue(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;I)V
    .locals 0

    .line 77
    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;->setTranslateY(I)V

    return-void
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;I)V
    .locals 0

    .line 74
    check-cast p1, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/progressing/sprite/Sprite$5;->setValue(Lcom/tamsiree/rxui/view/progressing/sprite/Sprite;I)V

    return-void
.end method
