.class public Lcom/reandroid/dex/model/DexCatch;
.super Lcom/reandroid/dex/model/DexCode;
.source "DexCatch.java"


# instance fields
.field private final dexTry:Lcom/reandroid/dex/model/DexTry;

.field private final exceptionHandler:Lcom/reandroid/dex/ins/ExceptionHandler;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexTry;Lcom/reandroid/dex/ins/ExceptionHandler;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexCode;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/reandroid/dex/model/DexCatch;->dexTry:Lcom/reandroid/dex/model/DexTry;

    .line 34
    iput-object p2, p0, Lcom/reandroid/dex/model/DexCatch;->exceptionHandler:Lcom/reandroid/dex/ins/ExceptionHandler;

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getHandlerLabel()Lcom/reandroid/dex/ins/ExceptionLabel;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/reandroid/dex/ins/ExceptionLabel;->appendLabelName(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public getCatchAddress()I
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getCatchAddress()I

    move-result v0

    return v0
.end method

.method public getCaughtInstruction()Lcom/reandroid/dex/model/DexInstruction;
    .locals 2

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getCatchAddress()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/model/DexMethod;->getInstructionAt(I)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object v0

    return-object v0
.end method

.method public getDexMethod()Lcom/reandroid/dex/model/DexMethod;
    .locals 1

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getDexTry()Lcom/reandroid/dex/model/DexTry;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexTry;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    return-object v0
.end method

.method public getDexTry()Lcom/reandroid/dex/model/DexTry;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/reandroid/dex/model/DexCatch;->dexTry:Lcom/reandroid/dex/model/DexTry;

    return-object v0
.end method

.method public getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/reandroid/dex/model/DexCatch;->exceptionHandler:Lcom/reandroid/dex/ins/ExceptionHandler;

    return-object v0
.end method

.method public getKey()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    return-object v0
.end method

.method public isCatchAll()Z
    .locals 1

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    instance-of v0, v0, Lcom/reandroid/dex/ins/CatchAllHandler;

    return v0
.end method

.method public isRemoved()Z
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getDexMethod()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->isRemoved()Z

    move-result v0

    if-nez v0, :cond_1

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->isRemoved()Z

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

.method public removeSelf()V
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->removeSelf()V

    return-void
.end method

.method public setCatchAddress(I)V
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->setCatchAddress(I)V

    return-void
.end method

.method public setKey(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->setKey(Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public traps(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getExceptionHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/ExceptionHandler;->traps(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result p1

    return p1
.end method

.method public uses(Lcom/reandroid/dex/key/Key;)Z
    .locals 1

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexCatch;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/TypeKey;->uses(Lcom/reandroid/dex/key/Key;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
