.class Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;
.super Ljava/lang/Object;
.source "TinkerClassLoader.java"

# interfaces
.implements Ljava/util/Enumeration;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/fix/TinkerClassLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CompoundEnumeration"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Enumeration<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private enums:[Ljava/util/Enumeration;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Enumeration<",
            "TE;>;"
        }
    .end annotation
.end field

.field private index:I

.field final synthetic this$0:Lcn/mhook/mhook/xposed/fix/TinkerClassLoader;


# direct methods
.method public constructor <init>(Lcn/mhook/mhook/xposed/fix/TinkerClassLoader;[Ljava/util/Enumeration;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/util/Enumeration<",
            "TE;>;)V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->this$0:Lcn/mhook/mhook/xposed/fix/TinkerClassLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 69
    iput p1, p0, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->index:I

    .line 72
    iput-object p2, p0, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->enums:[Ljava/util/Enumeration;

    return-void
.end method


# virtual methods
.method public hasMoreElements()Z
    .locals 3

    .line 77
    :goto_0
    iget v0, p0, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->index:I

    iget-object v1, p0, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->enums:[Ljava/util/Enumeration;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 78
    aget-object v0, v1, v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 81
    :cond_0
    iget v0, p0, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->index:I

    add-int/2addr v0, v1

    iput v0, p0, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->index:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public nextElement()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 88
    invoke-virtual {p0}, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    iget-object v0, p0, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->enums:[Ljava/util/Enumeration;

    iget v1, p0, Lcn/mhook/mhook/xposed/fix/TinkerClassLoader$CompoundEnumeration;->index:I

    aget-object v0, v0, v1

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 89
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
