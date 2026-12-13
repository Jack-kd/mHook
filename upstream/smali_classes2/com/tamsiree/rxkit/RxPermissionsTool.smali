.class public final Lcom/tamsiree/rxkit/RxPermissionsTool;
.super Ljava/lang/Object;
.source "RxPermissionsTool.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxkit/RxPermissionsTool$Builder;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0007B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxPermissionsTool;",
        "",
        "()V",
        "with",
        "Lcom/tamsiree/rxkit/RxPermissionsTool$Builder;",
        "activity",
        "Landroid/app/Activity;",
        "Builder",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/tamsiree/rxkit/RxPermissionsTool;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Lcom/tamsiree/rxkit/RxPermissionsTool;

    invoke-direct {v0}, Lcom/tamsiree/rxkit/RxPermissionsTool;-><init>()V

    sput-object v0, Lcom/tamsiree/rxkit/RxPermissionsTool;->INSTANCE:Lcom/tamsiree/rxkit/RxPermissionsTool;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final with(Landroid/app/Activity;)Lcom/tamsiree/rxkit/RxPermissionsTool$Builder;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 16
    new-instance v0, Lcom/tamsiree/rxkit/RxPermissionsTool$Builder;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxkit/RxPermissionsTool$Builder;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method
