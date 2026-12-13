.class public Lorg/jf/dexlib2/dexbacked/DexBackedField;
.super Lorg/jf/dexlib2/base/reference/BaseFieldReference;
.source "DexBackedField.java"

# interfaces
.implements Lorg/jf/dexlib2/iface/Field;


# instance fields
.field public final accessFlags:I

.field public final annotationSetOffset:I

.field public final classDef:Lorg/jf/dexlib2/iface/ClassDef;
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation
.end field

.field public final dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation
.end field

.field private fieldIdItemOffset:I

.field public final fieldIndex:I

.field private final hiddenApiRestrictions:I

.field public final initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private final initialValueOffset:I

.field private final startOffset:I


# direct methods
.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;ILorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;I)V
    .locals 0
    .param p1    # Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .param p2    # Lorg/jf/dexlib2/dexbacked/DexReader;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .param p3    # Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .param p5    # Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param

    .line 94
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseFieldReference;-><init>()V

    .line 95
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 96
    iput-object p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    .line 100
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->startOffset:I

    .line 101
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readLargeUleb128()I

    move-result p1

    add-int/2addr p1, p4

    .line 102
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    .line 103
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p2

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->accessFlags:I

    .line 105
    invoke-interface {p5, p1}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;->seekTo(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->annotationSetOffset:I

    const/4 p1, 0x0

    .line 106
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValueOffset:I

    const/4 p1, 0x0

    .line 107
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;

    .line 108
    iput p6, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->hiddenApiRestrictions:I

    return-void
.end method

.method public constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;Lorg/jf/dexlib2/dexbacked/DexReader;Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;ILorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;I)V
    .locals 0
    .param p1    # Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .param p2    # Lorg/jf/dexlib2/dexbacked/DexReader;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .param p3    # Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .param p5    # Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .param p6    # Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param

    .line 72
    invoke-direct {p0}, Lorg/jf/dexlib2/base/reference/BaseFieldReference;-><init>()V

    .line 73
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 74
    iput-object p3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    .line 78
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->startOffset:I

    .line 79
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readLargeUleb128()I

    move-result p1

    add-int/2addr p1, p4

    .line 80
    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    .line 81
    invoke-virtual {p2}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p2

    iput p2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->accessFlags:I

    .line 83
    invoke-interface {p6, p1}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;->seekTo(I)I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->annotationSetOffset:I

    .line 84
    invoke-virtual {p5}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getReaderOffset()I

    move-result p1

    iput p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValueOffset:I

    .line 85
    invoke-virtual {p5}, Lorg/jf/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lorg/jf/dexlib2/iface/value/EncodedValue;

    move-result-object p1

    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;

    .line 86
    iput p7, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->hiddenApiRestrictions:I

    return-void
.end method

.method private getFieldIdItemOffset()I
    .locals 2

    .line 159
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIdItemOffset:I

    if-nez v0, :cond_0

    .line 160
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getFieldSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v0

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result v0

    iput v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIdItemOffset:I

    .line 162
    :cond_0
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIdItemOffset:I

    return v0
.end method

.method public static skipFields(Lorg/jf/dexlib2/dexbacked/DexReader;I)V
    .locals 1
    .param p0    # Lorg/jf/dexlib2/dexbacked/DexReader;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 153
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->skipUleb128()V

    .line 154
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexReader;->skipUleb128()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 1

    .line 126
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->accessFlags:I

    return v0
.end method

.method public getAnnotations()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lorg/jf/dexlib2/dexbacked/DexBackedAnnotation;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 132
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->annotationSetOffset:I

    invoke-static {v0, v1}, Lorg/jf/dexlib2/dexbacked/util/AnnotationsDirectory;->getAnnotations(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 125
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->classDef:Lorg/jf/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lorg/jf/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHiddenApiRestrictions()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lorg/jf/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 138
    iget v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->hiddenApiRestrictions:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    .line 139
    invoke-static {}, Lcom/google/common/collect/ImmutableSet;->of()Lcom/google/common/collect/ImmutableSet;

    move-result-object v0

    return-object v0

    .line 141
    :cond_0
    invoke-static {v0}, Lorg/jf/dexlib2/HiddenApiRestriction;->getAllFlags(I)Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/EnumSet;->copyOf(Ljava/util/Collection;)Ljava/util/EnumSet;

    move-result-object v0

    return-object v0
.end method

.method public getInitialValue()Lorg/jf/dexlib2/iface/value/EncodedValue;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 127
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 3
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 114
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getStringSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 115
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedField;->getFieldIdItemOffset()I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v1

    .line 114
    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getSize()I
    .locals 4

    .line 175
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->startOffset:I

    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lorg/jf/dexlib2/dexbacked/DexReader;

    move-result-object v0

    .line 176
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readLargeUleb128()I

    .line 177
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    .line 178
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v1

    iget v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->startOffset:I

    sub-int/2addr v1, v2

    .line 180
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedField;->getAnnotations()Ljava/util/Set;

    move-result-object v2

    .line 181
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x8

    .line 185
    :cond_0
    iget v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValueOffset:I

    if-lez v2, :cond_1

    .line 186
    invoke-virtual {v0, v2}, Lorg/jf/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 187
    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValue:Lorg/jf/dexlib2/iface/value/EncodedValue;

    if-eqz v2, :cond_1

    .line 188
    invoke-static {v0}, Lorg/jf/dexlib2/dexbacked/value/DexBackedEncodedValue;->skipFrom(Lorg/jf/dexlib2/dexbacked/DexReader;)V

    .line 189
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    iget v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->initialValueOffset:I

    sub-int/2addr v0, v2

    add-int/2addr v1, v0

    .line 193
    :cond_1
    new-instance v0, Lorg/jf/dexlib2/dexbacked/reference/DexBackedFieldReference;

    iget-object v2, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    iget v3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    invoke-direct {v0, v2, v3}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedFieldReference;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)V

    .line 194
    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/reference/DexBackedFieldReference;->getSize()I

    move-result v0

    add-int/2addr v1, v0

    return v1
.end method

.method public getType()Ljava/lang/String;
    .locals 3
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 121
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedField;->dexFile:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 122
    invoke-virtual {v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lorg/jf/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedField;->getFieldIdItemOffset()I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    invoke-virtual {v1, v2}, Lorg/jf/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v1

    .line 121
    invoke-virtual {v0, v1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
