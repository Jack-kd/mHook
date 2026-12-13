.class Lcn/mhook/activity/hook/HookActivityAdapter$1;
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

.field final synthetic val$item:Lcn/mhook/activity/hook/HookActivityItem;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivityAdapter;Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 68
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$1;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$1;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 71
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$1;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->-$$Nest$fgetselectMode(Lcn/mhook/activity/hook/HookActivityAdapter;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 72
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$1;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->-$$Nest$fgetselectListener(Lcn/mhook/activity/hook/HookActivityAdapter;)Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 73
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$1;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->-$$Nest$fgetselectListener(Lcn/mhook/activity/hook/HookActivityAdapter;)Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$1;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-interface {p1, v0}, Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;->onSelectToggle(Lcn/mhook/activity/hook/HookActivityItem;)V

    :cond_0
    return-void

    .line 76
    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$1;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter$1;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-static {p1, v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->-$$Nest$mshowItemMenu(Lcn/mhook/activity/hook/HookActivityAdapter;Lcn/mhook/activity/hook/HookActivityItem;)V

    return-void
.end method
