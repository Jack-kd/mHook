.class Lcn/mhook/activity/dump/DumpActivity$8$1;
.super Ljava/lang/Object;
.source "DumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/dump/DumpActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/dump/DumpActivity$8;

.field final synthetic val$result:Z


# direct methods
.method constructor <init>(Lcn/mhook/activity/dump/DumpActivity$8;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 227
    iput-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$8$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$8;

    iput-boolean p2, p0, Lcn/mhook/activity/dump/DumpActivity$8$1;->val$result:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 230
    iget-boolean v0, p0, Lcn/mhook/activity/dump/DumpActivity$8$1;->val$result:Z

    if-nez v0, :cond_0

    .line 231
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity$8$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/dump/DumpActivity$8;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    const-string/jumbo v1, "\u5bfc\u51fa\u5931\u8d25\uff1a\u975e root \u6216\u76ee\u5f55\u4e3a\u7a7a"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 234
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity$8$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/dump/DumpActivity$8;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    iget-object v1, p0, Lcn/mhook/activity/dump/DumpActivity$8$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$8;

    iget-object v1, v1, Lcn/mhook/activity/dump/DumpActivity$8;->val$pkg:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/activity/dump/DumpActivity$8$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$8;

    iget-object v2, v2, Lcn/mhook/activity/dump/DumpActivity$8;->val$dst:Ljava/io/File;

    invoke-static {v0, v1, v2}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$mopenDirIntent(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method
