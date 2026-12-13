.class public final Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;
.super Landroid/database/ContentObserver;
.source "NavigationBarObserver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/util/navbar/NavigationBarObserver$NavigationBarObserverInstance;
    }
.end annotation


# static fields
.field static final IMMERSION_EMUI_NAVIGATION_BAR_HIDE_SHOW:Ljava/lang/String; = "navigationbar_is_min"

.field static final IMMERSION_MIUI_NAVIGATION_BAR_HIDE_SHOW:Ljava/lang/String; = "force_fsg_nav_bar"


# instance fields
.field private context:Landroid/content/Context;

.field private mIsRegister:Ljava/lang/Boolean;

.field private mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/lxj/xpopup/util/navbar/OnNavigationBarListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 38
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    const/4 v0, 0x0

    .line 31
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mIsRegister:Ljava/lang/Boolean;

    return-void
.end method

.method synthetic constructor <init>(Lcom/lxj/xpopup/util/navbar/NavigationBarObserver$1;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;
    .locals 1

    .line 34
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver$NavigationBarObserverInstance;->access$000()Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addOnNavigationBarListener(Lcom/lxj/xpopup/util/navbar/OnNavigationBarListener;)V
    .locals 1

    if-nez p1, :cond_0

    goto :goto_0

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mListeners:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mListeners:Ljava/util/ArrayList;

    .line 90
    :cond_1
    iget-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 91
    iget-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public onChange(Z)V
    .locals 4

    .line 64
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 65
    iget-object p1, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->context:Landroid/content/Context;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mListeners:Ljava/util/ArrayList;

    if-eqz p1, :cond_4

    .line 66
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 68
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/OSUtils;->isMIUI()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 69
    iget-object p1, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "force_fsg_nav_bar"

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    goto :goto_0

    .line 70
    :cond_0
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/OSUtils;->isEMUI()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 71
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/OSUtils;->isEMUI3_x()Z

    move-result p1

    const-string v1, "navigationbar_is_min"

    if-nez p1, :cond_1

    .line 74
    iget-object p1, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    goto :goto_0

    .line 72
    :cond_1
    iget-object p1, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-static {p1, v1, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    goto :goto_0

    :cond_2
    move p1, v0

    .line 77
    :goto_0
    iget-object v1, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/lxj/xpopup/util/navbar/OnNavigationBarListener;

    const/4 v3, 0x1

    if-eq p1, v3, :cond_3

    goto :goto_2

    :cond_3
    move v3, v0

    .line 78
    :goto_2
    invoke-interface {v2, v3}, Lcom/lxj/xpopup/util/navbar/OnNavigationBarListener;->onNavigationBarChange(Z)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method public register(Landroid/content/Context;)V
    .locals 2

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->context:Landroid/content/Context;

    if-eqz p1, :cond_3

    .line 44
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mIsRegister:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_3

    .line 46
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/OSUtils;->isMIUI()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    const-string v0, "force_fsg_nav_bar"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_0

    .line 48
    :cond_0
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/OSUtils;->isEMUI()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 49
    invoke-static {}, Lcom/lxj/xpopup/util/navbar/OSUtils;->isEMUI3_x()Z

    move-result v0

    const-string v1, "navigationbar_is_min"

    if-nez v0, :cond_1

    .line 52
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_0

    .line 50
    :cond_1
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 57
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mIsRegister:Ljava/lang/Boolean;

    :cond_3
    return-void
.end method

.method public removeOnNavigationBarListener(Lcom/lxj/xpopup/util/navbar/OnNavigationBarListener;)V
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mIsRegister:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v0, 0x0

    .line 98
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mIsRegister:Ljava/lang/Boolean;

    :cond_0
    const/4 v0, 0x0

    .line 100
    iput-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->context:Landroid/content/Context;

    if-eqz p1, :cond_2

    .line 101
    iget-object v0, p0, Lcom/lxj/xpopup/util/navbar/NavigationBarObserver;->mListeners:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    goto :goto_0

    .line 104
    :cond_1
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    return-void
.end method
