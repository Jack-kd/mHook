.class public Lcn/mhook/activity/ai/SkillManageActivity;
.super Landroid/app/Activity;
.source "SkillManageActivity.java"


# instance fields
.field private list:Landroid/widget/LinearLayout;


# direct methods
.method static bridge synthetic -$$Nest$mconfirmDelete(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/ai/SkillManageActivity;->confirmDelete(Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcn/mhook/activity/ai/SkillManageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowEditDialog(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/SkillManageActivity;->showEditDialog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowNewDialog(Lcn/mhook/activity/ai/SkillManageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->showNewDialog()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private confirmDelete(Ljava/lang/String;Z)V
    .locals 3

    .line 204
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u5220\u9664\u6280\u80fd"

    .line 205
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    if-eqz p2, :cond_0

    .line 206
    const-string/jumbo v1, "\u5c06\u5220\u9664\u81ea\u5b9a\u4e49\u5185\u5bb9\u5e76\u6062\u590d\u5185\u7f6e\u7248\u672c\uff1f"

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u786e\u5b9a\u5220\u9664\u81ea\u5b9a\u4e49\u6280\u80fd\u300c"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\u300d\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/SkillManageActivity$8;

    invoke-direct {v1, p0, p1, p2}, Lcn/mhook/activity/ai/SkillManageActivity$8;-><init>(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;Z)V

    .line 207
    const-string/jumbo p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo p2, "\u53d6\u6d88"

    const/4 v0, 0x0

    .line 215
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 216
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 248
    invoke-virtual {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private makeBtn(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 4

    .line 231
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 232
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    invoke-virtual {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 234
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 235
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0xc

    .line 236
    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result p2

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v1}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, p2, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 p1, 0x1

    .line 237
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 238
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 239
    sget p1, Lcn/mhook/mhook/R$drawable;->md_button_outline:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 240
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 242
    invoke-direct {p0, v1}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 243
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private makeEditor()Landroid/widget/EditText;
    .locals 3

    .line 220
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v1, 0xc

    .line 221
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMinLines(I)V

    const v1, 0x800033

    .line 222
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setGravity(I)V

    const v1, 0x20001

    .line 223
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 224
    invoke-virtual {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 225
    invoke-virtual {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 226
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    return-object v0
.end method

.method private makeRow(Ljava/lang/String;)Landroid/view/View;
    .locals 8

    .line 65
    invoke-static {p0, p1}, Lcn/mhook/ai/SkillReader;->isBuiltin(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 66
    invoke-static {p0, p1}, Lcn/mhook/ai/SkillStore;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 68
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 69
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 70
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 71
    sget v5, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 72
    invoke-direct {p0, v4}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 73
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x8

    .line 75
    invoke-direct {p0, v5}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 76
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 79
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 80
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 83
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    invoke-virtual {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41700000    # 15.0f

    .line 85
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 86
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 91
    const-string/jumbo v5, "\u5185\u7f6e\u6280\u80fd \u00b7 \u5df2\u81ea\u5b9a\u4e49\u8986\u76d6"

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 93
    const-string/jumbo v5, "\u5185\u7f6e\u6280\u80fd"

    goto :goto_0

    .line 95
    :cond_1
    const-string/jumbo v5, "\u81ea\u5b9a\u4e49\u6280\u80fd"

    .line 97
    :goto_0
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    invoke-virtual {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41300000    # 11.0f

    .line 99
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 100
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 101
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    const-string/jumbo v3, "\u7f16\u8f91"

    sget v4, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-direct {p0, v3, v4}, Lcn/mhook/activity/ai/SkillManageActivity;->makeBtn(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v3

    .line 104
    new-instance v4, Lcn/mhook/activity/ai/SkillManageActivity$3;

    invoke-direct {v4, p0, p1}, Lcn/mhook/activity/ai/SkillManageActivity$3;-><init>(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v1, :cond_2

    .line 113
    const-string/jumbo v1, "\u5220\u9664"

    sget v3, Lcn/mhook/mhook/R$color;->md_danger:I

    invoke-direct {p0, v1, v3}, Lcn/mhook/activity/ai/SkillManageActivity;->makeBtn(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 114
    new-instance v3, Lcn/mhook/activity/ai/SkillManageActivity$4;

    invoke-direct {v3, p0, p1, v0}, Lcn/mhook/activity/ai/SkillManageActivity$4;-><init>(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;Z)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    return-object v2
.end method

.method private refresh()V
    .locals 5

    .line 48
    iget-object v0, p0, Lcn/mhook/activity/ai/SkillManageActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 49
    invoke-static {p0}, Lcn/mhook/ai/SkillReader;->listSkills(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    .line 50
    array-length v1, v0

    if-nez v1, :cond_0

    .line 51
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 52
    const-string/jumbo v1, "\u6682\u65e0\u6280\u80fd"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 53
    invoke-virtual {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 54
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x8

    .line 55
    invoke-direct {p0, v1}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 56
    iget-object v1, p0, Lcn/mhook/activity/ai/SkillManageActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 59
    :cond_0
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 60
    iget-object v4, p0, Lcn/mhook/activity/ai/SkillManageActivity;->list:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lcn/mhook/activity/ai/SkillManageActivity;->makeRow(Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private showEditDialog(Ljava/lang/String;)V
    .locals 4

    .line 126
    invoke-static {p0, p1}, Lcn/mhook/ai/SkillStore;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 127
    invoke-static {p0, p1}, Lcn/mhook/ai/SkillStore;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 128
    :cond_0
    invoke-static {p0, p1}, Lcn/mhook/ai/SkillReader;->readBuiltin(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_1

    .line 130
    const-string v0, ""

    .line 132
    :cond_1
    invoke-direct {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->makeEditor()Landroid/widget/EditText;

    move-result-object v1

    .line 133
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 135
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u7f16\u8f91\u6280\u80fd\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 136
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 137
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcn/mhook/activity/ai/SkillManageActivity$5;

    invoke-direct {v2, p0, p1, v1}, Lcn/mhook/activity/ai/SkillManageActivity$5;-><init>(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;Landroid/widget/EditText;)V

    .line 138
    const-string/jumbo v1, "\u4fdd\u5b58"

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 149
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 150
    invoke-static {p0, p1}, Lcn/mhook/ai/SkillStore;->has(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0, p1}, Lcn/mhook/ai/SkillReader;->isBuiltin(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 151
    new-instance v1, Lcn/mhook/activity/ai/SkillManageActivity$6;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/ai/SkillManageActivity$6;-><init>(Lcn/mhook/activity/ai/SkillManageActivity;Ljava/lang/String;)V

    const-string/jumbo p1, "\u6062\u590d\u5185\u7f6e"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 160
    :cond_2
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showNewDialog()V
    .locals 6

    .line 164
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 165
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x14

    .line 166
    invoke-direct {p0, v2}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcn/mhook/activity/ai/SkillManageActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 168
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 169
    const-string/jumbo v3, "\u6280\u80fd\u540d\uff08\u5b57\u6bcd/\u6570\u5b57/-/_/.\uff09"

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 170
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 171
    invoke-virtual {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 172
    invoke-virtual {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 173
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 174
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    invoke-direct {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->makeEditor()Landroid/widget/EditText;

    move-result-object v1

    .line 177
    const-string v3, "SKILL.md \u5185\u5bb9\uff08AI \u6309\u9700\u8bfb\u53d6\u7684\u8bf4\u660e/\u547d\u4ee4/\u6a21\u677f\uff09"

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 178
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 180
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v4, "\u65b0\u5efa\u6280\u80fd"

    .line 181
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 182
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lcn/mhook/activity/ai/SkillManageActivity$7;

    invoke-direct {v3, p0, v2, v1}, Lcn/mhook/activity/ai/SkillManageActivity$7;-><init>(Lcn/mhook/activity/ai/SkillManageActivity;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 183
    const-string/jumbo v1, "\u521b\u5efa"

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 199
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 200
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 29
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 30
    sget p1, Lcn/mhook/mhook/R$layout;->activity_skill_manage:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/SkillManageActivity;->setContentView(I)V

    .line 31
    sget p1, Lcn/mhook/mhook/R$id;->skill_list:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/SkillManageActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcn/mhook/activity/ai/SkillManageActivity;->list:Landroid/widget/LinearLayout;

    .line 32
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/SkillManageActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/SkillManageActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/SkillManageActivity$1;-><init>(Lcn/mhook/activity/ai/SkillManageActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 38
    sget p1, Lcn/mhook/mhook/R$id;->btn_new:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/SkillManageActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/SkillManageActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/SkillManageActivity$2;-><init>(Lcn/mhook/activity/ai/SkillManageActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 44
    invoke-direct {p0}, Lcn/mhook/activity/ai/SkillManageActivity;->refresh()V

    return-void
.end method
