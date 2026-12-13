.class Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;
.super Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
.source "DexBackedDexFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
        "Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method constructor <init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)V
    .locals 0

    .line 461
    iput-object p1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 461
    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->get(I)Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    move-result-object p1

    return-object p1
.end method

.method public get(I)Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;
    .locals 4

    .line 464
    new-instance v0, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;

    iget-object v1, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->getOffset(I)I

    move-result v2

    iget-object v3, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    .line 465
    invoke-static {v3, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->access$1400(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;I)I

    move-result p1

    invoke-direct {v0, v1, v2, p1}, Lorg/jf/dexlib2/dexbacked/DexBackedClassDef;-><init>(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;II)V

    return-object v0
.end method

.method public getOffset(I)I
    .locals 2

    if-ltz p1, :cond_0

    .line 475
    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 480
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->access$1500(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result v0

    mul-int/lit8 p1, p1, 0x20

    add-int/2addr v0, p1

    return v0

    .line 476
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    .line 477
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "Invalid class index %d, not in [0, %d)"

    invoke-static {v1, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public size()I
    .locals 1

    .line 470
    iget-object v0, p0, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile$10;->this$0:Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {v0}, Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;->access$000(Lorg/jf/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result v0

    return v0
.end method
