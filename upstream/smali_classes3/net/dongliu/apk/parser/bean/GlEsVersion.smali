.class public Lnet/dongliu/apk/parser/bean/GlEsVersion;
.super Ljava/lang/Object;
.source "GlEsVersion.java"


# instance fields
.field private final major:I

.field private final minor:I

.field private final required:Z


# direct methods
.method public constructor <init>(IIZ)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->major:I

    .line 15
    iput p2, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->minor:I

    .line 16
    iput-boolean p3, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->required:Z

    return-void
.end method


# virtual methods
.method public getMajor()I
    .locals 1

    .line 21
    iget v0, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->major:I

    return v0
.end method

.method public getMinor()I
    .locals 1

    .line 25
    iget v0, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->minor:I

    return v0
.end method

.method public isRequired()Z
    .locals 1

    .line 29
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->required:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->major:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/dongliu/apk/parser/bean/GlEsVersion;->minor:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
