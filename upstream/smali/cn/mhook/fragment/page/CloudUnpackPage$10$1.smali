.class Lcn/mhook/fragment/page/CloudUnpackPage$10$1;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Lcn/mhook/cloud/CloudApi$ProgressListener;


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


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage$10;)V
    .locals 0

    .line 376
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(JJ)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    if-lez v0, :cond_0

    const-wide/16 v1, 0x64

    mul-long/2addr v1, p1

    .line 379
    div-long/2addr v1, p3

    long-to-int v1, v1

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    if-lez v0, :cond_1

    .line 381
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u4e0b\u8f7d\u4e2d "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "%  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1, p2}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$smmb(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " / "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p3, p4}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$smmb(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 382
    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo p4, "\u4e0b\u8f7d\u4e2d  "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$smmb(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 383
    :goto_1
    iget-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$10$1;->this$1:Lcn/mhook/fragment/page/CloudUnpackPage$10;

    iget-object p2, p2, Lcn/mhook/fragment/page/CloudUnpackPage$10;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {p2}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/os/Handler;

    move-result-object p2

    new-instance p3, Lcn/mhook/fragment/page/CloudUnpackPage$10$1$1;

    invoke-direct {p3, p0, v1, p1}, Lcn/mhook/fragment/page/CloudUnpackPage$10$1$1;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage$10$1;ILjava/lang/String;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
