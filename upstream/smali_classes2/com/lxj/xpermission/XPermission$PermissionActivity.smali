.class public Lcom/lxj/xpermission/XPermission$PermissionActivity;
.super Landroid/app/Activity;
.source "XPermission.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpermission/XPermission;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PermissionActivity"
.end annotation


# static fields
.field private static final TYPE:Ljava/lang/String; = "TYPE"

.field public static final TYPE_DRAW_OVERLAYS:I = 0x3

.field public static final TYPE_RUNTIME:I = 0x1

.field public static final TYPE_WRITE_SETTINGS:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 373
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static start(Landroid/content/Context;I)V
    .locals 2

    .line 381
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/lxj/xpermission/XPermission$PermissionActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 382
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 383
    const-string v1, "TYPE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 384
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 437
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->finish()V

    const/4 p1, 0x1

    return p1
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    const/4 p2, 0x2

    const/4 p3, 0x0

    if-ne p1, p2, :cond_2

    .line 444
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$900()Lcom/lxj/xpermission/XPermission$SimpleCallback;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 445
    :cond_0
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lxj/xpermission/XPermission;->isGrantedWriteSettings()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 446
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$900()Lcom/lxj/xpermission/XPermission$SimpleCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/lxj/xpermission/XPermission$SimpleCallback;->onGranted()V

    goto :goto_0

    .line 448
    :cond_1
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$900()Lcom/lxj/xpermission/XPermission$SimpleCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/lxj/xpermission/XPermission$SimpleCallback;->onDenied()V

    .line 450
    :goto_0
    invoke-static {p3}, Lcom/lxj/xpermission/XPermission;->access$902(Lcom/lxj/xpermission/XPermission$SimpleCallback;)Lcom/lxj/xpermission/XPermission$SimpleCallback;

    goto :goto_3

    :cond_2
    const/4 p2, 0x3

    if-ne p1, p2, :cond_5

    .line 452
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$1000()Lcom/lxj/xpermission/XPermission$SimpleCallback;

    move-result-object p1

    if-nez p1, :cond_3

    :goto_1
    return-void

    .line 453
    :cond_3
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lxj/xpermission/XPermission;->isGrantedDrawOverlays()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 454
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$1000()Lcom/lxj/xpermission/XPermission$SimpleCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/lxj/xpermission/XPermission$SimpleCallback;->onGranted()V

    goto :goto_2

    .line 456
    :cond_4
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$1000()Lcom/lxj/xpermission/XPermission$SimpleCallback;

    move-result-object p1

    invoke-interface {p1}, Lcom/lxj/xpermission/XPermission$SimpleCallback;->onDenied()V

    .line 458
    :goto_2
    invoke-static {p3}, Lcom/lxj/xpermission/XPermission;->access$1002(Lcom/lxj/xpermission/XPermission$SimpleCallback;)Lcom/lxj/xpermission/XPermission$SimpleCallback;

    .line 460
    :cond_5
    :goto_3
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 389
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x40210

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 392
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 393
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "TYPE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_4

    .line 395
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object v0

    if-nez v0, :cond_0

    .line 396
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 397
    const-string p1, "XPermission"

    const-string v0, "request permissions failed"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->finish()V

    return-void

    .line 401
    :cond_0
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpermission/XPermission;->access$300(Lcom/lxj/xpermission/XPermission;)Lcom/lxj/xpermission/XPermission$ThemeCallback;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 402
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpermission/XPermission;->access$300(Lcom/lxj/xpermission/XPermission;)Lcom/lxj/xpermission/XPermission$ThemeCallback;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/lxj/xpermission/XPermission$ThemeCallback;->onActivityCreate(Landroid/app/Activity;)V

    .line 404
    :cond_1
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 406
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/lxj/xpermission/XPermission;->access$400(Lcom/lxj/xpermission/XPermission;Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 407
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->finish()V

    return-void

    .line 410
    :cond_2
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object p1

    invoke-static {p1}, Lcom/lxj/xpermission/XPermission;->access$500(Lcom/lxj/xpermission/XPermission;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 411
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object p1

    invoke-static {p1}, Lcom/lxj/xpermission/XPermission;->access$500(Lcom/lxj/xpermission/XPermission;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-gtz p1, :cond_3

    .line 413
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->finish()V

    return-void

    .line 416
    :cond_3
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpermission/XPermission;->access$500(Lcom/lxj/xpermission/XPermission;)Ljava/util/List;

    move-result-object v0

    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1, v2}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    :cond_4
    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    .line 419
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 420
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object p1

    invoke-static {p1, p0, v1}, Lcom/lxj/xpermission/XPermission;->access$600(Lcom/lxj/xpermission/XPermission;Landroid/app/Activity;I)V

    return-void

    :cond_5
    const/4 v1, 0x3

    if-ne v0, v1, :cond_6

    .line 422
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 423
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object p1

    invoke-static {p1, p0, v1}, Lcom/lxj/xpermission/XPermission;->access$700(Lcom/lxj/xpermission/XPermission;Landroid/app/Activity;I)V

    :cond_6
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 431
    invoke-static {}, Lcom/lxj/xpermission/XPermission;->access$200()Lcom/lxj/xpermission/XPermission;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/lxj/xpermission/XPermission;->access$800(Lcom/lxj/xpermission/XPermission;Landroid/app/Activity;)V

    .line 432
    invoke-virtual {p0}, Lcom/lxj/xpermission/XPermission$PermissionActivity;->finish()V

    return-void
.end method
