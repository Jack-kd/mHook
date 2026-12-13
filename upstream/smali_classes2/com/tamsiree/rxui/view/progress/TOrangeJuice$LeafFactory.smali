.class Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;
.super Ljava/lang/Object;
.source "TOrangeJuice.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/progress/TOrangeJuice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LeafFactory"
.end annotation


# static fields
.field private static final MAX_LEAFS:I = 0x8


# instance fields
.field random:Ljava/util/Random;

.field final synthetic this$0:Lcom/tamsiree/rxui/view/progress/TOrangeJuice;


# direct methods
.method private constructor <init>(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;)V
    .locals 0

    .line 401
    iput-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->this$0:Lcom/tamsiree/rxui/view/progress/TOrangeJuice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 403
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->random:Ljava/util/Random;

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;Lcom/tamsiree/rxui/view/progress/TOrangeJuice$1;)V
    .locals 0

    .line 401
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;-><init>(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;)V

    return-void
.end method


# virtual methods
.method public generateLeaf()Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;
    .locals 8

    .line 407
    new-instance v0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->this$0:Lcom/tamsiree/rxui/view/progress/TOrangeJuice;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;-><init>(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;Lcom/tamsiree/rxui/view/progress/TOrangeJuice$1;)V

    .line 408
    iget-object v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->random:Ljava/util/Random;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 410
    sget-object v2, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->MIDDLE:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eq v1, v3, :cond_1

    if-eq v1, v4, :cond_0

    goto :goto_0

    .line 418
    :cond_0
    sget-object v2, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->BIG:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;

    goto :goto_0

    .line 415
    :cond_1
    sget-object v2, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->LITTLE:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;

    .line 423
    :goto_0
    iput-object v2, v0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->type:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;

    .line 425
    iget-object v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->random:Ljava/util/Random;

    const/16 v2, 0x168

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    iput v1, v0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->rotateAngle:I

    .line 427
    iget-object v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->random:Ljava/util/Random;

    invoke-virtual {v1, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    iput v1, v0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->rotateDirection:I

    .line 429
    iget-object v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->this$0:Lcom/tamsiree/rxui/view/progress/TOrangeJuice;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->access$200(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gtz v2, :cond_2

    const-wide/16 v2, 0xbb8

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->this$0:Lcom/tamsiree/rxui/view/progress/TOrangeJuice;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->access$200(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;)J

    move-result-wide v2

    :goto_1
    invoke-static {v1, v2, v3}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->access$202(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;J)J

    .line 430
    iget-object v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->this$0:Lcom/tamsiree/rxui/view/progress/TOrangeJuice;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->access$300(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;)I

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->random:Ljava/util/Random;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->this$0:Lcom/tamsiree/rxui/view/progress/TOrangeJuice;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->access$200(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;)J

    move-result-wide v4

    const-wide/16 v6, 0x2

    mul-long/2addr v4, v6

    long-to-int v4, v4

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->access$302(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;I)I

    .line 431
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->this$0:Lcom/tamsiree/rxui/view/progress/TOrangeJuice;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->access$300(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->startTime:J

    return-object v0
.end method

.method public generateLeafs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;",
            ">;"
        }
    .end annotation

    const/16 v0, 0x8

    .line 437
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->generateLeafs(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public generateLeafs(I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;",
            ">;"
        }
    .end annotation

    .line 442
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 444
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->generateLeaf()Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
