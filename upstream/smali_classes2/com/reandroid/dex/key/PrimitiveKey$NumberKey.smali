.class public abstract Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.super Lcom/reandroid/dex/key/PrimitiveKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "NumberKey"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract asObject()Ljava/lang/Number;
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 1

    .line 95
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;->asObject()Ljava/lang/Number;

    move-result-object v0

    return-object v0
.end method

.method public isNumber()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 111
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;->asObject()Ljava/lang/Number;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
