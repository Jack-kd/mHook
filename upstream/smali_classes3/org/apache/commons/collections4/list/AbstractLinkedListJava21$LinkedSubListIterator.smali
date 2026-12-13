.class public Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;
.super Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;
.source "AbstractLinkedListJava21.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "LinkedSubListIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field protected final sub:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList<",
            "TE;>;I)V"
        }
    .end annotation

    .line 393
    iget-object v0, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    iget v1, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->offset:I

    add-int/2addr p2, v1

    invoke-direct {p0, v0, p2}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;-><init>(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;I)V

    .line 394
    iput-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->sub:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 399
    invoke-super {p0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->add(Ljava/lang/Object;)V

    .line 400
    iget-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->sub:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;

    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    iget v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    iput v0, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->expectedModCount:I

    .line 401
    iget-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->sub:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;

    iget v0, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->size:I

    return-void
.end method

.method public hasNext()Z
    .locals 2

    .line 406
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->nextIndex()I

    move-result v0

    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->sub:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;

    iget v1, v1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->size:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasPrevious()Z
    .locals 1

    .line 411
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->previousIndex()I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public nextIndex()I
    .locals 2

    .line 416
    invoke-super {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex()I

    move-result v0

    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->sub:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;

    iget v1, v1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->offset:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public remove()V
    .locals 2

    .line 421
    invoke-super {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->remove()V

    .line 422
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->sub:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;

    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    iget v1, v1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    iput v1, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->expectedModCount:I

    .line 423
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;->sub:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;

    iget v1, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->size:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;->size:I

    return-void
.end method
