.class public final Lcn/mhook/analyze/StaticPackerRouter;
.super Ljava/lang/Object;
.source "StaticPackerRouter.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildSandboxZip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 41
    invoke-static {p1}, Lcn/mhook/analyze/Static360Unpacker;->is360Apk(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 42
    invoke-static {p0, p1, p2, p3}, Lcn/mhook/analyze/Static360Unpacker;->buildSandboxZip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/io/File;

    move-result-object p0

    return-object p0

    .line 44
    :cond_0
    invoke-static {p1}, Lcn/mhook/analyze/StaticNisUnpacker;->isNisApk(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 45
    invoke-static {p0, p1, p2, p3}, Lcn/mhook/analyze/StaticNisUnpacker;->buildSandboxZip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/io/File;

    move-result-object p0

    return-object p0

    .line 47
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string/jumbo p1, "\u6ca1\u6709\u5339\u914d\u7684\u9759\u6001\u8fd8\u539f\u5668"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static is360(Ljava/lang/String;)Z
    .locals 0

    .line 28
    invoke-static {p0}, Lcn/mhook/analyze/Static360Unpacker;->is360Apk(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isNis(Ljava/lang/String;)Z
    .locals 0

    .line 24
    invoke-static {p0}, Lcn/mhook/analyze/StaticNisUnpacker;->isNisApk(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static name(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 33
    invoke-static {p0}, Lcn/mhook/analyze/Static360Unpacker;->is360Apk(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "360"

    return-object p0

    .line 34
    :cond_0
    invoke-static {p0}, Lcn/mhook/analyze/StaticNisUnpacker;->isNisApk(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string/jumbo p0, "\u7f51\u6613\u6613\u76fe"

    return-object p0

    .line 35
    :cond_1
    const-string/jumbo p0, "\u672a\u77e5"

    return-object p0
.end method

.method public static supported(Ljava/lang/String;)Z
    .locals 1

    .line 20
    invoke-static {p0}, Lcn/mhook/analyze/Static360Unpacker;->is360Apk(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcn/mhook/analyze/StaticNisUnpacker;->isNisApk(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method
