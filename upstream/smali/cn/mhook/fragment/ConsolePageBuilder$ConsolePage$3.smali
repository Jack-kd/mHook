.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->refreshAccount(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 171
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->me(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    :catchall_0
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->handler:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3$1;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
