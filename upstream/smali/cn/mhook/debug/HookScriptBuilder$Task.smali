.class public Lcn/mhook/debug/HookScriptBuilder$Task;
.super Ljava/lang/Object;
.source "HookScriptBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/debug/HookScriptBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Task"
.end annotation


# instance fields
.field public argIndex:Ljava/lang/String;

.field public argValue:Ljava/lang/String;

.field public bypassDebug:Z

.field public className:Ljava/lang/String;

.field public conditionExpr:Ljava/lang/String;

.field public methodName:Ljava/lang/String;

.field public overrideArgs:Z

.field public overrideExpr:Ljava/lang/String;

.field public overrideReturn:Z

.field public printArgs:Z

.field public printReturn:Z

.field public printStack:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->className:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->methodName:Ljava/lang/String;

    const/4 v1, 0x1

    .line 17
    iput-boolean v1, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->printArgs:Z

    .line 18
    iput-boolean v1, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->printReturn:Z

    const/4 v1, 0x0

    .line 19
    iput-boolean v1, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->printStack:Z

    .line 20
    iput-boolean v1, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideReturn:Z

    .line 21
    iput-object v0, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideExpr:Ljava/lang/String;

    .line 23
    iput-boolean v1, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideArgs:Z

    .line 24
    const-string v2, "0"

    iput-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->argIndex:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->argValue:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->conditionExpr:Ljava/lang/String;

    .line 29
    iput-boolean v1, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->bypassDebug:Z

    return-void
.end method
