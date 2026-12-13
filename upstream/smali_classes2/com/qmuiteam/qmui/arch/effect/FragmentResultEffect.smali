.class public Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;
.super Lcom/qmuiteam/qmui/arch/effect/Effect;
.source "FragmentResultEffect.java"


# instance fields
.field private final mIntent:Landroid/content/Intent;

.field private final mRequestCode:I

.field private final mRequestFragmentUUid:I

.field private final mResultCode:I


# direct methods
.method public constructor <init>(IIILandroid/content/Intent;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/effect/Effect;-><init>()V

    .line 30
    iput p1, p0, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->mRequestFragmentUUid:I

    .line 31
    iput p2, p0, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->mResultCode:I

    .line 32
    iput p3, p0, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->mRequestCode:I

    .line 33
    iput-object p4, p0, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->mIntent:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public getIntent()Landroid/content/Intent;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->mIntent:Landroid/content/Intent;

    return-object v0
.end method

.method public getRequestCode()I
    .locals 1

    .line 37
    iget v0, p0, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->mRequestCode:I

    return v0
.end method

.method public getRequestFragmentUUid()I
    .locals 1

    .line 49
    iget v0, p0, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->mRequestFragmentUUid:I

    return v0
.end method

.method public getResultCode()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/qmuiteam/qmui/arch/effect/FragmentResultEffect;->mResultCode:I

    return v0
.end method
