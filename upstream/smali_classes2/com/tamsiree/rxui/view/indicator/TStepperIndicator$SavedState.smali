.class Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;
.super Landroid/view/View$BaseSavedState;
.source "TStepperIndicator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;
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
            "Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mCurrentStep:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1272
    new-instance v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState$1;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState$1;-><init>()V

    sput-object v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .locals 0

    .line 1290
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcel;)V

    .line 1291
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;->mCurrentStep:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;)V
    .locals 0

    .line 1269
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcelable;)V
    .locals 0

    .line 1286
    invoke-direct {p0, p1}, Landroid/view/View$BaseSavedState;-><init>(Landroid/os/Parcelable;)V

    return-void
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;)I
    .locals 0

    .line 1269
    iget p0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;->mCurrentStep:I

    return p0
.end method

.method static synthetic access$202(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;I)I
    .locals 0

    .line 1269
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;->mCurrentStep:I

    return p1
.end method


# virtual methods
.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1296
    invoke-super {p0, p1, p2}, Landroid/view/View$BaseSavedState;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1297
    iget p2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;->mCurrentStep:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
