.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->refresh(Z)V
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

    .line 262
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 265
    invoke-static {}, Lcn/mhook/fragment/ConsolePageBuilder;->-$$Nest$smscanOutputs()Ljava/util/List;

    move-result-object v0

    .line 266
    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object v1, v1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->handler:Landroid/os/Handler;

    new-instance v2, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6$1;-><init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
