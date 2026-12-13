.class public Lbin/mt/apksign/data/DataSinks;
.super Ljava/lang/Object;
.source "DataSinks.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromData([B)Lbin/mt/apksign/data/DataSink;
    .locals 2

    const/4 v0, 0x0

    .line 6
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lbin/mt/apksign/data/DataSinks;->fromData([BII)Lbin/mt/apksign/data/DataSink;

    move-result-object p0

    return-object p0
.end method

.method public static fromData([BII)Lbin/mt/apksign/data/DataSink;
    .locals 1

    .line 10
    new-instance v0, Lbin/mt/apksign/data/ByteArrayDataSink;

    invoke-direct {v0, p0, p1, p2}, Lbin/mt/apksign/data/ByteArrayDataSink;-><init>([BII)V

    return-object v0
.end method
