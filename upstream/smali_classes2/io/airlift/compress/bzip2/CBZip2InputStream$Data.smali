.class final Lio/airlift/compress/bzip2/CBZip2InputStream$Data;
.super Ljava/lang/Object;
.source "CBZip2InputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/bzip2/CBZip2InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Data"
.end annotation


# instance fields
.field final base:[[I

.field final cftab:[I

.field final getAndMoveToFrontDecodeYy:[C

.field final inUse:[Z

.field final limit:[[I

.field ll8:[B

.field final minLens:[I

.field final perm:[[I

.field final recvDecodingTablesPos:[B

.field final selector:[B

.field final selectorMtf:[B

.field final seqToUnseq:[B

.field final tempCharArray2D:[[C

.field tt:[I

.field final unzftab:[I


# direct methods
.method constructor <init>(I)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "blockSize100k"
        }
    .end annotation

    .line 1196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 1163
    new-array v1, v0, [Z

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->inUse:[Z

    .line 1165
    new-array v1, v0, [B

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->seqToUnseq:[B

    const/16 v1, 0x4652

    .line 1166
    new-array v2, v1, [B

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->selector:[B

    .line 1167
    new-array v1, v1, [B

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->selectorMtf:[B

    .line 1173
    new-array v1, v0, [I

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->unzftab:[I

    const/4 v1, 0x2

    .line 1175
    new-array v2, v1, [I

    const/4 v3, 0x1

    const/16 v4, 0x102

    aput v4, v2, v3

    const/4 v5, 0x0

    const/4 v6, 0x6

    aput v6, v2, v5

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->limit:[[I

    .line 1176
    new-array v2, v1, [I

    aput v4, v2, v3

    aput v6, v2, v5

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->base:[[I

    .line 1177
    new-array v2, v1, [I

    aput v4, v2, v3

    aput v6, v2, v5

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->perm:[[I

    .line 1178
    new-array v2, v6, [I

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->minLens:[I

    const/16 v2, 0x101

    .line 1180
    new-array v2, v2, [I

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->cftab:[I

    .line 1181
    new-array v0, v0, [C

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->getAndMoveToFrontDecodeYy:[C

    .line 1182
    new-array v0, v1, [I

    aput v4, v0, v3

    aput v6, v0, v5

    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[C

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->tempCharArray2D:[[C

    .line 1184
    new-array v0, v6, [B

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->recvDecodingTablesPos:[B

    const v0, 0x186a0

    mul-int/2addr p1, v0

    .line 1197
    new-array p1, p1, [B

    iput-object p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->ll8:[B

    return-void
.end method


# virtual methods
.method initTT(I)[I
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "length"
        }
    .end annotation

    .line 1209
    iget-object v0, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->tt:[I

    if-eqz v0, :cond_1

    .line 1215
    array-length v1, v0

    if-ge v1, p1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    .line 1216
    :cond_1
    :goto_0
    new-array p1, p1, [I

    .line 1217
    iput-object p1, p0, Lio/airlift/compress/bzip2/CBZip2InputStream$Data;->tt:[I

    return-object p1
.end method
