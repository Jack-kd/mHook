.class Lcn/mhook/fragment/page/CloudUnpackPage$10$3;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/CloudUnpackPage$10;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage$10;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 423
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10$3;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$10;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10$3;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 426
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10$3;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$10;

    iget-object v0, v0, Lcn/mhook/fragment/page/CloudUnpackPage$10;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u4e0b\u8f7d\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10$3;->val$e:Ljava/lang/Exception;

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-static {v0, v2, v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mshowProgress(Lcn/mhook/fragment/page/CloudUnpackPage;ILjava/lang/String;)V

    return-void
.end method
