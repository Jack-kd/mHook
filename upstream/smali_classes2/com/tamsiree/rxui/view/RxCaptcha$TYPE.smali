.class public final enum Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;
.super Ljava/lang/Enum;
.source "RxCaptcha.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxCaptcha;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

.field public static final enum CHARS:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

.field public static final enum LETTER:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

.field public static final enum NUMBER:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 58
    new-instance v0, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    const-string v1, "NUMBER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;->NUMBER:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    .line 60
    new-instance v1, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    const-string v2, "LETTER"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;->LETTER:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    .line 62
    new-instance v2, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    const-string v3, "CHARS"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;->CHARS:Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    .line 56
    filled-new-array {v0, v1, v2}, [Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;->$VALUES:[Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 56
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;
    .locals 1

    .line 56
    const-class v0, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;
    .locals 1

    .line 56
    sget-object v0, Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;->$VALUES:[Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/RxCaptcha$TYPE;

    return-object v0
.end method
