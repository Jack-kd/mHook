.class Lcn/mhook/fragment/page/SoDumpPage$5$2;
.super Ljava/lang/Object;
.source "SoDumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SoDumpPage$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SoDumpPage$5;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage$5$2;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    iput-object p2, p0, Lcn/mhook/fragment/page/SoDumpPage$5$2;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 198
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5$2;->val$e:Ljava/lang/Exception;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string/jumbo v0, "\u6267\u884c\u5931\u8d25"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5$2;->val$e:Ljava/lang/Exception;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 199
    :goto_0
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage$5$2;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    iget-object v1, v1, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgettvStatus(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/SoDumpPage$5$2;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    iget-object v2, v2, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$fgetcancel(Lcn/mhook/fragment/page/SoDumpPage;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string/jumbo v2, "\u5df2\u505c\u6b62"

    goto :goto_1

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage$5$2;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    iget-object v1, v1, Lcn/mhook/fragment/page/SoDumpPage$5;->this$0:Lcn/mhook/fragment/page/SoDumpPage;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[\u9519\u8bef] "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/fragment/page/SoDumpPage;->-$$Nest$mappend(Lcn/mhook/fragment/page/SoDumpPage;Ljava/lang/String;)V

    .line 201
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage$5$2;->this$1:Lcn/mhook/fragment/page/SoDumpPage$5;

    invoke-static {v0}, Lcn/mhook/fragment/page/SoDumpPage$5;->-$$Nest$mfinish(Lcn/mhook/fragment/page/SoDumpPage$5;)V

    return-void
.end method
