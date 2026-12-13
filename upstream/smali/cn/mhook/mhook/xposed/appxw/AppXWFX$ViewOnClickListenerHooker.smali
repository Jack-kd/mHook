.class Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "AppXWFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/mhook/xposed/appxw/AppXWFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewOnClickListenerHooker"
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;


# direct methods
.method private constructor <init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;->this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;Lcn/mhook/mhook/xposed/appxw/AppXWFX-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;-><init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 157
    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    .line 158
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, Landroid/view/View$OnClickListener;

    .line 159
    new-instance v2, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;-><init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;Landroid/view/View$OnClickListener;)V

    .line 178
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aput-object v2, p1, v1

    return-void
.end method
