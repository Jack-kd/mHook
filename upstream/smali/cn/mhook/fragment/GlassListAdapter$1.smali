.class Lcn/mhook/fragment/GlassListAdapter$1;
.super Ljava/lang/Object;
.source "GlassListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/GlassListAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/fragment/GlassItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/GlassListAdapter;

.field final synthetic val$helper:Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

.field final synthetic val$item:Lcn/mhook/fragment/GlassItem;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/GlassListAdapter;Lcn/mhook/fragment/GlassItem;Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lcn/mhook/fragment/GlassListAdapter$1;->this$0:Lcn/mhook/fragment/GlassListAdapter;

    iput-object p2, p0, Lcn/mhook/fragment/GlassListAdapter$1;->val$item:Lcn/mhook/fragment/GlassItem;

    iput-object p3, p0, Lcn/mhook/fragment/GlassListAdapter$1;->val$helper:Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 89
    iget-object v0, p0, Lcn/mhook/fragment/GlassListAdapter$1;->val$item:Lcn/mhook/fragment/GlassItem;

    iget v0, v0, Lcn/mhook/fragment/GlassItem;->type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 90
    iget-object p1, p0, Lcn/mhook/fragment/GlassListAdapter$1;->this$0:Lcn/mhook/fragment/GlassListAdapter;

    invoke-static {p1}, Lcn/mhook/fragment/GlassListAdapter;->-$$Nest$fgettoggleOn(Lcn/mhook/fragment/GlassListAdapter;)Z

    move-result p1

    xor-int/2addr p1, v1

    .line 91
    iget-object v0, p0, Lcn/mhook/fragment/GlassListAdapter$1;->this$0:Lcn/mhook/fragment/GlassListAdapter;

    invoke-static {v0}, Lcn/mhook/fragment/GlassListAdapter;->-$$Nest$fgettoggleListener(Lcn/mhook/fragment/GlassListAdapter;)Lcn/mhook/fragment/GlassListAdapter$ToggleListener;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/fragment/GlassListAdapter$1;->this$0:Lcn/mhook/fragment/GlassListAdapter;

    invoke-static {v0}, Lcn/mhook/fragment/GlassListAdapter;->-$$Nest$fgettoggleListener(Lcn/mhook/fragment/GlassListAdapter;)Lcn/mhook/fragment/GlassListAdapter$ToggleListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcn/mhook/fragment/GlassListAdapter$ToggleListener;->onToggle(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 93
    :cond_1
    :goto_0
    iget-object v0, p0, Lcn/mhook/fragment/GlassListAdapter$1;->this$0:Lcn/mhook/fragment/GlassListAdapter;

    invoke-static {v0, p1}, Lcn/mhook/fragment/GlassListAdapter;->-$$Nest$fputtoggleOn(Lcn/mhook/fragment/GlassListAdapter;Z)V

    .line 94
    iget-object p1, p0, Lcn/mhook/fragment/GlassListAdapter$1;->this$0:Lcn/mhook/fragment/GlassListAdapter;

    iget-object v0, p0, Lcn/mhook/fragment/GlassListAdapter$1;->val$helper:Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    sget v1, Lcn/mhook/mhook/R$id;->toggle:I

    invoke-virtual {v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/GlassListAdapter$1;->val$helper:Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    sget v2, Lcn/mhook/mhook/R$id;->toggle_knob:I

    invoke-virtual {v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcn/mhook/fragment/GlassListAdapter;->-$$Nest$mapplyToggle(Lcn/mhook/fragment/GlassListAdapter;Landroid/view/View;Landroid/view/View;)V

    return-void

    .line 96
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/GlassListAdapter$1;->val$item:Lcn/mhook/fragment/GlassItem;

    iget-object v0, v0, Lcn/mhook/fragment/GlassItem;->onClick:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_3

    .line 97
    iget-object v0, p0, Lcn/mhook/fragment/GlassListAdapter$1;->val$item:Lcn/mhook/fragment/GlassItem;

    iget-object v0, v0, Lcn/mhook/fragment/GlassItem;->onClick:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_3
    return-void
.end method
