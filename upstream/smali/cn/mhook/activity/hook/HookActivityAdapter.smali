.class public Lcn/mhook/activity/hook/HookActivityAdapter;
.super Lcom/chad/library/adapter/base/BaseQuickAdapter;
.source "HookActivityAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
        "Lcn/mhook/activity/hook/HookActivityItem;",
        "Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private selectListener:Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;

.field private selectMode:Z

.field private selected:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetactivity(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetselectListener(Lcn/mhook/activity/hook/HookActivityAdapter;)Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selectListener:Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetselectMode(Lcn/mhook/activity/hook/HookActivityAdapter;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selectMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowItemMenu(Lcn/mhook/activity/hook/HookActivityAdapter;Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->showItemMenu(Lcn/mhook/activity/hook/HookActivityItem;)V

    return-void
.end method

.method public constructor <init>(ILjava/util/List;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcn/mhook/activity/hook/HookActivityItem;",
            ">;",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/chad/library/adapter/base/BaseQuickAdapter;-><init>(ILjava/util/List;)V

    const/4 p1, 0x0

    .line 37
    iput-boolean p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selectMode:Z

    .line 38
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selected:Ljava/util/Set;

    .line 43
    iput-object p3, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->activity:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$000(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lcn/mhook/activity/hook/HookActivityAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method private showItemMenu(Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 3

    const/4 v0, 0x4

    .line 139
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string/jumbo v2, "\u6253\u5f00\u5e94\u7528"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string/jumbo v2, "\u4fee\u6539\u914d\u7f6e"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string/jumbo v2, "\u4ee5\u8c03\u8bd5\u6a21\u5f0f\u542f\u52a8"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string/jumbo v2, "\u5206\u4eab\u914d\u7f6e"

    aput-object v2, v0, v1

    .line 140
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-virtual {p1}, Lcn/mhook/activity/hook/HookActivityItem;->getAppName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/hook/HookActivityAdapter$5;

    invoke-direct {v2, p0, p1}, Lcn/mhook/activity/hook/HookActivityAdapter$5;-><init>(Lcn/mhook/activity/hook/HookActivityAdapter;Lcn/mhook/activity/hook/HookActivityItem;)V

    .line 142
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 177
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method protected convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 5

    .line 54
    sget v0, Lcn/mhook/mhook/R$id;->appName:I

    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getAppName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->ver:I

    .line 55
    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getVer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->pkg:I

    .line 56
    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getPkg()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->detail:I

    .line 57
    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getDetail()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->author:I

    .line 58
    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getAuthor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$id;->time:I

    .line 59
    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getTime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    .line 61
    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 62
    sget v0, Lcn/mhook/mhook/R$id;->num_backgroud:I

    invoke-virtual {p1, v0, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->setVisible(IZ)Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;

    .line 65
    :cond_0
    sget v0, Lcn/mhook/mhook/R$id;->selectBox:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 66
    iget-boolean v2, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selectMode:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 67
    iget-boolean v2, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selectMode:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selected:Ljava/util/Set;

    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v1

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 68
    sget v0, Lcn/mhook/mhook/R$id;->cfgInfoItem:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcn/mhook/activity/hook/HookActivityAdapter$1;

    invoke-direct {v2, p0, p2}, Lcn/mhook/activity/hook/HookActivityAdapter$1;-><init>(Lcn/mhook/activity/hook/HookActivityAdapter;Lcn/mhook/activity/hook/HookActivityItem;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 80
    sget v0, Lcn/mhook/mhook/R$id;->cfgInfoItem:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcn/mhook/activity/hook/HookActivityAdapter$2;

    invoke-direct {v2, p0, p2}, Lcn/mhook/activity/hook/HookActivityAdapter$2;-><init>(Lcn/mhook/activity/hook/HookActivityAdapter;Lcn/mhook/activity/hook/HookActivityItem;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 94
    sget v0, Lcn/mhook/mhook/R$id;->enableTip:I

    invoke-virtual {p1, v0}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 95
    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getEnable()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 96
    const-string/jumbo v2, "\u5df2\u542f\u7528"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2

    .line 99
    :cond_3
    const-string/jumbo v2, "\u5df2\u7981\u7528"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v4, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    :goto_2
    sget v2, Lcn/mhook/mhook/R$id;->enableLayout:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    new-instance v4, Lcn/mhook/activity/hook/HookActivityAdapter$3;

    invoke-direct {v4, p0, v0, p2}, Lcn/mhook/activity/hook/HookActivityAdapter$3;-><init>(Lcn/mhook/activity/hook/HookActivityAdapter;Landroid/widget/TextView;Lcn/mhook/activity/hook/HookActivityItem;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getPkg()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/tamsiree/rxkit/RxAppTool;->getAppVersionName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 118
    invoke-virtual {p2}, Lcn/mhook/activity/hook/HookActivityItem;->getVer()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v1, v3

    .line 121
    :cond_4
    sget v2, Lcn/mhook/mhook/R$id;->err:I

    invoke-virtual {p1, v2}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 122
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-nez v1, :cond_5

    sget v1, Lcn/mhook/mhook/R$color;->md_success:I

    goto :goto_3

    :cond_5
    sget v1, Lcn/mhook/mhook/R$color;->md_danger:I

    :goto_3
    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 124
    sget v1, Lcn/mhook/mhook/R$id;->errLayout:I

    invoke-virtual {p1, v1}, Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcn/mhook/activity/hook/HookActivityAdapter$4;

    invoke-direct {v1, p0, p2, v0}, Lcn/mhook/activity/hook/HookActivityAdapter$4;-><init>(Lcn/mhook/activity/hook/HookActivityAdapter;Lcn/mhook/activity/hook/HookActivityItem;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected bridge synthetic convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Ljava/lang/Object;)V
    .locals 0

    .line 34
    check-cast p2, Lcn/mhook/activity/hook/HookActivityItem;

    invoke-virtual {p0, p1, p2}, Lcn/mhook/activity/hook/HookActivityAdapter;->convert(Lcom/chad/library/adapter/base/viewholder/BaseViewHolder;Lcn/mhook/activity/hook/HookActivityItem;)V

    return-void
.end method

.method public isSelectMode()Z
    .locals 1

    .line 189
    iget-boolean v0, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selectMode:Z

    return v0
.end method

.method public setSelectListener(Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selectListener:Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;

    return-void
.end method

.method public setSelectMode(Z)V
    .locals 0

    .line 193
    iput-boolean p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selectMode:Z

    .line 194
    invoke-virtual {p0}, Lcn/mhook/activity/hook/HookActivityAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setSelected(Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivityAdapter;->selected:Ljava/util/Set;

    return-void
.end method
