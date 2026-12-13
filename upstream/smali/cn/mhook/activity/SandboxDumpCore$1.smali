.class Lcn/mhook/activity/SandboxDumpCore$1;
.super Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;
.source "SandboxDumpCore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SandboxDumpCore;->dump(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Lcn/mhook/activity/SandboxDumpCore$Progress;)Ljava/io/File;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpCore$1;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;-><init>()V

    return-void
.end method


# virtual methods
.method public getHostPackageName()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpCore$1;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
