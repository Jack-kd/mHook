.class public Lnet/dongliu/apk/parser/bean/AdaptiveIcon;
.super Ljava/lang/Object;
.source "AdaptiveIcon.java"

# interfaces
.implements Lnet/dongliu/apk/parser/bean/IconFace;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x3a16c5b63e8be268L


# instance fields
.field private final background:Lnet/dongliu/apk/parser/bean/Icon;

.field private final foreground:Lnet/dongliu/apk/parser/bean/Icon;


# direct methods
.method public constructor <init>(Lnet/dongliu/apk/parser/bean/Icon;Lnet/dongliu/apk/parser/bean/Icon;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;->foreground:Lnet/dongliu/apk/parser/bean/Icon;

    .line 15
    iput-object p2, p0, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;->background:Lnet/dongliu/apk/parser/bean/Icon;

    return-void
.end method


# virtual methods
.method public getBackground()Lnet/dongliu/apk/parser/bean/Icon;
    .locals 1

    .line 30
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;->background:Lnet/dongliu/apk/parser/bean/Icon;

    return-object v0
.end method

.method public getData()[B
    .locals 1

    .line 48
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;->foreground:Lnet/dongliu/apk/parser/bean/Icon;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/bean/Icon;->getData()[B

    move-result-object v0

    return-object v0
.end method

.method public getForeground()Lnet/dongliu/apk/parser/bean/Icon;
    .locals 1

    .line 23
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;->foreground:Lnet/dongliu/apk/parser/bean/Icon;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;->foreground:Lnet/dongliu/apk/parser/bean/Icon;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/bean/Icon;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isFile()Z
    .locals 1

    .line 43
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;->foreground:Lnet/dongliu/apk/parser/bean/Icon;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/bean/Icon;->isFile()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AdaptiveIcon{foreground="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;->foreground:Lnet/dongliu/apk/parser/bean/Icon;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", background="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/bean/AdaptiveIcon;->background:Lnet/dongliu/apk/parser/bean/Icon;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
