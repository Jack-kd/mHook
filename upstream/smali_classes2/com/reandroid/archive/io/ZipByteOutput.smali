.class public Lcom/reandroid/archive/io/ZipByteOutput;
.super Lcom/reandroid/archive/io/ZipOutput;
.source "ZipByteOutput.java"


# instance fields
.field private final bis:Lcom/reandroid/common/BytesOutputStream;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipOutput;-><init>()V

    .line 27
    new-instance v0, Lcom/reandroid/common/BytesOutputStream;

    invoke-direct {v0}, Lcom/reandroid/common/BytesOutputStream;-><init>()V

    iput-object v0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->close()V

    return-void
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    return-object v0
.end method

.method public isOpen()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->position()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public position(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Not used"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toByteArray()[B
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {v0}, Lcom/reandroid/common/BytesOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method public write(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {v0, p1}, Lcom/reandroid/common/BytesOutputStream;->write(Ljava/io/InputStream;)V

    return-void
.end method

.method public write([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipByteOutput;->bis:Lcom/reandroid/common/BytesOutputStream;

    invoke-virtual {v0, p1}, Lcom/reandroid/common/BytesOutputStream;->write([B)V

    return-void
.end method
