.class public abstract Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;
.super Ljava/lang/Object;
.source "AbstractLinkedListJava21.java"

# interfaces
.implements Ljava/util/List;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;,
        Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;,
        Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;,
        Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/List<",
        "TE;>;"
    }
.end annotation


# instance fields
.field transient header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation
.end field

.field transient modCount:I

.field transient size:I


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 556
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TE;>;)V"
        }
    .end annotation

    .line 564
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 565
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->init()V

    .line 566
    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addAll(Ljava/util/Collection;)Z

    return-void
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 577
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->getNode(IZ)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object p1

    .line 578
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addNodeBefore(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V

    return-void
.end method

.method public add(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 571
    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addLast(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public addAll(ILjava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    .line 588
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->getNode(IZ)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object p1

    .line 589
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 590
    invoke-virtual {p0, p1, v1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addNodeBefore(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return v0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    .line 583
    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    invoke-virtual {p0, v0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addAll(ILjava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public addFirst(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 599
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    invoke-virtual {p0, v0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addNodeAfter(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V

    return-void
.end method

.method public addLast(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 606
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    invoke-virtual {p0, v0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addNodeBefore(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V

    return-void
.end method

.method protected addNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;)V"
        }
    .end annotation

    .line 617
    const-string v0, "nodeToInsert"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 618
    const-string v0, "insertBeforeNode"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 619
    iput-object p2, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 620
    iget-object v0, p2, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object v0, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 621
    iget-object v0, p2, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object p1, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 622
    iput-object p1, p2, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 623
    iget p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    .line 624
    iget p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    return-void
.end method

.method protected addNodeAfter(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;TE;)V"
        }
    .end annotation

    .line 640
    invoke-virtual {p0, p2}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->createNode(Ljava/lang/Object;)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object p2

    .line 641
    iget-object p1, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    invoke-virtual {p0, p2, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V

    return-void
.end method

.method protected addNodeBefore(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;TE;)V"
        }
    .end annotation

    .line 657
    invoke-virtual {p0, p2}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->createNode(Ljava/lang/Object;)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object p2

    .line 658
    invoke-virtual {p0, p2, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->addNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V

    return-void
.end method

.method public clear()V
    .locals 0

    .line 663
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->removeAllNodes()V

    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 1

    .line 668
    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 673
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 674
    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method protected createHeaderNode()Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation

    .line 689
    new-instance v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    invoke-direct {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;-><init>()V

    return-object v0
.end method

.method protected createNode(Ljava/lang/Object;)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation

    .line 701
    new-instance v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    invoke-direct {v0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method protected createSubListIterator(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList<",
            "TE;>;)",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 711
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->createSubListListIterator(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;I)Ljava/util/ListIterator;

    move-result-object p1

    return-object p1
.end method

.method protected createSubListListIterator(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;I)Ljava/util/ListIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList<",
            "TE;>;I)",
            "Ljava/util/ListIterator<",
            "TE;>;"
        }
    .end annotation

    .line 722
    new-instance v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;

    invoke-direct {v0, p1, p2}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubListIterator;-><init>(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;I)V

    return-object v0
.end method

.method protected doReadObject(Ljava/io/ObjectInputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 738
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->init()V

    .line 739
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 741
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected doWriteObject(Ljava/io/ObjectOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 757
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 758
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 759
    invoke-virtual {p1, v1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 768
    :cond_0
    instance-of v1, p1, Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 771
    :cond_1
    check-cast p1, Ljava/util/List;

    .line 772
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size()I

    move-result v3

    if-eq v1, v3, :cond_2

    return v2

    .line 775
    :cond_2
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->listIterator()Ljava/util/ListIterator;

    move-result-object v1

    .line 776
    invoke-interface {p1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object p1

    .line 777
    :cond_3
    invoke-interface {v1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 778
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    .line 782
    :cond_4
    invoke-interface {v1}, Ljava/util/ListIterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-interface {p1}, Ljava/util/ListIterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_5

    return v0

    :cond_5
    return v2
.end method

.method public get(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 787
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->getNode(IZ)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object p1

    .line 788
    invoke-virtual {p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getFirst()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 795
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 796
    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v0, v1, :cond_0

    .line 799
    invoke-virtual {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 797
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public getLast()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 806
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 807
    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v0, v1, :cond_0

    .line 810
    invoke-virtual {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 808
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method protected getNode(IZ)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IndexOutOfBoundsException;
        }
    .end annotation

    .line 826
    const-string v0, "Couldn\'t get the node: index ("

    if-ltz p1, :cond_6

    if-nez p2, :cond_1

    .line 830
    iget p2, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 831
    :cond_0
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ") is the size of the list."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 834
    :cond_1
    :goto_0
    iget p2, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    if-gt p1, p2, :cond_5

    .line 841
    div-int/lit8 v0, p2, 0x2

    if-ge p1, v0, :cond_3

    .line 843
    iget-object p2, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object p2, p2, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_2

    .line 845
    iget-object p2, p2, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-object p2

    .line 849
    :cond_3
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    :goto_2
    if-le p2, p1, :cond_4

    .line 851
    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    add-int/lit8 p2, p2, -0x1

    goto :goto_2

    :cond_4
    return-object v0

    .line 835
    :cond_5
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ") greater than the size of the list ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 827
    :cond_6
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ") less than zero."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public hashCode()I
    .locals 3

    .line 860
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    mul-int/lit8 v1, v1, 0x1f

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_1

    .line 861
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v1, v2

    goto :goto_0

    :cond_1
    return v1
.end method

.method public indexOf(Ljava/lang/Object;)I
    .locals 3

    .line 869
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v0, v2, :cond_1

    .line 870
    invoke-virtual {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->isEqualValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 869
    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method protected init()V
    .locals 1

    .line 885
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->createHeaderNode()Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    return-void
.end method

.method public isEmpty()Z
    .locals 1

    .line 890
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected isEqualValue(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 903
    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 908
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .locals 3

    .line 913
    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    add-int/lit8 v0, v0, -0x1

    .line 914
    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    :goto_0
    iget-object v1, v1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v2, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v1, v2, :cond_1

    .line 915
    invoke-virtual {v1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->isEqualValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "TE;>;"
        }
    .end annotation

    .line 925
    new-instance v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;-><init>(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;I)V

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "TE;>;"
        }
    .end annotation

    .line 930
    new-instance v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;

    invoke-direct {v0, p0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedListIterator;-><init>(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;I)V

    return-object v0
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 935
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->getNode(IZ)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object p1

    .line 936
    invoke-virtual {p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 937
    invoke-virtual {p0, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->removeNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 2

    .line 943
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    :cond_0
    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v0, v1, :cond_1

    .line 944
    invoke-virtual {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->isEqualValue(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 945
    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->removeNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 965
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 966
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 967
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 968
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method protected removeAllNodes()V
    .locals 1

    .line 979
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 980
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    const/4 v0, 0x0

    .line 981
    iput v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    .line 982
    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    return-void
.end method

.method public removeFirst()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 989
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 990
    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v0, v1, :cond_0

    .line 993
    invoke-virtual {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 994
    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->removeNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V

    return-object v1

    .line 991
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public removeLast()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 1002
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 1003
    iget-object v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v0, v1, :cond_0

    .line 1006
    invoke-virtual {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 1007
    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->removeNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V

    return-object v1

    .line 1004
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method protected removeNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;)V"
        }
    .end annotation

    .line 1018
    const-string v0, "node"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1019
    iget-object v0, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v1, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object v1, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 1020
    iget-object v0, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object p1, p1, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iput-object p1, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->previous:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    .line 1021
    iget p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    .line 1022
    iget p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->modCount:I

    return-void
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 1038
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 1039
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1040
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1041
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1050
    invoke-virtual {p0, p1, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->getNode(IZ)Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    move-result-object p1

    .line 1051
    invoke-virtual {p1}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 1052
    invoke-virtual {p0, p1, p2}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->updateNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V

    return-object v0
.end method

.method public size()I
    .locals 1

    .line 1058
    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    return v0
.end method

.method public subList(II)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "TE;>;"
        }
    .end annotation

    .line 1070
    new-instance v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;

    invoke-direct {v0, p0, p1, p2}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$LinkedSubList;-><init>(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;II)V

    return-object v0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 1

    .line 1075
    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    .line 1082
    array-length v0, p1

    iget v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    if-ge v0, v1, :cond_0

    .line 1083
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    .line 1084
    iget v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    .line 1088
    :cond_0
    iget-object v0, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->header:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    if-eq v0, v2, :cond_1

    .line 1089
    invoke-virtual {v0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->getValue()Ljava/lang/Object;

    move-result-object v2

    aput-object v2, p1, v1

    .line 1088
    iget-object v0, v0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->next:Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1092
    :cond_1
    array-length v0, p1

    iget v1, p0, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size:I

    if-le v0, v1, :cond_2

    const/4 v0, 0x0

    .line 1093
    aput-object v0, p1, v1

    :cond_2
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 1100
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1101
    const-string v0, "[]"

    return-object v0

    .line 1103
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1104
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1106
    invoke-virtual {p0}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1107
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    :cond_1
    :goto_0
    if-eqz v2, :cond_3

    .line 1109
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_2

    .line 1110
    const-string v2, "(this Collection)"

    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1111
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1113
    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1116
    :cond_3
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1117
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected updateNode(Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node<",
            "TE;>;TE;)V"
        }
    .end annotation

    .line 1129
    invoke-virtual {p1, p2}, Lorg/apache/commons/collections4/list/AbstractLinkedListJava21$Node;->setValue(Ljava/lang/Object;)V

    return-void
.end method
