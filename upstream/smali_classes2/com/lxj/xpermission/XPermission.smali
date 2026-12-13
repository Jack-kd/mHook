.class public final Lcom/lxj/xpermission/XPermission;
.super Ljava/lang/Object;
.source "XPermission.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpermission/XPermission$ThemeCallback;,
        Lcom/lxj/xpermission/XPermission$FullCallback;,
        Lcom/lxj/xpermission/XPermission$SimpleCallback;,
        Lcom/lxj/xpermission/XPermission$OnRationaleListener;,
        Lcom/lxj/xpermission/XPermission$PermissionActivity;
    }
.end annotation


# static fields
.field private static PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sInstance:Lcom/lxj/xpermission/XPermission;

.field private static sSimpleCallback4DrawOverlays:Lcom/lxj/xpermission/XPermission$SimpleCallback;

.field private static sSimpleCallback4WriteSettings:Lcom/lxj/xpermission/XPermission$SimpleCallback;


# instance fields
.field private context:Landroid/content/Context;

.field private mFullCallback:Lcom/lxj/xpermission/XPermission$FullCallback;

.field private mOnRationaleListener:Lcom/lxj/xpermission/XPermission$OnRationaleListener;

.field private mPermissions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPermissionsDenied:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPermissionsDeniedForever:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPermissionsGranted:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPermissionsRequest:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mSimpleCallback:Lcom/lxj/xpermission/XPermission$SimpleCallback;

.field private mThemeCallback:Lcom/lxj/xpermission/XPermission$ThemeCallback;


# direct methods
.method private varargs constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 0

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 206
    sput-object p0, Lcom/lxj/xpermission/XPermission;->sInstance:Lcom/lxj/xpermission/XPermission;

    .line 207
    iput-object p1, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    .line 208
    invoke-direct {p0, p2}, Lcom/lxj/xpermission/XPermission;->prepare([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpermission/XPermission;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/lxj/xpermission/XPermission;->startPermissionActivity()V

    return-void
.end method

.method static synthetic access$100(Lcom/lxj/xpermission/XPermission;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/lxj/xpermission/XPermission;->requestCallback()V

    return-void
.end method

.method static synthetic access$1000()Lcom/lxj/xpermission/XPermission$SimpleCallback;
    .locals 1

    .line 29
    sget-object v0, Lcom/lxj/xpermission/XPermission;->sSimpleCallback4DrawOverlays:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/lxj/xpermission/XPermission$SimpleCallback;)Lcom/lxj/xpermission/XPermission$SimpleCallback;
    .locals 0

    .line 29
    sput-object p0, Lcom/lxj/xpermission/XPermission;->sSimpleCallback4DrawOverlays:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    return-object p0
.end method

.method static synthetic access$200()Lcom/lxj/xpermission/XPermission;
    .locals 1

    .line 29
    sget-object v0, Lcom/lxj/xpermission/XPermission;->sInstance:Lcom/lxj/xpermission/XPermission;

    return-object v0
.end method

.method static synthetic access$300(Lcom/lxj/xpermission/XPermission;)Lcom/lxj/xpermission/XPermission$ThemeCallback;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lxj/xpermission/XPermission;->mThemeCallback:Lcom/lxj/xpermission/XPermission$ThemeCallback;

    return-object p0
.end method

.method static synthetic access$400(Lcom/lxj/xpermission/XPermission;Landroid/app/Activity;)Z
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/lxj/xpermission/XPermission;->rationale(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/lxj/xpermission/XPermission;)Ljava/util/List;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsRequest:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$600(Lcom/lxj/xpermission/XPermission;Landroid/app/Activity;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/lxj/xpermission/XPermission;->startWriteSettingsActivity(Landroid/app/Activity;I)V

    return-void
.end method

.method static synthetic access$700(Lcom/lxj/xpermission/XPermission;Landroid/app/Activity;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/lxj/xpermission/XPermission;->startOverlayPermissionActivity(Landroid/app/Activity;I)V

    return-void
.end method

.method static synthetic access$800(Lcom/lxj/xpermission/XPermission;Landroid/app/Activity;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/lxj/xpermission/XPermission;->onRequestPermissionsResult(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$900()Lcom/lxj/xpermission/XPermission$SimpleCallback;
    .locals 1

    .line 29
    sget-object v0, Lcom/lxj/xpermission/XPermission;->sSimpleCallback4WriteSettings:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    return-object v0
.end method

.method static synthetic access$902(Lcom/lxj/xpermission/XPermission$SimpleCallback;)Lcom/lxj/xpermission/XPermission$SimpleCallback;
    .locals 0

    .line 29
    sput-object p0, Lcom/lxj/xpermission/XPermission;->sSimpleCallback4WriteSettings:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    return-object p0
.end method

.method public static create(Landroid/content/Context;)Lcom/lxj/xpermission/XPermission;
    .locals 1

    const/4 v0, 0x0

    .line 195
    invoke-static {p0, v0}, Lcom/lxj/xpermission/XPermission;->create(Landroid/content/Context;[Ljava/lang/String;)Lcom/lxj/xpermission/XPermission;

    move-result-object p0

    return-object p0
.end method

.method public static varargs create(Landroid/content/Context;[Ljava/lang/String;)Lcom/lxj/xpermission/XPermission;
    .locals 1

    .line 189
    sget-object v0, Lcom/lxj/xpermission/XPermission;->sInstance:Lcom/lxj/xpermission/XPermission;

    if-nez v0, :cond_0

    new-instance v0, Lcom/lxj/xpermission/XPermission;

    invoke-direct {v0, p0, p1}, Lcom/lxj/xpermission/XPermission;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    return-object v0

    .line 190
    :cond_0
    invoke-direct {v0, p1}, Lcom/lxj/xpermission/XPermission;->prepare([Ljava/lang/String;)V

    .line 191
    sget-object p0, Lcom/lxj/xpermission/XPermission;->sInstance:Lcom/lxj/xpermission/XPermission;

    return-object p0
.end method

.method private getPermissionsStatus(Landroid/app/Activity;)V
    .locals 3

    .line 327
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 328
    invoke-direct {p0, v1}, Lcom/lxj/xpermission/XPermission;->isGranted(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 329
    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 331
    :cond_1
    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsDenied:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 332
    invoke-virtual {p1, v1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 333
    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsDeniedForever:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method private isGranted(Ljava/lang/String;)Z
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    .line 97
    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private isIntentAvailable(Landroid/content/Intent;)Z
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    .line 200
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/high16 v1, 0x10000

    .line 201
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    .line 202
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private onRequestPermissionsResult(Landroid/app/Activity;)V
    .locals 0

    .line 367
    invoke-direct {p0, p1}, Lcom/lxj/xpermission/XPermission;->getPermissionsStatus(Landroid/app/Activity;)V

    .line 368
    invoke-direct {p0}, Lcom/lxj/xpermission/XPermission;->requestCallback()V

    return-void
.end method

.method private varargs prepare([Ljava/lang/String;)V
    .locals 8

    .line 212
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissions:Ljava/util/Set;

    .line 213
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission;->getPermissions()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/lxj/xpermission/XPermission;->PERMISSIONS:Ljava/util/List;

    if-nez p1, :cond_0

    goto :goto_2

    .line 215
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p1, v2

    .line 216
    invoke-static {v3}, Lcom/lxj/xpermission/PermissionConstants;->getPermissions(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 217
    sget-object v7, Lcom/lxj/xpermission/XPermission;->PERMISSIONS:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 218
    iget-object v7, p0, Lcom/lxj/xpermission/XPermission;->mPermissions:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method private rationale(Landroid/app/Activity;)Z
    .locals 3

    .line 303
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mOnRationaleListener:Lcom/lxj/xpermission/XPermission$OnRationaleListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 304
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 305
    invoke-virtual {p1, v2}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 306
    invoke-direct {p0, p1}, Lcom/lxj/xpermission/XPermission;->getPermissionsStatus(Landroid/app/Activity;)V

    .line 307
    iget-object p1, p0, Lcom/lxj/xpermission/XPermission;->mOnRationaleListener:Lcom/lxj/xpermission/XPermission$OnRationaleListener;

    new-instance v0, Lcom/lxj/xpermission/XPermission$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpermission/XPermission$1;-><init>(Lcom/lxj/xpermission/XPermission;)V

    invoke-interface {p1, v0}, Lcom/lxj/xpermission/XPermission$OnRationaleListener;->rationale(Lcom/lxj/xpermission/XPermission$OnRationaleListener$ShouldRequest;)V

    const/4 v1, 0x1

    :cond_1
    const/4 p1, 0x0

    .line 321
    iput-object p1, p0, Lcom/lxj/xpermission/XPermission;->mOnRationaleListener:Lcom/lxj/xpermission/XPermission$OnRationaleListener;

    :cond_2
    return v1
.end method

.method private requestCallback()V
    .locals 4

    .line 340
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mSimpleCallback:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 341
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissions:Ljava/util/Set;

    .line 342
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 345
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsDenied:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 346
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mSimpleCallback:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    invoke-interface {v0}, Lcom/lxj/xpermission/XPermission$SimpleCallback;->onDenied()V

    goto :goto_1

    .line 343
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mSimpleCallback:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    invoke-interface {v0}, Lcom/lxj/xpermission/XPermission$SimpleCallback;->onGranted()V

    .line 349
    :cond_2
    :goto_1
    iput-object v1, p0, Lcom/lxj/xpermission/XPermission;->mSimpleCallback:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    .line 351
    :cond_3
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mFullCallback:Lcom/lxj/xpermission/XPermission$FullCallback;

    if-eqz v0, :cond_7

    .line 352
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissions:Ljava/util/Set;

    .line 353
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v0, v2, :cond_4

    goto :goto_2

    .line 356
    :cond_4
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsDenied:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 357
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mFullCallback:Lcom/lxj/xpermission/XPermission$FullCallback;

    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsDeniedForever:Ljava/util/List;

    iget-object v3, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsDenied:Ljava/util/List;

    invoke-interface {v0, v2, v3}, Lcom/lxj/xpermission/XPermission$FullCallback;->onDenied(Ljava/util/List;Ljava/util/List;)V

    goto :goto_3

    .line 354
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mFullCallback:Lcom/lxj/xpermission/XPermission$FullCallback;

    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v0, v2}, Lcom/lxj/xpermission/XPermission$FullCallback;->onGranted(Ljava/util/List;)V

    .line 360
    :cond_6
    :goto_3
    iput-object v1, p0, Lcom/lxj/xpermission/XPermission;->mFullCallback:Lcom/lxj/xpermission/XPermission$FullCallback;

    .line 362
    :cond_7
    iput-object v1, p0, Lcom/lxj/xpermission/XPermission;->mOnRationaleListener:Lcom/lxj/xpermission/XPermission$OnRationaleListener;

    .line 363
    iput-object v1, p0, Lcom/lxj/xpermission/XPermission;->mThemeCallback:Lcom/lxj/xpermission/XPermission$ThemeCallback;

    return-void
.end method

.method private startOverlayPermissionActivity(Landroid/app/Activity;I)V
    .locals 3

    .line 163
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 164
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 165
    invoke-direct {p0, v0}, Lcom/lxj/xpermission/XPermission;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 166
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission;->launchAppDetailsSettings()V

    return-void

    .line 169
    :cond_0
    invoke-virtual {p1, v0, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private startPermissionActivity()V
    .locals 2

    .line 295
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsDenied:Ljava/util/List;

    .line 296
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsDeniedForever:Ljava/util/List;

    .line 297
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->start(Landroid/content/Context;I)V

    return-void
.end method

.method private startWriteSettingsActivity(Landroid/app/Activity;I)V
    .locals 3

    .line 122
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_WRITE_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 124
    invoke-direct {p0, v0}, Lcom/lxj/xpermission/XPermission;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 125
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission;->launchAppDetailsSettings()V

    return-void

    .line 128
    :cond_0
    invoke-virtual {p1, v0, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


# virtual methods
.method public callback(Lcom/lxj/xpermission/XPermission$FullCallback;)Lcom/lxj/xpermission/XPermission;
    .locals 0

    .line 253
    iput-object p1, p0, Lcom/lxj/xpermission/XPermission;->mFullCallback:Lcom/lxj/xpermission/XPermission$FullCallback;

    return-object p0
.end method

.method public callback(Lcom/lxj/xpermission/XPermission$SimpleCallback;)Lcom/lxj/xpermission/XPermission;
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/lxj/xpermission/XPermission;->mSimpleCallback:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    return-object p0
.end method

.method public getPermissions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/lxj/xpermission/XPermission;->getPermissions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPermissions(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v1, 0x1000

    .line 67
    :try_start_0
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-nez p1, :cond_0

    .line 70
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 72
    :cond_0
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 74
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 75
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs isGranted([Ljava/lang/String;)Z
    .locals 4

    .line 86
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 87
    invoke-direct {p0, v3}, Lcom/lxj/xpermission/XPermission;->isGranted(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public isGrantedDrawOverlays()Z
    .locals 5

    .line 138
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_3

    .line 139
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    const-string v1, "appops"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 143
    :cond_0
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    iget-object v3, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    .line 144
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 141
    const-string v4, "android:system_alert_window"

    invoke-virtual {v0, v4, v2, v3}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    return v2

    .line 148
    :cond_3
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public isGrantedWriteSettings()Z
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public launchAppDetailsSettings()V
    .locals 3

    .line 176
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 178
    invoke-direct {p0, v0}, Lcom/lxj/xpermission/XPermission;->isIntentAvailable(Landroid/content/Intent;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 179
    :cond_0
    iget-object v1, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public rationale(Lcom/lxj/xpermission/XPermission$OnRationaleListener;)Lcom/lxj/xpermission/XPermission;
    .locals 0

    .line 231
    iput-object p1, p0, Lcom/lxj/xpermission/XPermission;->mOnRationaleListener:Lcom/lxj/xpermission/XPermission$OnRationaleListener;

    return-object p0
.end method

.method public request()V
    .locals 3

    .line 272
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsGranted:Ljava/util/List;

    .line 273
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsRequest:Ljava/util/List;

    .line 278
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissions:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 279
    invoke-direct {p0, v1}, Lcom/lxj/xpermission/XPermission;->isGranted(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 280
    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsGranted:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 282
    :cond_0
    iget-object v2, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 285
    :cond_1
    iget-object v0, p0, Lcom/lxj/xpermission/XPermission;->mPermissionsRequest:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 286
    invoke-direct {p0}, Lcom/lxj/xpermission/XPermission;->requestCallback()V

    return-void

    .line 288
    :cond_2
    invoke-direct {p0}, Lcom/lxj/xpermission/XPermission;->startPermissionActivity()V

    return-void
.end method

.method public requestDrawOverlays(Lcom/lxj/xpermission/XPermission$SimpleCallback;)V
    .locals 1

    .line 153
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission;->isGrantedDrawOverlays()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 154
    invoke-interface {p1}, Lcom/lxj/xpermission/XPermission$SimpleCallback;->onGranted()V

    :cond_0
    return-void

    .line 157
    :cond_1
    sput-object p1, Lcom/lxj/xpermission/XPermission;->sSimpleCallback4DrawOverlays:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    .line 158
    iget-object p1, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->start(Landroid/content/Context;I)V

    return-void
.end method

.method public requestWriteSettings(Lcom/lxj/xpermission/XPermission$SimpleCallback;)V
    .locals 1

    .line 112
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission;->isGrantedWriteSettings()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 113
    invoke-interface {p1}, Lcom/lxj/xpermission/XPermission$SimpleCallback;->onGranted()V

    :cond_0
    return-void

    .line 116
    :cond_1
    sput-object p1, Lcom/lxj/xpermission/XPermission;->sSimpleCallback4WriteSettings:Lcom/lxj/xpermission/XPermission$SimpleCallback;

    .line 117
    iget-object p1, p0, Lcom/lxj/xpermission/XPermission;->context:Landroid/content/Context;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->start(Landroid/content/Context;I)V

    return-void
.end method

.method public theme(Lcom/lxj/xpermission/XPermission$ThemeCallback;)Lcom/lxj/xpermission/XPermission;
    .locals 0

    .line 264
    iput-object p1, p0, Lcom/lxj/xpermission/XPermission;->mThemeCallback:Lcom/lxj/xpermission/XPermission$ThemeCallback;

    return-object p0
.end method
