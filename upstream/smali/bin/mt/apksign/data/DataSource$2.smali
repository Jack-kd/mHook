.class Lbin/mt/apksign/data/DataSource$2;
.super Ljava/io/OutputStream;
.source "DataSource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lbin/mt/apksign/data/DataSource;->copyTo(Lbin/io/RandomAccessFile;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lbin/mt/apksign/data/DataSource;

.field final synthetic val$accessFile:Lbin/io/RandomAccessFile;


# direct methods
.method constructor <init>(Lbin/mt/apksign/data/DataSource;Lbin/io/RandomAccessFile;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lbin/mt/apksign/data/DataSource$2;->this$0:Lbin/mt/apksign/data/DataSource;

    iput-object p2, p0, Lbin/mt/apksign/data/DataSource$2;->val$accessFile:Lbin/io/RandomAccessFile;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lbin/mt/apksign/data/DataSource$2;->val$accessFile:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1}, Lbin/io/RandomAccessFile;->write(I)V

    return-void
.end method

.method public write([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lbin/mt/apksign/data/DataSource$2;->val$accessFile:Lbin/io/RandomAccessFile;

    invoke-interface {v0, p1, p2, p3}, Lbin/io/RandomAccessFile;->write([BII)V

    return-void
.end method
