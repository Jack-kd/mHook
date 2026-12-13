.class public Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;
.super Ljava/lang/Object;
.source "XmlNamespaces.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/parser/XmlNamespaces;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "XmlNamespace"
.end annotation


# instance fields
.field private prefix:Ljava/lang/String;

.field private uri:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->prefix:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->uri:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lnet/dongliu/apk/parser/parser/XmlNamespaces$1;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2}, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->uri:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->prefix:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_6

    .line 84
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 86
    :cond_1
    check-cast p1, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;

    .line 88
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->prefix:Ljava/lang/String;

    if-nez v2, :cond_2

    iget-object v3, p1, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->prefix:Ljava/lang/String;

    if-eqz v3, :cond_2

    return v1

    .line 89
    :cond_2
    iget-object v3, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->uri:Ljava/lang/String;

    if-nez v3, :cond_3

    iget-object v3, p1, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->uri:Ljava/lang/String;

    if-eqz v3, :cond_3

    return v1

    :cond_3
    if-eqz v2, :cond_4

    .line 90
    iget-object v3, p1, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->prefix:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    .line 91
    :cond_4
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->uri:Ljava/lang/String;

    if-eqz v2, :cond_5

    iget-object p1, p1, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->uri:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    return v1

    :cond_5
    return v0

    :cond_6
    :goto_0
    return v1
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->prefix:Ljava/lang/String;

    return-object v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->uri:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 98
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->prefix:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 99
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->uri:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method
