.class final Lcom/lxj/easyadapter/MultiItemTypeAdapter$setListener$1;
.super Ljava/lang/Object;
.source "MultiItemTypeAdapter.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/easyadapter/MultiItemTypeAdapter;->setListener(Landroid/view/ViewGroup;Lcom/lxj/easyadapter/ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0005*\u0004\u0018\u00010\u00040\u0004H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "v",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "onClick"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0xd
    }
.end annotation


# instance fields
.field final synthetic $viewHolder:Lcom/lxj/easyadapter/ViewHolder;

.field final synthetic this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;


# direct methods
.method constructor <init>(Lcom/lxj/easyadapter/MultiItemTypeAdapter;Lcom/lxj/easyadapter/ViewHolder;)V
    .locals 0

    iput-object p1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$setListener$1;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    iput-object p2, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$setListener$1;->$viewHolder:Lcom/lxj/easyadapter/ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 68
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$setListener$1;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    invoke-virtual {v0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getMOnItemClickListener()Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 69
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$setListener$1;->$viewHolder:Lcom/lxj/easyadapter/ViewHolder;

    invoke-virtual {v0}, Lcom/lxj/easyadapter/ViewHolder;->getAdapterPosition()I

    move-result v0

    iget-object v1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$setListener$1;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    invoke-virtual {v1}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v1

    sub-int/2addr v0, v1

    .line 70
    iget-object v1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$setListener$1;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    invoke-virtual {v1}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getMOnItemClickListener()Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    const-string v2, "v"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$setListener$1;->$viewHolder:Lcom/lxj/easyadapter/ViewHolder;

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-interface {v1, p1, v2, v0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;->onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    :cond_1
    return-void
.end method
