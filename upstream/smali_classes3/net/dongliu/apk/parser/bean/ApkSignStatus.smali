.class public final enum Lnet/dongliu/apk/parser/bean/ApkSignStatus;
.super Ljava/lang/Enum;
.source "ApkSignStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lnet/dongliu/apk/parser/bean/ApkSignStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lnet/dongliu/apk/parser/bean/ApkSignStatus;

.field public static final enum incorrect:Lnet/dongliu/apk/parser/bean/ApkSignStatus;

.field public static final enum notSigned:Lnet/dongliu/apk/parser/bean/ApkSignStatus;

.field public static final enum signed:Lnet/dongliu/apk/parser/bean/ApkSignStatus;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 8
    new-instance v0, Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    const-string v1, "notSigned"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lnet/dongliu/apk/parser/bean/ApkSignStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lnet/dongliu/apk/parser/bean/ApkSignStatus;->notSigned:Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    .line 10
    new-instance v1, Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    const-string v2, "incorrect"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lnet/dongliu/apk/parser/bean/ApkSignStatus;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lnet/dongliu/apk/parser/bean/ApkSignStatus;->incorrect:Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    .line 11
    new-instance v2, Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    const-string v3, "signed"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lnet/dongliu/apk/parser/bean/ApkSignStatus;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lnet/dongliu/apk/parser/bean/ApkSignStatus;->signed:Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    .line 7
    filled-new-array {v0, v1, v2}, [Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/bean/ApkSignStatus;->$VALUES:[Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkSignStatus;
    .locals 1

    .line 7
    const-class v0, Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    return-object p0
.end method

.method public static values()[Lnet/dongliu/apk/parser/bean/ApkSignStatus;
    .locals 1

    .line 7
    sget-object v0, Lnet/dongliu/apk/parser/bean/ApkSignStatus;->$VALUES:[Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    invoke-virtual {v0}, [Lnet/dongliu/apk/parser/bean/ApkSignStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/dongliu/apk/parser/bean/ApkSignStatus;

    return-object v0
.end method
