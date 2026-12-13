.class Ltop/niunaijun/blackbox/app/BActivityThread$4;
.super Landroid/app/Application;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackbox/app/BActivityThread;->createApplicationWithFallback(Landroid/content/pm/ApplicationInfo;)Landroid/app/Application;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackbox/app/BActivityThread;


# direct methods
.method public constructor <init>(Ltop/niunaijun/blackbox/app/BActivityThread;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ltop/niunaijun/blackbox/app/BActivityThread$4;->this$0:Ltop/niunaijun/blackbox/app/BActivityThread;

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 2
    const-string v0, "BActivityThread"

    const-string v1, "Minimal application wrapper onCreate called"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
