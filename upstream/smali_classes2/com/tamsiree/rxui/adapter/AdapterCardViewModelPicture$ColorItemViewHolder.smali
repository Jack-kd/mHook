.class public final Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;
.super Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;
.source "AdapterCardViewModelPicture.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ColorItemViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0016\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&J\u0010\u0010\'\u001a\u00020\"2\u0006\u0010(\u001a\u00020)H\u0016R\u001a\u0010\u0005\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\u0004R\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u001a\u0010\u000f\u001a\u00020\u0010X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014R\u001a\u0010\u0015\u001a\u00020\u0016X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u001a\u0010\u001b\u001a\u00020\u0016X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u0018\"\u0004\u0008\u001d\u0010\u001aR\u001a\u0010\u001e\u001a\u00020\u0016X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010\u0018\"\u0004\u0008 \u0010\u001a\u00a8\u0006*"
    }
    d2 = {
        "Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;",
        "Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;",
        "view",
        "Landroid/view/View;",
        "(Landroid/view/View;)V",
        "mContainerContent",
        "getMContainerContent",
        "()Landroid/view/View;",
        "setMContainerContent",
        "mIvPicture",
        "Landroid/widget/ImageView;",
        "getMIvPicture",
        "()Landroid/widget/ImageView;",
        "setMIvPicture",
        "(Landroid/widget/ImageView;)V",
        "mRxTextAutoZoom",
        "Lcom/tamsiree/rxui/view/RxTextAutoZoom;",
        "getMRxTextAutoZoom",
        "()Lcom/tamsiree/rxui/view/RxTextAutoZoom;",
        "setMRxTextAutoZoom",
        "(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)V",
        "mTvCollectDate",
        "Landroid/widget/TextView;",
        "getMTvCollectDate",
        "()Landroid/widget/TextView;",
        "setMTvCollectDate",
        "(Landroid/widget/TextView;)V",
        "mTvPointLa",
        "getMTvPointLa",
        "setMTvPointLa",
        "mTvPointLo",
        "getMTvPointLo",
        "setMTvPointLo",
        "onBind",
        "",
        "data",
        "Lcom/tamsiree/rxui/model/ModelPicture;",
        "position",
        "",
        "onItemExpand",
        "b",
        "",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private mContainerContent:Landroid/view/View;

.field private mIvPicture:Landroid/widget/ImageView;

.field private mRxTextAutoZoom:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

.field private mTvCollectDate:Landroid/widget/TextView;

.field private mTvPointLa:Landroid/widget/TextView;

.field private mTvPointLo:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 58
    sget v0, Lcom/tamsiree/rxui/R$id;->iv_picture:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "view.findViewById(R.id.iv_picture)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mIvPicture:Landroid/widget/ImageView;

    .line 59
    sget v0, Lcom/tamsiree/rxui/R$id;->container_list_content:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "view.findViewById(R.id.container_list_content)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mContainerContent:Landroid/view/View;

    .line 60
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_point_lo:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "view.findViewById(R.id.tv_point_lo)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvPointLo:Landroid/widget/TextView;

    .line 61
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_point_la:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "view.findViewById(R.id.tv_point_la)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvPointLa:Landroid/widget/TextView;

    .line 62
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_collect_date:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "view.findViewById(R.id.tv_collect_date)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvCollectDate:Landroid/widget/TextView;

    .line 63
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_number:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "view.findViewById(R.id.tv_number)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    iput-object p1, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mRxTextAutoZoom:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    return-void
.end method


# virtual methods
.method public final getMContainerContent()Landroid/view/View;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mContainerContent:Landroid/view/View;

    return-object v0
.end method

.method public final getMIvPicture()Landroid/widget/ImageView;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mIvPicture:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getMRxTextAutoZoom()Lcom/tamsiree/rxui/view/RxTextAutoZoom;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mRxTextAutoZoom:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    return-object v0
.end method

.method public final getMTvCollectDate()Landroid/widget/TextView;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvCollectDate:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getMTvPointLa()Landroid/widget/TextView;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvPointLa:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getMTvPointLo()Landroid/widget/TextView;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvPointLo:Landroid/widget/TextView;

    return-object v0
.end method

.method public final onBind(Lcom/tamsiree/rxui/model/ModelPicture;I)V
    .locals 3

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-virtual {p0}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/model/ModelPicture;->getPicturePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/io/File;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->thumbnail(F)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mIvPicture:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 51
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvCollectDate:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/model/ModelPicture;->getDate()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvPointLo:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/model/ModelPicture;->getLongitude()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvPointLa:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/model/ModelPicture;->getLatitude()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    iget-object p1, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mRxTextAutoZoom:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u7b2c "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u5f20"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/RxTextAutoZoom;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onItemExpand(Z)V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mContainerContent:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final setMContainerContent(Landroid/view/View;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iput-object p1, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mContainerContent:Landroid/view/View;

    return-void
.end method

.method public final setMIvPicture(Landroid/widget/ImageView;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iput-object p1, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mIvPicture:Landroid/widget/ImageView;

    return-void
.end method

.method public final setMRxTextAutoZoom(Lcom/tamsiree/rxui/view/RxTextAutoZoom;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    iput-object p1, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mRxTextAutoZoom:Lcom/tamsiree/rxui/view/RxTextAutoZoom;

    return-void
.end method

.method public final setMTvCollectDate(Landroid/widget/TextView;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    iput-object p1, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvCollectDate:Landroid/widget/TextView;

    return-void
.end method

.method public final setMTvPointLa(Landroid/widget/TextView;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    iput-object p1, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvPointLa:Landroid/widget/TextView;

    return-void
.end method

.method public final setMTvPointLo(Landroid/widget/TextView;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    iput-object p1, p0, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture$ColorItemViewHolder;->mTvPointLo:Landroid/widget/TextView;

    return-void
.end method
