.class public Lnet/dongliu/apk/parser/struct/xml/Attributes;
.super Ljava/lang/Object;
.source "Attributes.java"


# instance fields
.field private final attributes:[Lnet/dongliu/apk/parser/struct/xml/Attribute;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-array p1, p1, [Lnet/dongliu/apk/parser/struct/xml/Attribute;

    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/xml/Attributes;->attributes:[Lnet/dongliu/apk/parser/struct/xml/Attribute;

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;)Lnet/dongliu/apk/parser/struct/xml/Attribute;
    .locals 5
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 24
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attributes;->attributes:[Lnet/dongliu/apk/parser/struct/xml/Attribute;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 25
    invoke-virtual {v3}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getBoolean(Ljava/lang/String;Z)Z
    .locals 0

    .line 50
    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return p2

    .line 51
    :cond_0
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getInt(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 56
    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 60
    :cond_0
    const-string v0, "0x"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 61
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x10

    invoke-static {p1, v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 63
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getLong(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 68
    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 72
    :cond_0
    const-string v0, "0x"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    .line 73
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x10

    invoke-static {p1, v0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;I)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    .line 75
    :cond_1
    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 38
    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->get(Ljava/lang/String;)Lnet/dongliu/apk/parser/struct/xml/Attribute;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 42
    :cond_0
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(ILnet/dongliu/apk/parser/struct/xml/Attribute;)V
    .locals 1

    .line 19
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attributes;->attributes:[Lnet/dongliu/apk/parser/struct/xml/Attribute;

    aput-object p2, v0, p1

    return-void
.end method

.method public size()I
    .locals 1

    .line 46
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attributes;->attributes:[Lnet/dongliu/apk/parser/struct/xml/Attribute;

    array-length v0, v0

    return v0
.end method

.method public values()[Lnet/dongliu/apk/parser/struct/xml/Attribute;
    .locals 1

    .line 82
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/xml/Attributes;->attributes:[Lnet/dongliu/apk/parser/struct/xml/Attribute;

    return-object v0
.end method
