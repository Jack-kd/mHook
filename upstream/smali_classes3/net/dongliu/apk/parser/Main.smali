.class public Lnet/dongliu/apk/parser/Main;
.super Ljava/lang/Object;
.source "Main.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 14
    aget-object v0, p0, v0

    const/4 v1, 0x1

    .line 15
    aget-object p0, p0, v1

    .line 16
    new-instance v1, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v1, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    .line 17
    :try_start_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {v1, p0}, Lnet/dongliu/apk/parser/ApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    .line 18
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result p0

    const v2, -0x35ca90d6    # -2972618.5f

    if-eq p0, v2, :cond_2

    const v2, 0x331605

    if-eq p0, v2, :cond_1

    const v2, 0x7c92e2f

    if-eq p0, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "manifest"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 23
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/ApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    .line 18
    :cond_1
    const-string p0, "meta"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 20
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/ApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    goto :goto_0

    .line 18
    :cond_2
    const-string p0, "signer"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 26
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/ApkFile;->getApkSingers()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    :cond_3
    :goto_0
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/ApkFile;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 16
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    .line 31
    :try_start_2
    invoke-virtual {v1}, Lnet/dongliu/apk/parser/ApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v1

    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
.end method
