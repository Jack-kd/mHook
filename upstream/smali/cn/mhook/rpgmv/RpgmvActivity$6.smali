.class Lcn/mhook/rpgmv/RpgmvActivity$6;
.super Ljava/lang/Object;
.source "RpgmvActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/rpgmv/RpgmvActivity;->startHeartbeat(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/rpgmv/RpgmvActivity;

.field final synthetic val$gen:I

.field final synthetic val$t0:J


# direct methods
.method constructor <init>(Lcn/mhook/rpgmv/RpgmvActivity;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 291
    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity$6;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    iput p2, p0, Lcn/mhook/rpgmv/RpgmvActivity$6;->val$gen:I

    iput-wide p3, p0, Lcn/mhook/rpgmv/RpgmvActivity$6;->val$t0:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 294
    iget v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$6;->val$gen:I

    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvActivity$6;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgettaskGen(Lcn/mhook/rpgmv/RpgmvActivity;)I

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$6;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetbusy(Lcn/mhook/rpgmv/RpgmvActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 295
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$6;->val$t0:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 296
    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$6;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "  ... \u8fd0\u884c\u4e2d "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "s\uff08\u91cd\u6253\u5305/\u7b7e\u540d\u4e2d\uff0c\u8bf7\u7a0d\u5019\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    .line 297
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$6;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgethandler(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1388

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method
