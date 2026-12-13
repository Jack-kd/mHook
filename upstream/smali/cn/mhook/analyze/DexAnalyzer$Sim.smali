.class final Lcn/mhook/analyze/DexAnalyzer$Sim;
.super Ljava/lang/Object;
.source "DexAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/analyze/DexAnalyzer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sim"
.end annotation


# instance fields
.field arr:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/instruction/formats/ArrayPayload;",
            ">;"
        }
    .end annotation
.end field

.field pArr:I

.field pSw:I

.field pending:Lcn/mhook/analyze/DexAnalyzer$Val;

.field regs:[Lcn/mhook/analyze/DexAnalyzer$Val;

.field st:Lcn/mhook/analyze/DexAnalyzer$State;

.field steps:I

.field sw:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/jf/dexlib2/iface/instruction/SwitchPayload;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcn/mhook/analyze/DexAnalyzer$State;I)V
    .locals 1

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->arr:Ljava/util/List;

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->sw:Ljava/util/List;

    const/4 v0, 0x0

    .line 112
    iput v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->pArr:I

    iput v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->pSw:I

    .line 114
    iput v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->steps:I

    .line 116
    iput-object p1, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->st:Lcn/mhook/analyze/DexAnalyzer$State;

    new-array p1, p2, [Lcn/mhook/analyze/DexAnalyzer$Val;

    iput-object p1, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->regs:[Lcn/mhook/analyze/DexAnalyzer$Val;

    return-void
.end method


# virtual methods
.method get(I)Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 2

    if-ltz p1, :cond_0

    .line 116
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->regs:[Lcn/mhook/analyze/DexAnalyzer$Val;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method set(ILcn/mhook/analyze/DexAnalyzer$Val;)V
    .locals 2

    if-ltz p1, :cond_0

    .line 117
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->regs:[Lcn/mhook/analyze/DexAnalyzer$Val;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aput-object p2, v0, p1

    :cond_0
    return-void
.end method

.method setPending(Lcn/mhook/analyze/DexAnalyzer$Val;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->pending:Lcn/mhook/analyze/DexAnalyzer$Val;

    return-void
.end method

.method takePending()Lcn/mhook/analyze/DexAnalyzer$Val;
    .locals 2

    .line 119
    iget-object v0, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->pending:Lcn/mhook/analyze/DexAnalyzer$Val;

    const/4 v1, 0x0

    iput-object v1, p0, Lcn/mhook/analyze/DexAnalyzer$Sim;->pending:Lcn/mhook/analyze/DexAnalyzer$Val;

    return-object v0
.end method
