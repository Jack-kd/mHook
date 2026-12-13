.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$5;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;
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

    .line 209
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$5;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 212
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$5;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 216
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$5;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-static {v0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$mvisible(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 219
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$5;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$mrefresh(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;Z)V

    .line 221
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$5;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x3a98

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
