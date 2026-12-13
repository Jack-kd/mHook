.class public Lcom/reandroid/archive/RenamedInputSource;
.super Lcom/reandroid/archive/InputSource;
.source "RenamedInputSource.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/archive/InputSource;",
        ">",
        "Lcom/reandroid/archive/InputSource;"
    }
.end annotation


# instance fields
.field private final inputSource:Lcom/reandroid/archive/InputSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/reandroid/archive/InputSource;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1}, Lcom/reandroid/archive/InputSource;-><init>(Ljava/lang/String;)V

    .line 27
    iput-object p2, p0, Lcom/reandroid/archive/RenamedInputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    .line 28
    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->getMethod()I

    move-result p1

    invoke-super {p0, p1}, Lcom/reandroid/archive/InputSource;->setMethod(I)V

    .line 29
    invoke-virtual {p2}, Lcom/reandroid/archive/InputSource;->getSort()I

    move-result p1

    invoke-super {p0, p1}, Lcom/reandroid/archive/InputSource;->setSort(I)V

    return-void
.end method


# virtual methods
.method public close(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/archive/RenamedInputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/InputSource;->close(Ljava/io/InputStream;)V

    return-void
.end method

.method public getCrc()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    invoke-virtual {p0}, Lcom/reandroid/archive/RenamedInputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getCrc()J

    move-result-wide v0

    return-wide v0
.end method

.method public getInputSource()Lcom/reandroid/archive/InputSource;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/reandroid/archive/RenamedInputSource;->inputSource:Lcom/reandroid/archive/InputSource;

    return-object v0
.end method

.method public getLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/archive/RenamedInputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->getLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public getParentInputSource(Ljava/lang/Class;)Lcom/reandroid/archive/InputSource;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Lcom/reandroid/archive/InputSource;",
            ">(",
            "Ljava/lang/Class<",
            "TT1;>;)TT1;"
        }
    .end annotation

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/archive/RenamedInputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    .line 35
    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 38
    :cond_0
    instance-of v1, v0, Lcom/reandroid/archive/RenamedInputSource;

    if-eqz v1, :cond_1

    .line 39
    check-cast v0, Lcom/reandroid/archive/RenamedInputSource;

    .line 40
    invoke-virtual {v0, p1}, Lcom/reandroid/archive/RenamedInputSource;->getParentInputSource(Ljava/lang/Class;)Lcom/reandroid/archive/InputSource;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public openStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/archive/RenamedInputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/archive/InputSource;->openStream()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public write(Ljava/io/OutputStream;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/archive/RenamedInputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/OutputStream;)J

    move-result-wide v0

    return-wide v0
.end method

.method public write(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/archive/RenamedInputSource;->getInputSource()Lcom/reandroid/archive/InputSource;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/archive/InputSource;->write(Ljava/io/File;)V

    return-void
.end method
