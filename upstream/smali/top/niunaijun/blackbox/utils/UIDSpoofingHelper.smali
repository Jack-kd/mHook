.class public Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;
.super Ljava/lang/Object;
.source "r8-map-id-5c50ef2d1daf05c8de3ad77539d3a0142c76b30e2dce1718a97f6b9edef93e71"


# static fields
.field private static final TAG:Ljava/lang/String; = "UIDSpoofingHelper"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBestUIDForOperation(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .line 1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_2

    :sswitch_0
    const-string v0, "package_operation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 11
    invoke-static {p1}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getPackageUID(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 12
    :sswitch_1
    const-string v0, "job_schedule"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 13
    :sswitch_2
    const-string v0, "content_provider"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 14
    :sswitch_3
    const-string/jumbo v0, "settings_access"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 21
    :goto_0
    invoke-static {}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getSystemUID()I

    move-result p0

    return p0

    .line 22
    :sswitch_4
    const-string v0, "job_enqueue"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 25
    :goto_1
    invoke-static {p1}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getJobSchedulingUID(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 36
    :cond_0
    :goto_2
    invoke-static {p1}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getPackageUID(Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_1

    return p1

    .line 40
    :cond_1
    invoke-static {}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getSystemUID()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p1

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get best UID for operation "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", using system UID"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "UIDSpoofingHelper"

    invoke-static {v0, p0, p1}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 44
    invoke-static {}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getSystemUID()I

    move-result p0

    return p0

    :sswitch_data_0
    .sparse-switch
        -0x7dba3c7a -> :sswitch_4
        -0x4e6d6700 -> :sswitch_3
        -0x2e9d0509 -> :sswitch_2
        0x1ea10cd9 -> :sswitch_1
        0x2ad8e4ae -> :sswitch_0
    .end sparse-switch
.end method

.method public static getJobSchedulingUID(Ljava/lang/String;)I
    .locals 3

    const-string v0, "UIDSpoofingHelper"

    .line 1
    const-string v1, "Using package UID for job scheduling: "

    :try_start_0
    invoke-static {p0}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getPackageUID(Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_0

    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    .line 10
    :cond_0
    const-string p0, "Using system UID for job scheduling as fallback"

    invoke-static {v0, p0}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 11
    invoke-static {}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getSystemUID()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 14
    const-string v1, "Failed to get job scheduling UID, using system UID"

    invoke-static {v0, v1, p0}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 15
    invoke-static {}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getSystemUID()I

    move-result p0

    return p0
.end method

.method public static getPackageUID(Ljava/lang/String;)I
    .locals 6

    .line 1
    const-string v0, ", using system UID"

    const-string v1, "UIDSpoofingHelper"

    const-string v2, "Package UID not found for "

    const-string v3, "Found real UID for package "

    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 4
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    if-eqz v4, :cond_0

    const/4 v5, 0x0

    .line 6
    invoke-virtual {v4, p0, v5}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_0

    .line 8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 15
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    invoke-static {}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getSystemUID()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception v2

    .line 19
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to get package UID for "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v2}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 20
    invoke-static {}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getSystemUID()I

    move-result p0

    return p0
.end method

.method public static getSystemUID()I
    .locals 1

    const/16 v0, 0x3e8

    return v0
.end method

.method public static logUIDInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-string v0, "UIDSpoofingHelper"

    .line 1
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    .line 2
    invoke-static {p0, p1}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getBestUIDForOperation(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 3
    invoke-static {p0, p1}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->needsUIDSpoofing(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    .line 5
    const-string v4, "UID Info - Operation: %s, Package: %s, Current: %d, Best: %d, NeedsSpoofing: %s"

    .line 6
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {p0, p1, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object p0

    .line 7
    invoke-static {v4, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 11
    const-string p1, "Failed to log UID info"

    invoke-static {v0, p1, p0}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static needsUIDSpoofing(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 1
    const-string p0, "UIDSpoofingHelper"

    const-string v0, "UID spoofing check: current="

    const/4 v1, 0x1

    :try_start_0
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    .line 2
    invoke-static {p1}, Ltop/niunaijun/blackbox/utils/UIDSpoofingHelper;->getPackageUID(Ljava/lang/String;)I

    move-result p1

    if-eq v2, p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 7
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", target="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", needsSpoofing="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ltop/niunaijun/blackbox/utils/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v3

    :catch_0
    move-exception p1

    .line 13
    const-string v0, "Failed to check UID spoofing need, assuming yes"

    invoke-static {p0, v0, p1}, Ltop/niunaijun/blackbox/utils/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method
