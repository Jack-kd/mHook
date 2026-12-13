.class public Ltop/niunaijun/blackbox/utils/TrieTree;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;
    }
.end annotation


# instance fields
.field private final root:Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackbox/utils/TrieTree;->root:Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/String;)V
    .locals 6

    .line 1
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/TrieTree;->root:Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 3
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 4
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 5
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 6
    new-instance v4, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;-><init>(CLjava/lang/String;)V

    .line 7
    iget-object v5, v0, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;->children:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 8
    invoke-virtual {v0, v3}, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;->nextNode(C)Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;

    move-result-object v0

    goto :goto_1

    .line 10
    :cond_0
    iget-object v0, v0, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;->children:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v0, v4

    .line 14
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-ne v2, v3, :cond_1

    .line 15
    iput-boolean v4, v0, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;->isEnd:Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public addAll(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2
    invoke-virtual {p0, v0}, Ltop/niunaijun/blackbox/utils/TrieTree;->add(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public search(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/TrieTree;->root:Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;

    const/4 v1, 0x0

    .line 2
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_1

    .line 3
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 5
    new-instance v4, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;

    invoke-direct {v4, v2, v3}, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;-><init>(CLjava/lang/String;)V

    .line 6
    iget-object v5, v0, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;->children:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 7
    invoke-virtual {v0, v2}, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;->nextNode(C)Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;

    move-result-object v0

    .line 11
    iget-boolean v2, v0, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;->isEnd:Z

    if-eqz v2, :cond_0

    .line 12
    iget-object p1, v0, Ltop/niunaijun/blackbox/utils/TrieTree$TrieNode;->word:Ljava/lang/String;

    return-object p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v3
.end method
