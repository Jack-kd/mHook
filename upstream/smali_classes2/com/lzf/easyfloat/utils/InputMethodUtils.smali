.class public final Lcom/lzf/easyfloat/utils/InputMethodUtils;
.super Ljava/lang/Object;
.source "InputMethodUtils.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nInputMethodUtils.kt\nKotlin\n*S Kotlin\n*F\n+ 1 InputMethodUtils.kt\ncom/lzf/easyfloat/utils/InputMethodUtils\n*L\n1#1,48:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001b\u0010\u0003\u001a\u0004\u0018\u00010\u00042\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0002\u0010\u0007J\u001c\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0007\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/lzf/easyfloat/utils/InputMethodUtils;",
        "",
        "()V",
        "closedInputMethod",
        "",
        "tag",
        "",
        "(Ljava/lang/String;)Lkotlin/Unit;",
        "openInputMethod",
        "editText",
        "Landroid/widget/EditText;",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/lzf/easyfloat/utils/InputMethodUtils;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    new-instance v0, Lcom/lzf/easyfloat/utils/InputMethodUtils;

    invoke-direct {v0}, Lcom/lzf/easyfloat/utils/InputMethodUtils;-><init>()V

    sput-object v0, Lcom/lzf/easyfloat/utils/InputMethodUtils;->INSTANCE:Lcom/lzf/easyfloat/utils/InputMethodUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final closedInputMethod()Lkotlin/Unit;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {v0, v1, v0}, Lcom/lzf/easyfloat/utils/InputMethodUtils;->closedInputMethod$default(Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static final closedInputMethod(Ljava/lang/String;)Lkotlin/Unit;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 43
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    invoke-virtual {v0, p0}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getAppFloatManager(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 44
    invoke-virtual {p0}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/16 v1, 0x28

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 45
    invoke-virtual {p0}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getFrameLayout()Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v0, v1, p0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 46
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic closedInputMethod$default(Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;
    .locals 0

    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    .line 43
    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    :cond_0
    invoke-static {p0}, Lcom/lzf/easyfloat/utils/InputMethodUtils;->closedInputMethod(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final openInputMethod(Landroid/widget/EditText;)V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, v0, v1, v0}, Lcom/lzf/easyfloat/utils/InputMethodUtils;->openInputMethod$default(Landroid/widget/EditText;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public static final openInputMethod(Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "editText"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getAppFloatManager(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 26
    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/16 v1, 0x20

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 27
    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getFrameLayout()Lcom/lzf/easyfloat/widget/appfloat/ParentFrameLayout;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-interface {v0, v1, p1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 30
    :cond_0
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/lzf/easyfloat/utils/InputMethodUtils$openInputMethod$2;

    invoke-direct {v0, p0}, Lcom/lzf/easyfloat/utils/InputMethodUtils$openInputMethod$2;-><init>(Landroid/widget/EditText;)V

    check-cast v0, Ljava/lang/Runnable;

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static synthetic openInputMethod$default(Landroid/widget/EditText;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 23
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-static {p0, p1}, Lcom/lzf/easyfloat/utils/InputMethodUtils;->openInputMethod(Landroid/widget/EditText;Ljava/lang/String;)V

    return-void
.end method
