.class Lcn/mhook/fragment/page/DumpPage$7$1;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/DumpPage$7;

.field final synthetic val$result:Z


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage$7;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 256
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$7$1;->this$1:Lcn/mhook/fragment/page/DumpPage$7;

    iput-boolean p2, p0, Lcn/mhook/fragment/page/DumpPage$7$1;->val$result:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 259
    iget-boolean v0, p0, Lcn/mhook/fragment/page/DumpPage$7$1;->val$result:Z

    if-nez v0, :cond_0

    .line 260
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$7$1;->this$1:Lcn/mhook/fragment/page/DumpPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$7;->this$0:Lcn/mhook/fragment/page/DumpPage;

    const/4 v1, 0x0

    const-string/jumbo v2, "\u5bfc\u51fa\u5931\u8d25\uff1a\u975e root \u6216\u76ee\u5f55\u4e3a\u7a7a"

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$mtoast(Lcn/mhook/fragment/page/DumpPage;ZLjava/lang/String;)V

    return-void

    .line 263
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$7$1;->this$1:Lcn/mhook/fragment/page/DumpPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$7;->this$0:Lcn/mhook/fragment/page/DumpPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/DumpPage$7$1;->this$1:Lcn/mhook/fragment/page/DumpPage$7;

    iget-object v1, v1, Lcn/mhook/fragment/page/DumpPage$7;->val$pkg:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/fragment/page/DumpPage$7$1;->this$1:Lcn/mhook/fragment/page/DumpPage$7;

    iget-object v2, v2, Lcn/mhook/fragment/page/DumpPage$7;->val$dst:Ljava/io/File;

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$mopenDirIntent(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method
