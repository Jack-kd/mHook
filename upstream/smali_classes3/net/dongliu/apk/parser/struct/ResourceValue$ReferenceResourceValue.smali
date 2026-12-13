.class public Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;
.super Lnet/dongliu/apk/parser/struct/ResourceValue;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResourceValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ReferenceResourceValue"
.end annotation


# direct methods
.method private constructor <init>(I)V
    .locals 0

    .line 132
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;-><init>(I)V

    return-void
.end method

.method synthetic constructor <init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V
    .locals 0

    .line 129
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;-><init>(I)V

    return-void
.end method

.method private static densityLevel(I)I
    .locals 1

    const v0, 0xfffe

    if-eq p0, v0, :cond_2

    const v0, 0xffff

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p0, :cond_1

    const/4 p0, 0x0

    :cond_1
    return p0

    :cond_2
    :goto_0
    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public getReferenceResourceId()J
    .locals 4

    .line 181
    iget v0, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;->value:I

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 9

    .line 137
    invoke-virtual {p0}, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;->getReferenceResourceId()J

    move-result-wide v0

    const-wide/32 v2, 0x1030000

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    const-wide/32 v2, 0x1031000

    cmp-long v2, v0, v2

    if-gez v2, :cond_0

    .line 140
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "@android:style/"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p2, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->sysStyle:Ljava/util/Map;

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 143
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "resourceId:0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-nez p1, :cond_1

    goto :goto_2

    .line 148
    :cond_1
    invoke-virtual {p1, v0, v1}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->getResourcesById(J)Ljava/util/List;

    move-result-object v0

    .line 154
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v3, 0x0

    move-object v4, v3

    move-object v5, v4

    move v3, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;

    .line 155
    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getType()Lnet/dongliu/apk/parser/struct/resource/Type;

    move-result-object v6

    .line 156
    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getTypeSpec()Lnet/dongliu/apk/parser/struct/resource/TypeSpec;

    move-result-object v7

    .line 157
    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getResourceEntry()Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

    move-result-object v5

    .line 158
    invoke-virtual {v6}, Lnet/dongliu/apk/parser/struct/resource/Type;->getLocale()Ljava/util/Locale;

    move-result-object v8

    invoke-static {p2, v8}, Lnet/dongliu/apk/parser/utils/Locales;->match(Ljava/util/Locale;Ljava/util/Locale;)I

    move-result v8

    .line 159
    invoke-virtual {v6}, Lnet/dongliu/apk/parser/struct/resource/Type;->getDensity()I

    move-result v6

    invoke-static {v6}, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;->densityLevel(I)I

    move-result v6

    if-le v8, v1, :cond_2

    move-object v4, v5

    move v3, v6

    move v1, v8

    goto :goto_1

    :cond_2
    if-le v6, v3, :cond_3

    move-object v4, v5

    move v3, v6

    :cond_3
    :goto_1
    move-object v5, v7

    goto :goto_0

    :cond_4
    if-nez v4, :cond_5

    :goto_2
    return-object v2

    :cond_5
    if-nez p2, :cond_6

    .line 173
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "@"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v4}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->getKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 175
    :cond_6
    invoke-virtual {v4, p1, p2}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
