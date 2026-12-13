.class public abstract Lnet/dongliu/apk/parser/struct/ResourceValue;
.super Ljava/lang/Object;
.source "ResourceValue.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/dongliu/apk/parser/struct/ResourceValue$RawValue;,
        Lnet/dongliu/apk/parser/struct/ResourceValue$FractionValue;,
        Lnet/dongliu/apk/parser/struct/ResourceValue$DimensionValue;,
        Lnet/dongliu/apk/parser/struct/ResourceValue$RGBResourceValue;,
        Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;,
        Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;,
        Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;,
        Lnet/dongliu/apk/parser/struct/ResourceValue$BooleanResourceValue;,
        Lnet/dongliu/apk/parser/struct/ResourceValue$HexadecimalResourceValue;,
        Lnet/dongliu/apk/parser/struct/ResourceValue$DecimalResourceValue;
    }
.end annotation


# instance fields
.field protected final value:I


# direct methods
.method protected constructor <init>(I)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lnet/dongliu/apk/parser/struct/ResourceValue;->value:I

    return-void
.end method

.method public static bool(I)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2

    .line 35
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$BooleanResourceValue;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$BooleanResourceValue;-><init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V

    return-object v0
.end method

.method public static decimal(I)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2

    .line 27
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$DecimalResourceValue;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$DecimalResourceValue;-><init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V

    return-object v0
.end method

.method public static dimension(I)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2

    .line 55
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$DimensionValue;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$DimensionValue;-><init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V

    return-object v0
.end method

.method public static fraction(I)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2

    .line 59
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$FractionValue;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$FractionValue;-><init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V

    return-object v0
.end method

.method public static hexadecimal(I)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2

    .line 31
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$HexadecimalResourceValue;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$HexadecimalResourceValue;-><init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V

    return-object v0
.end method

.method public static nullValue()Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 1

    .line 47
    invoke-static {}, Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;->access$500()Lnet/dongliu/apk/parser/struct/ResourceValue$NullResourceValue;

    move-result-object v0

    return-object v0
.end method

.method public static raw(IS)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2

    .line 63
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$RawValue;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$RawValue;-><init>(ISLnet/dongliu/apk/parser/struct/ResourceValue$1;)V

    return-object v0
.end method

.method public static reference(I)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2

    .line 43
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;-><init>(ILnet/dongliu/apk/parser/struct/ResourceValue$1;)V

    return-object v0
.end method

.method public static rgb(II)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2

    .line 51
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$RGBResourceValue;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$RGBResourceValue;-><init>(IILnet/dongliu/apk/parser/struct/ResourceValue$1;)V

    return-object v0
.end method

.method public static string(ILnet/dongliu/apk/parser/struct/StringPool;)Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 2

    .line 39
    new-instance v0, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$StringResourceValue;-><init>(ILnet/dongliu/apk/parser/struct/StringPool;Lnet/dongliu/apk/parser/struct/ResourceValue$1;)V

    return-object v0
.end method


# virtual methods
.method public abstract toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
.end method
