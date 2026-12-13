.class public final Lcom/tamsiree/rxkit/activity/ActivityCrash;
.super Landroidx/fragment/app/FragmentActivity;
.source "ActivityCrash.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0003\u001a\u00020\u0004H\u0002J\u0012\u0010\u0005\u001a\u00020\u00042\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0015\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/activity/ActivityCrash;",
        "Landroidx/fragment/app/FragmentActivity;",
        "()V",
        "copyErrorToClipboard",
        "",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method

.method public static final synthetic access$copyErrorToClipboard(Lcom/tamsiree/rxkit/activity/ActivityCrash;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->copyErrorToClipboard()V

    return-void
.end method

.method private final copyErrorToClipboard()V
    .locals 4

    .line 86
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/crash/RxCrashTool;->getAllErrorDetailsFromIntent(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "RxCrashTool.getAllErrorD\u2026is@ActivityCrash, intent)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    const-string v2, "clipboard"

    invoke-virtual {p0, v2}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v2, Landroid/content/ClipboardManager;

    .line 90
    sget v3, Lcom/tamsiree/rxkit/R$string;->crash_error_details_clipboard_label:I

    invoke-virtual {p0, v3}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v3, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    .line 91
    invoke-virtual {v2, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 92
    sget v1, Lcom/tamsiree/rxkit/R$string;->crash_error_details_copied:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 87
    :cond_0
    new-instance v0, Lkotlin/TypeCastException;

    const-string v1, "null cannot be cast to non-null type android.content.ClipboardManager"

    invoke-direct {v0, v1}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_1

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 25
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 29
    sget-object p1, Lcom/tamsiree/rxkit/R$styleable;->AppCompatTheme:[I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 30
    sget v0, Lcom/tamsiree/rxkit/R$styleable;->AppCompatTheme_windowActionBar:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 31
    sget v0, Lcom/tamsiree/rxkit/R$style;->Theme_AppCompat_Light_DarkActionBar:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->setTheme(I)V

    .line 33
    :cond_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 34
    sget p1, Lcom/tamsiree/rxkit/R$layout;->activity_crash:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->setContentView(I)V

    .line 40
    sget p1, Lcom/tamsiree/rxkit/R$id;->crash_error_activity_restart_button:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 41
    sget v0, Lcom/tamsiree/rxkit/R$id;->crash_error_activity_close_button:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 42
    sget v1, Lcom/tamsiree/rxkit/R$id;->rx_crash_tool:I

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 43
    invoke-virtual {p0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-static {v2}, Lcom/tamsiree/rxkit/crash/RxCrashTool;->getConfigFromIntent(Landroid/content/Intent;)Lcom/tamsiree/rxkit/crash/RxCrashConfig;

    move-result-object v2

    if-nez v2, :cond_1

    .line 46
    invoke-virtual {p0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->finish()V

    return-void

    .line 49
    :cond_1
    invoke-virtual {v2}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->isShowRestartButton()Z

    move-result v3

    const/16 v4, 0x8

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->getRestartActivityClass$RxKit_release()Ljava/lang/Class;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 50
    sget v3, Lcom/tamsiree/rxkit/R$string;->crash_error_restart_app:I

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setText(I)V

    .line 51
    new-instance v3, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$1;

    invoke-direct {v3, p0, v2}, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$1;-><init>(Lcom/tamsiree/rxkit/activity/ActivityCrash;Lcom/tamsiree/rxkit/crash/RxCrashConfig;)V

    check-cast v3, Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 52
    new-instance p1, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$2;

    invoke-direct {p1, p0, v2}, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$2;-><init>(Lcom/tamsiree/rxkit/activity/ActivityCrash;Lcom/tamsiree/rxkit/crash/RxCrashConfig;)V

    check-cast p1, Landroid/view/View$OnClickListener;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 54
    :cond_2
    const-string p1, "closeButton"

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 56
    :goto_0
    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    invoke-virtual {p0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/crash/RxCrashTool;->getAllErrorDetailsFromIntent(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "RxCrashTool.getAllErrorD\u2026is@ActivityCrash, intent)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    invoke-static {v0}, Lcom/tamsiree/rxkit/RxLogTool;->e(Ljava/lang/Object;)Ljava/io/File;

    move-result-object v3

    .line 58
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxAppTool;->getAppName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 59
    const-string v5, "tvCrashTool"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 60
    sget p1, Lcom/tamsiree/rxkit/R$id;->crash_error_locate_more_info_button:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 61
    const-string v1, "locateButton"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\n\n"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    sget p1, Lcom/tamsiree/rxkit/R$id;->crash_error_activity_more_info_button:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 63
    invoke-virtual {v2}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->isShowErrorDetails()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 64
    new-instance v1, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3;

    invoke-direct {v1, p0, v0}, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3;-><init>(Lcom/tamsiree/rxkit/activity/ActivityCrash;Ljava/lang/String;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 76
    :cond_3
    const-string v0, "moreInfoButton"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 78
    :goto_1
    invoke-virtual {v2}, Lcom/tamsiree/rxkit/crash/RxCrashConfig;->getErrorDrawable$RxKit_release()Ljava/lang/Integer;

    move-result-object p1

    .line 79
    sget v0, Lcom/tamsiree/rxkit/R$id;->crash_error_activity_image:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz p1, :cond_4

    .line 81
    invoke-virtual {p0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-static {v1, p1, v2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_4
    return-void
.end method
