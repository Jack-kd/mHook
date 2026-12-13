.class public final enum Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;
.super Ljava/lang/Enum;
.source "RxDialogShapeLoading.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RxCancelType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

.field public static final enum error:Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

.field public static final enum info:Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

.field public static final enum normal:Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

.field public static final enum success:Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 91
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    const-string v1, "normal"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;->normal:Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    const-string v2, "error"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;->error:Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    new-instance v2, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    const-string v3, "success"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;->success:Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    new-instance v3, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    const-string v4, "info"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;->info:Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;->$VALUES:[Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 91
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;
    .locals 1

    .line 91
    const-class v0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;
    .locals 1

    .line 91
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;->$VALUES:[Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;

    return-object v0
.end method
