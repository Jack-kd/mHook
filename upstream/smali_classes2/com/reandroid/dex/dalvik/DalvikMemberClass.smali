.class public Lcom/reandroid/dex/dalvik/DalvikMemberClass;
.super Lcom/reandroid/dex/dalvik/DalvikAnnotation;
.source "DalvikMemberClass.java"


# direct methods
.method private constructor <init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V
    .locals 1

    .line 33
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MemberClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/dalvik/DalvikAnnotation;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;Lcom/reandroid/dex/key/TypeKey;)V

    return-void
.end method

.method public static getOrCreate(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;
    .locals 5

    .line 115
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MemberClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 116
    sget-object v0, Lcom/reandroid/dex/common/AnnotationVisibility;->SYSTEM:Lcom/reandroid/dex/common/AnnotationVisibility;

    sget-object v1, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MemberClass:Lcom/reandroid/dex/key/TypeKey;

    const/4 v2, 0x1

    new-array v2, v2, [Lcom/reandroid/dex/key/AnnotationElementKey;

    sget-object v3, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    .line 119
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/reandroid/dex/key/AnnotationElementKey;->create(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/AnnotationElementKey;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 116
    invoke-static {v0, v1, v2}, Lcom/reandroid/dex/key/AnnotationItemKey;->create(Lcom/reandroid/dex/common/AnnotationVisibility;Lcom/reandroid/dex/key/TypeKey;[Lcom/reandroid/dex/key/AnnotationElementKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->addAnnotation(Lcom/reandroid/dex/key/AnnotationItemKey;)V

    .line 123
    :cond_0
    invoke-static {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/program/AnnotatedProgram;)Lcom/reandroid/dex/dalvik/DalvikMemberClass;
    .locals 1

    .line 109
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->DALVIK_MemberClass:Lcom/reandroid/dex/key/TypeKey;

    invoke-interface {p0, v0}, Lcom/reandroid/dex/program/AnnotatedProgram;->hasAnnotation(Lcom/reandroid/dex/key/TypeKey;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 110
    new-instance v0, Lcom/reandroid/dex/dalvik/DalvikMemberClass;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;-><init>(Lcom/reandroid/dex/program/AnnotatedProgram;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getArray()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    .line 44
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    .line 45
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p1

    .line 46
    invoke-static {}, Lcom/reandroid/utils/CompareUtil;->getComparableComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/key/ArrayValueKey;->sort(Ljava/util/Comparator;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p1

    .line 47
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->setArray(Lcom/reandroid/dex/key/ArrayValueKey;)V

    return-void
.end method

.method public addSimpleName(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 86
    invoke-virtual {p1, p2}, Lcom/reandroid/dex/key/TypeKey;->createInnerClass(Ljava/lang/String;)Lcom/reandroid/dex/key/TypeKey;

    move-result-object p1

    .line 87
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->add(Lcom/reandroid/dex/key/TypeKey;)V

    return-void

    .line 84
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Null enclosing type"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addSimpleName(Ljava/lang/String;)V
    .locals 1

    .line 80
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->findEnclosing()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->addSimpleName(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)V

    return-void
.end method

.method public contains(Lcom/reandroid/dex/key/TypeKey;)Z
    .locals 1

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getArray()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public findEnclosing()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object v0

    .line 69
    instance-of v0, v0, Lcom/reandroid/dex/program/ClassProgram;

    if-eqz v0, :cond_0

    .line 70
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getAnnotatedProgram()Lcom/reandroid/dex/program/AnnotatedProgram;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/program/ClassProgram;

    invoke-interface {v0}, Lcom/reandroid/dex/program/ClassProgram;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    return-object v0

    .line 72
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getMembers()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->getFirst(Ljava/util/Iterator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v0, :cond_1

    .line 74
    invoke-virtual {v0}, Lcom/reandroid/dex/key/TypeKey;->getEnclosingClass()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public getArray()Lcom/reandroid/dex/key/ArrayValueKey;
    .locals 1

    .line 90
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->readValue(Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/ArrayValueKey;

    if-nez v0, :cond_0

    .line 92
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getMembers()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;"
        }
    .end annotation

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getArray()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    const-class v1, Lcom/reandroid/dex/key/TypeKey;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/key/ArrayValueKey;->iterator(Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getArray()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/ArrayValueKey;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public remove(Lcom/reandroid/dex/key/TypeKey;)V
    .locals 1

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getArray()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    .line 51
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->remove(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    .line 52
    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->add(Lcom/reandroid/dex/key/Key;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p1

    .line 53
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->setArray(Lcom/reandroid/dex/key/ArrayValueKey;)V

    return-void
.end method

.method public removeIf(Ljava/util/function/Predicate;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "-",
            "Lcom/reandroid/dex/key/TypeKey;",
            ">;)V"
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getArray()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    .line 57
    invoke-static {p1}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/function/Predicate;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/ArrayValueKey;->removeIf(Ljava/util/function/Predicate;)Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p1

    .line 58
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->setArray(Lcom/reandroid/dex/key/ArrayValueKey;)V

    return-void
.end method

.method public setArray(Lcom/reandroid/dex/key/ArrayValueKey;)V
    .locals 1

    if-nez p1, :cond_0

    .line 98
    invoke-static {}, Lcom/reandroid/dex/key/ArrayValueKey;->empty()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object p1

    .line 100
    :cond_0
    sget-object v0, Lcom/reandroid/dex/key/Key;->DALVIK_value:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->writeValue(Ljava/lang/String;Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public size()I
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getArray()Lcom/reandroid/dex/key/ArrayValueKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/ArrayValueKey;->size()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/dalvik/DalvikMemberClass;->getMembers()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, "\n"

    invoke-static {v0, v1}, Lcom/reandroid/utils/StringsUtil;->join(Ljava/util/Iterator;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
