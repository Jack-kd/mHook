.class public Lbin/io/RandomAccessFactory;
.super Ljava/lang/Object;
.source "RandomAccessFactory.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static from(Lbin/io/RandomAccessData;)Lbin/io/RandomAccessFile;
    .locals 1

    .line 12
    new-instance v0, Lbin/io/BufferedRandomAccessFile;

    invoke-direct {v0, p0}, Lbin/io/BufferedRandomAccessFile;-><init>(Lbin/io/RandomAccessData;)V

    return-object v0
.end method

.method public static from(Ljava/io/File;Ljava/lang/String;)Lbin/io/RandomAccessFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    new-instance v0, Lbin/io/BufferedRandomAccessFile;

    new-instance v1, Lbin/io/RandomAccessDataImpl;

    invoke-direct {v1, p0, p1}, Lbin/io/RandomAccessDataImpl;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lbin/io/BufferedRandomAccessFile;-><init>(Lbin/io/RandomAccessData;)V

    return-object v0
.end method

.method public static from(Ljava/lang/String;Ljava/lang/String;)Lbin/io/RandomAccessFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    new-instance v0, Lbin/io/BufferedRandomAccessFile;

    new-instance v1, Lbin/io/RandomAccessDataImpl;

    invoke-direct {v1, p0, p1}, Lbin/io/RandomAccessDataImpl;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lbin/io/BufferedRandomAccessFile;-><init>(Lbin/io/RandomAccessData;)V

    return-object v0
.end method
