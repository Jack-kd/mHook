.class Lnet/dongliu/apk/parser/struct/ResourceValue$HexadecimalResourceValue;
.super Lnet/dongliu/apk/parser/struct/ResourceValue;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/dongliu/apk/parser/struct/ResourceValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HexadecimalResourceValue"
.end annotation


# direct methods
.method private constructor <init>(I)V
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue;-><init>(I)V

    return-void
.end method

.method synthetic constructor <init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V
    .locals 0

    .line 79
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/struct/ResourceValue$HexadecimalResourceValue;-><init>(I)V

    return-void
.end method


# virtual methods
.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    .line 87
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "0x"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lnet/dongliu/apk/parser/struct/ResourceValue$HexadecimalResourceValue;->value:I

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
