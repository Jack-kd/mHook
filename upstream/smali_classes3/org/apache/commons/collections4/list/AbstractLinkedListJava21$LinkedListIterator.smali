.class public Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;
.super Ljava/lang/Object;
.source "AbstractLinkedListJava21.java"

# interfaces
.implements Ljava/util/ListIterator;
.implements Lorg/apache/commons/collections4/OrderedIterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "LinkedListIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/ListIterator<",
        "TE;>;",
        "Lorg/apache/commons/collections4/OrderedIterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field protected current:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation
.end field

.field protected expectedModCount:I

.field protected next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation
.end field

.field protected nextIndex:I

.field protected final parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21<",
            "TE;>;I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IndexOutOfBoundsException;
        }
    .end annotation

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    .line 114
    iget v0, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    iput v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->expectedModCount:I

    const/4 v0, 0x1

    .line 115
    invoke-virtual {p1, p2, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->getNode(IZ)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 116
    iput p2, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 121
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->checkModCount()V

    .line 122
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    invoke-virtual {v0, v1, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addNodeBefore(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 123
    iput-object p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->current:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 124
    iget p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    .line 125
    iget p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->expectedModCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->expectedModCount:I

    return-void
.end method

.method protected checkModCount()V
    .locals 2

    .line 136
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    iget v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    iget v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->expectedModCount:I

    if-ne v0, v1, :cond_0

    return-void

    .line 137
    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method protected getLastNodeReturned()Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->current:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eqz v0, :cond_0

    return-object v0

    .line 150
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public hasNext()Z
    .locals 2

    .line 157
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    iget-object v1, v1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public hasPrevious()Z
    .locals 2

    .line 162
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    iget-object v1, v1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 167
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->checkModCount()V

    .line 168
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 171
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    invoke-virtual {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 172
    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->current:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 173
    iget-object v1, v1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 174
    iget v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    return-object v0

    .line 169
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No element at index "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public nextIndex()I
    .locals 1

    .line 180
    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    return v0
.end method

.method public previous()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 185
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->checkModCount()V

    .line 186
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->hasPrevious()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 190
    invoke-virtual {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 191
    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->current:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 192
    iget v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    return-object v0

    .line 187
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Already at start of list."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public previousIndex()I
    .locals 1

    .line 199
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public remove()V
    .locals 2

    .line 204
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->checkModCount()V

    .line 205
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->current:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-ne v0, v1, :cond_0

    .line 207
    iget-object v0, v1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 208
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->getLastNodeReturned()Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->removeNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V

    goto :goto_0

    .line 211
    :cond_0
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->parent:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;

    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->getLastNodeReturned()Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->removeNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V

    .line 212
    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->nextIndex:I

    :goto_0
    const/4 v0, 0x0

    .line 214
    iput-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->current:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 215
    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->expectedModCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->expectedModCount:I

    return-void
.end method

.method public set(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 220
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->checkModCount()V

    .line 221
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;->getLastNodeReturned()Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->setValue(Ljava/lang/Object;)V

    return-void
.end method
