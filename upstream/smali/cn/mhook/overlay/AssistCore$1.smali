.class Lcn/mhook/overlay/AssistCore$1;
.super Ljava/lang/Object;
.source "AssistCore.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/overlay/AssistCore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 273
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetrunning()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetview()Lcn/mhook/overlay/OverlayView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 276
    :cond_0
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$smanyEditMode()Z

    move-result v0

    const-wide/16 v1, 0x320

    if-eqz v0, :cond_1

    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetneedBg()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetneedDetect()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 277
    :cond_1
    invoke-static {}, Lcn/mhook/overlay/AssistService;->get()Lcn/mhook/overlay/AssistService;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 279
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 280
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetlastFrameAt()J

    move-result-wide v5

    sub-long v5, v3, v5

    cmp-long v5, v5, v1

    if-ltz v5, :cond_2

    .line 281
    invoke-static {v3, v4}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfputlastFrameAt(J)V

    .line 282
    invoke-virtual {v0}, Lcn/mhook/overlay/AssistService;->requestFrame()V

    .line 286
    :cond_2
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->-$$Nest$sfgetUI()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    :goto_0
    return-void
.end method
