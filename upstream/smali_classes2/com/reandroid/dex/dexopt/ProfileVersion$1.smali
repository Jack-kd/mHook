.class Lcom/reandroid/dex/dexopt/ProfileVersion$1;
.super Lcom/reandroid/arsc/item/IntegerItem;
.source "ProfileVersion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reandroid/dex/dexopt/ProfileVersion;->newBodySize()Lcom/reandroid/arsc/item/IntegerItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reandroid/dex/dexopt/ProfileVersion;


# direct methods
.method constructor <init>(Lcom/reandroid/dex/dexopt/ProfileVersion;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/reandroid/dex/dexopt/ProfileVersion$1;->this$0:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-direct {p0}, Lcom/reandroid/arsc/item/IntegerItem;-><init>()V

    return-void
.end method


# virtual methods
.method public isNull()Z
    .locals 1

    .line 107
    invoke-super {p0}, Lcom/reandroid/arsc/item/IntegerItem;->isNull()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/reandroid/dex/dexopt/ProfileVersion$1;->this$0:Lcom/reandroid/dex/dexopt/ProfileVersion;

    invoke-virtual {v0}, Lcom/reandroid/dex/dexopt/ProfileVersion;->hasDeflatedBody()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
