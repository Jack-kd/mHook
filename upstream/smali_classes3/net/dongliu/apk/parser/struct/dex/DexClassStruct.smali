.class public Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;
.super Ljava/lang/Object;
.source "DexClassStruct.java"


# static fields
.field public static ACC_ABSTRACT:I = 0x400

.field public static ACC_ANNOTATION:I = 0x2000

.field public static ACC_BRIDGE:I = 0x40

.field public static ACC_CONSTRUCTOR:I = 0x10000

.field public static ACC_DECLARED_SYNCHRONIZED:I = 0x20000

.field public static ACC_ENUM:I = 0x4000

.field public static ACC_FINAL:I = 0x10

.field public static ACC_INTERFACE:I = 0x200

.field public static ACC_NATIVE:I = 0x100

.field public static ACC_PRIVATE:I = 0x2

.field public static ACC_PROTECTED:I = 0x4

.field public static ACC_PUBLIC:I = 0x1

.field public static ACC_STATIC:I = 0x8

.field public static ACC_STRICT:I = 0x800

.field public static ACC_SYNCHRONIZED:I = 0x20

.field public static ACC_SYNTHETIC:I = 0x1000

.field public static ACC_TRANSIENT:I = 0x80

.field public static ACC_VARARGS:I = 0x80

.field public static ACC_VOLATILE:I = 0x40


# instance fields
.field private accessFlags:I

.field private annotationsOff:J

.field private classDataOff:J

.field private classIdx:I

.field private interfacesOff:J

.field private sourceFileIdx:I

.field private staticValuesOff:J

.field private superclassIdx:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 1

    .line 56
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->accessFlags:I

    return v0
.end method

.method public getAnnotationsOff()J
    .locals 2

    .line 88
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->annotationsOff:J

    return-wide v0
.end method

.method public getClassDataOff()J
    .locals 2

    .line 96
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->classDataOff:J

    return-wide v0
.end method

.method public getClassIdx()I
    .locals 1

    .line 48
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->classIdx:I

    return v0
.end method

.method public getInterfacesOff()J
    .locals 2

    .line 72
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->interfacesOff:J

    return-wide v0
.end method

.method public getSourceFileIdx()I
    .locals 1

    .line 80
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->sourceFileIdx:I

    return v0
.end method

.method public getStaticValuesOff()J
    .locals 2

    .line 104
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->staticValuesOff:J

    return-wide v0
.end method

.method public getSuperclassIdx()I
    .locals 1

    .line 64
    iget v0, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->superclassIdx:I

    return v0
.end method

.method public setAccessFlags(I)V
    .locals 0

    .line 60
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->accessFlags:I

    return-void
.end method

.method public setAnnotationsOff(J)V
    .locals 0

    .line 92
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->annotationsOff:J

    return-void
.end method

.method public setClassDataOff(J)V
    .locals 0

    .line 100
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->classDataOff:J

    return-void
.end method

.method public setClassIdx(I)V
    .locals 0

    .line 52
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->classIdx:I

    return-void
.end method

.method public setInterfacesOff(J)V
    .locals 0

    .line 76
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->interfacesOff:J

    return-void
.end method

.method public setSourceFileIdx(I)V
    .locals 0

    .line 84
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->sourceFileIdx:I

    return-void
.end method

.method public setStaticValuesOff(J)V
    .locals 0

    .line 108
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->staticValuesOff:J

    return-void
.end method

.method public setSuperclassIdx(I)V
    .locals 0

    .line 68
    iput p1, p0, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->superclassIdx:I

    return-void
.end method
