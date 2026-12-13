.class Lcn/mhook/activity/debug/FridaDebugActivity$14;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Lcn/mhook/activity/debug/FridaDebugActivity$Task;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->downloadFrida(Ljava/lang/String;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

.field final synthetic val$abi:Ljava/lang/String;

.field final synthetic val$gadget:Z

.field final synthetic val$server:Z


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity;ZLjava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 277
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iput-boolean p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->val$server:Z

    iput-object p3, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->val$abi:Ljava/lang/String;

    iput-boolean p4, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->val$gadget:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 281
    iget-boolean v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->val$server:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 282
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string v3, "-- frida-server --"

    invoke-static {v0, v3}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    .line 283
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v3, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->val$abi:Ljava/lang/String;

    .line 284
    invoke-static {v3}, Lcn/mhook/debug/FridaAssetDownloader;->serverUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v5, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->val$abi:Ljava/lang/String;

    .line 285
    invoke-static {v4, v5}, Lcn/mhook/debug/FridaAssetDownloader;->localServerXz(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    iget-object v5, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    .line 286
    invoke-static {v5}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaDebugActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v5

    .line 283
    invoke-static {v0, v3, v4, v5}, Lcn/mhook/debug/FridaAssetDownloader;->download(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 289
    :goto_1
    iget-boolean v3, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->val$gadget:Z

    if-eqz v3, :cond_3

    .line 290
    iget-object v3, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string v4, "-- frida-gadget --"

    invoke-static {v3, v4}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    .line 291
    iget-object v3, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v4, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->val$abi:Ljava/lang/String;

    .line 292
    invoke-static {v4}, Lcn/mhook/debug/FridaAssetDownloader;->gadgetUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iget-object v6, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->val$abi:Ljava/lang/String;

    .line 293
    invoke-static {v5, v6}, Lcn/mhook/debug/FridaAssetDownloader;->localGadgetXz(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    iget-object v6, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    .line 294
    invoke-static {v6}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaDebugActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v6

    .line 291
    invoke-static {v3, v4, v5, v6}, Lcn/mhook/debug/FridaAssetDownloader;->download(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_2

    if-eqz v0, :cond_2

    move v1, v2

    :cond_2
    move v0, v1

    .line 297
    :cond_3
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$14;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    if-eqz v0, :cond_4

    const-string/jumbo v0, "\u7ec4\u4ef6\u5df2\u5c31\u7eea\uff1a\u90e8\u7f72/\u6ce8\u5165\u65f6\u81ea\u52a8\u89e3\u538b\u4f7f\u7528"

    goto :goto_2

    :cond_4
    const-string/jumbo v0, "\u90e8\u5206\u7ec4\u4ef6\u672a\u4e0b\u8f7d\u6210\u529f\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5"

    :goto_2
    invoke-static {v1, v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    return-void
.end method
