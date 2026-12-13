.class Lbin/mt/apksign/VerityTreeBuilder;
.super Ljava/lang/Object;
.source "VerityTreeBuilder.java"


# static fields
.field private static final CHUNK_SIZE:I = 0x1000

.field private static final JCA_ALGORITHM:Ljava/lang/String; = "SHA-256"


# instance fields
.field private final mMd:Ljava/security/MessageDigest;

.field private final mSalt:[B


# direct methods
.method constructor <init>([B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lbin/mt/apksign/VerityTreeBuilder;->mSalt:[B

    .line 55
    const-string p1, "SHA-256"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    iput-object p1, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    return-void
.end method

.method private static calculateLevelOffset(JI)[I
    .locals 5

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 136
    :cond_0
    invoke-static {p0, p1}, Lbin/mt/apksign/VerityTreeBuilder;->divideRoundup(J)J

    move-result-wide p0

    int-to-long v1, p2

    mul-long/2addr p0, v1

    .line 137
    invoke-static {p0, p1}, Lbin/mt/apksign/VerityTreeBuilder;->divideRoundup(J)J

    move-result-wide v1

    const-wide/16 v3, 0x1000

    mul-long/2addr v1, v3

    .line 138
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    cmp-long v1, p0, v3

    if-gtz v1, :cond_0

    .line 146
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    new-array p0, p0, [I

    const/4 p1, 0x0

    .line 147
    aput p1, p0, p1

    .line 148
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge p1, p2, :cond_1

    add-int/lit8 p2, p1, 0x1

    .line 150
    aget v1, p0, p1

    .line 151
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, p1

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 150
    invoke-static {v2, v3}, Lbin/mt/apksign/VerityTreeBuilder;->toIntExact(J)I

    move-result p1

    add-int/2addr v1, p1

    aput v1, p0, p2

    move p1, p2

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private digestDataByChunks(Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSink;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1000

    .line 162
    invoke-interface {p1, v0}, Lbin/mt/apksign/data/DataSource;->align(I)Lbin/mt/apksign/data/DataSource;

    move-result-object p1

    .line 163
    invoke-interface {p1}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    :goto_0
    const-wide/16 v4, 0x1000

    add-long/2addr v2, v4

    cmp-long v6, v2, v0

    if-gtz v6, :cond_0

    .line 166
    invoke-direct {p0, p1}, Lbin/mt/apksign/VerityTreeBuilder;->saltedDigest(Lbin/mt/apksign/data/DataSource;)[B

    move-result-object v4

    const/4 v5, 0x0

    .line 167
    array-length v6, v4

    invoke-interface {p2, v4, v5, v6}, Lbin/mt/apksign/data/DataSink;->consume([BII)V

    goto :goto_0

    .line 171
    :cond_0
    rem-long/2addr v0, v4

    long-to-int p1, v0

    if-gtz p1, :cond_1

    return-void

    .line 173
    :cond_1
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Remaining: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static divideRoundup(J)J
    .locals 2

    const-wide/16 v0, 0xfff

    add-long/2addr p0, v0

    const-wide/16 v0, 0x1000

    .line 199
    div-long/2addr p0, v0

    return-wide p0
.end method

.method private generateVerityTreeRootHash(Lbin/mt/apksign/data/DataSource;)[B
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->getDigestLength()I

    move-result v0

    .line 95
    invoke-interface {p1}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v1

    invoke-static {v1, v2, v0}, Lbin/mt/apksign/VerityTreeBuilder;->calculateLevelOffset(JI)[I

    move-result-object v1

    .line 98
    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    aget v2, v1, v2

    new-array v2, v2, [B

    .line 101
    array-length v3, v1

    add-int/lit8 v3, v3, -0x2

    :goto_0
    if-ltz v3, :cond_2

    .line 102
    aget v4, v1, v3

    add-int/lit8 v5, v3, 0x1

    aget v6, v1, v5

    invoke-static {v2, v4, v6}, Lbin/mt/apksign/data/DataSinks;->fromData([BII)Lbin/mt/apksign/data/DataSink;

    move-result-object v4

    .line 104
    array-length v6, v1

    add-int/lit8 v6, v6, -0x2

    if-ne v3, v6, :cond_0

    move-object v5, p1

    goto :goto_1

    .line 107
    :cond_0
    aget v5, v1, v5

    add-int/lit8 v6, v3, 0x2

    .line 108
    aget v6, v1, v6

    sub-int/2addr v6, v5

    .line 109
    invoke-static {v2, v5, v6}, Lbin/mt/apksign/data/DataSources;->fromData([BII)Lbin/mt/apksign/data/DataSource;

    move-result-object v5

    .line 111
    :goto_1
    invoke-direct {p0, v5, v4}, Lbin/mt/apksign/VerityTreeBuilder;->digestDataByChunks(Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSink;)V

    .line 114
    invoke-interface {v5}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v5

    invoke-static {v5, v6}, Lbin/mt/apksign/VerityTreeBuilder;->divideRoundup(J)J

    move-result-wide v5

    int-to-long v7, v0

    mul-long/2addr v5, v7

    const-wide/16 v7, 0x1000

    .line 115
    rem-long/2addr v5, v7

    long-to-int v5, v5

    if-lez v5, :cond_1

    rsub-int v5, v5, 0x1000

    .line 117
    new-array v6, v5, [B

    const/4 v7, 0x0

    .line 118
    invoke-interface {v4, v6, v7, v5}, Lbin/mt/apksign/data/DataSink;->consume([BII)V

    :cond_1
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    .line 123
    :cond_2
    invoke-direct {p0, v2}, Lbin/mt/apksign/VerityTreeBuilder;->saltedDigest([B)[B

    move-result-object p1

    return-object p1
.end method

.method private saltedDigest(Lbin/mt/apksign/data/DataSource;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 178
    iget-object v0, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 179
    iget-object v0, p0, Lbin/mt/apksign/VerityTreeBuilder;->mSalt:[B

    if-eqz v0, :cond_0

    .line 180
    iget-object v1, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 182
    :cond_0
    iget-object v0, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    const-wide/16 v1, 0x1000

    invoke-interface {p1, v0, v1, v2}, Lbin/mt/apksign/data/DataSource;->copyTo(Ljava/security/MessageDigest;J)V

    .line 183
    iget-object p1, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    return-object p1
.end method

.method private saltedDigest([B)[B
    .locals 3

    .line 187
    iget-object v0, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 188
    iget-object v0, p0, Lbin/mt/apksign/VerityTreeBuilder;->mSalt:[B

    if-eqz v0, :cond_0

    .line 189
    iget-object v1, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 191
    :cond_0
    iget-object v0, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    const/4 v1, 0x0

    const/16 v2, 0x1000

    invoke-virtual {v0, p1, v1, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 192
    iget-object p1, p0, Lbin/mt/apksign/VerityTreeBuilder;->mMd:Ljava/security/MessageDigest;

    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    return-object p1
.end method

.method private static toIntExact(J)I
    .locals 3

    long-to-int v0, p0

    int-to-long v1, v0

    cmp-long p0, v1, p0

    if-nez p0, :cond_0

    return v0

    .line 204
    :cond_0
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "integer overflow"

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method generateVerityTreeRootHash(Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;Lbin/mt/apksign/data/DataSource;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    invoke-interface {p1}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v0

    const-wide/16 v2, 0x1000

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x3

    .line 72
    new-array v0, v0, [Lbin/mt/apksign/data/DataSource;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    const/4 p1, 0x2

    aput-object p3, v0, p1

    invoke-static {v0}, Lbin/mt/apksign/data/DataSources;->link([Lbin/mt/apksign/data/DataSource;)Lbin/mt/apksign/data/DataSource;

    move-result-object p1

    invoke-direct {p0, p1}, Lbin/mt/apksign/VerityTreeBuilder;->generateVerityTreeRootHash(Lbin/mt/apksign/data/DataSource;)[B

    move-result-object p1

    return-object p1

    .line 68
    :cond_0
    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "APK Signing Block size not a multiple of 4096: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 69
    invoke-interface {p1}, Lbin/mt/apksign/data/DataSource;->size()J

    move-result-wide v0

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method
