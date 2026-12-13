.class Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;
.super Ljava/lang/Object;
.source "TSectionTabLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->addTab(ILandroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 221
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 222
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->access$000(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 223
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->setCurrentTab(I)V

    .line 224
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->access$100(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 225
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->access$100(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;->onTabSelect(I)V

    return-void

    .line 228
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->access$100(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 229
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;->access$100(Lcom/tamsiree/rxui/view/tablayout/TSectionTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;->onTabReselect(I)V

    :cond_1
    return-void
.end method
