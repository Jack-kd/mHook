.class Lcn/mhook/fragment/page/HookPage$6;
.super Ljava/lang/Object;
.source "HookPage.java"

# interfaces
.implements Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/HookPage;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/HookPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcn/mhook/fragment/page/HookPage$6;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongPress(Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 1

    .line 142
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage$6;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {v0, p1}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$menterSelectMode(Lcn/mhook/fragment/page/HookPage;Lcn/mhook/activity/hook/HookActivityItem;)V

    return-void
.end method

.method public onSelectToggle(Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 1

    .line 137
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage$6;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {v0, p1}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$mtoggleSelect(Lcn/mhook/fragment/page/HookPage;Lcn/mhook/activity/hook/HookActivityItem;)V

    return-void
.end method
