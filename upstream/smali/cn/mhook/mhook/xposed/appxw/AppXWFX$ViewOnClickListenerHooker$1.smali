.class Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;
.super Ljava/lang/Object;
.source "AppXWFX.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;

.field final synthetic val$listener:Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;Landroid/view/View$OnClickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 159
    iput-object p1, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;->this$1:Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker;

    iput-object p2, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;->val$listener:Landroid/view/View$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 162
    iget-object v0, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;->val$listener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1$1;

    invoke-direct {v1, p0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1$1;-><init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;)V

    const-string v2, "onClick"

    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 171
    iget-object v0, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$ViewOnClickListenerHooker$1;->val$listener:Landroid/view/View$OnClickListener;

    if-nez v0, :cond_0

    return-void

    .line 174
    :cond_0
    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method
