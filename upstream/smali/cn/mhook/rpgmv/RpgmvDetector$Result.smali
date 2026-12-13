.class public Lcn/mhook/rpgmv/RpgmvDetector$Result;
.super Ljava/lang/Object;
.source "RpgmvDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/rpgmv/RpgmvDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field public alreadyInjected:Z

.field public final coreScripts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public dataDir:Ljava/lang/String;

.field public dataEncrypted:Z

.field public engine:I

.field public engineBasis:Ljava/lang/String;

.field public engineName:Ljava/lang/String;

.field public final evidence:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public gameRoot:Ljava/lang/String;

.field public htmlCount:I

.field public htmlDir:Ljava/lang/String;

.field public htmlEntry:Ljava/lang/String;

.field public isRpgmv:Z

.field public jsCount:I

.field public jsonCount:I

.field public packageJsonEntry:Ljava/lang/String;

.field public final runtimeSignals:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public tnWrapped:Z

.field public totalEntries:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engine:I

    .line 47
    const-string/jumbo v0, "\u672a\u77e5"

    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineName:Ljava/lang/String;

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->coreScripts:Ljava/util/List;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->runtimeSignals:Ljava/util/List;

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->evidence:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public summary()Ljava/lang/String;
    .locals 4

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5f15\u64ce: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "  ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->engineBasis:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    :cond_0
    const-string v1, "\n\u5224\u5b9a: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->isRpgmv:Z

    if-eqz v2, :cond_1

    const-string/jumbo v2, "\u662f RPG Maker \u6e38\u620f"

    goto :goto_0

    :cond_1
    const-string/jumbo v2, "\u975e RPG Maker \u6e38\u620f"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    const-string v1, "\n\u5165\u53e3: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    if-nez v2, :cond_2

    const-string v2, "(\u672a\u627e\u5230)"

    :cond_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->coreScripts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v2, ", "

    if-nez v1, :cond_3

    const-string v1, "\n\u6838\u5fc3\u811a\u672c: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->coreScripts:Ljava/util/List;

    invoke-static {v3, v2}, Lcn/mhook/rpgmv/RpgmvDetector;->-$$Nest$smjoin(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    :cond_3
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->runtimeSignals:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "\n\u8fd0\u884c\u65f6\u7279\u5f81: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->runtimeSignals:Ljava/util/List;

    invoke-static {v3, v2}, Lcn/mhook/rpgmv/RpgmvDetector;->-$$Nest$smjoin(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    :cond_4
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->gameRoot:Ljava/lang/String;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 85
    const-string v1, "\n\u6e38\u620f\u6839\u76ee\u5f55: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->gameRoot:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    :cond_5
    iget-boolean v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->tnWrapped:Z

    if-eqz v1, :cond_6

    const-string v1, "\n\u5c01\u88c5: TN \u5e73\u53f0(tnwdata)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    :cond_6
    iget-boolean v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->dataEncrypted:Z

    if-eqz v1, :cond_7

    const-string v1, "\n\u6570\u636e: \u52a0\u5bc6/\u6539\u540d\uff08\u5c01\u88c5\u7248\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    :cond_7
    iget-boolean v1, p0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->alreadyInjected:Z

    if-eqz v1, :cond_8

    const-string v1, "\n\u6ce8\u610f: \u5df2\u5b58\u5728\u6ce8\u5165\u811a\u672c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    :cond_8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
