.class public Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;
.super Ljava/lang/Object;
.source "FirstFragmentFinders.java"


# static fields
.field private static final EMPTY_FINDER:Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;

.field private static final TAG:Ljava/lang/String; = "FirstFragmentFinders"

.field private static debug:Z = false

.field private static instance:Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;


# instance fields
.field private mCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders$1;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders$1;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->EMPTY_FINDER:Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->mCache:Ljava/util/HashMap;

    return-void
.end method

.method public static getInstance()Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;
    .locals 1

    .line 50
    sget-object v0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->instance:Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;

    if-nez v0, :cond_0

    .line 51
    new-instance v0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->instance:Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;

    .line 53
    :cond_0
    sget-object v0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->instance:Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;

    return-object v0
.end method

.method public static setDebug(Z)V
    .locals 0

    .line 45
    sput-boolean p0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->debug:Z

    return-void
.end method


# virtual methods
.method public get(Ljava/lang/Class;)Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;",
            ">;)",
            "Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;"
        }
    .end annotation

    .line 63
    const-string v0, "FirstFragmentFinders"

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->mCache:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;

    if-eqz v1, :cond_0

    return-object v1

    .line 68
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    if-nez v2, :cond_1

    const/4 p1, 0x0

    return-object p1

    .line 72
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    .line 75
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_FragmentFinder"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 76
    const-class v3, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;

    invoke-virtual {v3, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 77
    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v2

    goto :goto_0

    :catch_0
    move-exception v2

    .line 93
    sget-boolean v3, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->debug:Z

    if-eqz v3, :cond_3

    .line 94
    const-string v3, "Instantiation exception."

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    invoke-virtual {v2}, Ljava/lang/InstantiationException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v2

    .line 88
    sget-boolean v3, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->debug:Z

    if-eqz v3, :cond_3

    .line 89
    const-string v3, "Access exception."

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    invoke-virtual {v2}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_0

    .line 80
    :catch_2
    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 81
    const-class v3, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;

    invoke-virtual {v3, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 82
    sget-boolean v1, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->debug:Z

    if-eqz v1, :cond_2

    .line 83
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Not found. Trying superclass"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    :cond_2
    invoke-virtual {p0, v2}, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->get(Ljava/lang/Class;)Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;

    move-result-object v1

    :cond_3
    :goto_0
    if-nez v1, :cond_4

    .line 100
    sget-object v1, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->EMPTY_FINDER:Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinder;

    .line 102
    :cond_4
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/first/FirstFragmentFinders;->mCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method
