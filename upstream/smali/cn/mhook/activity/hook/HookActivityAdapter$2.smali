.class Lcn/mhook/activity/hook/HookActivityAdapter$2;
.super Ljava/lang/Object;
.source "HookActivityAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 80
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$2;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    iput-object p2, p0, Lcn/mhook/activity/hook/HookActivityAdapter$2;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 83
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$2;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->-$$Nest$fgetselectListener(Lcn/mhook/activity/hook/HookActivityAdapter;)Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;

    move-result-object p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 86
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$2;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->-$$Nest$fgetselectMode(Lcn/mhook/activity/hook/HookActivityAdapter;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 87
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$2;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->-$$Nest$fgetselectListener(Lcn/mhook/activity/hook/HookActivityAdapter;)Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;

    move-result-object p1

    iget-object v1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$2;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-interface {p1, v1}, Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;->onSelectToggle(Lcn/mhook/activity/hook/HookActivityItem;)V

    goto :goto_0

    .line 89
    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$2;->this$0:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-static {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->-$$Nest$fgetselectListener(Lcn/mhook/activity/hook/HookActivityAdapter;)Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;

    move-result-object p1

    iget-object v1, p0, Lcn/mhook/activity/hook/HookActivityAdapter$2;->val$item:Lcn/mhook/activity/hook/HookActivityItem;

    invoke-interface {p1, v1}, Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;->onLongPress(Lcn/mhook/activity/hook/HookActivityItem;)V

    :goto_0
    return v0
.end method
