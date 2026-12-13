.class public interface abstract Lbin/mt/apksign/key/SignatureKey;
.super Ljava/lang/Object;
.source "SignatureKey.java"


# virtual methods
.method public abstract getCertificate()Ljava/security/cert/X509Certificate;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract getPrivateKey()Ljava/security/PrivateKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
