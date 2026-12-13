.class Lcn/mhook/activity/hook/HookActivity$14$1$1;
.super Ljava/lang/Object;
.source "HookActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivity$14$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcn/mhook/activity/hook/HookActivity$14$1;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivity$14$1;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivity$14$1$1;->this$2:Lcn/mhook/activity/hook/HookActivity$14$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 303
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$14$1$1;->this$2:Lcn/mhook/activity/hook/HookActivity$14$1;

    iget-object v0, v0, Lcn/mhook/activity/hook/HookActivity$14$1;->this$1:Lcn/mhook/activity/hook/HookActivity$14;

    iget-object v0, v0, Lcn/mhook/activity/hook/HookActivity$14;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$minitList(Lcn/mhook/activity/hook/HookActivity;)V

    return-void
.end method
