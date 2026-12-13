.class public Leu/darken/rxshell/cmd/CmdProcessor$Factory;
.super Ljava/lang/Object;
.source "CmdProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/CmdProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Factory"
.end annotation


# instance fields
.field private final harvesterFactory:Leu/darken/rxshell/cmd/Harvester$Factory;


# direct methods
.method public constructor <init>(Leu/darken/rxshell/cmd/Harvester$Factory;)V
    .locals 0

    .line 229
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$Factory;->harvesterFactory:Leu/darken/rxshell/cmd/Harvester$Factory;

    return-void
.end method


# virtual methods
.method public create()Leu/darken/rxshell/cmd/CmdProcessor;
    .locals 2

    .line 232
    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor;

    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor$Factory;->harvesterFactory:Leu/darken/rxshell/cmd/Harvester$Factory;

    invoke-direct {v0, v1}, Leu/darken/rxshell/cmd/CmdProcessor;-><init>(Leu/darken/rxshell/cmd/Harvester$Factory;)V

    return-object v0
.end method
