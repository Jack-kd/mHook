.class public Lnet/dongliu/apk/parser/struct/signingv2/Signature;
.super Ljava/lang/Object;
.source "Signature.java"


# instance fields
.field private algorithmID:I

.field private data:[B


# direct methods
.method public constructor <init>(I[B)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lnet/dongliu/apk/parser/struct/signingv2/Signature;->algorithmID:I

    .line 9
    iput-object p2, p0, Lnet/dongliu/apk/parser/struct/signingv2/Signature;->data:[B

    return-void
.end method


# virtual methods
.method public getAlgorithmID()I
    .locals 1

    .line 13
    iget v0, p0, Lnet/dongliu/apk/parser/struct/signingv2/Signature;->algorithmID:I

    return v0
.end method

.method public getData()[B
    .locals 1

    .line 17
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/signingv2/Signature;->data:[B

    return-object v0
.end method
