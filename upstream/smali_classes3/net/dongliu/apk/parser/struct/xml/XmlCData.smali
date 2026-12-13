.class public Lnet/dongliu/apk/parser/struct/xml/XmlCData;
.super Ljava/lang/Object;
.source "XmlCData.java"


# static fields
.field public static final CDATA_END:Ljava/lang/String; = "]]>"

.field public static final CDATA_START:Ljava/lang/String; = "<![CDATA["


# instance fields
.field private data:Ljava/lang/String;

.field private typedData:Lnet/dongliu/apk/parser/struct/ResourceValue;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getData()Ljava/lang/String;
    .locals 1

    .line 39
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->data:Ljava/lang/String;

    return-object v0
.end method

.method public getTypedData()Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 1

    .line 47
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->typedData:Lnet/dongliu/apk/parser/struct/ResourceValue;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 55
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->value:Ljava/lang/String;

    return-object v0
.end method

.method public setData(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->data:Ljava/lang/String;

    return-void
.end method

.method public setTypedData(Lnet/dongliu/apk/parser/struct/ResourceValue;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->typedData:Lnet/dongliu/apk/parser/struct/ResourceValue;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->value:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "XmlCData{data=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', typedData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->typedData:Lnet/dongliu/apk/parser/struct/ResourceValue;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 3

    .line 31
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->data:Ljava/lang/String;

    const-string v1, "]]>"

    const-string v2, "<![CDATA["

    if-eqz v0, :cond_0

    .line 32
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->data:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 34
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lnet/dongliu/apk/parser/struct/xml/XmlCData;->typedData:Lnet/dongliu/apk/parser/struct/ResourceValue;

    invoke-virtual {v2, p1, p2}, Lnet/dongliu/apk/parser/struct/ResourceValue;->toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
