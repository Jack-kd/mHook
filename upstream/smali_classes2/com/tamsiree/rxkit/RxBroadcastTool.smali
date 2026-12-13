.class public final Lcom/tamsiree/rxkit/RxBroadcastTool;
.super Ljava/lang/Object;
.source "RxBroadcastTool.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxkit/RxBroadcastTool$BroadcastReceiverNetWork;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0007B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxBroadcastTool;",
        "",
        "()V",
        "initRegisterReceiverNetWork",
        "Lcom/tamsiree/rxkit/RxBroadcastTool$BroadcastReceiverNetWork;",
        "context",
        "Landroid/content/Context;",
        "BroadcastReceiverNetWork",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/tamsiree/rxkit/RxBroadcastTool;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Lcom/tamsiree/rxkit/RxBroadcastTool;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxBroadcastTool;-><init>()V

    sput-object v0, Lcom/tamsiree/rxkit/RxBroadcastTool;->INSTANCE:Lcom/tamsiree/rxkit/RxBroadcastTool;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final initRegisterReceiverNetWork(Landroid/content/Context;)Lcom/tamsiree/rxkit/RxBroadcastTool$BroadcastReceiverNetWork;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    new-instance v0, Lcom/tamsiree/rxkit/RxBroadcastTool$BroadcastReceiverNetWork;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxBroadcastTool$BroadcastReceiverNetWork;-><init>()V

    .line 24
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 25
    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 26
    move-object v2, v0

    check-cast v2, Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-object v0
.end method
