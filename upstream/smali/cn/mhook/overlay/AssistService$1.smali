.class Lcn/mhook/overlay/AssistService$1;
.super Ljava/lang/Object;
.source "AssistService.java"

# interfaces
.implements Landroid/accessibilityservice/AccessibilityService$TakeScreenshotCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/overlay/AssistService;->requestFrame()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/overlay/AssistService;


# direct methods
.method constructor <init>(Lcn/mhook/overlay/AssistService;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcn/mhook/overlay/AssistService$1;->this$0:Lcn/mhook/overlay/AssistService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .locals 6

    .line 115
    iget-object v0, p0, Lcn/mhook/overlay/AssistService$1;->this$0:Lcn/mhook/overlay/AssistService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/overlay/AssistService;->-$$Nest$fputsBusy(Lcn/mhook/overlay/AssistService;Z)V

    .line 116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 117
    iget-object v2, p0, Lcn/mhook/overlay/AssistService$1;->this$0:Lcn/mhook/overlay/AssistService;

    invoke-static {v2}, Lcn/mhook/overlay/AssistService;->-$$Nest$fgetsLastFailLog(Lcn/mhook/overlay/AssistService;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 118
    iget-object v2, p0, Lcn/mhook/overlay/AssistService$1;->this$0:Lcn/mhook/overlay/AssistService;

    invoke-static {v2, v0, v1}, Lcn/mhook/overlay/AssistService;->-$$Nest$fputsLastFailLog(Lcn/mhook/overlay/AssistService;J)V

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "takeScreenshot failed code="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AssistService"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public onSuccess(Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;)V
    .locals 6

    .line 77
    const-string v0, "AssistService"

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 79
    :try_start_0
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v3

    .line 80
    invoke-virtual {p1}, Landroid/accessibilityservice/AccessibilityService$ScreenshotResult;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object p1

    .line 81
    invoke-static {v3, p1}, Landroid/graphics/Bitmap;->wrapHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 83
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1, v4, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 84
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v2, :cond_0

    .line 88
    :try_start_1
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    .line 89
    div-int/lit8 p1, p1, 0x2

    const/4 v5, 0x1

    .line 90
    invoke-static {v5, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    div-int/lit8 v4, v4, 0x2

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 89
    invoke-static {v2, p1, v4, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    if-eq p1, v2, :cond_0

    .line 92
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, p1

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 96
    :try_start_2
    const-string v4, "downscale failed, use full"

    invoke-static {v0, v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    if-eqz v3, :cond_1

    .line 101
    invoke-virtual {v3}, Landroid/hardware/HardwareBuffer;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 104
    :try_start_3
    const-string v3, "frame decode failed"

    invoke-static {v0, v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 106
    :cond_1
    :goto_1
    iget-object p1, p0, Lcn/mhook/overlay/AssistService$1;->this$0:Lcn/mhook/overlay/AssistService;

    invoke-static {p1, v1}, Lcn/mhook/overlay/AssistService;->-$$Nest$fputsBusy(Lcn/mhook/overlay/AssistService;Z)V

    if-eqz v2, :cond_2

    .line 109
    invoke-static {v2}, Lcn/mhook/overlay/AssistCore;->onFrame(Landroid/graphics/Bitmap;)V

    :cond_2
    return-void

    :catchall_2
    move-exception p1

    .line 106
    iget-object v0, p0, Lcn/mhook/overlay/AssistService$1;->this$0:Lcn/mhook/overlay/AssistService;

    invoke-static {v0, v1}, Lcn/mhook/overlay/AssistService;->-$$Nest$fputsBusy(Lcn/mhook/overlay/AssistService;Z)V

    .line 107
    throw p1
.end method
