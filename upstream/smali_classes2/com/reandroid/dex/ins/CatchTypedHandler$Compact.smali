.class Lcom/reandroid/dex/ins/CatchTypedHandler$Compact;
.super Lcom/reandroid/dex/ins/CatchTypedHandler;
.source "CatchTypedHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/ins/CatchTypedHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Compact"
.end annotation


# instance fields
.field private final catchTypedHandler:Lcom/reandroid/dex/ins/CatchTypedHandler;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/ins/CatchTypedHandler;)V
    .locals 1

    const/4 v0, 0x0

    .line 105
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/CatchTypedHandler;-><init>(Lcom/reandroid/dex/reference/Ule128IdItemReference;)V

    .line 106
    iput-object p1, p0, Lcom/reandroid/dex/ins/CatchTypedHandler$Compact;->catchTypedHandler:Lcom/reandroid/dex/ins/CatchTypedHandler;

    return-void
.end method


# virtual methods
.method getCatchAddressUle128()Lcom/reandroid/dex/base/Ule128Item;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/reandroid/dex/ins/CatchTypedHandler$Compact;->catchTypedHandler:Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->getCatchAddressUle128()Lcom/reandroid/dex/base/Ule128Item;

    move-result-object v0

    return-object v0
.end method

.method getTypeUle128()Lcom/reandroid/dex/reference/Ule128IdItemReference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/reference/Ule128IdItemReference<",
            "Lcom/reandroid/dex/id/TypeId;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lcom/reandroid/dex/ins/CatchTypedHandler$Compact;->catchTypedHandler:Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->getTypeUle128()Lcom/reandroid/dex/reference/Ule128IdItemReference;

    move-result-object v0

    return-object v0
.end method

.method public isRemoved()Z
    .locals 1

    .line 111
    invoke-super {p0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/dex/ins/CatchTypedHandler$Compact;->catchTypedHandler:Lcom/reandroid/dex/ins/CatchTypedHandler;

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/CatchTypedHandler;->isRemoved()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public merge(Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 0

    return-void
.end method
