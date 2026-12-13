.class public Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder;
.super Ljava/lang/Object;
.source "SystemClassLoaderAdder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder$V23;,
        Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder$V19;,
        Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder$V14;,
        Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder$ArkHot;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Tinker.ClassLoaderAdder"

.field private static sPatchDexCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createSortedAdditionalPathEntries(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 52
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 53
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 54
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 55
    sget-object v3, Lcn/mhook/mhook/xposed/fix/ShareConstants;->CLASS_N_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {p0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 57
    :cond_0
    new-instance v1, Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder$1;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder$1;-><init>(Ljava/util/Map;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public static installDexes(Landroid/app/Application;Ljava/lang/ClassLoader;Ljava/io/File;Ljava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Application;",
            "Ljava/lang/ClassLoader;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 29
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 30
    const-string/jumbo v0, "\u4f7f\u7528MK\u70ed\u4fee\u590d-Dex"

    const-string v1, ""

    const-string/jumbo v2, "\u8f93\u51fa\u65e5\u5fd7"

    invoke-static {v2, v0, v1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    .line 31
    invoke-static {p3}, Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder;->createSortedAdditionalPathEntries(Ljava/util/List;)Ljava/util/List;

    move-result-object p3

    if-nez p4, :cond_0

    .line 34
    invoke-static {p0, p1, p2, p3}, Lcn/mhook/mhook/xposed/fix/NewClassLoaderInjector;->inject(Landroid/app/Application;Ljava/lang/ClassLoader;Ljava/io/File;Ljava/util/List;)Ljava/lang/ClassLoader;

    goto :goto_0

    .line 37
    :cond_0
    invoke-static {p1, p3, p2}, Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder$V23;->-$$Nest$sminstall(Ljava/lang/ClassLoader;Ljava/util/List;Ljava/io/File;)V

    .line 44
    :goto_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p0

    sput p0, Lcn/mhook/mhook/xposed/fix/SystemClassLoaderAdder;->sPatchDexCount:I

    :cond_1
    return-void
.end method
