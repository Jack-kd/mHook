.class public final enum Lcom/lxj/xpopup/enums/PopupType;
.super Ljava/lang/Enum;
.source "PopupType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/lxj/xpopup/enums/PopupType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/lxj/xpopup/enums/PopupType;

.field public static final enum AttachView:Lcom/lxj/xpopup/enums/PopupType;

.field public static final enum Bottom:Lcom/lxj/xpopup/enums/PopupType;

.field public static final enum Center:Lcom/lxj/xpopup/enums/PopupType;

.field public static final enum ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

.field public static final enum Position:Lcom/lxj/xpopup/enums/PopupType;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 8
    new-instance v0, Lcom/lxj/xpopup/enums/PopupType;

    const-string v1, "Center"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/enums/PopupType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/lxj/xpopup/enums/PopupType;->Center:Lcom/lxj/xpopup/enums/PopupType;

    .line 9
    new-instance v1, Lcom/lxj/xpopup/enums/PopupType;

    const-string v2, "Bottom"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/lxj/xpopup/enums/PopupType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/lxj/xpopup/enums/PopupType;->Bottom:Lcom/lxj/xpopup/enums/PopupType;

    .line 10
    new-instance v2, Lcom/lxj/xpopup/enums/PopupType;

    const-string v3, "AttachView"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/lxj/xpopup/enums/PopupType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/lxj/xpopup/enums/PopupType;->AttachView:Lcom/lxj/xpopup/enums/PopupType;

    .line 11
    new-instance v3, Lcom/lxj/xpopup/enums/PopupType;

    const-string v4, "ImageViewer"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/lxj/xpopup/enums/PopupType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/lxj/xpopup/enums/PopupType;->ImageViewer:Lcom/lxj/xpopup/enums/PopupType;

    .line 12
    new-instance v4, Lcom/lxj/xpopup/enums/PopupType;

    const-string v5, "Position"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/lxj/xpopup/enums/PopupType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/lxj/xpopup/enums/PopupType;->Position:Lcom/lxj/xpopup/enums/PopupType;

    .line 7
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/lxj/xpopup/enums/PopupType;

    move-result-object v0

    sput-object v0, Lcom/lxj/xpopup/enums/PopupType;->$VALUES:[Lcom/lxj/xpopup/enums/PopupType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/lxj/xpopup/enums/PopupType;
    .locals 1

    .line 7
    const-class v0, Lcom/lxj/xpopup/enums/PopupType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/lxj/xpopup/enums/PopupType;

    return-object p0
.end method

.method public static values()[Lcom/lxj/xpopup/enums/PopupType;
    .locals 1

    .line 7
    sget-object v0, Lcom/lxj/xpopup/enums/PopupType;->$VALUES:[Lcom/lxj/xpopup/enums/PopupType;

    invoke-virtual {v0}, [Lcom/lxj/xpopup/enums/PopupType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/lxj/xpopup/enums/PopupType;

    return-object v0
.end method
