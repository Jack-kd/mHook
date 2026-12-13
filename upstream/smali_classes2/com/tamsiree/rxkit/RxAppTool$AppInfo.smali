.class public final Lcom/tamsiree/rxkit/RxAppTool$AppInfo;
.super Ljava/lang/Object;
.source "RxAppTool.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxkit/RxAppTool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AppInfo"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0019\u0018\u00002\u00020\u0001BO\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\u000c\u0012\u0006\u0010\r\u001a\u00020\u000c\u00a2\u0006\u0002\u0010\u000eR\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001a\u0010\u000b\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R\u001a\u0010\r\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u0013\"\u0004\u0008\u0016\u0010\u0015R\u001c\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u0018\"\u0004\u0008\u001c\u0010\u001aR\u001c\u0010\u0007\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001d\u0010\u0018\"\u0004\u0008\u001e\u0010\u001aR\u001a\u0010\t\u001a\u00020\nX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010 \"\u0004\u0008!\u0010\"R\u001c\u0010\u0008\u001a\u0004\u0018\u00010\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008#\u0010\u0018\"\u0004\u0008$\u0010\u001a\u00a8\u0006%"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxAppTool$AppInfo;",
        "",
        "name",
        "",
        "icon",
        "Landroid/graphics/drawable/Drawable;",
        "packageName",
        "packagePath",
        "versionName",
        "versionCode",
        "",
        "isSD",
        "",
        "isUser",
        "(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZZ)V",
        "getIcon",
        "()Landroid/graphics/drawable/Drawable;",
        "setIcon",
        "(Landroid/graphics/drawable/Drawable;)V",
        "()Z",
        "setSD",
        "(Z)V",
        "setUser",
        "getName",
        "()Ljava/lang/String;",
        "setName",
        "(Ljava/lang/String;)V",
        "getPackageName",
        "setPackageName",
        "getPackagePath",
        "setPackagePath",
        "getVersionCode",
        "()I",
        "setVersionCode",
        "(I)V",
        "getVersionName",
        "setVersionName",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private icon:Landroid/graphics/drawable/Drawable;

.field private isSD:Z

.field private isUser:Z

.field private name:Ljava/lang/String;

.field private packageName:Ljava/lang/String;

.field private packagePath:Ljava/lang/String;

.field private versionCode:I

.field private versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZZ)V
    .locals 0

    .line 663
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 697
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->name:Ljava/lang/String;

    .line 698
    iput-object p2, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->icon:Landroid/graphics/drawable/Drawable;

    .line 699
    iput-object p3, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->packageName:Ljava/lang/String;

    .line 700
    iput-object p4, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->packagePath:Ljava/lang/String;

    .line 701
    iput-object p5, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->versionName:Ljava/lang/String;

    .line 702
    iput p6, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->versionCode:I

    .line 703
    iput-boolean p7, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->isSD:Z

    .line 704
    iput-boolean p8, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->isUser:Z

    return-void
.end method


# virtual methods
.method public final getIcon()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 666
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->icon:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 665
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 1

    .line 667
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public final getPackagePath()Ljava/lang/String;
    .locals 1

    .line 668
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->packagePath:Ljava/lang/String;

    return-object v0
.end method

.method public final getVersionCode()I
    .locals 1

    .line 672
    iget v0, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->versionCode:I

    return v0
.end method

.method public final getVersionName()Ljava/lang/String;
    .locals 1

    .line 671
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public final isSD()Z
    .locals 1

    .line 673
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->isSD:Z

    return v0
.end method

.method public final isUser()Z
    .locals 1

    .line 674
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->isUser:Z

    return v0
.end method

.method public final setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 666
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public final setName(Ljava/lang/String;)V
    .locals 0

    .line 665
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public final setPackageName(Ljava/lang/String;)V
    .locals 0

    .line 667
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->packageName:Ljava/lang/String;

    return-void
.end method

.method public final setPackagePath(Ljava/lang/String;)V
    .locals 0

    .line 668
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->packagePath:Ljava/lang/String;

    return-void
.end method

.method public final setSD(Z)V
    .locals 0

    .line 673
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->isSD:Z

    return-void
.end method

.method public final setUser(Z)V
    .locals 0

    .line 674
    iput-boolean p1, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->isUser:Z

    return-void
.end method

.method public final setVersionCode(I)V
    .locals 0

    .line 672
    iput p1, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->versionCode:I

    return-void
.end method

.method public final setVersionName(Ljava/lang/String;)V
    .locals 0

    .line 671
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxAppTool$AppInfo;->versionName:Ljava/lang/String;

    return-void
.end method
