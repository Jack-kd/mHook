.class public Lcom/reandroid/dex/smali/fix/SmaliGotoFix;
.super Ljava/lang/Object;
.source "SmaliGotoFix.java"


# instance fields
.field private final smaliMethod:Lcom/reandroid/dex/smali/model/SmaliMethod;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/smali/model/SmaliMethod;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/reandroid/dex/smali/fix/SmaliGotoFix;->smaliMethod:Lcom/reandroid/dex/smali/model/SmaliMethod;

    return-void
.end method

.method private fix(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Z
    .locals 1

    .line 54
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/fix/SmaliGotoFix;->getReplacement(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 56
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->replaceOpcode(Lcom/reandroid/dex/ins/Opcode;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private getReplacement(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Lcom/reandroid/dex/ins/Opcode;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/model/SmaliInstruction;",
            ")",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 62
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getDataAsLong()J

    move-result-wide v0

    const-wide/16 v2, -0x80

    cmp-long p1, v0, v2

    if-ltz p1, :cond_1

    const-wide/16 v2, 0x7f

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return-object p1

    .line 65
    :cond_1
    :goto_0
    sget-object p1, Lcom/reandroid/dex/ins/Opcode;->GOTO_16:Lcom/reandroid/dex/ins/Opcode;

    const-wide/16 v2, -0x8000

    cmp-long v2, v0, v2

    if-ltz v2, :cond_3

    const-wide/16 v2, 0x7fff

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    goto :goto_1

    :cond_2
    return-object p1

    .line 67
    :cond_3
    :goto_1
    sget-object p1, Lcom/reandroid/dex/ins/Opcode;->GOTO_32:Lcom/reandroid/dex/ins/Opcode;

    return-object p1
.end method

.method static synthetic lambda$apply$0(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Z
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object p0

    .line 38
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->GOTO:Lcom/reandroid/dex/ins/Opcode;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->GOTO_16:Lcom/reandroid/dex/ins/Opcode;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public apply()V
    .locals 3

    .line 35
    iget-object v0, p0, Lcom/reandroid/dex/smali/fix/SmaliGotoFix;->smaliMethod:Lcom/reandroid/dex/smali/model/SmaliMethod;

    .line 36
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object v0

    new-instance v1, Lcom/reandroid/dex/smali/fix/SmaliGotoFix$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/reandroid/dex/smali/fix/SmaliGotoFix$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/FilterIterator;->of(Ljava/util/Iterator;Ljava/util/function/Predicate;)Ljava/util/Iterator;

    move-result-object v0

    .line 35
    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object v0

    .line 40
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 44
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    .line 45
    invoke-direct {p0, v2}, Lcom/reandroid/dex/smali/fix/SmaliGotoFix;->fix(Lcom/reandroid/dex/smali/model/SmaliInstruction;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    .line 50
    iget-object v0, p0, Lcom/reandroid/dex/smali/fix/SmaliGotoFix;->smaliMethod:Lcom/reandroid/dex/smali/model/SmaliMethod;

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliMethod;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->updateAddresses()V

    :cond_3
    :goto_1
    return-void
.end method
