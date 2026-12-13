.class Lbin/mt/apksign/data/DataSource$1;
.super Ljava/io/OutputStream;
.source "DataSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbin/mt/apksign/data/DataSource;->copyTo(Ljava/security/MessageDigest;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbin/mt/apksign/data/DataSource;

.field final synthetic val$digest:Ljava/security/MessageDigest;


# direct methods
.method constructor <init>(Lbin/mt/apksign/data/DataSource;Ljava/security/MessageDigest;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lbin/mt/apksign/data/DataSource$1;->this$0:Lbin/mt/apksign/data/DataSource;

    iput-object p2, p0, Lbin/mt/apksign/data/DataSource$1;->val$digest:Ljava/security/MessageDigest;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 1

    .line 28
    iget-object v0, p0, Lbin/mt/apksign/data/DataSource$1;->val$digest:Ljava/security/MessageDigest;

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->update(B)V

    return-void
.end method

.method public write([BII)V
    .locals 1

    .line 33
    iget-object v0, p0, Lbin/mt/apksign/data/DataSource$1;->val$digest:Ljava/security/MessageDigest;

    invoke-virtual {v0, p1, p2, p3}, Ljava/security/MessageDigest;->update([BII)V

    return-void
.end method
