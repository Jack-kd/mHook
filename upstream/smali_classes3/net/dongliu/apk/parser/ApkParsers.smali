.class public Lnet/dongliu/apk/parser/ApkParsers;
.super Ljava/lang/Object;
.source "ApkParsers.java"


# static fields
.field private static useBouncyCastle:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getManifestXml(Ljava/io/File;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/io/File;)V

    .line 117
    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 116
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    .line 118
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method public static getManifestXml(Ljava/io/File;Ljava/util/Locale;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/io/File;)V

    .line 151
    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    .line 152
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 150
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    .line 153
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method public static getManifestXml(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    .line 106
    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 105
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    .line 107
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method public static getManifestXml(Ljava/lang/String;Ljava/util/Locale;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    .line 139
    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    .line 140
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 138
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    .line 141
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method public static getManifestXml([B)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    new-instance v0, Lnet/dongliu/apk/parser/ByteArrayApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;-><init>([B)V

    .line 128
    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 129
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 127
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    .line 129
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method public static getManifestXml([BLjava/util/Locale;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    new-instance v0, Lnet/dongliu/apk/parser/ByteArrayApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;-><init>([B)V

    .line 163
    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    .line 164
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->getManifestXml()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 165
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 162
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    .line 165
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method public static getMetaInfo(Ljava/io/File;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/io/File;)V

    .line 48
    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 47
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    .line 49
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method public static getMetaInfo(Ljava/io/File;Ljava/util/Locale;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/io/File;)V

    .line 82
    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    .line 83
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 81
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    .line 84
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method public static getMetaInfo(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    .line 37
    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 36
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    .line 38
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method public static getMetaInfo(Ljava/lang/String;Ljava/util/Locale;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    new-instance v0, Lnet/dongliu/apk/parser/ApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    .line 70
    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    .line 71
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 69
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    .line 72
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method public static getMetaInfo([B)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    new-instance v0, Lnet/dongliu/apk/parser/ByteArrayApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;-><init>([B)V

    .line 59
    :try_start_0
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 58
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v1

    .line 60
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
.end method

.method public static getMetaInfo([BLjava/util/Locale;)Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    new-instance v0, Lnet/dongliu/apk/parser/ByteArrayApkFile;

    invoke-direct {v0, p0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;-><init>([B)V

    .line 94
    :try_start_0
    invoke-virtual {v0, p1}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->setPreferredLocale(Ljava/util/Locale;)V

    .line 95
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 93
    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    .line 96
    :try_start_2
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/ByteArrayApkFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
.end method

.method public static useBouncyCastle(Z)V
    .locals 0

    .line 27
    sput-boolean p0, Lnet/dongliu/apk/parser/ApkParsers;->useBouncyCastle:Z

    return-void
.end method

.method public static useBouncyCastle()Z
    .locals 1

    .line 19
    sget-boolean v0, Lnet/dongliu/apk/parser/ApkParsers;->useBouncyCastle:Z

    return v0
.end method
