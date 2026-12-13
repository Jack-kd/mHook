.class public Leu/darken/rxshell/cmd/OutputHarvester$Crop;
.super Leu/darken/rxshell/cmd/Harvester$Crop;
.source "OutputHarvester.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/OutputHarvester;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Crop"
.end annotation


# instance fields
.field final exitCode:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/Integer;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Integer;",
            "Z)V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p3}, Leu/darken/rxshell/cmd/Harvester$Crop;-><init>(Ljava/util/List;Z)V

    .line 20
    iput-object p2, p0, Leu/darken/rxshell/cmd/OutputHarvester$Crop;->exitCode:Ljava/lang/Integer;

    return-void
.end method
