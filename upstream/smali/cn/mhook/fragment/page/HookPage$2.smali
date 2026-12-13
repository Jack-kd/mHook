.class Lcn/mhook/fragment/page/HookPage$2;
.super Ljava/lang/Object;
.source "HookPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/HookPage;->initActionButtons()V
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

    .line 98
    iput-object p1, p0, Lcn/mhook/fragment/page/HookPage$2;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 101
    iget-object p1, p0, Lcn/mhook/fragment/page/HookPage$2;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/HookPage;)Landroid/app/Activity;

    move-result-object p1

    const-class v0, Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxActivityTool;->skipActivity(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method
