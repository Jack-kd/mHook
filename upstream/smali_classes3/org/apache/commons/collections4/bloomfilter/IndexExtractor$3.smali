.class Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$3;
.super Ljava/lang/Object;
.source "IndexExtractor.java"

# interfaces
.implements Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;->uniqueIndices()Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

.field final synthetic val$bitSet:Ljava/util/BitSet;


# direct methods
.method constructor <init>(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;Ljava/util/BitSet;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 161
    iput-object p2, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$3;->val$bitSet:Ljava/util/BitSet;

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$3;->this$0:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public processIndices(Ljava/util/function/IntPredicate;)Z
    .locals 3

    .line 164
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$3;->val$bitSet:Ljava/util/BitSet;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v0

    :goto_0
    if-ltz v0, :cond_1

    .line 165
    invoke-interface {p1, v0}, Ljava/util/function/IntPredicate;->test(I)Z

    move-result v2

    if-nez v2, :cond_0

    return v1

    .line 164
    :cond_0
    iget-object v2, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$3;->val$bitSet:Ljava/util/BitSet;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Ljava/util/BitSet;->nextSetBit(I)I

    move-result v0

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public uniqueIndices()Lorg/apache/commons/collections4/bloomfilter/IndexExtractor;
    .locals 0

    return-object p0
.end method
