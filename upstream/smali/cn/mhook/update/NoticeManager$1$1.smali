.class Lcn/mhook/update/NoticeManager$1$1;
.super Ljava/lang/Object;
.source "NoticeManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/update/NoticeManager$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/update/NoticeManager$1;

.field final synthetic val$text:Ljava/lang/String;

.field final synthetic val$ver:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/update/NoticeManager$1;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lcn/mhook/update/NoticeManager$1$1;->this$0:Lcn/mhook/update/NoticeManager$1;

    iput-object p2, p0, Lcn/mhook/update/NoticeManager$1$1;->val$text:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/update/NoticeManager$1$1;->val$ver:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 118
    iget-object v0, p0, Lcn/mhook/update/NoticeManager$1$1;->this$0:Lcn/mhook/update/NoticeManager$1;

    iget-object v0, v0, Lcn/mhook/update/NoticeManager$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcn/mhook/update/NoticeManager$1$1;->this$0:Lcn/mhook/update/NoticeManager$1;

    iget-object v0, v0, Lcn/mhook/update/NoticeManager$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    iget-object v0, p0, Lcn/mhook/update/NoticeManager$1$1;->this$0:Lcn/mhook/update/NoticeManager$1;

    iget-object v0, v0, Lcn/mhook/update/NoticeManager$1;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcn/mhook/update/NoticeManager$1$1;->val$text:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/update/NoticeManager$1$1;->val$ver:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcn/mhook/update/NoticeManager;->-$$Nest$smshow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
