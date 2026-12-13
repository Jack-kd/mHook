.class public final enum Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;
.super Ljava/lang/Enum;
.source "RxDialogChooseImage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LayoutType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

.field public static final enum NO_TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

.field public static final enum TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 234
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    const-string v1, "TITLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    const-string v2, "NO_TITLE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->NO_TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 233
    filled-new-array {v0, v1}, [Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    move-result-object v0

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->$VALUES:[Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 233
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;
    .locals 1

    .line 233
    const-class v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    return-object p0
.end method

.method public static values()[Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;
    .locals 1

    .line 233
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->$VALUES:[Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    invoke-virtual {v0}, [Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    return-object v0
.end method
