.class Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "HexEditorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/activity/HexEditorActivity$HexAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "VH"
.end annotation


# instance fields
.field final asc:Landroid/widget/TextView;

.field final hex:Landroid/widget/TextView;

.field final off:Landroid/widget/TextView;

.field final synthetic this$1:Lcn/mhook/activity/HexEditorActivity$HexAdapter;


# direct methods
.method constructor <init>(Lcn/mhook/activity/HexEditorActivity$HexAdapter;Landroid/view/View;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;->this$1:Lcn/mhook/activity/HexEditorActivity$HexAdapter;

    .line 362
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 363
    sget p1, Lcn/mhook/mhook/R$id;->row_off:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;->off:Landroid/widget/TextView;

    .line 364
    sget p1, Lcn/mhook/mhook/R$id;->row_hex:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;->hex:Landroid/widget/TextView;

    .line 365
    sget p1, Lcn/mhook/mhook/R$id;->row_asc:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;->asc:Landroid/widget/TextView;

    return-void
.end method
