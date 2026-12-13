.class Lcom/reandroid/dex/model/DexClassRepository$15;
.super Lcom/reandroid/utils/collection/IterableIterator;
.source "DexClassRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/model/DexClassRepository;->getMethodIds(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/utils/collection/IterableIterator<",
        "Lcom/reandroid/dex/key/MethodKey;",
        "Lcom/reandroid/dex/id/MethodId;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/model/DexClassRepository;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/model/DexClassRepository;Ljava/util/Iterator;)V
    .locals 0

    .line 506
    iput-object p1, p0, Lcom/reandroid/dex/model/DexClassRepository$15;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

    invoke-direct {p0, p2}, Lcom/reandroid/utils/collection/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method


# virtual methods
.method public iterator(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/key/MethodKey;",
            ")",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/id/MethodId;",
            ">;"
        }
    .end annotation

    .line 509
    iget-object v0, p0, Lcom/reandroid/dex/model/DexClassRepository$15;->this$0:Lcom/reandroid/dex/model/DexClassRepository;

    sget-object v1, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    invoke-interface {v0, v1, p1}, Lcom/reandroid/dex/model/DexClassRepository;->getItems(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/key/Key;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic iterator(Ljava/lang/Object;)Ljava/util/Iterator;
    .locals 0

    .line 506
    check-cast p1, Lcom/reandroid/dex/key/MethodKey;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/model/DexClassRepository$15;->iterator(Lcom/reandroid/dex/key/MethodKey;)Ljava/util/Iterator;

    move-result-object p1

    return-object p1
.end method
