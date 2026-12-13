.class Ltop/niunaijun/blackbox/proxy/ProxyVpnService$2;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->startNetworkHandling()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackbox/proxy/ProxyVpnService;


# direct methods
.method public constructor <init>(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService$2;->this$0:Ltop/niunaijun/blackbox/proxy/ProxyVpnService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "ProxyVpnService"

    .line 1
    :cond_0
    :goto_0
    :try_start_0
    iget-object v1, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService$2;->this$0:Ltop/niunaijun/blackbox/proxy/ProxyVpnService;

    invoke-static {v1}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->-$$Nest$fgetmIsEstablished(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v1}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->-$$Nest$fgetmVpnInterface(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)Landroid/os/ParcelFileDescriptor;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v1

    if-nez v1, :cond_1

    const-wide/16 v1, 0x2710

    .line 3
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 6
    const-string v1, "VPN interface active, monitoring network..."

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    iget-object v1, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService$2;->this$0:Ltop/niunaijun/blackbox/proxy/ProxyVpnService;

    invoke-static {v1}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->-$$Nest$fgetmVpnInterface(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)Landroid/os/ParcelFileDescriptor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v1, :cond_0

    .line 12
    :try_start_1
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFd()I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 14
    :catch_0
    :try_start_2
    const-string v1, "VPN interface appears to be closed, re-establishing..."

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    iget-object v1, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService$2;->this$0:Ltop/niunaijun/blackbox/proxy/ProxyVpnService;

    invoke-static {v1}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->-$$Nest$mreestablishVpn(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 23
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error in network monitoring: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/b;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    goto :goto_1

    :catch_2
    move-exception v1

    .line 235
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Network monitoring interrupted: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_1
    return-void
.end method
