.class synthetic Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$7;
.super Ljava/lang/Object;
.source "RxDialogChooseImage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$tamsiree$rxui$view$dialog$RxDialogChooseImage$LayoutType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 122
    invoke-static {}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->values()[Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$7;->$SwitchMap$com$tamsiree$rxui$view$dialog$RxDialogChooseImage$LayoutType:[I

    :try_start_0
    sget-object v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$7;->$SwitchMap$com$tamsiree$rxui$view$dialog$RxDialogChooseImage$LayoutType:[I

    sget-object v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->NO_TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
