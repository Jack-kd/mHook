.class public Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;
.super Ljava/lang/Object;
.source "ResourceTableMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap$AttributeType;,
        Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap$MapAttr;
    }
.end annotation


# instance fields
.field private data:Ljava/lang/String;

.field private nameRef:J

.field private resValue:Lnet/dongliu/apk/parser/struct/ResourceValue;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getData()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->data:Ljava/lang/String;

    return-object v0
.end method

.method public getNameRef()J
    .locals 2

    .line 17
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->nameRef:J

    return-wide v0
.end method

.method public getResValue()Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 1

    .line 25
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->resValue:Lnet/dongliu/apk/parser/struct/ResourceValue;

    return-object v0
.end method

.method public setData(Ljava/lang/String;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->data:Ljava/lang/String;

    return-void
.end method

.method public setNameRef(J)V
    .locals 0

    .line 21
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->nameRef:J

    return-void
.end method

.method public setResValue(Lnet/dongliu/apk/parser/struct/ResourceValue;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->resValue:Lnet/dongliu/apk/parser/struct/ResourceValue;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->data:Ljava/lang/String;

    return-object v0
.end method
