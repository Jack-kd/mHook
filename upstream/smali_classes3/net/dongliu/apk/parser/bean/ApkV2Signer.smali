.class public Lnet/dongliu/apk/parser/bean/ApkV2Signer;
.super Ljava/lang/Object;
.source "ApkV2Signer.java"


# instance fields
.field private certificateMetas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/CertificateMeta;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/CertificateMeta;",
            ">;)V"
        }
    .end annotation

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/ApkV2Signer;->certificateMetas:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCertificateMetas()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/CertificateMeta;",
            ">;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/ApkV2Signer;->certificateMetas:Ljava/util/List;

    return-object v0
.end method
