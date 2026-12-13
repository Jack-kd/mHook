.class final Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;
.super Ljava/lang/Object;
.source "IndexExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->asIndexArray()[I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Indices"
.end annotation


# instance fields
.field private data:[I

.field private size:I

.field final synthetic this$0:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;


# direct methods
.method constructor <init>(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 106
    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->this$0:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x20

    .line 107
    new-array p1, p1, [I

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->data:[I

    return-void
.end method


# virtual methods
.method add(I)Z
    .locals 3

    .line 111
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->data:[I

    iget v1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->size:I

    invoke-static {v0, v1}, Lorg/apache/commons/collections4/bloomfilter/IndexUtils;->ensureCapacityForAdd([II)[I

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->data:[I

    .line 112
    iget v1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->size:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->size:I

    aput p1, v0, v1

    const/4 p1, 0x1

    return p1
.end method

.method toArray()[I
    .locals 3

    .line 118
    iget v0, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->size:I

    iget-object v1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->data:[I

    array-length v2, v1

    if-ne v0, v2, :cond_0

    return-object v1

    :cond_0
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    return-object v0
.end method
