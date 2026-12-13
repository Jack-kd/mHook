.class public final enum Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;
.super Ljava/lang/Enum;
.source "Asn1TagClass.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

.field public static final enum APPLICATION:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

.field public static final enum AUTOMATIC:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

.field public static final enum CONTEXT_SPECIFIC:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

.field public static final enum PRIVATE:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

.field public static final enum UNIVERSAL:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 20
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    const-string v1, "UNIVERSAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->UNIVERSAL:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    .line 21
    new-instance v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    const-string v2, "APPLICATION"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->APPLICATION:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    .line 22
    new-instance v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    const-string v3, "CONTEXT_SPECIFIC"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->CONTEXT_SPECIFIC:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    .line 23
    new-instance v3, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    const-string v4, "PRIVATE"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->PRIVATE:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    .line 29
    new-instance v4, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    const-string v5, "AUTOMATIC"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->AUTOMATIC:Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    .line 19
    filled-new-array {v0, v1, v2, v3, v4}, [Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->$VALUES:[Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;
    .locals 1

    .line 19
    const-class v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    return-object p0
.end method

.method public static values()[Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;
    .locals 1

    .line 19
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->$VALUES:[Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    invoke-virtual {v0}, [Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/dongliu/apk/parser/cert/asn1/Asn1TagClass;

    return-object v0
.end method
