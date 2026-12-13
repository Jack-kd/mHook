.class public Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;
.super Ljava/lang/Object;
.source "ClassComment.java"

# interfaces
.implements Lcom/reandroid/dex/smali/formatters/ClassComment;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/formatters/ClassComment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ClassImplementComment"
.end annotation


# instance fields
.field private final classRepository:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    iput-object p1, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 89
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 92
    :cond_1
    check-cast p1, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;

    .line 93
    iget-object v1, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    iget-object p1, p1, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    if-ne v1, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public hashCode()I
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public writeComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassImplementComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-interface {v0, p2}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 73
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexClass;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 74
    const-string v0, "extended-by:"

    .line 77
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexClass;->getExtending()Ljava/util/Iterator;

    move-result-object v1

    .line 74
    invoke-static {p1, v0, v1}, Lcom/reandroid/dex/smali/formatters/SmaliComment;->writeDeclarationComment(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/lang/String;Ljava/util/Iterator;)V

    .line 78
    const-string v0, "implemented-by:"

    .line 81
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexClass;->getImplementations()Ljava/util/Iterator;

    move-result-object p2

    .line 78
    invoke-static {p1, v0, p2}, Lcom/reandroid/dex/smali/formatters/SmaliComment;->writeDeclarationComment(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/lang/String;Ljava/util/Iterator;)V

    :cond_0
    return-void
.end method
