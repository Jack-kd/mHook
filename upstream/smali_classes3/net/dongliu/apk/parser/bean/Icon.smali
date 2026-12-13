.class public Lnet/dongliu/apk/parser/bean/Icon;
.super Ljava/lang/Object;
.source "Icon.java"

# interfaces
.implements Lnet/dongliu/apk/parser/bean/IconFace;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x7876a7db53db56e5L


# instance fields
.field private final data:[B

.field private final density:I

.field private final path:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I[B)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/Icon;->path:Ljava/lang/String;

    .line 20
    iput p2, p0, Lnet/dongliu/apk/parser/bean/Icon;->density:I

    .line 21
    iput-object p3, p0, Lnet/dongliu/apk/parser/bean/Icon;->data:[B

    return-void
.end method


# virtual methods
.method public getData()[B
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 49
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/Icon;->data:[B

    return-object v0
.end method

.method public getDensity()I
    .locals 1

    .line 36
    iget v0, p0, Lnet/dongliu/apk/parser/bean/Icon;->density:I

    return v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 28
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/Icon;->path:Ljava/lang/String;

    return-object v0
.end method

.method public isFile()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Icon{path=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/Icon;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', density="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/dongliu/apk/parser/bean/Icon;->density:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/Icon;->data:[B

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    array-length v1, v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
