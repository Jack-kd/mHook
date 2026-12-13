.class Lcom/reandroid/dex/dexopt/InlineCache$1;
.super Ljava/lang/Object;
.source "InlineCache.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/dexopt/InlineCache;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/dexopt/InlineCache;

.field final synthetic val$dexPcMapSize:Lcom/reandroid/arsc/item/IntegerReference;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/dexopt/InlineCache;Lcom/reandroid/arsc/item/IntegerReference;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/InlineCache$1;->this$0:Lcom/reandroid/dex/dexopt/InlineCache;

    iput-object p2, p0, Lcom/reandroid/dex/dexopt/InlineCache$1;->val$dexPcMapSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/InlineCache$1;->val$dexPcMapSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0}, Lcom/reandroid/arsc/item/IntegerReference;->get()I

    move-result v0

    .line 48
    invoke-static {v0}, Lcom/reandroid/dex/dexopt/MethodEncodingType;->isPcMapSize(I)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    return v0
.end method

.method public set(I)V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/reandroid/dex/dexopt/InlineCache$1;->val$dexPcMapSize:Lcom/reandroid/arsc/item/IntegerReference;

    invoke-interface {v0, p1}, Lcom/reandroid/arsc/item/IntegerReference;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/dexopt/InlineCache$1;->get()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
