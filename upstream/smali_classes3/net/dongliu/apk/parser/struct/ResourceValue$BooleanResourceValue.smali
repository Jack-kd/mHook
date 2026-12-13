.class Lnet/dongliu/apk/parser/struct/ResourceValue$BooleanResourceValue;
.super Lnet/dongliu/apk/parser/struct/ResourceValue;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResourceValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BooleanResourceValue"
.end annotation


# direct methods
.method private constructor <init>(I)V
    .locals 0

    .line 94
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;-><init>(I)V

    return-void
.end method

.method synthetic constructor <init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V
    .locals 0

    .line 91
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue$BooleanResourceValue;-><init>(I)V

    return-void
.end method


# virtual methods
.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    .line 99
    iget p1, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$BooleanResourceValue;->value:I

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
