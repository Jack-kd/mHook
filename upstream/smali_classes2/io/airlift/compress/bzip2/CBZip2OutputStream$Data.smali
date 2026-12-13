.class final Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;
.super Ljava/lang/Object;
.source "CBZip2OutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/airlift/compress/bzip2/CBZip2OutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Data"
.end annotation


# instance fields
.field final block:[B

.field final fmap:[I

.field final ftab:[I

.field final generateMTFValuesYy:[B

.field final heap:[I

.field final inUse:[Z

.field final mainSortBigDone:[Z

.field final mainSortCopy:[I

.field final mainSortRunningOrder:[I

.field final mtfFreq:[I

.field final parent:[I

.field final quadrant:[C

.field final selector:[B

.field final selectorMtf:[B

.field final sendMTFValues2Pos:[B

.field final sendMTFValuesCode:[[I

.field final sendMTFValuesCost:[S

.field final sendMTFValuesFave:[I

.field final sendMTFValuesLen:[[B

.field final sendMTFValuesRfreq:[[I

.field final sentMTFValues4InUse16:[Z

.field final sfmap:[C

.field final stackDd:[I

.field final stackHh:[I

.field final stackLl:[I

.field final unseqToSeq:[B

.field final weight:[I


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

    .line 2008
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 1960
    new-array v1, v0, [Z

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->inUse:[Z

    .line 1961
    new-array v1, v0, [B

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->unseqToSeq:[B

    const/16 v1, 0x102

    .line 1962
    new-array v2, v1, [I

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->mtfFreq:[I

    const/16 v2, 0x4652

    .line 1963
    new-array v3, v2, [B

    iput-object v3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->selector:[B

    .line 1964
    new-array v2, v2, [B

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->selectorMtf:[B

    .line 1966
    new-array v2, v0, [B

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->generateMTFValuesYy:[B

    const/4 v2, 0x2

    .line 1967
    new-array v3, v2, [I

    const/4 v4, 0x1

    aput v1, v3, v4

    const/4 v5, 0x0

    const/4 v6, 0x6

    aput v6, v3, v5

    sget-object v7, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[B

    iput-object v3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesLen:[[B

    .line 1969
    new-array v3, v2, [I

    aput v1, v3, v4

    aput v6, v3, v5

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[I

    iput-object v3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesRfreq:[[I

    .line 1971
    new-array v3, v6, [I

    iput-object v3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesFave:[I

    .line 1972
    new-array v3, v6, [S

    iput-object v3, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesCost:[S

    .line 1973
    new-array v2, v2, [I

    aput v1, v2, v4

    aput v6, v2, v5

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValuesCode:[[I

    .line 1975
    new-array v1, v6, [B

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sendMTFValues2Pos:[B

    const/16 v1, 0x10

    .line 1976
    new-array v1, v1, [Z

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sentMTFValues4InUse16:[Z

    const/16 v1, 0x3e8

    .line 1978
    new-array v2, v1, [I

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->stackLl:[I

    .line 1979
    new-array v2, v1, [I

    iput-object v2, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->stackHh:[I

    .line 1980
    new-array v1, v1, [I

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->stackDd:[I

    .line 1982
    new-array v1, v0, [I

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->mainSortRunningOrder:[I

    .line 1983
    new-array v1, v0, [I

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->mainSortCopy:[I

    .line 1984
    new-array v0, v0, [Z

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->mainSortBigDone:[Z

    const/16 v0, 0x104

    .line 1986
    new-array v0, v0, [I

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->heap:[I

    const/16 v0, 0x204

    .line 1987
    new-array v1, v0, [I

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->weight:[I

    .line 1988
    new-array v0, v0, [I

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->parent:[I

    const v0, 0x10001

    .line 1990
    new-array v0, v0, [I

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->ftab:[I

    const v0, 0x186a0

    mul-int/2addr v0, p1

    add-int/lit8 v1, v0, 0x15

    .line 2010
    new-array v1, v1, [B

    iput-object v1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->block:[B

    .line 2011
    new-array v0, v0, [I

    iput-object v0, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->fmap:[I

    const v0, 0x30d40

    mul-int/2addr p1, v0

    .line 2012
    new-array p1, p1, [C

    iput-object p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->sfmap:[C

    .line 2013
    iput-object p1, p0, Lio/airlift/compress/bzip2/CBZip2OutputStream$Data;->quadrant:[C

    return-void
.end method
