.class Lcn/mhook/activity/HexEditorActivity$HexAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "HexEditorActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/activity/HexEditorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HexAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/HexEditorActivity;


# direct methods
.method private constructor <init>(Lcn/mhook/activity/HexEditorActivity;)V
    .locals 0

    .line 358
    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->this$0:Lcn/mhook/activity/HexEditorActivity;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/activity/HexEditorActivity;Lcn/mhook/activity/HexEditorActivity-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/HexEditorActivity$HexAdapter;-><init>(Lcn/mhook/activity/HexEditorActivity;)V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 390
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->this$0:Lcn/mhook/activity/HexEditorActivity;

    invoke-static {v0}, Lcn/mhook/activity/HexEditorActivity;->-$$Nest$fgetdata(Lcn/mhook/activity/HexEditorActivity;)[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x7

    div-int/lit8 v0, v0, 0x8

    return v0
.end method

.method synthetic lambda$onBindViewHolder$0$cn-mhook-activity-HexEditorActivity$HexAdapter(ILandroid/view/View;)V
    .locals 0

    .line 385
    iget-object p2, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->this$0:Lcn/mhook/activity/HexEditorActivity;

    invoke-static {p2, p1}, Lcn/mhook/activity/HexEditorActivity;->-$$Nest$meditRow(Lcn/mhook/activity/HexEditorActivity;I)V

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 358
    check-cast p1, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->onBindViewHolder(Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;I)V

    return-void
.end method

.method public onBindViewHolder(Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;I)V
    .locals 6

    mul-int/lit8 v0, p2, 0x8

    .line 379
    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->this$0:Lcn/mhook/activity/HexEditorActivity;

    invoke-static {v1}, Lcn/mhook/activity/HexEditorActivity;->-$$Nest$fgetdata(Lcn/mhook/activity/HexEditorActivity;)[B

    move-result-object v1

    array-length v1, v1

    sub-int/2addr v1, v0

    const/16 v2, 0x8

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 380
    iget-object v2, p1, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;->off:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%08X"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 381
    iget-object v2, p1, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;->hex:Landroid/widget/TextView;

    iget-object v3, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->this$0:Lcn/mhook/activity/HexEditorActivity;

    invoke-static {v3}, Lcn/mhook/activity/HexEditorActivity;->-$$Nest$fgetdata(Lcn/mhook/activity/HexEditorActivity;)[B

    move-result-object v3

    invoke-static {v3, v0, v1}, Lcn/mhook/activity/HexEditorActivity;->hexOf([BII)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 382
    iget-object v2, p1, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;->asc:Landroid/widget/TextView;

    iget-object v3, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->this$0:Lcn/mhook/activity/HexEditorActivity;

    invoke-static {v3}, Lcn/mhook/activity/HexEditorActivity;->-$$Nest$fgetdata(Lcn/mhook/activity/HexEditorActivity;)[B

    move-result-object v3

    invoke-static {v3, v0, v1}, Lcn/mhook/activity/HexEditorActivity;->ascOf([BII)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 383
    iget-object v2, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->this$0:Lcn/mhook/activity/HexEditorActivity;

    invoke-static {v2}, Lcn/mhook/activity/HexEditorActivity;->-$$Nest$fgethlStart(Lcn/mhook/activity/HexEditorActivity;)I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_0

    iget-object v2, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->this$0:Lcn/mhook/activity/HexEditorActivity;

    invoke-static {v2}, Lcn/mhook/activity/HexEditorActivity;->-$$Nest$fgethlEnd(Lcn/mhook/activity/HexEditorActivity;)I

    move-result v2

    if-ge v0, v2, :cond_0

    add-int/2addr v0, v1

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->this$0:Lcn/mhook/activity/HexEditorActivity;

    invoke-static {v1}, Lcn/mhook/activity/HexEditorActivity;->-$$Nest$fgethlStart(Lcn/mhook/activity/HexEditorActivity;)I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v3

    .line 384
    :goto_0
    iget-object v1, p1, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;->itemView:Landroid/view/View;

    if-eqz v0, :cond_1

    const v3, 0x66ffc107

    :cond_1
    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 385
    iget-object p1, p1, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;->itemView:Landroid/view/View;

    new-instance v0, Lcn/mhook/activity/HexEditorActivity$HexAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcn/mhook/activity/HexEditorActivity$HexAdapter$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/activity/HexEditorActivity$HexAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 358
    invoke-virtual {p0, p1, p2}, Lcn/mhook/activity/HexEditorActivity$HexAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;
    .locals 2

    .line 372
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcn/mhook/mhook/R$layout;->item_hex_row:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 373
    new-instance p2, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;

    invoke-direct {p2, p0, p1}, Lcn/mhook/activity/HexEditorActivity$HexAdapter$VH;-><init>(Lcn/mhook/activity/HexEditorActivity$HexAdapter;Landroid/view/View;)V

    return-object p2
.end method
