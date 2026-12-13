.class public Lnet/dongliu/apk/parser/bean/IconPath;
.super Ljava/lang/Object;
.source "IconPath.java"


# instance fields
.field private density:I

.field private path:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/IconPath;->path:Ljava/lang/String;

    .line 12
    iput p2, p0, Lnet/dongliu/apk/parser/bean/IconPath;->density:I

    return-void
.end method


# virtual methods
.method public getDensity()I
    .locals 1

    .line 27
    iget v0, p0, Lnet/dongliu/apk/parser/bean/IconPath;->density:I

    return v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/IconPath;->path:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IconPath{path=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/IconPath;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', density="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/dongliu/apk/parser/bean/IconPath;->density:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
