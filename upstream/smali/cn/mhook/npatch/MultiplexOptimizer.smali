.class public final Lcn/mhook/npatch/MultiplexOptimizer;
.super Ljava/lang/Object;
.source "MultiplexOptimizer.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hostEntryFor(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 24
    :cond_0
    const-string p0, "assets/origin9.apk"

    return-object p0

    .line 23
    :cond_1
    const-string p0, "assets/origin.apk"

    return-object p0

    .line 22
    :cond_2
    const-string p0, "assets/base.apk"

    return-object p0
.end method

.method public static optimize(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/io/File;
    .locals 2

    const-string v0, "opt_"

    if-eqz p3, :cond_2

    if-eqz p0, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 42
    :cond_0
    :try_start_0
    new-instance p3, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p3, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 43
    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    :cond_1
    const/4 p1, 0x0

    .line 44
    invoke-static {p0, p3, p2, p1}, Lbin/zip/DataMultiplexing;->optimize(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)V

    .line 45
    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-lez p1, :cond_2

    return-object p3

    :catchall_0
    :cond_2
    :goto_0
    return-object p0
.end method
