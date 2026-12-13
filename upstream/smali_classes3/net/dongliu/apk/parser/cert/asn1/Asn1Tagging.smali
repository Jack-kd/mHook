.class public final enum Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
.super Ljava/lang/Enum;
.source "Asn1Tagging.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

.field public static final enum EXPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

.field public static final enum IMPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

.field public static final enum NORMAL:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 20
    new-instance v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    const-string v1, "NORMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->NORMAL:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    .line 21
    new-instance v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    const-string v2, "EXPLICIT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->EXPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    .line 22
    new-instance v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    const-string v3, "IMPLICIT"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->IMPLICIT:Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    .line 19
    filled-new-array {v0, v1, v2}, [Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->$VALUES:[Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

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

.method public static valueOf(Ljava/lang/String;)Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
    .locals 1

    .line 19
    const-class v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    return-object p0
.end method

.method public static values()[Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;
    .locals 1

    .line 19
    sget-object v0, Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->$VALUES:[Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    invoke-virtual {v0}, [Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/dongliu/apk/parser/cert/asn1/Asn1Tagging;

    return-object v0
.end method
