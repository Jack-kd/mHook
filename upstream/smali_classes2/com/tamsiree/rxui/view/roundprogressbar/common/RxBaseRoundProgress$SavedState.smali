.class Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "RxBaseRoundProgress.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SavedState"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field colorBackground:I

.field colorProgress:I

.field colorSecondaryProgress:I

.field isReverse:Z

.field max:F

.field padding:I

.field progress:F

.field radius:I

.field secondaryProgress:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 444
    new-instance v0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState$1;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState$1;-><init>()V

    sput-object v0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 412
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 413
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->max:F

    .line 414
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->progress:F

    .line 415
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->secondaryProgress:F

    .line 417
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->radius:I

    .line 418
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->padding:I

    .line 420
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorBackground:I

    .line 421
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorProgress:I

    .line 422
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorSecondaryProgress:I

    .line 424
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->isReverse:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$1;)V
    .locals 0

    .line 393
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
    .locals 0

    .line 408
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 429
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 430
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->max:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 431
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->progress:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 432
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->secondaryProgress:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 434
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->radius:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 435
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->padding:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 437
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorBackground:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 438
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorProgress:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 439
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->colorSecondaryProgress:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 441
    iget-boolean p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/common/RxBaseRoundProgress$SavedState;->isReverse:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    return-void
.end method
