.class Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm$1;
.super Ljava/io/OutputStream;
.source "SignatureAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;->computeDigest(Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;

.field final synthetic val$messageDigest2:Ljava/security/MessageDigest;


# direct methods
.method constructor <init>(Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;Ljava/security/MessageDigest;)V
    .locals 0

    .line 252
    iput-object p1, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm$1;->this$0:Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm;

    iput-object p2, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm$1;->val$messageDigest2:Ljava/security/MessageDigest;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 1

    .line 255
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm$1;->val$messageDigest2:Ljava/security/MessageDigest;

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->update(B)V

    return-void
.end method

.method public write([BII)V
    .locals 1

    .line 260
    iget-object v0, p0, Lbin/mt/apksign/SignatureAlgorithm$BaseSignatureAlgorithm$1;->val$messageDigest2:Ljava/security/MessageDigest;

    invoke-virtual {v0, p1, p2, p3}, Ljava/security/MessageDigest;->update([BII)V

    return-void
.end method
