.class public Lcom/reandroid/dex/smali/model/SmaliCodeCatch;
.super Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;
.source "SmaliCodeCatch.java"


# instance fields
.field private type:Lcom/reandroid/dex/key/TypeKey;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeExceptionHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public appendType(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;->getType()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    const/16 v0, 0x20

    .line 47
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(C)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 1

    .line 41
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->CATCH:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object v0
.end method

.method public getType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;->type:Lcom/reandroid/dex/key/TypeKey;

    return-object v0
.end method

.method parseType(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-static {p1}, Lcom/reandroid/dex/key/TypeKey;->read(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;->setType(Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public setType(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliCodeCatch;->type:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method
