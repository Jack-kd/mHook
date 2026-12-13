.class Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration$1;
.super Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
.source "PinnedHeaderDecoration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration$1;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 2

    .line 31
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration$1;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration;->access$002(Lcom/tamsiree/rxui/view/wavesidebar/PinnedHeaderDecoration;Z)Z

    return-void
.end method
