.class Lcn/mhook/activity/hook/HookActivityAdapter$3;
.super Ljava/lang/Object;
.source "HookActivityAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivityAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/hook/HookActivityItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

.field final synthetic val$enableTip:Landroid/widget/TextView;

.field final synthetic val$item:Lcn/mhook/activity/hook/HookActivityItem;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivityAdapter;Landroid/widget/TextView;Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->val$enableTip:Landroid/widget/TextView;

    iput-object p3, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 105
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->val$enableTip:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    const-string/jumbo v0, "\u5df2\u542f\u7528"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 106
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->val$enableTip:Landroid/widget/TextView;

    const-string/jumbo v0, "\u5df2\u7981\u7528"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->val$enableTip:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$000(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x0

    .line 108
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {v0}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/mhook/mhook/contentprovider/jsonCfg;->setEnable(Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void

    .line 110
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->val$enableTip:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->val$enableTip:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->access$100(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x1

    .line 112
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$3;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {v0}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/mhook/mhook/contentprovider/jsonCfg;->setEnable(Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method
