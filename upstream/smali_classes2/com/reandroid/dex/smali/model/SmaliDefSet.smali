.class public abstract Lcom/reandroid/dex/smali/model/SmaliDefSet;
.super Lcom/reandroid/dex/smali/model/SmaliSet;
.source "SmaliDefSet.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/smali/model/SmaliDef;",
        ">",
        "Lcom/reandroid/dex/smali/model/SmaliSet<",
        "TT;>;",
        "Lcom/reandroid/dex/smali/SmaliRegion;"
    }
.end annotation


# instance fields
.field private defining:Lcom/reandroid/dex/key/TypeKey;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSet;-><init>()V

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

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDefSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendAllWithDoubleNewLine(Ljava/util/Iterator;)V

    return-void
.end method

.method abstract createNew()Lcom/reandroid/dex/smali/model/SmaliDef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method bridge synthetic createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/Smali;
    .locals 0

    .line 11
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliDefSet;->createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliDef;

    move-result-object p1

    return-object p1
.end method

.method createNext(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliDef;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")TT;"
        }
    .end annotation

    .line 47
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    const/4 v0, 0x0

    .line 48
    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliDirective;->parse(Lcom/reandroid/dex/smali/SmaliReader;Z)Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object p1

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDefSet;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 52
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDefSet;->createNew()Lcom/reandroid/dex/smali/model/SmaliDef;

    move-result-object p1

    return-object p1
.end method

.method public getDefining()Lcom/reandroid/dex/key/TypeKey;
    .locals 2

    .line 21
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliDefSet;->defining:Lcom/reandroid/dex/key/TypeKey;

    if-nez v0, :cond_0

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDefSet;->getSmaliClass()Lcom/reandroid/dex/smali/model/SmaliClass;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 25
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/SmaliClass;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getSmaliClass()Lcom/reandroid/dex/smali/model/SmaliClass;
    .locals 1

    .line 37
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliClass;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliDefSet;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliClass;

    return-object v0
.end method

.method public setDefining(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliDefSet;->defining:Lcom/reandroid/dex/key/TypeKey;

    return-void
.end method
