.class public Lcom/reandroid/dex/smali/SmaliValidateException;
.super Ljava/io/IOException;
.source "SmaliValidateException.java"


# instance fields
.field private final smali:Lcom/reandroid/dex/smali/model/Smali;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/dex/smali/model/Smali;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 30
    iput-object p2, p0, Lcom/reandroid/dex/smali/SmaliValidateException;->smali:Lcom/reandroid/dex/smali/model/Smali;

    return-void
.end method


# virtual methods
.method public getMessage()Ljava/lang/String;
    .locals 3

    .line 35
    invoke-super {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 36
    iget-object v1, p0, Lcom/reandroid/dex/smali/SmaliValidateException;->smali:Lcom/reandroid/dex/smali/model/Smali;

    if-nez v1, :cond_0

    goto :goto_1

    .line 40
    :cond_0
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/Smali;->getOrigin()Lcom/reandroid/common/Origin;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 45
    :cond_1
    instance-of v2, v1, Lcom/reandroid/dex/smali/model/SmaliDef;

    if-eqz v2, :cond_2

    goto :goto_0

    .line 48
    :cond_2
    const-class v2, Lcom/reandroid/dex/smali/model/SmaliDef;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/smali/model/Smali;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_3

    :goto_1
    return-object v0

    .line 53
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/Smali;->toDebugString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
