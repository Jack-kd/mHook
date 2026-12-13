.class public final Lcn/mhook/npatch/ZipUtil;
.super Ljava/lang/Object;
.source "ZipUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/ZipUtil$CountingOutputStream;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 35
    invoke-static {p0, p1, p2, p3, v0}, Lcn/mhook/npatch/ZipUtil;->alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;Z)V

    return-void
.end method

.method public static alignStoreEntry(JLjava/util/zip/ZipEntry;Ljava/lang/String;Z)V
    .locals 4

    .line 45
    const-string v0, ".so"

    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p4, :cond_0

    const/16 p3, 0x4000

    goto :goto_0

    .line 47
    :cond_0
    const-string p4, "resources.arsc"

    invoke-virtual {p4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    const/4 p3, 0x4

    .line 53
    :goto_0
    :try_start_0
    invoke-virtual {p2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p4

    const-string v0, "UTF-8"

    invoke-virtual {p4, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p4

    array-length p4, p4

    int-to-long v0, p3

    const-wide/16 v2, 0x1e

    add-long/2addr p0, v2

    int-to-long p3, p4

    add-long/2addr p0, p3

    .line 54
    rem-long/2addr p0, v0

    sub-long p0, v0, p0

    rem-long/2addr p0, v0

    long-to-int p0, p0

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 p1, p0, 0x4

    .line 57
    new-array p1, p1, [B

    const/4 p3, 0x0

    const/16 p4, -0x5b

    .line 58
    aput-byte p4, p1, p3

    const/4 p3, 0x1

    .line 59
    aput-byte p4, p1, p3

    and-int/lit16 p3, p0, 0xff

    int-to-byte p3, p3

    const/4 p4, 0x2

    .line 61
    aput-byte p3, p1, p4

    shr-int/lit8 p0, p0, 0x8

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 p3, 0x3

    .line 62
    aput-byte p0, p1, p3

    .line 63
    invoke-virtual {p2, p1}, Ljava/util/zip/ZipEntry;->setExtra([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_1
    return-void
.end method

.method public static isShellApk(Ljava/util/zip/ZipFile;)Z
    .locals 7

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 22
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/zip/ZipEntry;

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 23
    :cond_0
    const-string/jumbo p0, "|"

    invoke-static {p0, v0}, Lcn/mhook/analyze/NativeGuardScanner$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    .line 24
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "libshella"

    aput-object v3, v1, v2

    const-string v4, "libshell-super"

    const/4 v5, 0x1

    aput-object v4, v1, v5

    const/4 v4, 0x2

    const-string v6, "libshellx"

    aput-object v6, v1, v4

    const/4 v4, 0x3

    const-string v6, "libtosprotection"

    aput-object v6, v1, v4

    const/4 v4, 0x4

    const-string/jumbo v6, "tencent_stub"

    aput-object v6, v1, v4

    const/4 v4, 0x5

    const-string/jumbo v6, "wrapperproxyapplication"

    aput-object v6, v1, v4

    const/4 v4, 0x6

    const-string/jumbo v6, "txappentry"

    aput-object v6, v1, v4

    const/4 v4, 0x7

    aput-object v3, v1, v4

    const/16 v3, 0x8

    const-string v4, "libbaiduprotect"

    aput-object v4, v1, v3

    const/16 v3, 0x9

    const-string v4, "baiduprotect"

    aput-object v4, v1, v3

    move v3, v2

    :goto_1
    if-ge v3, v0, :cond_2

    aget-object v4, v1, v3

    .line 28
    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v5

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return v2
.end method
