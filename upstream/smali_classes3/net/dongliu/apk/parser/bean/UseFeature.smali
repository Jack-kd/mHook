.class public Lnet/dongliu/apk/parser/bean/UseFeature;
.super Ljava/lang/Object;
.source "UseFeature.java"


# instance fields
.field private final name:Ljava/lang/String;

.field private final required:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->name:Ljava/lang/String;

    .line 14
    iput-boolean p2, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->required:Z

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->name:Ljava/lang/String;

    return-object v0
.end method

.method public isRequired()Z
    .locals 1

    .line 22
    iget-boolean v0, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->required:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lnet/dongliu/apk/parser/bean/UseFeature;->name:Ljava/lang/String;

    return-object v0
.end method
