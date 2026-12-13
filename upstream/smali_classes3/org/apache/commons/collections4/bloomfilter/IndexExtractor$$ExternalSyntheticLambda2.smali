.class public final synthetic Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntPredicate;


# instance fields
.field public final synthetic f$0:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;


# direct methods
.method public synthetic constructor <init>(Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda2;->f$0:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;

    return-void
.end method


# virtual methods
.method public final test(I)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$$ExternalSyntheticLambda2;->f$0:Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;

    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/bloomfilter/IndexExtractor$1Indices;->add(I)Z

    move-result p1

    return p1
.end method
