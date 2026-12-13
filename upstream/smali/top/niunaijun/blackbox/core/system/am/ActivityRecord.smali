.class public Ltop/niunaijun/blackbox/core/system/am/ActivityRecord;
.super Landroid/os/Binder;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# instance fields
.field public component:Landroid/content/ComponentName;

.field public finished:Z

.field public info:Landroid/content/pm/ActivityInfo;

.field public intent:Landroid/content/Intent;

.field public processRecord:Ltop/niunaijun/blackbox/core/system/ProcessRecord;

.field public resultTo:Landroid/os/IBinder;

.field public task:Ltop/niunaijun/blackbox/core/system/am/TaskRecord;

.field public token:Landroid/os/IBinder;

.field public userId:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method

.method public static create(Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Landroid/os/IBinder;I)Ltop/niunaijun/blackbox/core/system/am/ActivityRecord;
    .locals 2

    .line 1
    new-instance v0, Ltop/niunaijun/blackbox/core/system/am/ActivityRecord;

    invoke-direct {v0}, Ltop/niunaijun/blackbox/core/system/am/ActivityRecord;-><init>()V

    .line 2
    iput-object p0, v0, Ltop/niunaijun/blackbox/core/system/am/ActivityRecord;->intent:Landroid/content/Intent;

    .line 3
    iput-object p1, v0, Ltop/niunaijun/blackbox/core/system/am/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    .line 4
    new-instance p0, Landroid/content/ComponentName;

    iget-object v1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {p0, v1, p1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p0, v0, Ltop/niunaijun/blackbox/core/system/am/ActivityRecord;->component:Landroid/content/ComponentName;

    .line 5
    iput-object p2, v0, Ltop/niunaijun/blackbox/core/system/am/ActivityRecord;->resultTo:Landroid/os/IBinder;

    .line 6
    iput p3, v0, Ltop/niunaijun/blackbox/core/system/am/ActivityRecord;->userId:I

    return-object v0
.end method
