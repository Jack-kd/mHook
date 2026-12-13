.class public Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;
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
    name = "ClassExtendComment"
.end annotation


# instance fields
.field private final classRepository:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 52
    :cond_0
    instance-of v1, p1, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 55
    :cond_1
    check-cast p1, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;

    .line 56
    iget-object v1, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    iget-object p1, p1, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    if-ne v1, p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public hashCode()I
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public writeComment(Lcom/reandroid/dex/smali/SmaliWriter;Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lcom/reandroid/dex/smali/formatters/ClassComment$ClassExtendComment;->classRepository:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-interface {v0, p2}, Lcom/reandroid/dex/model/DexClassRepository;->getDexClass(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/model/DexClass;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 40
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexClass;->isFinal()Z

    move-result v0

    if-nez v0, :cond_0

    .line 41
    const-string v0, "extended-by:"

    .line 44
    invoke-virtual {p2}, Lcom/reandroid/dex/model/DexClass;->getExtending()Ljava/util/Iterator;

    move-result-object p2

    .line 41
    invoke-static {p1, v0, p2}, Lcom/reandroid/dex/smali/formatters/SmaliComment;->writeDeclarationComment(Lcom/reandroid/dex/smali/SmaliWriter;Ljava/lang/String;Ljava/util/Iterator;)V

    :cond_0
    return-void
.end method
