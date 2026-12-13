.class Lcom/reandroid/dex/sections/DexLayoutBlock$1;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexLayoutBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/sections/DexLayoutBlock;->getExtendingOrImplementing(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/id/ClassId;",
        "Lcom/reandroid/dex/id/ClassId;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/sections/DexLayoutBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/sections/DexLayoutBlock;Ljava/util/Iterator;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/reandroid/dex/sections/DexLayoutBlock$1;->this$0:Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/id/ClassId;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/id/ClassId;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/ClassId;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lcom/reandroid/dex/sections/DexLayoutBlock$1;->this$0:Lcom/reandroid/dex/sections/DexLayoutBlock;

    invoke-virtual {p1}, Lcom/reandroid/dex/id/ClassId;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/sections/DexLayoutBlock;->getExtendingOrImplementing(Lcom/reandroid/dex/key/TypeKey;)Ljava/util/Iterator;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/CombiningIterator;->singleOne(Ljava/lang/Object;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 71
    check-cast p1, Lcom/reandroid/dex/id/ClassId;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/sections/DexLayoutBlock$1;->iterator(Lcom/reandroid/dex/id/ClassId;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method
