.class public Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
.super Ljava/lang/Object;
.source "AbstractLinkedListJava21.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "Node"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation
.end field

.field protected previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation
.end field

.field protected value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 448
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 449
    iput-object p0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 450
    iput-object p0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 458
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 459
    iput-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->value:Ljava/lang/Object;

    return-void
.end method

.method protected constructor <init>(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;TE;)V"
        }
    .end annotation

    .line 469
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 470
    iput-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 471
    iput-object p2, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 472
    iput-object p3, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method protected getNextNode()Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation

    .line 482
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    return-object v0
.end method

.method protected getPreviousNode()Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation

    .line 492
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    return-object v0
.end method

.method protected getValue()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 502
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->value:Ljava/lang/Object;

    return-object v0
.end method

.method protected setNextNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;)V"
        }
    .end annotation

    .line 512
    iput-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    return-void
.end method

.method protected setPreviousNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;)V"
        }
    .end annotation

    .line 522
    iput-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    return-void
.end method

.method protected setValue(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 532
    iput-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->value:Ljava/lang/Object;

    return-void
.end method
