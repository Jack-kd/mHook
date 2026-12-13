.class public final enum Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;
.super Ljava/lang/Enum;
.source "QMUIQQFaceCompiler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ElementType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

.field public static final enum DRAWABLE:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

.field public static final enum NEXTLINE:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

.field public static final enum SPAN:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

.field public static final enum SPECIAL_BOUNDS_DRAWABLE:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

.field public static final enum TEXT:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 281
    new-instance v0, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    const-string v1, "TEXT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;->TEXT:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    .line 282
    new-instance v1, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    const-string v2, "DRAWABLE"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;->DRAWABLE:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    .line 283
    new-instance v2, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    const-string v3, "SPECIAL_BOUNDS_DRAWABLE"

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;->SPECIAL_BOUNDS_DRAWABLE:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    .line 284
    new-instance v3, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    const-string v4, "SPAN"

    const/4 v5, 0x3

    invoke-direct {v3, v4, v5}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;->SPAN:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    .line 285
    new-instance v4, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    const-string v5, "NEXTLINE"

    const/4 v6, 0x4

    invoke-direct {v4, v5, v6}, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;->NEXTLINE:Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    .line 280
    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    move-result-object v0

    sput-object v0, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;->$VALUES:[Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 280
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;
    .locals 1

    .line 280
    const-class v0, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    return-object p0
.end method

.method public static values()[Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;
    .locals 1

    .line 280
    sget-object v0, Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;->$VALUES:[Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    invoke-virtual {v0}, [Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/qmuiteam/qmui/qqface/QMUIQQFaceCompiler$ElementType;

    return-object v0
.end method
