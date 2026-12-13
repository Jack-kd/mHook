.class Lcn/mhook/activity/hook/HookActivity$6;
.super Ljava/lang/Object;
.source "HookActivity.java"

# interfaces
.implements Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivity;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/hook/HookActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivity;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivity$6;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongPress(Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 1

    .line 117
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$6;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$menterSelectMode(Lcn/mhook/activity/hook/HookActivity;Lcn/mhook/activity/hook/HookActivityItem;)V

    return-void
.end method

.method public onSelectToggle(Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 1

    .line 112
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$6;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0, p1}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$mtoggleSelect(Lcn/mhook/activity/hook/HookActivity;Lcn/mhook/activity/hook/HookActivityItem;)V

    return-void
.end method
