.class public Lcn/mhook/protect/ProtectActivity;
.super Landroid/app/Activity;
.source "ProtectActivity.java"


# static fields
.field private static final REQ_APK:I = 0x7001

.field private static final REQ_CERT:I = 0x7004

.field private static final REQ_KS:I = 0x7002

.field private static final REQ_PK8:I = 0x7003


# instance fields
.field private final UI:Landroid/os/Handler;

.field private alias:Landroid/widget/EditText;

.field private apk:Ljava/io/File;

.field private certPath:Landroid/widget/EditText;

.field private final cfg:Lcn/mhook/protect/ProtectConfig;

.field private final choiceViews:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private content:Landroid/widget/LinearLayout;

.field private final editViews:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field

.field private fileInfo:Landroid/widget/TextView;

.field private keyPass:Landroid/widget/EditText;

.field private ksPath:Landroid/widget/EditText;

.field private log:Landroid/widget/TextView;

.field private pk8Path:Landroid/widget/EditText;

.field private running:Z

.field private sigFields:[Landroid/view/View;

.field private sigRow:Landroid/widget/LinearLayout;

.field private storePass:Landroid/widget/EditText;

.field private final switchViews:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private tierNote:Landroid/widget/TextView;

.field private tierRow:Landroid/widget/LinearLayout;


# direct methods
.method static bridge synthetic -$$Nest$mappendLog(Lcn/mhook/protect/ProtectActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 40
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/protect/ProtectActivity;->UI:Landroid/os/Handler;

    .line 41
    invoke-static {}, Lcn/mhook/protect/ProtectConfig;->createDefault()Lcn/mhook/protect/ProtectConfig;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    .line 42
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcn/mhook/protect/ProtectActivity;->switchViews:Ljava/util/LinkedHashMap;

    .line 43
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcn/mhook/protect/ProtectActivity;->choiceViews:Ljava/util/LinkedHashMap;

    .line 44
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcn/mhook/protect/ProtectActivity;->editViews:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private addLabel(Ljava/lang/String;)V
    .locals 1

    .line 127
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    .line 577
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->UI:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda1;-><init>(Lcn/mhook/protect/ProtectActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private build()V
    .locals 17

    move-object/from16 v0, p0

    .line 282
    const-string/jumbo v1, "\u672a\u9009\u62e9 APK \u00b7 \u70b9\u51fb\u4e0b\u65b9\u9009\u62e9"

    invoke-direct {v0, v1}, Lcn/mhook/protect/ProtectActivity;->card(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/protect/ProtectActivity;->fileInfo:Landroid/widget/TextView;

    .line 283
    const-string/jumbo v1, "\u9009\u62e9 APK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcn/mhook/protect/ProtectActivity;->glassBtn(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 284
    new-instance v3, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/protect/ProtectActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    iget-object v3, v0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 287
    const-string/jumbo v1, "\u52a0\u56fa\u6863\u4f4d"

    invoke-direct {v0, v1}, Lcn/mhook/protect/ProtectActivity;->addLabel(Ljava/lang/String;)V

    .line 288
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcn/mhook/protect/ProtectActivity;->tierRow:Landroid/widget/LinearLayout;

    .line 289
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v1, 0x1

    const/4 v3, 0x2

    .line 290
    filled-new-array {v2, v1, v3}, [I

    move-result-object v4

    const/4 v5, 0x3

    .line 291
    new-array v6, v5, [Ljava/lang/String;

    const-string/jumbo v7, "\u57fa\u7840"

    aput-object v7, v6, v2

    const-string/jumbo v7, "\u8fdb\u9636"

    aput-object v7, v6, v1

    const-string/jumbo v7, "\u9ad8\u5f3a\u5ea6"

    aput-object v7, v6, v3

    move v7, v2

    :goto_0
    const/high16 v8, 0x41200000    # 10.0f

    const/high16 v9, 0x3f800000    # 1.0f

    if-ge v7, v5, :cond_1

    .line 293
    aget-object v10, v6, v7

    invoke-direct {v0, v10, v2}, Lcn/mhook/protect/ProtectActivity;->glassBtn(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v10

    .line 294
    aget v11, v4, v7

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 295
    invoke-virtual {v10}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout$LayoutParams;

    .line 296
    iput v2, v11, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 297
    iput v9, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    if-lez v7, :cond_0

    .line 298
    invoke-direct {v0, v8}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v8

    iput v8, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 299
    :cond_0
    new-instance v8, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda4;

    invoke-direct {v8, v0}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda4;-><init>(Lcn/mhook/protect/ProtectActivity;)V

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 304
    iget-object v8, v0, Lcn/mhook/protect/ProtectActivity;->tierRow:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 306
    :cond_1
    iget-object v4, v0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcn/mhook/protect/ProtectActivity;->tierRow:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 307
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcn/mhook/protect/ProtectActivity;->tierNote:Landroid/widget/TextView;

    const/high16 v6, 0x41400000    # 12.0f

    .line 308
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 309
    iget-object v4, v0, Lcn/mhook/protect/ProtectActivity;->tierNote:Landroid/widget/TextView;

    sget v7, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {v0, v7}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 310
    iget-object v4, v0, Lcn/mhook/protect/ProtectActivity;->tierNote:Landroid/widget/TextView;

    sget v7, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 311
    iget-object v4, v0, Lcn/mhook/protect/ProtectActivity;->tierNote:Landroid/widget/TextView;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v0, v7}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v6}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v7}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v7

    invoke-direct {v0, v6}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v12

    invoke-virtual {v4, v10, v11, v7, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 312
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v10, -0x2

    invoke-direct {v4, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 314
    invoke-direct {v0, v6}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v11

    iput v11, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 315
    iget-object v11, v0, Lcn/mhook/protect/ProtectActivity;->tierNote:Landroid/widget/TextView;

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    iget-object v4, v0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcn/mhook/protect/ProtectActivity;->tierNote:Landroid/widget/TextView;

    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    sget-object v4, Lcn/mhook/protect/ProtectConfig;->OPTS:[Lcn/mhook/protect/ProtectConfig$Opt;

    array-length v11, v4

    const/4 v12, 0x0

    move v13, v2

    :goto_1
    if-ge v13, v11, :cond_3

    aget-object v14, v4, v13

    .line 321
    iget-object v15, v14, Lcn/mhook/protect/ProtectConfig$Opt;->group:Ljava/lang/String;

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_2

    .line 322
    iget-object v12, v14, Lcn/mhook/protect/ProtectConfig$Opt;->group:Ljava/lang/String;

    .line 323
    invoke-direct {v0, v12}, Lcn/mhook/protect/ProtectActivity;->addLabel(Ljava/lang/String;)V

    .line 325
    :cond_2
    iget-object v15, v0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    move/from16 v16, v3

    iget-object v3, v14, Lcn/mhook/protect/ProtectConfig$Opt;->key:Ljava/lang/String;

    iget-object v14, v14, Lcn/mhook/protect/ProtectConfig$Opt;->title:Ljava/lang/String;

    invoke-direct {v0, v3, v14}, Lcn/mhook/protect/ProtectActivity;->switchRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v13, v13, 0x1

    move/from16 v3, v16

    goto :goto_1

    :cond_3
    move/from16 v16, v3

    .line 328
    sget-object v3, Lcn/mhook/protect/ProtectConfig;->CHOICES:[Lcn/mhook/protect/ProtectConfig$Choice;

    array-length v4, v3

    move v11, v2

    :goto_2
    if-ge v11, v4, :cond_4

    aget-object v12, v3, v11

    invoke-direct {v0, v12}, Lcn/mhook/protect/ProtectActivity;->choiceRow(Lcn/mhook/protect/ProtectConfig$Choice;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 329
    :cond_4
    sget-object v3, Lcn/mhook/protect/ProtectConfig;->TEXTS:[Lcn/mhook/protect/ProtectConfig$Text;

    array-length v4, v3

    move v11, v2

    :goto_3
    if-ge v11, v4, :cond_5

    aget-object v12, v3, v11

    invoke-direct {v0, v12}, Lcn/mhook/protect/ProtectActivity;->textRow(Lcn/mhook/protect/ProtectConfig$Text;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    .line 332
    :cond_5
    const-string/jumbo v3, "\u7b7e\u540d\u65b9\u5f0f"

    invoke-direct {v0, v3}, Lcn/mhook/protect/ProtectActivity;->addLabel(Ljava/lang/String;)V

    .line 333
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcn/mhook/protect/ProtectActivity;->sigRow:Landroid/widget/LinearLayout;

    .line 334
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 335
    new-array v3, v5, [Ljava/lang/String;

    const-string/jumbo v4, "\u5185\u7f6e\u8bc1\u4e66"

    aput-object v4, v3, v2

    const-string/jumbo v4, "\u81ea\u6709 .jks"

    aput-object v4, v3, v1

    const-string v4, "key/cert"

    aput-object v4, v3, v16

    move v4, v2

    :goto_4
    if-ge v4, v5, :cond_7

    .line 338
    aget-object v11, v3, v4

    invoke-direct {v0, v11, v2}, Lcn/mhook/protect/ProtectActivity;->glassBtn(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    .line 339
    invoke-virtual {v11}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 340
    iput v2, v12, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 341
    iput v9, v12, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    if-lez v4, :cond_6

    .line 342
    invoke-direct {v0, v8}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 343
    :cond_6
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 344
    new-instance v12, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda5;

    invoke-direct {v12, v0, v4}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda5;-><init>(Lcn/mhook/protect/ProtectActivity;I)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 348
    iget-object v12, v0, Lcn/mhook/protect/ProtectActivity;->sigRow:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 350
    :cond_7
    iget-object v3, v0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcn/mhook/protect/ProtectActivity;->sigRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v3, 0x7002

    .line 353
    const-string v4, "*.jks / *.keystore"

    const-string/jumbo v8, "\u5bc6\u94a5\u6587\u4ef6"

    invoke-direct {v0, v8, v3, v4}, Lcn/mhook/protect/ProtectActivity;->textRowInline(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, v0, Lcn/mhook/protect/ProtectActivity;->ksPath:Landroid/widget/EditText;

    .line 354
    const-string/jumbo v3, "\u522b\u540d"

    const-string v4, "mykey"

    invoke-direct {v0, v3, v7, v4}, Lcn/mhook/protect/ProtectActivity;->textRowInline(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, v0, Lcn/mhook/protect/ProtectActivity;->alias:Landroid/widget/EditText;

    .line 355
    const-string/jumbo v3, "\u5e93\u53e3\u4ee4"

    const-string/jumbo v4, "store password"

    invoke-direct {v0, v3, v7, v4}, Lcn/mhook/protect/ProtectActivity;->textRowInline(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, v0, Lcn/mhook/protect/ProtectActivity;->storePass:Landroid/widget/EditText;

    .line 356
    const-string/jumbo v3, "\u5bc6\u94a5\u53e3\u4ee4"

    const-string/jumbo v4, "\u7559\u7a7a=\u540c\u4e0a"

    invoke-direct {v0, v3, v7, v4}, Lcn/mhook/protect/ProtectActivity;->textRowInline(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, v0, Lcn/mhook/protect/ProtectActivity;->keyPass:Landroid/widget/EditText;

    const/16 v3, 0x7003

    .line 357
    const-string/jumbo v4, "\u672a\u9009\u62e9"

    const-string v8, "key.pk8"

    invoke-direct {v0, v8, v3, v4}, Lcn/mhook/protect/ProtectActivity;->textRowInline(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, v0, Lcn/mhook/protect/ProtectActivity;->pk8Path:Landroid/widget/EditText;

    const/16 v3, 0x7004

    .line 358
    const-string/jumbo v4, "\u672a\u9009\u62e9 .pem/.der"

    const-string v8, "cert"

    invoke-direct {v0, v8, v3, v4}, Lcn/mhook/protect/ProtectActivity;->textRowInline(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, v0, Lcn/mhook/protect/ProtectActivity;->certPath:Landroid/widget/EditText;

    const/4 v4, 0x6

    .line 359
    new-array v4, v4, [Landroid/view/View;

    iget-object v8, v0, Lcn/mhook/protect/ProtectActivity;->ksPath:Landroid/widget/EditText;

    aput-object v8, v4, v2

    iget-object v2, v0, Lcn/mhook/protect/ProtectActivity;->alias:Landroid/widget/EditText;

    aput-object v2, v4, v1

    iget-object v2, v0, Lcn/mhook/protect/ProtectActivity;->storePass:Landroid/widget/EditText;

    aput-object v2, v4, v16

    iget-object v2, v0, Lcn/mhook/protect/ProtectActivity;->keyPass:Landroid/widget/EditText;

    aput-object v2, v4, v5

    const/4 v2, 0x4

    iget-object v5, v0, Lcn/mhook/protect/ProtectActivity;->pk8Path:Landroid/widget/EditText;

    aput-object v5, v4, v2

    const/4 v2, 0x5

    aput-object v3, v4, v2

    iput-object v4, v0, Lcn/mhook/protect/ProtectActivity;->sigFields:[Landroid/view/View;

    .line 361
    const-string/jumbo v2, "\u5f00\u59cb\u52a0\u56fa"

    invoke-direct {v0, v2, v1}, Lcn/mhook/protect/ProtectActivity;->glassBtn(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 362
    new-instance v2, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda6;-><init>(Lcn/mhook/protect/ProtectActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 363
    iget-object v2, v0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 365
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcn/mhook/protect/ProtectActivity;->log:Landroid/widget/TextView;

    .line 366
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 367
    iget-object v1, v0, Lcn/mhook/protect/ProtectActivity;->log:Landroid/widget/TextView;

    sget v2, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {v0, v2}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 368
    iget-object v1, v0, Lcn/mhook/protect/ProtectActivity;->log:Landroid/widget/TextView;

    sget v2, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 369
    iget-object v1, v0, Lcn/mhook/protect/ProtectActivity;->log:Landroid/widget/TextView;

    invoke-direct {v0, v6}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v2

    invoke-direct {v0, v6}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-direct {v0, v6}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v6}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 370
    iget-object v1, v0, Lcn/mhook/protect/ProtectActivity;->log:Landroid/widget/TextView;

    const-string/jumbo v2, "\u5c31\u7eea\n"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 371
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 373
    invoke-direct {v0, v6}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 374
    iget-object v2, v0, Lcn/mhook/protect/ProtectActivity;->log:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 375
    iget-object v1, v0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcn/mhook/protect/ProtectActivity;->log:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private card(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 131
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 132
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 133
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 134
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 135
    sget p1, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {p0, p1}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 136
    sget p1, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 137
    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 138
    iget-object p1, p0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private choiceRow(Lcn/mhook/protect/ProtectConfig$Choice;)V
    .locals 9

    .line 202
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 203
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 204
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 205
    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v3, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 207
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 208
    iget-object v4, p1, Lcn/mhook/protect/ProtectConfig$Choice;->title:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 210
    sget v2, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {p0, v2}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 211
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42980000    # 76.0f

    invoke-direct {p0, v4}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v4

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 215
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 216
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 218
    iget-object v4, p1, Lcn/mhook/protect/ProtectConfig$Choice;->values:[Ljava/lang/String;

    array-length v5, v4

    :goto_0
    if-ge v1, v5, :cond_0

    aget-object v6, v4, v1

    .line 219
    invoke-direct {p0, v6}, Lcn/mhook/protect/ProtectActivity;->glassChip(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 220
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    invoke-virtual {v3, v6, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 222
    new-instance v8, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda11;

    invoke-direct {v8, p0, p1, v6, v3}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda11;-><init>(Lcn/mhook/protect/ProtectActivity;Lcn/mhook/protect/ProtectConfig$Choice;Ljava/lang/String;Ljava/util/LinkedHashMap;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 227
    :cond_0
    iget-object v1, p0, Lcn/mhook/protect/ProtectActivity;->choiceViews:Ljava/util/LinkedHashMap;

    iget-object p1, p1, Lcn/mhook/protect/ProtectConfig$Choice;->key:Ljava/lang/String;

    invoke-virtual {v1, p1, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 229
    iget-object p1, p0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private copyToCache(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 519
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcn/mhook/protect/ProtectActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 520
    invoke-virtual {p0}, Lcn/mhook/protect/ProtectActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 521
    :try_start_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 v1, 0x10000

    .line 522
    :try_start_1
    new-array v1, v1, [B

    .line 524
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p2, v1, v3, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 525
    :cond_0
    :try_start_2
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    .line 520
    :try_start_3
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {v0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_2

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p2
.end method

.method private dp(F)I
    .locals 1

    .line 98
    invoke-virtual {p0}, Lcn/mhook/protect/ProtectActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private ensureStoragePermission()V
    .locals 5

    .line 65
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    .line 0
    const-string v2, "package:"

    .line 65
    :try_start_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v3, v4, :cond_0

    .line 66
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_3

    .line 68
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcn/mhook/protect/ProtectActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 70
    invoke-virtual {p0, v0}, Lcn/mhook/protect/ProtectActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 73
    :catchall_0
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcn/mhook/protect/ProtectActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 79
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 80
    invoke-virtual {p0, v1}, Lcn/mhook/protect/ProtectActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_1

    .line 82
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    :cond_1
    invoke-virtual {p0, v0}, Lcn/mhook/protect/ProtectActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    .line 86
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    .line 89
    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/16 v1, 0x232a

    invoke-virtual {p0, v0, v1}, Lcn/mhook/protect/ProtectActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_3
    :goto_0
    return-void
.end method

.method private glassBtn(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 2

    .line 102
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 103
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 104
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 105
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz p2, :cond_0

    .line 106
    sget p1, Lcn/mhook/mhook/R$color;->md_primary:I

    goto :goto_0

    :cond_0
    sget p1, Lcn/mhook/mhook/R$color;->md_text_primary:I

    :goto_0
    invoke-virtual {p0, p1}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 107
    sget p1, Lcn/mhook/mhook/R$drawable;->md_button_outline:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 108
    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result p2

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 109
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42480000    # 50.0f

    .line 110
    invoke-direct {p0, p2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result p2

    const/4 v1, -0x1

    invoke-direct {p1, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41400000    # 12.0f

    .line 111
    invoke-direct {p0, p2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 112
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    .line 113
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    return-object v0
.end method

.method private glassChip(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 233
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 234
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 235
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 236
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 237
    sget p1, Lcn/mhook/mhook/R$drawable;->md_button_outline:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    const/high16 p1, 0x41200000    # 10.0f

    .line 238
    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 239
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {p1, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 240
    invoke-direct {p0, v1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 241
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 118
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 119
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 120
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 121
    sget p1, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {p0, p1}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x40800000    # 4.0f

    .line 122
    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result p1

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method static synthetic lambda$appendLog$11(Landroid/widget/ScrollView;)V
    .locals 1

    const/16 v0, 0x82

    .line 580
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method private minTier(Ljava/lang/String;)I
    .locals 6

    .line 460
    sget-object v0, Lcn/mhook/protect/ProtectConfig;->OPTS:[Lcn/mhook/protect/ProtectConfig$Opt;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    iget-object v5, v4, Lcn/mhook/protect/ProtectConfig$Opt;->key:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget p1, v4, Lcn/mhook/protect/ProtectConfig$Opt;->minTier:I

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private note(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 471
    const-string/jumbo p1, "\u57fa\u7840\u6863\uff1a\u5b57\u7b26\u4e32 + \u63a7\u5236\u6d41 + \u8d44\u6e90\u6df7\u6dc6\u3002\u7eaf Java\uff0c\u517c\u5bb9\u6027\u6700\u597d\u3002"

    return-object p1

    .line 469
    :cond_0
    const-string/jumbo p1, "\u9ad8\u5f3a\u5ea6\u6863\uff1a\u53e0\u52a0 VMP + Dex2C + SO \u865a\u62df\u5316 + \u53cdHook + \u5185\u5b58/\u5b8c\u6574\u6027\u81ea\u6821\u9a8c + \u6570\u636e/\u767d\u76d2\u52a0\u5bc6 + \u9632\u622a\u5c4f + \u591a\u5f00/\u52a0\u901f\u5668/\u65e0\u969c\u788d\u68c0\u6d4b\u3002"

    return-object p1

    .line 467
    :cond_1
    const-string/jumbo p1, "\u8fdb\u9636\u6863\uff1a\u53e0\u52a0 \u540d\u79f0\u6df7\u6dc6 + \u79fb\u9664\u8c03\u8bd5\u4ee3\u7801 + DPT \u62bd\u53d6 + AES \u52a0\u5bc6 + SO \u52a0\u5bc6/\u6df7\u6dc6/\u9632\u7be1\u6539 + \u53cd\u8c03\u8bd5 + RASP + SSL Pinning + \u7b7e\u540d\u6821\u9a8c\u3002"

    return-object p1
.end method

.method private pickFile(Ljava/lang/String;I)V
    .locals 2

    .line 478
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 479
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 480
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 481
    invoke-virtual {p0, v0, p2}, Lcn/mhook/protect/ProtectActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 484
    :catchall_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 485
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 486
    invoke-virtual {p0, v0, p2}, Lcn/mhook/protect/ProtectActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 488
    :catchall_1
    const-string/jumbo p1, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->appendLog(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private refreshSwitches()V
    .locals 4

    .line 187
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->switchViews:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 188
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    iget-object v3, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v3, v1}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v2, v1}, Lcn/mhook/protect/ProtectActivity;->updateSwitch(Landroid/view/View;Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private renderSig()V
    .locals 6

    .line 435
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->sigRow:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    move v0, v1

    .line 436
    :goto_0
    iget-object v3, p0, Lcn/mhook/protect/ProtectActivity;->sigRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_3

    .line 437
    iget-object v3, p0, Lcn/mhook/protect/ProtectActivity;->sigRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 438
    invoke-virtual {v3}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object v5, v5, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget v5, v5, Lcn/mhook/protect/SignConfig;->mode:I

    if-ne v4, v5, :cond_0

    move v4, v2

    goto :goto_1

    :cond_0
    move v4, v1

    :goto_1
    if-eqz v4, :cond_1

    .line 439
    sget v5, Lcn/mhook/mhook/R$color;->md_primary:I

    goto :goto_2

    :cond_1
    sget v5, Lcn/mhook/mhook/R$color;->md_text_primary:I

    :goto_2
    invoke-virtual {p0, v5}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 440
    invoke-virtual {v3}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v4, :cond_2

    const v4, 0x14ea580c

    goto :goto_3

    :cond_2
    move v4, v1

    :goto_3
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 443
    :cond_3
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object v0, v0, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget v0, v0, Lcn/mhook/protect/SignConfig;->mode:I

    if-ne v0, v2, :cond_4

    move v0, v2

    goto :goto_4

    :cond_4
    move v0, v1

    .line 444
    :goto_4
    iget-object v3, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object v3, v3, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget v3, v3, Lcn/mhook/protect/SignConfig;->mode:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_5

    move v1, v2

    .line 445
    :cond_5
    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->ksPath:Landroid/widget/EditText;

    invoke-direct {p0, v2, v0}, Lcn/mhook/protect/ProtectActivity;->setVisible(Landroid/view/View;Z)V

    .line 446
    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->alias:Landroid/widget/EditText;

    invoke-direct {p0, v2, v0}, Lcn/mhook/protect/ProtectActivity;->setVisible(Landroid/view/View;Z)V

    .line 447
    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->storePass:Landroid/widget/EditText;

    invoke-direct {p0, v2, v0}, Lcn/mhook/protect/ProtectActivity;->setVisible(Landroid/view/View;Z)V

    .line 448
    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->keyPass:Landroid/widget/EditText;

    invoke-direct {p0, v2, v0}, Lcn/mhook/protect/ProtectActivity;->setVisible(Landroid/view/View;Z)V

    .line 449
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->pk8Path:Landroid/widget/EditText;

    invoke-direct {p0, v0, v1}, Lcn/mhook/protect/ProtectActivity;->setVisible(Landroid/view/View;Z)V

    .line 450
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->certPath:Landroid/widget/EditText;

    invoke-direct {p0, v0, v1}, Lcn/mhook/protect/ProtectActivity;->setVisible(Landroid/view/View;Z)V

    return-void
.end method

.method private renderTier()V
    .locals 6

    .line 413
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->tierRow:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    move v0, v1

    .line 414
    :goto_0
    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->tierRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 415
    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->tierRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 416
    invoke-virtual {v2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget v4, v4, Lcn/mhook/protect/ProtectConfig;->tier:I

    if-ne v3, v4, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v1

    :goto_1
    if-eqz v3, :cond_1

    .line 417
    sget v4, Lcn/mhook/mhook/R$color;->md_primary:I

    goto :goto_2

    :cond_1
    sget v4, Lcn/mhook/mhook/R$color;->md_text_primary:I

    :goto_2
    invoke-virtual {p0, v4}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 418
    invoke-virtual {v2}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v3, :cond_2

    const v3, 0x14ea580c

    goto :goto_3

    :cond_2
    move v3, v1

    :goto_3
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 421
    :cond_3
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->tierNote:Landroid/widget/TextView;

    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget v2, v2, Lcn/mhook/protect/ProtectConfig;->tier:I

    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->note(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 423
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->switchViews:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 424
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 425
    iget-object v4, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget v4, v4, Lcn/mhook/protect/ProtectConfig;->tier:I

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {p0, v5}, Lcn/mhook/protect/ProtectActivity;->minTier(Ljava/lang/String;)I

    move-result v5

    if-ge v4, v5, :cond_4

    const v4, 0x3ecccccd    # 0.4f

    goto :goto_5

    :cond_4
    const/high16 v4, 0x3f800000    # 1.0f

    .line 426
    :goto_5
    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    .line 427
    iget-object v4, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v4, v2}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v2

    invoke-direct {p0, v3, v2}, Lcn/mhook/protect/ProtectActivity;->updateSwitch(Landroid/view/View;Z)V

    goto :goto_4

    .line 429
    :cond_5
    sget-object v0, Lcn/mhook/protect/ProtectConfig;->CHOICES:[Lcn/mhook/protect/ProtectConfig$Choice;

    array-length v2, v0

    :goto_6
    if-ge v1, v2, :cond_6

    aget-object v3, v0, v1

    .line 430
    iget-object v4, p0, Lcn/mhook/protect/ProtectActivity;->choiceViews:Ljava/util/LinkedHashMap;

    iget-object v5, v3, Lcn/mhook/protect/ProtectConfig$Choice;->key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/LinkedHashMap;

    iget-object v5, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object v5, v5, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    iget-object v3, v3, Lcn/mhook/protect/ProtectConfig$Choice;->key:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {p0, v4, v3}, Lcn/mhook/protect/ProtectActivity;->selectChip(Ljava/util/LinkedHashMap;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 431
    :cond_6
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->renderSig()V

    return-void
.end method

.method private selectChip(Ljava/util/LinkedHashMap;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 246
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 247
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 248
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    sget v2, Lcn/mhook/mhook/R$color;->md_primary:I

    goto :goto_1

    :cond_0
    sget v2, Lcn/mhook/mhook/R$color;->md_text_primary:I

    :goto_1
    invoke-virtual {p0, v2}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 250
    invoke-virtual {v1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v0, :cond_1

    const v0, 0x14ea580c

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private setVisible(Landroid/view/View;Z)V
    .locals 0

    .line 455
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/16 p2, 0x8

    .line 456
    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private start()V
    .locals 3

    .line 540
    iget-boolean v0, p0, Lcn/mhook/protect/ProtectActivity;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 541
    :cond_0
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->ensureStoragePermission()V

    .line 542
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->apk:Ljava/io/File;

    if-nez v0, :cond_1

    .line 543
    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9 APK"

    invoke-direct {p0, v0}, Lcn/mhook/protect/ProtectActivity;->appendLog(Ljava/lang/String;)V

    return-void

    .line 546
    :cond_1
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->syncSignTexts()V

    .line 547
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object v0, v0, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    invoke-virtual {v0}, Lcn/mhook/protect/SignConfig;->validate()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 549
    invoke-direct {p0, v0}, Lcn/mhook/protect/ProtectActivity;->appendLog(Ljava/lang/String;)V

    return-void

    :cond_2
    const/4 v0, 0x1

    .line 552
    iput-boolean v0, p0, Lcn/mhook/protect/ProtectActivity;->running:Z

    .line 553
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "===== \u5f00\u59cb\u52a0\u56fa\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->tierName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff09====="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/protect/ProtectActivity;->appendLog(Ljava/lang/String;)V

    .line 554
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda3;-><init>(Lcn/mhook/protect/ProtectActivity;)V

    const-string v2, "protect"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 568
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private switchRow(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 144
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 145
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 146
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 147
    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 148
    sget v2, Lcn/mhook/mhook/R$drawable;->md_button_outline:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 149
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42480000    # 50.0f

    .line 150
    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 151
    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 152
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 155
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41700000    # 15.0f

    .line 156
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 157
    sget p2, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {p0, p2}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 158
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 162
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42300000    # 44.0f

    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 163
    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    sget v1, Lcn/mhook/mhook/R$drawable;->bg_toggle_track:I

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 165
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 166
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x13

    .line 167
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/high16 v3, 0x40000000    # 2.0f

    .line 168
    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 169
    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    sget v2, Lcn/mhook/mhook/R$drawable;->bg_toggle_knob:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 171
    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 172
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    filled-new-array {p2, v1}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 174
    iget-object p2, p0, Lcn/mhook/protect/ProtectActivity;->switchViews:Ljava/util/LinkedHashMap;

    invoke-virtual {p2, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    iget-object p2, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    invoke-virtual {p2, p1}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result p2

    invoke-direct {p0, v0, p2}, Lcn/mhook/protect/ProtectActivity;->updateSwitch(Landroid/view/View;Z)V

    .line 177
    new-instance p2, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0, p1, v0}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda10;-><init>(Lcn/mhook/protect/ProtectActivity;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private syncSignTexts()V
    .locals 4

    .line 531
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object v0, v0, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget-object v1, p0, Lcn/mhook/protect/ProtectActivity;->alias:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/protect/SignConfig;->alias:Ljava/lang/String;

    .line 532
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object v0, v0, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget-object v1, p0, Lcn/mhook/protect/ProtectActivity;->storePass:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/protect/SignConfig;->storePass:Ljava/lang/String;

    .line 533
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object v0, v0, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget-object v1, p0, Lcn/mhook/protect/ProtectActivity;->keyPass:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/protect/SignConfig;->keyPass:Ljava/lang/String;

    .line 534
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->editViews:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 535
    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object v2, v2, Lcn/mhook/protect/ProtectConfig;->texts:Ljava/util/LinkedHashMap;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private textRow(Lcn/mhook/protect/ProtectConfig$Text;)V
    .locals 6

    .line 255
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 256
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 257
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 258
    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v3, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 260
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 261
    iget-object v4, p1, Lcn/mhook/protect/ProtectConfig$Text;->title:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 263
    sget v2, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {p0, v2}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 264
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42980000    # 76.0f

    invoke-direct {p0, v4}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v4

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 265
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 267
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 268
    iget-object v3, p1, Lcn/mhook/protect/ProtectConfig$Text;->hint:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41500000    # 13.0f

    .line 269
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 v3, 0x1

    .line 270
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 271
    sget v3, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {p0, v3}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 272
    sget v3, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {p0, v3}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 273
    sget v3, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setBackgroundResource(I)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 274
    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v4, v1, v3, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 275
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42380000    # 46.0f

    invoke-direct {p0, v4}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    iget-object v1, p0, Lcn/mhook/protect/ProtectActivity;->editViews:Ljava/util/LinkedHashMap;

    iget-object p1, p1, Lcn/mhook/protect/ProtectConfig$Text;->key:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 278
    iget-object p1, p0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private textRowInline(Ljava/lang/String;ILjava/lang/String;)Landroid/widget/EditText;
    .locals 5

    .line 382
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 383
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 384
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 385
    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v3, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 386
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 387
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 389
    sget p1, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {p0, p1}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 390
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42980000    # 76.0f

    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v2

    const/4 v4, -0x2

    invoke-direct {p1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 391
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 392
    new-instance p1, Landroid/widget/EditText;

    invoke-direct {p1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 393
    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41500000    # 13.0f

    .line 394
    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 p3, 0x1

    .line 395
    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 396
    sget v2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {p0, v2}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 397
    sget v2, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {p0, v2}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 398
    sget v2, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setBackgroundResource(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 399
    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v2

    invoke-virtual {p1, v3, v1, v2, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 400
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {p0, v3}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-ltz p2, :cond_0

    .line 403
    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 404
    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setClickable(Z)V

    .line 405
    new-instance p3, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda7;

    invoke-direct {p3, p0, p2}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda7;-><init>(Lcn/mhook/protect/ProtectActivity;I)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 407
    :cond_0
    iget-object p2, p0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p1
.end method

.method private tierName()Ljava/lang/String;
    .locals 2

    .line 572
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget v0, v0, Lcn/mhook/protect/ProtectConfig;->tier:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string/jumbo v0, "\u8fdb\u9636"

    return-object v0

    .line 573
    :cond_0
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget v0, v0, Lcn/mhook/protect/ProtectConfig;->tier:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const-string/jumbo v0, "\u9ad8\u5f3a\u5ea6"

    return-object v0

    :cond_1
    const-string/jumbo v0, "\u57fa\u7840"

    return-object v0
.end method

.method private updateSwitch(Landroid/view/View;Z)V
    .locals 2

    .line 193
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 194
    aget-object v0, p1, v0

    check-cast v0, Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    .line 195
    aget-object p1, p1, v1

    check-cast p1, Landroid/view/View;

    .line 196
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz p2, :cond_0

    sget v1, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-virtual {p0, v1}, Lcn/mhook/protect/ProtectActivity;->getColor(I)I

    move-result v1

    goto :goto_0

    :cond_0
    const v1, -0x7f4b5565

    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 197
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    if-eqz p2, :cond_1

    const/high16 p2, 0x41900000    # 18.0f

    invoke-direct {p0, p2}, Lcn/mhook/protect/ProtectActivity;->dp(F)I

    move-result p2

    int-to-float p2, p2

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$appendLog$12$cn-mhook-protect-ProtectActivity(Ljava/lang/String;)V
    .locals 2

    .line 578
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->log:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 579
    sget p1, Lcn/mhook/mhook/R$id;->scroll:I

    invoke-virtual {p0, p1}, Lcn/mhook/protect/ProtectActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    .line 580
    new-instance v0, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda2;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$build$3$cn-mhook-protect-ProtectActivity(Landroid/view/View;)V
    .locals 1

    .line 284
    const-string p1, "application/vnd.android.package-archive"

    const/16 v0, 0x7001

    invoke-direct {p0, p1, v0}, Lcn/mhook/protect/ProtectActivity;->pickFile(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$build$4$cn-mhook-protect-ProtectActivity(Landroid/view/View;)V
    .locals 1

    .line 300
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcn/mhook/protect/ProtectConfig;->applyPreset(I)V

    .line 301
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->renderTier()V

    .line 302
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->refreshSwitches()V

    return-void
.end method

.method synthetic lambda$build$5$cn-mhook-protect-ProtectActivity(ILandroid/view/View;)V
    .locals 0

    .line 345
    iget-object p2, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object p2, p2, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iput p1, p2, Lcn/mhook/protect/SignConfig;->mode:I

    .line 346
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->renderSig()V

    return-void
.end method

.method synthetic lambda$build$6$cn-mhook-protect-ProtectActivity(Landroid/view/View;)V
    .locals 0

    .line 362
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->start()V

    return-void
.end method

.method synthetic lambda$choiceRow$2$cn-mhook-protect-ProtectActivity(Lcn/mhook/protect/ProtectConfig$Choice;Ljava/lang/String;Ljava/util/LinkedHashMap;Landroid/view/View;)V
    .locals 0

    .line 223
    iget-object p4, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object p4, p4, Lcn/mhook/protect/ProtectConfig;->choices:Ljava/util/LinkedHashMap;

    iget-object p1, p1, Lcn/mhook/protect/ProtectConfig$Choice;->key:Ljava/lang/String;

    invoke-virtual {p4, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 224
    invoke-direct {p0, p3, p2}, Lcn/mhook/protect/ProtectActivity;->selectChip(Ljava/util/LinkedHashMap;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$0$cn-mhook-protect-ProtectActivity(Landroid/view/View;)V
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcn/mhook/protect/ProtectActivity;->finish()V

    return-void
.end method

.method synthetic lambda$start$10$cn-mhook-protect-ProtectActivity()V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 556
    :try_start_0
    iget-object v1, p0, Lcn/mhook/protect/ProtectActivity;->apk:Ljava/io/File;

    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    new-instance v3, Lcn/mhook/protect/ProtectActivity$1;

    invoke-direct {v3, p0}, Lcn/mhook/protect/ProtectActivity$1;-><init>(Lcn/mhook/protect/ProtectActivity;)V

    invoke-static {p0, v1, v2, v3}, Lcn/mhook/protect/ProtectEngine;->process(Landroid/content/Context;Ljava/io/File;Lcn/mhook/protect/ProtectConfig;Lcn/mhook/npatch/IProgress;)Ljava/io/File;

    move-result-object v1

    .line 562
    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->UI:Landroid/os/Handler;

    new-instance v3, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, v1}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda8;-><init>(Lcn/mhook/protect/ProtectActivity;Ljava/io/File;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 566
    iput-boolean v0, p0, Lcn/mhook/protect/ProtectActivity;->running:Z

    return-void

    :catchall_0
    move-exception v1

    .line 564
    :try_start_1
    iget-object v2, p0, Lcn/mhook/protect/ProtectActivity;->UI:Landroid/os/Handler;

    new-instance v3, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0, v1}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda9;-><init>(Lcn/mhook/protect/ProtectActivity;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 566
    iput-boolean v0, p0, Lcn/mhook/protect/ProtectActivity;->running:Z

    return-void

    :catchall_1
    move-exception v1

    iput-boolean v0, p0, Lcn/mhook/protect/ProtectActivity;->running:Z

    .line 567
    throw v1
.end method

.method synthetic lambda$start$8$cn-mhook-protect-ProtectActivity(Ljava/io/File;)V
    .locals 2

    .line 562
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u2705 \u8f93\u51fa: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$start$9$cn-mhook-protect-ProtectActivity(Ljava/lang/Throwable;)V
    .locals 2

    .line 564
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u274c \u5931\u8d25: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$switchRow$1$cn-mhook-protect-ProtectActivity(Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 1

    .line 178
    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->minTier(Ljava/lang/String;)I

    move-result p3

    .line 179
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget v0, v0, Lcn/mhook/protect/ProtectConfig;->tier:I

    if-ge v0, p3, :cond_0

    return-void

    .line 180
    :cond_0
    iget-object p3, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object p3, p3, Lcn/mhook/protect/ProtectConfig;->opts:Ljava/util/LinkedHashMap;

    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    invoke-virtual {v0, p1}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p3, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    iget-object p3, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    invoke-virtual {p3, p1}, Lcn/mhook/protect/ProtectConfig;->on(Ljava/lang/String;)Z

    move-result p1

    invoke-direct {p0, p2, p1}, Lcn/mhook/protect/ProtectActivity;->updateSwitch(Landroid/view/View;Z)V

    return-void
.end method

.method synthetic lambda$textRowInline$7$cn-mhook-protect-ProtectActivity(ILandroid/view/View;)V
    .locals 0

    .line 405
    const-string p2, "*/*"

    invoke-direct {p0, p2, p1}, Lcn/mhook/protect/ProtectActivity;->pickFile(Ljava/lang/String;I)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 495
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_4

    if-eqz p3, :cond_4

    .line 496
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 497
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const/16 p3, 0x7001

    if-ne p1, p3, :cond_1

    .line 500
    :try_start_0
    const-string p1, "protect_src.apk"

    invoke-direct {p0, p2, p1}, Lcn/mhook/protect/ProtectActivity;->copyToCache(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/protect/ProtectActivity;->apk:Ljava/io/File;

    .line 501
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p1

    const-wide/16 v0, 0x400

    div-long/2addr p1, v0

    div-long/2addr p1, v0

    .line 502
    iget-object p3, p0, Lcn/mhook/protect/ProtectActivity;->fileInfo:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/mhook/protect/ProtectActivity;->apk:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " MB"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :catchall_0
    move-exception p1

    goto/16 :goto_0

    :cond_1
    const/16 p3, 0x7002

    if-ne p1, p3, :cond_2

    .line 504
    iget-object p1, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object p1, p1, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    const-string/jumbo p3, "sign.jks"

    invoke-direct {p0, p2, p3}, Lcn/mhook/protect/ProtectActivity;->copyToCache(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcn/mhook/protect/SignConfig;->keystorePath:Ljava/lang/String;

    .line 505
    iget-object p1, p0, Lcn/mhook/protect/ProtectActivity;->ksPath:Landroid/widget/EditText;

    new-instance p2, Ljava/io/File;

    iget-object p3, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object p3, p3, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget-object p3, p3, Lcn/mhook/protect/SignConfig;->keystorePath:Ljava/lang/String;

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    const/16 p3, 0x7003

    if-ne p1, p3, :cond_3

    .line 507
    iget-object p1, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object p1, p1, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    const-string/jumbo p3, "sign.pk8"

    invoke-direct {p0, p2, p3}, Lcn/mhook/protect/ProtectActivity;->copyToCache(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcn/mhook/protect/SignConfig;->keyPk8Path:Ljava/lang/String;

    .line 508
    iget-object p1, p0, Lcn/mhook/protect/ProtectActivity;->pk8Path:Landroid/widget/EditText;

    new-instance p2, Ljava/io/File;

    iget-object p3, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object p3, p3, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget-object p3, p3, Lcn/mhook/protect/SignConfig;->keyPk8Path:Ljava/lang/String;

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_3
    const/16 p3, 0x7004

    if-ne p1, p3, :cond_4

    .line 510
    iget-object p1, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object p1, p1, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    const-string/jumbo p3, "sign.cert"

    invoke-direct {p0, p2, p3}, Lcn/mhook/protect/ProtectActivity;->copyToCache(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcn/mhook/protect/SignConfig;->certPath:Ljava/lang/String;

    .line 511
    iget-object p1, p0, Lcn/mhook/protect/ProtectActivity;->certPath:Landroid/widget/EditText;

    new-instance p2, Ljava/io/File;

    iget-object p3, p0, Lcn/mhook/protect/ProtectActivity;->cfg:Lcn/mhook/protect/ProtectConfig;

    iget-object p3, p3, Lcn/mhook/protect/ProtectConfig;->sign:Lcn/mhook/protect/SignConfig;

    iget-object p3, p3, Lcn/mhook/protect/SignConfig;->certPath:Ljava/lang/String;

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 514
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u8bfb\u53d6\u6587\u4ef6\u5931\u8d25: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/protect/ProtectActivity;->appendLog(Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    sget p1, Lcn/mhook/mhook/R$layout;->activity_protect:I

    invoke-virtual {p0, p1}, Lcn/mhook/protect/ProtectActivity;->setContentView(I)V

    .line 55
    sget p1, Lcn/mhook/mhook/R$id;->content:I

    invoke-virtual {p0, p1}, Lcn/mhook/protect/ProtectActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcn/mhook/protect/ProtectActivity;->content:Landroid/widget/LinearLayout;

    .line 56
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/protect/ProtectActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcn/mhook/protect/ProtectActivity$$ExternalSyntheticLambda12;-><init>(Lcn/mhook/protect/ProtectActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->ensureStoragePermission()V

    .line 58
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->build()V

    .line 59
    invoke-direct {p0}, Lcn/mhook/protect/ProtectActivity;->renderTier()V

    return-void
.end method
