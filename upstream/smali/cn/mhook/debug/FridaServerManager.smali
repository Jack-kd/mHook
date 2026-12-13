.class public Lcn/mhook/debug/FridaServerManager;
.super Ljava/lang/Object;
.source "FridaServerManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/debug/FridaServerManager$Progress;
    }
.end annotation


# static fields
.field public static final DEFAULT_PORT:I = 0x69a2

.field public static final REMOTE_PATH:Ljava/lang/String; = "/data/local/tmp/frida-server"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static abiDisplay()Ljava/lang/String;
    .locals 2

    .line 55
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v0, v0

    if-lez v0, :cond_0

    .line 56
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0

    :cond_0
    const-string/jumbo v0, "unknown"

    return-object v0
.end method

.method public static abiTag()Ljava/lang/String;
    .locals 6

    .line 40
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 43
    :cond_0
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    .line 44
    const-string v5, "arm64-v8a"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 45
    const-string v0, "arm64"

    return-object v0

    .line 47
    :cond_1
    const-string/jumbo v5, "x86_64"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return-object v5

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 268
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 269
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 p1, 0x10000

    .line 271
    :try_start_0
    new-array p1, p1, [B

    .line 273
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 274
    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 277
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 278
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 277
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 278
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 279
    throw p1
.end method

.method public static deploy(Landroid/content/Context;Lcn/mhook/debug/FridaServerManager$Progress;)Z
    .locals 3

    .line 151
    invoke-static {p0}, Lcn/mhook/debug/FridaServerManager;->localBinary(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 152
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 156
    :cond_0
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->hasRoot()Z

    move-result v1

    if-nez v1, :cond_1

    .line 157
    const-string/jumbo p0, "\u65e0 root \u6743\u9650\uff0c\u65e0\u6cd5\u90e8\u7f72"

    invoke-static {p1, p0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v0

    .line 160
    :cond_1
    const-string/jumbo v1, "\u590d\u5236\u5230 /data/local/tmp/frida-server ..."

    invoke-static {p1, v1}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cp \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\" /data/local/tmp/frida-server && chmod 755 /data/local/tmp/frida-server"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 163
    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 164
    const-string/jumbo p0, "test -x /data/local/tmp/frida-server && echo MHOOK_OK || echo MHOOK_NO"

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 165
    const-string v1, "MHOOK_OK"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    if-eqz v0, :cond_3

    .line 166
    const-string/jumbo p0, "\u90e8\u7f72\u6210\u529f"

    goto :goto_0

    :cond_3
    const-string/jumbo p0, "\u90e8\u7f72\u5931\u8d25\uff08\u6821\u9a8c\u672a\u901a\u8fc7\uff09"

    :goto_0
    invoke-static {p1, p0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v0

    .line 153
    :cond_4
    :goto_1
    const-string/jumbo p0, "\u672c\u5730\u4e8c\u8fdb\u5236\u4e0d\u5b58\u5728\uff0c\u8bf7\u5148\u89e3\u538b"

    invoke-static {p1, p0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v0
.end method

.method public static extractFromAssets(Landroid/content/Context;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;
    .locals 18

    move-object/from16 v1, p1

    const-string/jumbo v0, "\u89e3\u538b\u672c\u5730 "

    const-string/jumbo v2, "\u89e3\u538b "

    .line 79
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiTag()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_0

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u4e0d\u652f\u6301\u7684 CPU \u67b6\u6784\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiDisplay()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object v4

    .line 84
    :cond_0
    new-instance v5, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "frida"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 85
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_1

    .line 86
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 88
    :cond_1
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "frida-server-"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 89
    new-instance v7, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".tmp"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v5, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 90
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "frida/frida-server-"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".xz"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 94
    :try_start_0
    new-instance v11, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v11, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 95
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const-string v5, " ..."

    const-wide/16 v12, 0x0

    if-eqz v3, :cond_2

    :try_start_1
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v14

    cmp-long v3, v14, v12

    if-lez v3, :cond_2

    .line 96
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 97
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v11}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    goto :goto_0

    .line 99
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 100
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 107
    :goto_0
    :try_start_2
    new-instance v2, Lorg/tukaani/xz/XZInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    const/high16 v5, 0x10000

    invoke-direct {v3, v0, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v2, v3}, Lorg/tukaani/xz/XZInputStream;-><init>(Ljava/io/InputStream;)V

    .line 108
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 109
    new-array v5, v5, [B

    move-wide v8, v12

    .line 113
    :goto_1
    invoke-virtual {v2, v5}, Lorg/tukaani/xz/XZInputStream;->read([B)I

    move-result v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v11, " MB"

    const/16 v14, 0x14

    if-lez v10, :cond_4

    const/4 v15, 0x0

    .line 114
    :try_start_3
    invoke-virtual {v3, v5, v15, v10}, Ljava/io/OutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v15, v4

    move-object/from16 p0, v5

    int-to-long v4, v10

    add-long/2addr v12, v4

    sub-long v4, v12, v8

    const-wide/32 v16, 0x800000

    cmp-long v4, v4, v16

    if-ltz v4, :cond_3

    .line 118
    :try_start_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  \u5df2\u89e3\u538b "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    shr-long v8, v12, v14

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    move-object/from16 v5, p0

    move-wide v8, v12

    goto :goto_2

    :cond_3
    move-object/from16 v5, p0

    :goto_2
    move-object v4, v15

    goto :goto_1

    :cond_4
    move-object v15, v4

    .line 121
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 122
    invoke-virtual {v2}, Lorg/tukaani/xz/XZInputStream;->close()V

    .line 123
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 124
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_5

    .line 125
    const-string/jumbo v0, "\u65e0\u6cd5\u8986\u76d6\u65e7\u6587\u4ef6"

    invoke-static {v1, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 127
    :cond_5
    invoke-virtual {v7, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 129
    invoke-static {v7, v6}, Lcn/mhook/debug/FridaServerManager;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 130
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 132
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u89e3\u538b\u5b8c\u6210\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v2

    shr-long/2addr v2, v14

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-object v6

    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v15, v4

    .line 135
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u89e3\u538b\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 137
    :try_start_5
    invoke-virtual {v7}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    return-object v15

    :catchall_3
    move-object v15, v4

    .line 103
    const-string v0, "frida-server \u672a\u5185\u7f6e\u4e14\u672a\u4e0b\u8f7d\uff0c\u8bf7\u5148\u70b9\u300c\u4e0b\u8f7d frida \u7ec4\u4ef6\u300d"

    invoke-static {v1, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object v15
.end method

.method public static hasRoot()Z
    .locals 2

    .line 145
    const-string v0, "id"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 146
    const-string/jumbo v1, "uid=0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isDeployed()Z
    .locals 2

    .line 203
    const-string/jumbo v0, "test -x /data/local/tmp/frida-server && echo MHOOK_OK || echo MHOOK_NO"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 204
    const-string v1, "MHOOK_OK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isExtracted(Landroid/content/Context;)Z
    .locals 4

    .line 73
    invoke-static {p0}, Lcn/mhook/debug/FridaServerManager;->localBinary(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 74
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isRunning()Z
    .locals 1

    .line 198
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->pid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static isSupported()Z
    .locals 1

    .line 60
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiTag()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static localBinary(Landroid/content/Context;)Ljava/io/File;
    .locals 4

    .line 65
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiTag()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 69
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "frida"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "frida-server-"

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private static log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 34
    invoke-interface {p0, p1}, Lcn/mhook/debug/FridaServerManager$Progress;->onLog(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static pid()Ljava/lang/String;
    .locals 6

    .line 172
    const-string v0, "pidof frida-server"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 173
    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    .line 176
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 177
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, "\\s+"

    if-nez v2, :cond_1

    .line 178
    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v3

    return-object v0

    .line 181
    :cond_1
    const-string v0, "ps -A | grep -w frida-server | head -n 1"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    move-object v0, v1

    .line 185
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 186
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    return-object v1

    .line 189
    :cond_3
    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v4, v0, v3

    .line 190
    const-string v5, "\\d+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    return-object v4

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return-object v1
.end method

.method public static remoteVersion()Ljava/lang/String;
    .locals 1

    .line 208
    const-string v0, "/data/local/tmp/frida-server --version"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 209
    const-string v0, ""

    return-object v0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static sleep(J)V
    .locals 0

    .line 262
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static start(Lcn/mhook/debug/FridaServerManager$Progress;)Z
    .locals 5

    .line 213
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->hasRoot()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 214
    const-string/jumbo v0, "\u65e0 root \u6743\u9650"

    invoke-static {p0, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v1

    .line 217
    :cond_0
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->isRunning()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "frida-server \u5df2\u5728\u8fd0\u884c pid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->pid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v2

    .line 221
    :cond_1
    const-string/jumbo v0, "\u542f\u52a8 frida-server\uff08127.0.0.1:27042\uff09..."

    invoke-static {p0, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 222
    const-string v0, "nohup /data/local/tmp/frida-server -l 127.0.0.1:27042 </dev/null >/dev/null 2>&1 &"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move v0, v1

    :goto_0
    const/16 v3, 0xc

    if-ge v0, v3, :cond_3

    const-wide/16 v3, 0x12c

    .line 225
    invoke-static {v3, v4}, Lcn/mhook/debug/FridaServerManager;->sleep(J)V

    .line 226
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u542f\u52a8 pid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->pid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v2

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 231
    :cond_3
    const-string/jumbo v0, "\u542f\u52a8\u5931\u8d25\uff1a\u672a\u68c0\u6d4b\u5230\u8fdb\u7a0b"

    invoke-static {p0, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v1
.end method

.method public static stop(Lcn/mhook/debug/FridaServerManager$Progress;)Z
    .locals 6

    .line 236
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->isRunning()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 237
    const-string v0, "frida-server \u672a\u5728\u8fd0\u884c"

    invoke-static {p0, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v1

    .line 240
    :cond_0
    const-string/jumbo v0, "\u505c\u6b62 frida-server ..."

    invoke-static {p0, v0}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 242
    const-string v0, "killall -9 frida-server"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0xa

    .line 243
    const-string/jumbo v3, "\u5df2\u505c\u6b62"

    if-ge v0, v2, :cond_2

    const-wide/16 v4, 0xc8

    .line 244
    invoke-static {v4, v5}, Lcn/mhook/debug/FridaServerManager;->sleep(J)V

    .line 245
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->isRunning()Z

    move-result v2

    if-nez v2, :cond_1

    .line 246
    invoke-static {p0, v3}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 250
    :cond_2
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->pid()Ljava/lang/String;

    move-result-object v0

    .line 251
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 252
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "kill -9 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    :cond_3
    const-wide/16 v0, 0x12c

    .line 254
    invoke-static {v0, v1}, Lcn/mhook/debug/FridaServerManager;->sleep(J)V

    .line 255
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->isRunning()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    if-nez v0, :cond_4

    goto :goto_1

    .line 256
    :cond_4
    const-string/jumbo v3, "\u505c\u6b62\u5931\u8d25"

    :goto_1
    invoke-static {p0, v3}, Lcn/mhook/debug/FridaServerManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v1
.end method
