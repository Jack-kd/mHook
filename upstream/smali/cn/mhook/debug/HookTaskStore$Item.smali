.class public Lcn/mhook/debug/HookTaskStore$Item;
.super Ljava/lang/Object;
.source "HookTaskStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/debug/HookTaskStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Item"
.end annotation


# instance fields
.field public argIndex:Ljava/lang/String;

.field public argValue:Ljava/lang/String;

.field public bypassDebug:Z

.field public className:Ljava/lang/String;

.field public condition:Ljava/lang/String;

.field public enabled:Z

.field public methodName:Ljava/lang/String;

.field public overrideArgs:Z

.field public overrideExpr:Ljava/lang/String;

.field public overrideReturn:Z

.field public printArgs:Z

.field public printReturn:Z

.field public printStack:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/debug/HookTaskStore$Item;->className:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcn/mhook/debug/HookTaskStore$Item;->methodName:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcn/mhook/debug/HookTaskStore$Item;->condition:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lcn/mhook/debug/HookTaskStore$Item;->overrideExpr:Ljava/lang/String;

    const/4 v1, 0x1

    .line 25
    iput-boolean v1, p0, Lcn/mhook/debug/HookTaskStore$Item;->printArgs:Z

    .line 26
    iput-boolean v1, p0, Lcn/mhook/debug/HookTaskStore$Item;->printReturn:Z

    const/4 v2, 0x0

    .line 27
    iput-boolean v2, p0, Lcn/mhook/debug/HookTaskStore$Item;->printStack:Z

    .line 28
    iput-boolean v2, p0, Lcn/mhook/debug/HookTaskStore$Item;->overrideReturn:Z

    .line 29
    iput-boolean v2, p0, Lcn/mhook/debug/HookTaskStore$Item;->overrideArgs:Z

    .line 30
    const-string v3, "0"

    iput-object v3, p0, Lcn/mhook/debug/HookTaskStore$Item;->argIndex:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcn/mhook/debug/HookTaskStore$Item;->argValue:Ljava/lang/String;

    .line 32
    iput-boolean v2, p0, Lcn/mhook/debug/HookTaskStore$Item;->bypassDebug:Z

    .line 33
    iput-boolean v1, p0, Lcn/mhook/debug/HookTaskStore$Item;->enabled:Z

    return-void
.end method


# virtual methods
.method public title()Ljava/lang/String;
    .locals 4

    .line 36
    iget-object v0, p0, Lcn/mhook/debug/HookTaskStore$Item;->className:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    const/16 v2, 0x2e

    .line 37
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-ltz v2, :cond_1

    .line 38
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    .line 39
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 41
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "#"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcn/mhook/debug/HookTaskStore$Item;->methodName:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
