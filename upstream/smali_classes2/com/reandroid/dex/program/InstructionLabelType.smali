.class public Lcom/reandroid/dex/program/InstructionLabelType;
.super Ljava/lang/Object;
.source "InstructionLabelType.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/reandroid/dex/program/InstructionLabelType;",
        ">;"
    }
.end annotation


# static fields
.field public static final ARRAY:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final ARRAY_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final CATCH:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final CATCH_ALL:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final CATCH_ALL_HANDLER:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final CATCH_HANDLER:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final COND:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final DEBUG:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final GOTO:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final INSTRUCTION:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final INSTRUCTION_OTHER:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final LINE:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final OTHER:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final P_SWITCH:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final P_SWITCH_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final S_SWITCH:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final S_SWITCH_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final TRY_END:Lcom/reandroid/dex/program/InstructionLabelType;

.field public static final TRY_START:Lcom/reandroid/dex/program/InstructionLabelType;


# instance fields
.field private final order:I

.field private final prefix:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 48
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/4 v1, 0x0

    const-string v2, ".line "

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->LINE:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 49
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/4 v1, 0x1

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->DEBUG:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 51
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x8

    const-string v3, ":try_end_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->TRY_END:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 52
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x9

    const-string v3, ".catch "

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH_HANDLER:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 53
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0xa

    const-string v3, ".catchall "

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH_ALL_HANDLER:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 55
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x10

    const-string v3, ":catch_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 56
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x11

    const-string v3, ":catchall_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH_ALL:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 58
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x18

    const-string v3, ":cond_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->COND:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 59
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x19

    const-string v3, ":goto_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->GOTO:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 61
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x20

    const-string v3, ":array_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->ARRAY:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 62
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x21

    const-string v3, ":array_data_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->ARRAY_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 63
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x22

    const-string v3, ":pswitch_data_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->P_SWITCH_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 64
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x23

    const-string v3, ":sswitch_data_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->S_SWITCH_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 66
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x28

    const-string v3, ":pswitch_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->P_SWITCH:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 67
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x29

    const-string v3, ":sswitch_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->S_SWITCH:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 69
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x30

    const-string v3, ":label_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->INSTRUCTION:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 70
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x31

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->INSTRUCTION_OTHER:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 72
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x38

    const-string v3, ":try_start_"

    invoke-direct {v0, v1, v3}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->TRY_START:Lcom/reandroid/dex/program/InstructionLabelType;

    .line 74
    new-instance v0, Lcom/reandroid/dex/program/InstructionLabelType;

    const/16 v1, 0x48

    invoke-direct {v0, v1, v2}, Lcom/reandroid/dex/program/InstructionLabelType;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->OTHER:Lcom/reandroid/dex/program/InstructionLabelType;

    return-void
.end method

.method private constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput p1, p0, Lcom/reandroid/dex/program/InstructionLabelType;->order:I

    .line 82
    iput-object p2, p0, Lcom/reandroid/dex/program/InstructionLabelType;->prefix:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public buildLabelName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    .line 96
    invoke-virtual {p0, p1, v0}, Lcom/reandroid/dex/program/InstructionLabelType;->buildLabelName(IZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public buildLabelName(IZ)Ljava/lang/String;
    .locals 2

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/program/InstructionLabelType;->prefix()Ljava/lang/String;

    move-result-object v0

    .line 100
    invoke-static {v0}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 101
    const-string p1, ""

    return-object p1

    :cond_0
    if-eqz p2, :cond_1

    const/4 p2, 0x1

    .line 104
    invoke-static {v0, p1, p2}, Lcom/reandroid/utils/HexUtil;->toHex(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 106
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public compareTo(Lcom/reandroid/dex/program/InstructionLabelType;)I
    .locals 1

    if-eq p1, p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    iget v0, p0, Lcom/reandroid/dex/program/InstructionLabelType;->order:I

    iget p1, p1, Lcom/reandroid/dex/program/InstructionLabelType;->order:I

    invoke-static {v0, p1}, Lcom/reandroid/utils/CompareUtil;->compare(II)I

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 23
    check-cast p1, Lcom/reandroid/dex/program/InstructionLabelType;

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/program/InstructionLabelType;->compareTo(Lcom/reandroid/dex/program/InstructionLabelType;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 120
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 123
    :cond_1
    check-cast p1, Lcom/reandroid/dex/program/InstructionLabelType;

    .line 124
    iget v2, p0, Lcom/reandroid/dex/program/InstructionLabelType;->order:I

    iget v3, p1, Lcom/reandroid/dex/program/InstructionLabelType;->order:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/reandroid/dex/program/InstructionLabelType;->prefix:Ljava/lang/String;

    iget-object p1, p1, Lcom/reandroid/dex/program/InstructionLabelType;->prefix:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public getOrder()I
    .locals 1

    .line 86
    iget v0, p0, Lcom/reandroid/dex/program/InstructionLabelType;->order:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 129
    iget v0, p0, Lcom/reandroid/dex/program/InstructionLabelType;->order:I

    add-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/reandroid/dex/program/InstructionLabelType;->prefix:Ljava/lang/String;

    invoke-static {v1}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public isHandler()Z
    .locals 1

    .line 92
    sget-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH_HANDLER:Lcom/reandroid/dex/program/InstructionLabelType;

    if-eq v0, p0, :cond_1

    sget-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->CATCH_ALL_HANDLER:Lcom/reandroid/dex/program/InstructionLabelType;

    if-ne v0, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public prefix()Ljava/lang/String;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/reandroid/dex/program/InstructionLabelType;->prefix:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/reandroid/dex/program/InstructionLabelType;->prefix:Ljava/lang/String;

    return-object v0
.end method
