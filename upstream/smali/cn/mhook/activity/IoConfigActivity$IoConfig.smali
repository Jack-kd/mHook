.class public Lcn/mhook/activity/IoConfigActivity$IoConfig;
.super Ljava/lang/Object;
.source "IoConfigActivity.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/activity/IoConfigActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IoConfig"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public debuggable:Z

.field public ibinder:Z

.field public io:Z

.field public level:I

.field public reuse:Z

.field public shareUserId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 21
    iput v0, p0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->level:I

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->ibinder:Z

    .line 23
    iput-boolean v0, p0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->io:Z

    .line 24
    iput-boolean v0, p0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->reuse:Z

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->debuggable:Z

    .line 26
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->shareUserId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public levelName()Ljava/lang/String;
    .locals 2

    .line 29
    iget v0, p0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->level:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 33
    const-string v0, "Lv.4 \u2013 SVC Hook"

    return-object v0

    .line 32
    :cond_0
    const-string v0, "Lv.3 \u2013 More Hook"

    return-object v0

    .line 31
    :cond_1
    const-string v0, "Lv.2 \u2013 IO Hook + PMS Hook"

    return-object v0

    .line 30
    :cond_2
    const-string v0, "Lv.1 \u2013 PMS Hook"

    return-object v0
.end method

.method public schemeName()Ljava/lang/String;
    .locals 1

    .line 38
    iget-boolean v0, p0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->ibinder:Z

    if-eqz v0, :cond_0

    const-string v0, "IBinder \u4ee3\u7406"

    return-object v0

    :cond_0
    const-string v0, "Creator \u4ee3\u7406"

    return-object v0
.end method
