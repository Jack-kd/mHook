.class public final Lcn/mhook/npatch/Err;
.super Ljava/lang/Object;
.source "Err.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static brief(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 0

    .line 20
    invoke-static {p1}, Lcn/mhook/npatch/Err;->log(Ljava/lang/Throwable;)V

    .line 21
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo p1, "\u5931\u8d25\uff0c\u4efb\u52a1\u5df2\u4e2d\u6b62"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static brief(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 0

    .line 14
    invoke-static {p0}, Lcn/mhook/npatch/Err;->log(Ljava/lang/Throwable;)V

    .line 15
    const-string/jumbo p0, "\u53d1\u751f\u9519\u8bef\uff0c\u4efb\u52a1\u5df2\u4e2d\u6b62"

    return-object p0
.end method

.method public static log(Ljava/lang/Throwable;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    :try_start_0
    const-string v0, "mhook.internal"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method
