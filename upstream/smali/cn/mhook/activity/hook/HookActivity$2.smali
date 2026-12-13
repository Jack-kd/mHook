.class Lcn/mhook/activity/hook/HookActivity$2;
.super Ljava/lang/Object;
.source "HookActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivity;->initActionButtons()V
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

    .line 73
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivity$2;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 76
    iget-object p1, p0, Lcn/mhook/activity/hook/HookActivity$2;->this$0:Lcn/mhook/activity/hook/HookActivity;

    const-class v0, Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxActivityTool;->skipActivity(Landroid/content/Context;Ljava/lang/Class;)V

    return-void
.end method
