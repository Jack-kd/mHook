.class public Lnet/dongliu/apk/parser/struct/xml/Attribute;
.super Ljava/lang/Object;
.source "Attribute.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/dongliu/apk/parser/struct/xml/Attribute$AttrIds;
    }
.end annotation


# instance fields
.field private name:Ljava/lang/String;

.field private namespace:Ljava/lang/String;

.field private rawValue:Ljava/lang/String;

.field private typedValue:Lnet/dongliu/apk/parser/struct/ResourceValue;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNamespace()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->namespace:Ljava/lang/String;

    return-object v0
.end method

.method public getRawValue()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->rawValue:Ljava/lang/String;

    return-object v0
.end method

.method public getTypedValue()Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 1

    .line 80
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->typedValue:Lnet/dongliu/apk/parser/struct/ResourceValue;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->name:Ljava/lang/String;

    return-void
.end method

.method public setNamespace(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->namespace:Ljava/lang/String;

    return-void
.end method

.method public setRawValue(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->rawValue:Ljava/lang/String;

    return-void
.end method

.method public setTypedValue(Lnet/dongliu/apk/parser/struct/ResourceValue;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->typedValue:Lnet/dongliu/apk/parser/struct/ResourceValue;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->value:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Attribute{name=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', namespace=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->namespace:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->rawValue:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-object v0

    .line 28
    :cond_0
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attribute;->typedValue:Lnet/dongliu/apk/parser/struct/ResourceValue;

    if-eqz v0, :cond_1

    .line 29
    invoke-virtual {v0, p1, p2}, Lnet/dongliu/apk/parser/struct/ResourceValue;->toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 32
    :cond_1
    const-string p1, ""

    return-object p1
.end method
