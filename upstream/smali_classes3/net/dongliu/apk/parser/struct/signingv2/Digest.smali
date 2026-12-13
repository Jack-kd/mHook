.class public Lnet/dongliu/apk/parser/struct/signingv2/Digest;
.super Ljava/lang/Object;
.source "Digest.java"


# instance fields
.field private algorithmID:I

.field private value:[B


# direct methods
.method public constructor <init>(I[B)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lnet/dongliu/apk/parser/struct/signingv2/Digest;->algorithmID:I

    .line 9
    iput-object p2, p0, Lnet/dongliu/apk/parser/struct/signingv2/Digest;->value:[B

    return-void
.end method


# virtual methods
.method public getAlgorithmID()I
    .locals 1

    .line 13
    iget v0, p0, Lnet/dongliu/apk/parser/struct/signingv2/Digest;->algorithmID:I

    return v0
.end method

.method public getValue()[B
    .locals 1

    .line 17
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/signingv2/Digest;->value:[B

    return-object v0
.end method
