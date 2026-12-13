.class public Lnet/dongliu/apk/parser/bean/DexClass;
.super Ljava/lang/Object;
.source "DexClass.java"


# instance fields
.field private final accessFlags:I

.field private final classType:Ljava/lang/String;

.field private final superClass:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    .line 20
    iput-object p2, p0, Lnet/dongliu/apk/parser/bean/DexClass;->superClass:Ljava/lang/String;

    .line 21
    iput p3, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    return-void
.end method


# virtual methods
.method public getClassType()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 6

    .line 25
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    .line 26
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_0

    .line 27
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v4, 0x4c

    if-ne v1, v4, :cond_0

    .line 28
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 31
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v4, 0x2f

    if-lez v1, :cond_2

    .line 32
    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-lez v1, :cond_1

    .line 34
    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 35
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v5, 0x3b

    if-ne v1, v5, :cond_2

    .line 36
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_2
    :goto_0
    const/16 v1, 0x2e

    .line 39
    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSuperClass()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 48
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->superClass:Ljava/lang/String;

    return-object v0
.end method

.method public isAnnotation()Z
    .locals 2

    .line 60
    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_ANNOTATION:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isEnum()Z
    .locals 2

    .line 56
    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_ENUM:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isInterface()Z
    .locals 2

    .line 52
    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_INTERFACE:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isProtected()Z
    .locals 2

    .line 68
    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_PROTECTED:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isPublic()Z
    .locals 2

    .line 64
    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_PUBLIC:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isStatic()Z
    .locals 2

    .line 72
    iget v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->accessFlags:I

    sget v1, Lnet/dongliu/apk/parser/struct/dex/DexClassStruct;->ACC_STATIC:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/DexClass;->classType:Ljava/lang/String;

    return-object v0
.end method
