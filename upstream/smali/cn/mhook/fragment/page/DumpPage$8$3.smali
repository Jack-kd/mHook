.class Lcn/mhook/fragment/page/DumpPage$8$3;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/DumpPage$8;

.field final synthetic val$err:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage$8;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 336
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$8$3;->this$1:Lcn/mhook/fragment/page/DumpPage$8;

    iput-object p2, p0, Lcn/mhook/fragment/page/DumpPage$8$3;->val$err:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 339
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$8$3;->this$1:Lcn/mhook/fragment/page/DumpPage$8;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$8;->this$0:Lcn/mhook/fragment/page/DumpPage;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/DumpPage$8$3;->val$err:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$mtoast(Lcn/mhook/fragment/page/DumpPage;ZLjava/lang/String;)V

    return-void
.end method
