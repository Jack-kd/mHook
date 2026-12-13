.class Lcom/reandroid/arsc/item/IntegerArrayBlock$1;
.super Ljava/util/AbstractList;
.source "IntegerArrayBlock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/arsc/item/IntegerArrayBlock;->toList()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/arsc/item/IntegerArrayBlock;


# direct methods
.method constructor <init>(Lcom/reandroid/arsc/item/IntegerArrayBlock;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/reandroid/arsc/item/IntegerArrayBlock$1;->this$0:Lcom/reandroid/arsc/item/IntegerArrayBlock;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Integer;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/reandroid/arsc/item/IntegerArrayBlock$1;->this$0:Lcom/reandroid/arsc/item/IntegerArrayBlock;

    invoke-virtual {v0, p1}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->get(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/IntegerArrayBlock$1;->get(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public size()I
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/reandroid/arsc/item/IntegerArrayBlock$1;->this$0:Lcom/reandroid/arsc/item/IntegerArrayBlock;

    invoke-virtual {v0}, Lcom/reandroid/arsc/item/IntegerArrayBlock;->size()I

    move-result v0

    return v0
.end method
