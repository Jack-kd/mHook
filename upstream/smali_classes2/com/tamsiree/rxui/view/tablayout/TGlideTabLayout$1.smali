.class Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;
.super Ljava/lang/Object;
.source "TGlideTabLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->addTab(ILjava/lang/String;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 286
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->access$000(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    .line 288
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->access$100(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    if-eq v0, p1, :cond_1

    .line 289
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->access$200(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 290
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->access$100(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    goto :goto_0

    .line 292
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->access$100(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 295
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->access$300(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 296
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->access$300(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;->onTabSelect(I)V

    return-void

    .line 299
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->access$300(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 300
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout$1;->this$0:Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;->access$300(Lcom/tamsiree/rxui/view/tablayout/TGlideTabLayout;)Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/tamsiree/rxui/view/tablayout/listener/OnTabSelectListener;->onTabReselect(I)V

    :cond_2
    return-void
.end method
