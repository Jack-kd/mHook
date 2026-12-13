.class Lnet/dongliu/apk/parser/utils/ResourceFetcher$1;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "ResourceFetcher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/dongliu/apk/parser/utils/ResourceFetcher;->parseAttributeXml(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/dongliu/apk/parser/utils/ResourceFetcher;

.field final synthetic val$attrIds:Ljava/util/List;


# direct methods
.method constructor <init>(Lnet/dongliu/apk/parser/utils/ResourceFetcher;Ljava/util/List;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lnet/dongliu/apk/parser/utils/ResourceFetcher$1;->this$0:Lnet/dongliu/apk/parser/utils/ResourceFetcher;

    iput-object p2, p0, Lnet/dongliu/apk/parser/utils/ResourceFetcher$1;->val$attrIds:Ljava/util/List;

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    .line 48
    const-string p1, "public"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    const-string p1, "type"

    invoke-interface {p4, p1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 55
    :cond_1
    const-string p2, "attr"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 57
    const-string p1, "id"

    invoke-interface {p4, p1}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 61
    :cond_2
    const-string p2, "name"

    invoke-interface {p4, p2}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 62
    const-string p3, "0x"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_3

    const/4 p3, 0x2

    .line 63
    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_3
    const/16 p3, 0x10

    .line 65
    invoke-static {p1, p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    .line 66
    iget-object p3, p0, Lnet/dongliu/apk/parser/utils/ResourceFetcher$1;->val$attrIds:Ljava/util/List;

    new-instance p4, Lnet/dongliu/apk/parser/utils/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p4, p1, p2}, Lnet/dongliu/apk/parser/utils/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p3, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_0
    return-void
.end method
