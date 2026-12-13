.class Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "RxTextRoundProgress.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress;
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
            "Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field colorTextProgress:I

.field textProgress:Ljava/lang/String;

.field textProgressMargin:I

.field textProgressSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 308
    new-instance v0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState$1;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState$1;-><init>()V

    sput-object v0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 288
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 290
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->colorTextProgress:I

    .line 291
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgressSize:I

    .line 292
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgressMargin:I

    .line 294
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgress:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$1;)V
    .locals 0

    .line 276
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Parcelable;)V
    .locals 0

    .line 284
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 299
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 301
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->colorTextProgress:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 302
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgressSize:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 303
    iget p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgressMargin:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 305
    iget-object p2, p0, Lcom/tamsiree/rxui/view/roundprogressbar/RxTextRoundProgress$SavedState;->textProgress:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
