.class public abstract Lcom/reandroid/dex/smali/model/SmaliDebug;
.super Lcom/reandroid/dex/smali/model/SmaliCode;
.source "SmaliDebug.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliCode;-><init>()V

    return-void
.end method

.method private searchAddress()I
    .locals 3

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebug;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 43
    :cond_0
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->indexOf(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->iterator(I)Ljava/util/Iterator;

    move-result-object v0

    .line 44
    const-class v2, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    .line 45
    invoke-static {v0, v2}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object v0

    .line 44
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    if-eqz v0, :cond_1

    .line 47
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getAddress()I

    move-result v0

    return v0

    :cond_1
    return v1
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebug;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/SmaliDirective;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public abstract getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
.end method

.method public getTargetAddress()I
    .locals 1

    .line 36
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebug;->searchAddress()I

    move-result v0

    return v0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 62
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebug;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/dex/smali/SmaliParseException;->expect(Lcom/reandroid/dex/smali/SmaliReader;Lcom/reandroid/dex/smali/SmaliDirective;)V

    return-void
.end method

.method public setTargetAddress(I)V
    .locals 0

    return-void
.end method
