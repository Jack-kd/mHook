.class Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "RxIconRoundProgress.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress;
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
            "Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field colorIconBackground:I

.field iconHeight:I

.field iconPadding:I

.field iconPaddingBottom:I

.field iconPaddingLeft:I

.field iconPaddingRight:I

.field iconPaddingTop:I

.field iconResource:I

.field iconSize:I

.field iconWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 341
    new-instance v0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState$1;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState$1;-><init>()V

    sput-object v0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 311
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 313
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconResource:I

    .line 314
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconSize:I

    .line 315
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconWidth:I

    .line 316
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconHeight:I

    .line 317
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPadding:I

    .line 318
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingLeft:I

    .line 319
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingRight:I

    .line 320
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingTop:I

    .line 321
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingBottom:I

    .line 322
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->colorIconBackground:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$1;)V
    .locals 0

    .line 294
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
    .locals 0

    .line 307
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 327
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 329
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconResource:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 330
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconSize:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 331
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconWidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 332
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconHeight:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 333
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPadding:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 334
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingLeft:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 335
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingRight:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 336
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingTop:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 337
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->iconPaddingBottom:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 338
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxIconRoundProgress$SavedState;->colorIconBackground:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
