.class Lcn/mhook/activity/debug/FridaDebugActivity$20;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->readOutput()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaDebugActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V
    .locals 0

    .line 546
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$20;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0xa

    const/4 v2, 0x0

    .line 552
    :try_start_0
    const-string v3, "logcat -d -s MHKDBG -t 800"

    invoke-static {v3}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 553
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    .line 554
    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 555
    const-string v7, "MHKDBG"

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-gez v7, :cond_0

    goto :goto_1

    :cond_0
    const/16 v8, 0x3a

    .line 559
    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    if-ltz v7, :cond_1

    add-int/lit8 v7, v7, 0x1

    .line 560
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :cond_1
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 564
    const-string v4, "logcat \u8bfb\u53d6\u5931\u8d25\uff1a"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 568
    :cond_2
    :try_start_1
    new-instance v1, Ljava/io/File;

    const-string v3, "/sdcard/mhook_debug.log"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 569
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_5

    .line 570
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x20000

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    .line 571
    new-array v4, v3, [B

    .line 572
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move v1, v2

    :goto_2
    if-ge v1, v3, :cond_4

    sub-int v6, v3, v1

    .line 575
    invoke-virtual {v5, v4, v1, v6}, Ljava/io/FileInputStream;->read([BII)I

    move-result v6

    if-gez v6, :cond_3

    goto :goto_3

    :cond_3
    add-int/2addr v1, v6

    goto :goto_2

    .line 581
    :cond_4
    :goto_3
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    const v3, 0xc000

    sub-int v3, v1, v3

    .line 582
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 583
    new-instance v3, Ljava/lang/String;

    sub-int/2addr v1, v2

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v2, v1, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 587
    :catchall_1
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_6

    .line 588
    const-string v0, "(\u6682\u65e0\u8f93\u51fa)\n\u63d0\u793a\uff1a\u5148\u300c\u6ce8\u5165\u300d\u5e76\u91cd\u542f\u76ee\u6807 App\uff0c\u518d\u70b9\u5237\u65b0"

    goto :goto_4

    .line 589
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 590
    :goto_4
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$20;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaDebugActivity$20$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaDebugActivity$20$1;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity$20;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
