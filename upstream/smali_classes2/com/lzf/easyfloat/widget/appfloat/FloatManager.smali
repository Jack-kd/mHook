.class public final Lcom/lzf/easyfloat/widget/appfloat/FloatManager;
.super Ljava/lang/Object;
.source "FloatManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFloatManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FloatManager.kt\ncom/lzf/easyfloat/widget/appfloat/FloatManager\n*L\n1#1,65:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0002J\u0016\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u000c\u001a\u00020\rJ\u0019\u0010\u0012\u001a\u0004\u0018\u00010\u000f2\n\u0008\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0002\u0010\u0014J\u0012\u0010\u0015\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0004J\u0010\u0010\u0016\u001a\u00020\u00042\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0004J\u0012\u0010\u0017\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0004J+\u0010\u0019\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u001a\u001a\u00020\u000b2\n\u0008\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00042\u0008\u0008\u0002\u0010\u001b\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u001cR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u001d\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/lzf/easyfloat/widget/appfloat/FloatManager;",
        "",
        "()V",
        "DEFAULT_TAG",
        "",
        "floatMap",
        "",
        "Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;",
        "getFloatMap",
        "()Ljava/util/Map;",
        "checkTag",
        "",
        "config",
        "Lcom/lzf/easyfloat/data/FloatConfig;",
        "create",
        "",
        "context",
        "Landroid/content/Context;",
        "dismiss",
        "tag",
        "(Ljava/lang/String;)Lkotlin/Unit;",
        "getAppFloatManager",
        "getTag",
        "remove",
        "floatTag",
        "visible",
        "isShow",
        "needShow",
        "(ZLjava/lang/String;Z)Lkotlin/Unit;",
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
.field private static final DEFAULT_TAG:Ljava/lang/String; = "default"

.field public static final INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

.field private static final floatMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    invoke-direct {v0}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;-><init>()V

    sput-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    .line 16
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    sput-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->floatMap:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final checkTag(Lcom/lzf/easyfloat/data/FloatConfig;)Z
    .locals 1

    .line 61
    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/lzf/easyfloat/data/FloatConfig;->setFloatTag(Ljava/lang/String;)V

    .line 62
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->floatMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatTag()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public static synthetic dismiss$default(Lcom/lzf/easyfloat/widget/appfloat/FloatManager;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 39
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->dismiss(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic visible$default(Lcom/lzf/easyfloat/widget/appfloat/FloatManager;ZLjava/lang/String;ZILjava/lang/Object;)Lkotlin/Unit;
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    .line 33
    move-object p5, p2

    check-cast p5, Ljava/lang/String;

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x1

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->visible(ZLjava/lang/String;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final create(Landroid/content/Context;Lcom/lzf/easyfloat/data/FloatConfig;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0, p2}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->checkTag(Lcom/lzf/easyfloat/data/FloatConfig;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 23
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->floatMap:Ljava/util/Map;

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatTag()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    new-instance v2, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v3, "context.applicationContext"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, p1, p2}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;-><init>(Landroid/content/Context;Lcom/lzf/easyfloat/data/FloatConfig;)V

    .line 24
    invoke-virtual {v2}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->createFloat()Lkotlin/Unit;

    .line 23
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 26
    :cond_1
    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object p1

    const-string p2, "\u8bf7\u4e3a\u7cfb\u7edf\u6d6e\u7a97\u8bbe\u7f6e\u4e0d\u540c\u7684tag"

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-interface {p1, v0, p2, v1}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->createdResult(ZLjava/lang/String;Landroid/view/View;)V

    .line 27
    :cond_2
    sget-object p1, Lcom/lzf/easyfloat/utils/Logger;->INSTANCE:Lcom/lzf/easyfloat/utils/Logger;

    invoke-virtual {p1, p2}, Lcom/lzf/easyfloat/utils/Logger;->w(Ljava/lang/Object;)V

    return-void
.end method

.method public final dismiss(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    .line 39
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->floatMap:Ljava/util/Map;

    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->exitAnim()V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getAppFloatManager(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;
    .locals 1

    .line 54
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->floatMap:Ljava/util/Map;

    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    return-object p1
.end method

.method public final getFloatMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;",
            ">;"
        }
    .end annotation

    .line 16
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->floatMap:Ljava/util/Map;

    return-object v0
.end method

.method public final getTag(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p1, :cond_0

    return-object p1

    .line 49
    :cond_0
    const-string p1, "default"

    return-object p1
.end method

.method public final remove(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;
    .locals 1

    .line 44
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->floatMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/jvm/internal/TypeIntrinsics;->asMutableMap(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    return-object p1

    :cond_0
    new-instance p1, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type kotlin.collections.MutableMap<K, V>"

    invoke-direct {p1, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final visible(ZLjava/lang/String;Z)Lkotlin/Unit;
    .locals 1

    .line 34
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->floatMap:Ljava/util/Map;

    invoke-virtual {p0, p2}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    if-eqz p2, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p2, p1, p3}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->setVisible(IZ)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
