.class public final synthetic Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$WhenMappings;
.super Ljava/lang/Object;


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I

.field public static final synthetic $EnumSwitchMapping$1:[I

.field public static final synthetic $EnumSwitchMapping$2:[I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 9

    invoke-static {}, Lcom/lzf/easyfloat/enums/SidePattern;->values()[Lcom/lzf/easyfloat/enums/SidePattern;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$WhenMappings;->$EnumSwitchMapping$0:[I

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->LEFT:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RIGHT:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    const/4 v3, 0x2

    aput v3, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->TOP:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    const/4 v4, 0x3

    aput v4, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->BOTTOM:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    const/4 v5, 0x4

    aput v5, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->AUTO_HORIZONTAL:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    const/4 v6, 0x5

    aput v6, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->AUTO_VERTICAL:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    const/4 v7, 0x6

    aput v7, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->AUTO_SIDE:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    const/4 v8, 0x7

    aput v8, v0, v1

    invoke-static {}, Lcom/lzf/easyfloat/enums/SidePattern;->values()[Lcom/lzf/easyfloat/enums/SidePattern;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$WhenMappings;->$EnumSwitchMapping$1:[I

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_LEFT:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v2, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_RIGHT:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v3, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_TOP:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v4, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_BOTTOM:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v5, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_HORIZONTAL:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v6, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_VERTICAL:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v7, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_SIDE:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v8, v0, v1

    invoke-static {}, Lcom/lzf/easyfloat/enums/SidePattern;->values()[Lcom/lzf/easyfloat/enums/SidePattern;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/lzf/easyfloat/widget/activityfloat/AbstractDragFloatingView$WhenMappings;->$EnumSwitchMapping$2:[I

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_LEFT:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v2, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_RIGHT:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v3, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_HORIZONTAL:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v4, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_TOP:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v5, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_BOTTOM:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v6, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_VERTICAL:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v7, v0, v1

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_SIDE:Lcom/lzf/easyfloat/enums/SidePattern;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/enums/SidePattern;->ordinal()I

    move-result v1

    aput v8, v0, v1

    return-void
.end method
