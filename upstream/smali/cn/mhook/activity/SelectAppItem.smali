.class public Lcn/mhook/activity/SelectAppItem;
.super Ljava/lang/Object;
.source "SelectAppItem.java"


# instance fields
.field appName:Ljava/lang/String;

.field appPkg:Ljava/lang/String;

.field appVer:Ljava/lang/String;

.field logo:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lcn/mhook/activity/SelectAppItem;->appName:Ljava/lang/String;

    .line 11
    iput-object p2, p0, Lcn/mhook/activity/SelectAppItem;->appVer:Ljava/lang/String;

    .line 12
    iput-object p3, p0, Lcn/mhook/activity/SelectAppItem;->appPkg:Ljava/lang/String;

    .line 13
    iput-object p4, p0, Lcn/mhook/activity/SelectAppItem;->logo:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public getAppName()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcn/mhook/activity/SelectAppItem;->appName:Ljava/lang/String;

    return-object v0
.end method

.method public getAppPkg()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcn/mhook/activity/SelectAppItem;->appPkg:Ljava/lang/String;

    return-object v0
.end method

.method public getAppVer()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lcn/mhook/activity/SelectAppItem;->appVer:Ljava/lang/String;

    return-object v0
.end method

.method public getLogo()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 25
    iget-object v0, p0, Lcn/mhook/activity/SelectAppItem;->logo:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method
