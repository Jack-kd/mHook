.class Lcn/mhook/activity/hook/HookActivity$12;
.super Ljava/lang/Object;
.source "HookActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivity;->importFromClipboard()V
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

    .line 259
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivity$12;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 262
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$12;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$minitList(Lcn/mhook/activity/hook/HookActivity;)V

    return-void
.end method
