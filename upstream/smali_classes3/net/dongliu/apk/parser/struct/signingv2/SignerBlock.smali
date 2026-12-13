.class public Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;
.super Ljava/lang/Object;
.source "SignerBlock.java"


# instance fields
.field private certificates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation
.end field

.field private digests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/Digest;",
            ">;"
        }
    .end annotation
.end field

.field private signatures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/Signature;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/Digest;",
            ">;",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/Signature;",
            ">;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;->digests:Ljava/util/List;

    .line 13
    iput-object p2, p0, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;->certificates:Ljava/util/List;

    .line 14
    iput-object p3, p0, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;->signatures:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCertificates()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation

    .line 22
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;->certificates:Ljava/util/List;

    return-object v0
.end method

.method public getDigests()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/Digest;",
            ">;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;->digests:Ljava/util/List;

    return-object v0
.end method

.method public getSignatures()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/signingv2/Signature;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/signingv2/SignerBlock;->signatures:Ljava/util/List;

    return-object v0
.end method
