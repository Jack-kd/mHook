.class public Lcom/reandroid/dex/ins/RegistersEditor;
.super Ljava/lang/Object;
.source "RegistersEditor.java"

# interfaces
.implements Lcom/reandroid/common/ArraySupplier;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/reandroid/common/ArraySupplier<",
        "Lcom/reandroid/dex/ins/RegistersSetEditor;",
        ">;",
        "Ljava/lang/Iterable<",
        "Lcom/reandroid/dex/ins/RegistersSetEditor;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEFAULT_CAPACITY:I = 0x64

.field public static final EMPTY:Lcom/reandroid/dex/ins/RegistersEditor;


# instance fields
.field private elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

.field private final registersTable:Lcom/reandroid/dex/common/RegistersTable;

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 170
    new-instance v0, Lcom/reandroid/dex/ins/RegistersEditor$1;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/reandroid/dex/ins/RegistersEditor$1;-><init>(Lcom/reandroid/dex/common/RegistersTable;)V

    sput-object v0, Lcom/reandroid/dex/ins/RegistersEditor;->EMPTY:Lcom/reandroid/dex/ins/RegistersEditor;

    return-void
.end method

.method public constructor <init>(Lcom/reandroid/dex/common/RegistersTable;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/reandroid/dex/ins/RegistersEditor;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    return-void
.end method

.method private availableCapacity()I
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    if-eqz v0, :cond_0

    .line 148
    array-length v0, v0

    iget v1, p0, Lcom/reandroid/dex/ins/RegistersEditor;->size:I

    sub-int/2addr v0, v1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private ensureCapacity()V
    .locals 1

    .line 123
    iget v0, p0, Lcom/reandroid/dex/ins/RegistersEditor;->size:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x64

    .line 128
    :goto_0
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/RegistersEditor;->ensureCapacity(I)V

    return-void
.end method

.method private ensureCapacity(I)V
    .locals 3

    .line 131
    invoke-direct {p0}, Lcom/reandroid/dex/ins/RegistersEditor;->availableCapacity()I

    move-result v0

    if-lt v0, p1, :cond_0

    return-void

    .line 134
    :cond_0
    iget v0, p0, Lcom/reandroid/dex/ins/RegistersEditor;->size:I

    add-int/2addr p1, v0

    .line 136
    new-array p1, p1, [Lcom/reandroid/dex/ins/RegistersSetEditor;

    .line 137
    iget-object v1, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    if-eqz v1, :cond_2

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 142
    invoke-static {v1, v2, p1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 143
    iput-object p1, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    return-void

    .line 139
    :cond_2
    :goto_0
    iput-object p1, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    return-void
.end method

.method public static fromIns(Lcom/reandroid/dex/common/RegistersTable;Ljava/util/Iterator;)Lcom/reandroid/dex/ins/RegistersEditor;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/common/RegistersTable;",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/Ins;",
            ">;)",
            "Lcom/reandroid/dex/ins/RegistersEditor;"
        }
    .end annotation

    .line 154
    const-class v0, Lcom/reandroid/dex/ins/RegistersSet;

    invoke-static {p1, v0}, Lcom/reandroid/utils/collection/InstanceIterator;->of(Ljava/util/Iterator;Ljava/lang/Class;)Ljava/util/Iterator;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/reandroid/dex/ins/RegistersEditor;->of(Lcom/reandroid/dex/common/RegistersTable;Ljava/util/Iterator;)Lcom/reandroid/dex/ins/RegistersEditor;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lcom/reandroid/dex/common/RegistersTable;Ljava/util/Iterator;)Lcom/reandroid/dex/ins/RegistersEditor;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/common/RegistersTable;",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegistersSet;",
            ">;)",
            "Lcom/reandroid/dex/ins/RegistersEditor;"
        }
    .end annotation

    .line 157
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 158
    sget-object p0, Lcom/reandroid/dex/ins/RegistersEditor;->EMPTY:Lcom/reandroid/dex/ins/RegistersEditor;

    return-object p0

    .line 160
    :cond_0
    new-instance v0, Lcom/reandroid/dex/ins/RegistersEditor;

    invoke-direct {v0, p0}, Lcom/reandroid/dex/ins/RegistersEditor;-><init>(Lcom/reandroid/dex/common/RegistersTable;)V

    .line 161
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 162
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/RegistersSet;

    .line 163
    invoke-static {p0, v1}, Lcom/reandroid/dex/ins/RegistersSetEditor;->of(Lcom/reandroid/dex/common/RegistersTable;Lcom/reandroid/dex/ins/RegistersSet;)Lcom/reandroid/dex/ins/RegistersSetEditor;

    move-result-object v1

    .line 164
    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/RegistersEditor;->add(Lcom/reandroid/dex/ins/RegistersSetEditor;)V

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public add(Lcom/reandroid/dex/ins/RegistersSetEditor;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-direct {p0}, Lcom/reandroid/dex/ins/RegistersEditor;->ensureCapacity()V

    .line 105
    iget-object v0, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    iget v1, p0, Lcom/reandroid/dex/ins/RegistersEditor;->size:I

    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 106
    iput v1, p0, Lcom/reandroid/dex/ins/RegistersEditor;->size:I

    return-void
.end method

.method public add(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegistersSetEditor;",
            ">;)V"
        }
    .end annotation

    .line 96
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/RegistersSetEditor;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/RegistersEditor;->add(Lcom/reandroid/dex/ins/RegistersSetEditor;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addLocalRegistersCount(I)V
    .locals 1

    .line 42
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersEditor;->getLocalRegistersCount()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/RegistersEditor;->setLocalRegistersCount(I)V

    return-void
.end method

.method public apply()V
    .locals 2

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersEditor;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/RegistersSetEditor;

    .line 38
    invoke-virtual {v1}, Lcom/reandroid/dex/ins/RegistersSetEditor;->apply()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 66
    :cond_0
    iget-object v1, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    if-nez v1, :cond_1

    return v0

    .line 70
    :cond_1
    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 71
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method public get(I)Lcom/reandroid/dex/ins/RegistersSetEditor;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    if-eqz v0, :cond_0

    .line 87
    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 26
    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/RegistersEditor;->get(I)Lcom/reandroid/dex/ins/RegistersSetEditor;

    move-result-object p1

    return-object p1
.end method

.method public getCount()I
    .locals 1

    .line 93
    iget v0, p0, Lcom/reandroid/dex/ins/RegistersEditor;->size:I

    return v0
.end method

.method public getLocalRegistersCount()I
    .locals 2

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersEditor;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    .line 46
    invoke-interface {v0}, Lcom/reandroid/dex/common/RegistersTable;->getRegistersCount()I

    move-result v1

    invoke-interface {v0}, Lcom/reandroid/dex/common/RegistersTable;->getParameterRegistersCount()I

    move-result v0

    sub-int/2addr v1, v0

    return v1
.end method

.method public getParameterRegistersCount()I
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersEditor;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    .line 55
    invoke-interface {v0}, Lcom/reandroid/dex/common/RegistersTable;->getParameterRegistersCount()I

    move-result v0

    return v0
.end method

.method public getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/reandroid/dex/ins/RegistersEditor;->registersTable:Lcom/reandroid/dex/common/RegistersTable;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersEditor;->getCount()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/ins/RegistersSetEditor;",
            ">;"
        }
    .end annotation

    .line 82
    invoke-static {p0}, Lcom/reandroid/utils/collection/ArraySupplierIterator;->of(Lcom/reandroid/common/ArraySupplier;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public setLocalRegistersCount(I)V
    .locals 2

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/RegistersEditor;->getRegistersTable()Lcom/reandroid/dex/common/RegistersTable;

    move-result-object v0

    .line 50
    invoke-interface {v0}, Lcom/reandroid/dex/common/RegistersTable;->getParameterRegistersCount()I

    move-result v1

    add-int/2addr p1, v1

    .line 51
    invoke-interface {v0, p1}, Lcom/reandroid/dex/common/RegistersTable;->setRegistersCount(I)V

    return-void
.end method

.method public trimToSize()V
    .locals 4

    .line 109
    invoke-direct {p0}, Lcom/reandroid/dex/ins/RegistersEditor;->availableCapacity()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 112
    :cond_0
    iget v0, p0, Lcom/reandroid/dex/ins/RegistersEditor;->size:I

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 114
    iput-object v0, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    return-void

    .line 117
    :cond_1
    new-array v1, v0, [Lcom/reandroid/dex/ins/RegistersSetEditor;

    .line 118
    iget-object v2, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 119
    iput-object v1, p0, Lcom/reandroid/dex/ins/RegistersEditor;->elements:[Lcom/reandroid/dex/ins/RegistersSetEditor;

    return-void
.end method
