.class Lcom/reandroid/dex/data/HiddenApiFlagValueList$CompactCreator;
.super Ljava/lang/Object;
.source "HiddenApiFlagValueList.java"

# interfaces
.implements Lcom/reandroid/arsc/base/Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/data/HiddenApiFlagValueList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CompactCreator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/arsc/base/Creator<",
        "Lcom/reandroid/dex/data/HiddenApiFlagValue;",
        ">;"
    }
.end annotation


# instance fields
.field private final source:Lcom/reandroid/dex/data/HiddenApiFlagValueList;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/data/HiddenApiFlagValueList;)V
    .locals 0

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    iput-object p1, p0, Lcom/reandroid/dex/data/HiddenApiFlagValueList$CompactCreator;->source:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    return-void
.end method


# virtual methods
.method public bridge synthetic newInstance()Lcom/reandroid/arsc/base/Block;
    .locals 1

    .line 149
    invoke-virtual {p0}, Lcom/reandroid/dex/data/HiddenApiFlagValueList$CompactCreator;->newInstance()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object v0

    return-object v0
.end method

.method public newInstance()Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 2

    .line 159
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Call newInstanceAt()"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic newInstanceAt(I)Lcom/reandroid/arsc/base/Block;
    .locals 0

    .line 149
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList$CompactCreator;->newInstanceAt(I)Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p1

    return-object p1
.end method

.method public newInstanceAt(I)Lcom/reandroid/dex/data/HiddenApiFlagValue;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/reandroid/dex/data/HiddenApiFlagValueList$CompactCreator;->source:Lcom/reandroid/dex/data/HiddenApiFlagValueList;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/HiddenApiFlagValueList;->get(I)Lcom/reandroid/arsc/base/Block;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/data/HiddenApiFlagValue;

    invoke-virtual {p1}, Lcom/reandroid/dex/data/HiddenApiFlagValue;->newCompact()Lcom/reandroid/dex/data/HiddenApiFlagValue;

    move-result-object p1

    return-object p1
.end method
