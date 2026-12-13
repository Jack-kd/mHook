.class public Lcom/reandroid/archive/io/ZipStreamOutput;
.super Lcom/reandroid/archive/io/ZipOutput;
.source "ZipStreamOutput.java"


# instance fields
.field private final countingStream:Lcom/reandroid/archive/io/CountingOutputStream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/archive/io/CountingOutputStream<",
            "Ljava/io/OutputStream;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 2

    .line 24
    invoke-direct {p0}, Lcom/reandroid/archive/io/ZipOutput;-><init>()V

    .line 25
    new-instance v0, Lcom/reandroid/archive/io/CountingOutputStream;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lcom/reandroid/archive/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;Z)V

    iput-object v0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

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

    .line 37
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {v0}, Lcom/reandroid/archive/io/CountingOutputStream;->close()V

    return-void
.end method

.method public getOutputStream()Ljava/io/OutputStream;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    return-object v0
.end method

.method public isOpen()Z
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {v0}, Lcom/reandroid/archive/io/CountingOutputStream;->isOpen()Z

    move-result v0

    return v0
.end method

.method public position()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {v0}, Lcom/reandroid/archive/io/CountingOutputStream;->getSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public position(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Can not move position of ZipStreamOutput"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public write(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/io/CountingOutputStream;->write(Ljava/io/InputStream;)V

    return-void
.end method

.method public write([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/reandroid/archive/io/ZipStreamOutput;->countingStream:Lcom/reandroid/archive/io/CountingOutputStream;

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/io/CountingOutputStream;->write([B)V

    return-void
.end method
