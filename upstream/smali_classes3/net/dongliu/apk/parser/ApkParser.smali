.class public Lnet/dongliu/apk/parser/ApkParser;
.super Lnet/dongliu/apk/parser/ApkFile;
.source "ApkParser.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/io/File;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/ApkFile;-><init>(Ljava/lang/String;)V

    return-void
.end method
