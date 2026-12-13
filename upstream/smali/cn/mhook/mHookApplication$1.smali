.class Lcn/mhook/mHookApplication$1;
.super Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;
.source "mHookApplication.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mHookApplication;->attachBaseContext(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mHookApplication;

.field final synthetic val$base:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcn/mhook/mHookApplication;Landroid/content/Context;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcn/mhook/mHookApplication$1;->this$0:Lcn/mhook/mHookApplication;

    iput-object p2, p0, Lcn/mhook/mHookApplication$1;->val$base:Landroid/content/Context;

    invoke-direct {p0}, Ltop/niunaijun/blackbox/app/configuration/ClientConfiguration;-><init>()V

    return-void
.end method


# virtual methods
.method public getHostPackageName()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcn/mhook/mHookApplication$1;->val$base:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
