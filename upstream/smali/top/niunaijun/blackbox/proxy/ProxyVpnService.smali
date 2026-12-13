.class public Ltop/niunaijun/blackbox/proxy/ProxyVpnService;
.super Landroid/net/VpnService;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# static fields
.field private static final CHANNEL_ID:Ljava/lang/String; = "BlackBoxVPN"

.field private static final NOTIFICATION_ID:I = 0x3e9

.field private static final TAG:Ljava/lang/String; = "ProxyVpnService"


# instance fields
.field private mIsEstablished:Z

.field private mNetworkThread:Ljava/lang/Thread;

.field private mVpnInterface:Landroid/os/ParcelFileDescriptor;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsEstablished(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)Z
    .locals 0

    iget-boolean p0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mIsEstablished:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVpnInterface(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)Landroid/os/ParcelFileDescriptor;
    .locals 0

    iget-object p0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mVpnInterface:Landroid/os/ParcelFileDescriptor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mreestablishVpn(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)V
    .locals 0

    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->reestablishVpn()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/net/VpnService;-><init>()V

    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mVpnInterface:Landroid/os/ParcelFileDescriptor;

    const/4 v1, 0x0

    .line 7
    iput-boolean v1, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mIsEstablished:Z

    .line 8
    iput-object v0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mNetworkThread:Ljava/lang/Thread;

    return-void
.end method

.method private createNotification()Landroid/app/Notification;
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 2
    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "BlackBoxVPN"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 4
    :cond_0
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 8
    :goto_0
    const-string v1, "BlackBox VPN Active"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 9
    const-string v1, "Managing network access for sandboxed apps"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const v1, 0x108009b

    .line 10
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 11
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, -0x1

    .line 12
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 13
    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method private createNotificationChannel()V
    .locals 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 2
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "BlackBox VPN Service"

    const/4 v2, 0x2

    const-string v3, "BlackBoxVPN"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 7
    const-string v1, "VPN service for BlackBox network access"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 8
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 10
    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Landroid/net/VpnService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :cond_0

    .line 12
    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method private reestablishVpn()V
    .locals 4

    const-string v0, "ProxyVpnService"

    .line 1
    :try_start_0
    const-string v1, "Attempting to re-establish VPN connection"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->stopVpn()V

    const-wide/16 v1, 0x3e8

    .line 3
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 4
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->establishVpn()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to re-establish VPN: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 7
    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/b;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void
.end method

.method private startNetworkHandling()V
    .locals 3

    .line 1
    iget-object v0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mNetworkThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mNetworkThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 5
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ltop/niunaijun/blackbox/proxy/ProxyVpnService$2;

    invoke-direct {v1, p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService$2;-><init>(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)V

    const-string v2, "BlackBoxNetworkHandler"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mNetworkThread:Ljava/lang/Thread;

    .line 36
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 37
    const-string v0, "ProxyVpnService"

    const-string v1, "Network handling thread started"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private stopVpn()V
    .locals 4

    const-string v0, "ProxyVpnService"

    const/4 v1, 0x0

    .line 1
    iput-boolean v1, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mIsEstablished:Z

    .line 3
    iget-object v1, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mNetworkThread:Ljava/lang/Thread;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 4
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 5
    iput-object v2, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mNetworkThread:Ljava/lang/Thread;

    .line 8
    :cond_0
    iget-object v1, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mVpnInterface:Landroid/os/ParcelFileDescriptor;

    if-eqz v1, :cond_1

    .line 10
    :try_start_0
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 11
    iput-object v2, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mVpnInterface:Landroid/os/ParcelFileDescriptor;

    .line 12
    const-string v1, "VPN interface closed"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 14
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error closing VPN interface: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    invoke-static {v1, v2, v0}, Ltop/niunaijun/blackbox/c;->a(Ljava/lang/Exception;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public establishVpn()V
    .locals 8

    .line 1
    const-string v0, "ProxyVpnService"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x1388

    .line 4
    :try_start_0
    const-string v5, "Starting VPN establishment..."

    invoke-static {v0, v5}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v1

    cmp-long v5, v5, v3

    if-lez v5, :cond_0

    .line 8
    const-string v5, "VPN establishment timeout, aborting"

    invoke-static {v0, v5}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 12
    :cond_0
    new-instance v5, Landroid/net/VpnService$Builder;

    invoke-direct {v5, p0}, Landroid/net/VpnService$Builder;-><init>(Landroid/net/VpnService;)V

    .line 15
    const-string v6, "BlackBox VPN"

    invoke-virtual {v5, v6}, Landroid/net/VpnService$Builder;->setSession(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    .line 24
    const-string v6, "10.88.0.2"

    const/16 v7, 0x20

    invoke-virtual {v5, v6, v7}, Landroid/net/VpnService$Builder;->addAddress(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 25
    const-string v6, "10.88.0.0"

    const/16 v7, 0x18

    invoke-virtual {v5, v6, v7}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 28
    const-string v6, "8.8.8.8"

    invoke-virtual {v5, v6}, Landroid/net/VpnService$Builder;->addDnsServer(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    .line 31
    invoke-virtual {p0}, Landroid/net/VpnService;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/net/VpnService$Builder;->addAllowedApplication(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    .line 34
    const-string v6, "BlackBox Internet Access"

    invoke-virtual {v5, v6}, Landroid/net/VpnService$Builder;->setSession(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    .line 36
    const-string v6, "VPN builder configured, establishing interface..."

    invoke-static {v0, v6}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v1

    cmp-long v6, v6, v3

    if-lez v6, :cond_1

    .line 40
    const-string v5, "VPN establishment timeout before establish(), aborting"

    invoke-static {v0, v5}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 45
    :cond_1
    invoke-virtual {v5}, Landroid/net/VpnService$Builder;->establish()Landroid/os/ParcelFileDescriptor;

    move-result-object v5

    iput-object v5, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mVpnInterface:Landroid/os/ParcelFileDescriptor;

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    .line 47
    iput-boolean v5, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mIsEstablished:Z

    .line 48
    const-string v5, "VPN interface established successfully"

    invoke-static {v0, v5}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->startNetworkHandling()V

    goto :goto_0

    .line 53
    :cond_2
    const-string v5, "Failed to establish VPN interface - builder.establish() returned null"

    invoke-static {v0, v5}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v5

    .line 57
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Error establishing VPN: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    invoke-virtual {v5}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v5, 0x0

    .line 60
    iput-boolean v5, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mIsEstablished:Z

    .line 64
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v1

    cmp-long v3, v5, v3

    if-lez v3, :cond_3

    .line 65
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "VPN establishment took too long: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return-void
.end method

.method public getVpnInterface()Landroid/os/ParcelFileDescriptor;
    .locals 1

    .line 1
    iget-object v0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mVpnInterface:Landroid/os/ParcelFileDescriptor;

    return-object v0
.end method

.method public isEstablished()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mIsEstablished:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->mVpnInterface:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onCreate()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/net/VpnService;->onCreate()V

    .line 2
    const-string v0, "ProxyVpnService"

    const-string v1, "ProxyVpnService created"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->createNotificationChannel()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/net/VpnService;->onDestroy()V

    .line 2
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->stopVpn()V

    .line 3
    const-string v0, "ProxyVpnService"

    const-string v1, "ProxyVpnService destroyed"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRevoke()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/net/VpnService;->onRevoke()V

    .line 2
    const-string v0, "ProxyVpnService"

    const-string v1, "VPN service revoked by user"

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->stopVpn()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .line 1
    const-string p1, "ProxyVpnService started"

    const-string p2, "ProxyVpnService"

    invoke-static {p2, p1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5
    :try_start_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x22

    const/16 v0, 0x3e9

    if-lt p1, p3, :cond_0

    .line 7
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->createNotification()Landroid/app/Notification;

    move-result-object p1

    const/high16 p3, 0x40000000    # 2.0f

    invoke-virtual {p0, v0, p1, p3}, Landroid/net/VpnService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    .line 10
    :cond_0
    invoke-direct {p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService;->createNotification()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/net/VpnService;->startForeground(ILandroid/app/Notification;)V

    .line 13
    :goto_0
    const-string p1, "Foreground service started successfully"

    invoke-static {p2, p1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    new-instance p1, Ljava/lang/Thread;

    new-instance p3, Ltop/niunaijun/blackbox/proxy/ProxyVpnService$1;

    invoke-direct {p3, p0}, Ltop/niunaijun/blackbox/proxy/ProxyVpnService$1;-><init>(Ltop/niunaijun/blackbox/proxy/ProxyVpnService;)V

    const-string v0, "VPNEstablishment"

    invoke-direct {p1, p3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 21
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 24
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Critical error in onStartCommand: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, p1}, Ltop/niunaijun/blackbox/utils/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    invoke-virtual {p0}, Landroid/net/VpnService;->stopSelf()V

    const/4 p1, 0x2

    return p1
.end method

.method public onTrimMemory(I)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/net/VpnService;->onTrimMemory(I)V

    const/16 v0, 0x3c

    if-lt p1, v0, :cond_0

    .line 3
    const-string p1, "ProxyVpnService"

    const-string v0, "Memory trim requested, optimizing VPN service"

    invoke-static {p1, v0}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
