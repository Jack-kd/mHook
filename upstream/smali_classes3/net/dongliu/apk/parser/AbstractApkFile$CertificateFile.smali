.class public Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;
.super Ljava/lang/Object;
.source "AbstractApkFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/AbstractApkFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "CertificateFile"
.end annotation


# instance fields
.field private data:[B

.field private path:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[B)V
    .locals 0

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput-object p1, p0, Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;->path:Ljava/lang/String;

    .line 172
    iput-object p2, p0, Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;->data:[B

    return-void
.end method


# virtual methods
.method public getData()[B
    .locals 1

    .line 180
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;->data:[B

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 176
    iget-object v0, p0, Lnet/dongliu/apk/parser/AbstractApkFile$CertificateFile;->path:Ljava/lang/String;

    return-object v0
.end method
