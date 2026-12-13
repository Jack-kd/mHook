.class public Lio/github/dreierf/materialintroscreen/SlideFragment;
.super Lio/github/dreierf/materialintroscreen/parallax/ParallaxFragment;
.source "SlideFragment.java"


# static fields
.field private static final BACKGROUND_COLOR:Ljava/lang/String; = "background_color"

.field private static final BUTTONS_COLOR:Ljava/lang/String; = "buttons_color"

.field private static final DESCRIPTION:Ljava/lang/String; = "description"

.field private static final IMAGE:Ljava/lang/String; = "image"

.field private static final NEEDED_PERMISSIONS:Ljava/lang/String; = "needed_permission"

.field private static final PERMISSIONS_REQUEST_CODE:I = 0x3d05

.field private static final POSSIBLE_PERMISSIONS:Ljava/lang/String; = "possible_permission"

.field private static final TITLE:Ljava/lang/String; = "title"


# instance fields
.field private backgroundColor:I

.field private buttonsColor:I

.field private description:Ljava/lang/String;

.field private descriptionTextView:Landroid/widget/TextView;

.field private image:I

.field private imageView:Landroid/widget/ImageView;

.field private neededPermissions:[Ljava/lang/String;

.field private possiblePermissions:[Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private titleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/parallax/ParallaxFragment;-><init>()V

    return-void
.end method

.method public static createInstance(Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;)Lio/github/dreierf/materialintroscreen/SlideFragment;
    .locals 4

    .line 46
    new-instance v0, Lio/github/dreierf/materialintroscreen/SlideFragment;

    invoke-direct {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;-><init>()V

    .line 48
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 49
    const-string v2, "background_color"

    iget v3, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->backgroundColor:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 50
    const-string v2, "buttons_color"

    iget v3, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->buttonsColor:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 51
    const-string v2, "image"

    iget v3, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->image:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 52
    const-string v2, "title"

    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->title:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    const-string v2, "description"

    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->description:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string v2, "needed_permission"

    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->neededPermissions:[Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 55
    const-string v2, "possible_permission"

    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/SlideFragmentBuilder;->possiblePermissions:[Ljava/lang/String;

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 57
    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private hasPermissionsToGrant([Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 155
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 156
    invoke-static {v3}, Lio/github/dreierf/materialintroscreen/SlideFragment;->isNotNullOrEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 157
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static isNotNullOrEmpty(Ljava/lang/String;)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 62
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private removeEmptyAndNullStrings(Ljava/util/ArrayList;)[Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 168
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 p1, 0x0

    .line 169
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 170
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method private updateViewWithValues()V
    .locals 3

    .line 118
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->titleTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->descriptionTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->description:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    iget v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->image:I

    if-eqz v0, :cond_0

    .line 122
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget v2, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->image:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 123
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->imageView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public askForPermissions()V
    .locals 7

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 130
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->neededPermissions:[Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 131
    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    .line 132
    invoke-static {v5}, Lio/github/dreierf/materialintroscreen/SlideFragment;->isNotNullOrEmpty(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 133
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v5}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_0

    .line 134
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 139
    :cond_1
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->possiblePermissions:[Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 140
    array-length v3, v1

    :goto_1
    if-ge v2, v3, :cond_3

    aget-object v4, v1, v2

    .line 141
    invoke-static {v4}, Lio/github/dreierf/materialintroscreen/SlideFragment;->isNotNullOrEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 142
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_2

    .line 143
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 149
    :cond_3
    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->removeEmptyAndNullStrings(Ljava/util/ArrayList;)[Ljava/lang/String;

    move-result-object v0

    .line 150
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/16 v2, 0x3d05

    invoke-static {v1, v0, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public backgroundColor()I
    .locals 1

    .line 90
    iget v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->backgroundColor:I

    return v0
.end method

.method public buttonsColor()I
    .locals 1

    .line 94
    iget v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->buttonsColor:I

    return v0
.end method

.method public canMoveFurther()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public cantMoveFurtherErrorMessage()Ljava/lang/String;
    .locals 1

    .line 114
    sget v0, Lio/github/dreierf/materialintroscreen/R$string;->impassable_slide:I

    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hasAnyPermissionsToGrant()Z
    .locals 1

    .line 98
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->neededPermissions:[Ljava/lang/String;

    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->hasPermissionsToGrant([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 100
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->possiblePermissions:[Ljava/lang/String;

    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->hasPermissionsToGrant([Ljava/lang/String;)Z

    move-result v0

    :cond_0
    return v0
.end method

.method public hasNeededPermissionsToGrant()Z
    .locals 1

    .line 106
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->neededPermissions:[Ljava/lang/String;

    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->hasPermissionsToGrant([Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public initializeView()V
    .locals 3

    .line 77
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    .line 78
    const-string v1, "background_color"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->backgroundColor:I

    .line 79
    const-string v1, "buttons_color"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->buttonsColor:I

    .line 80
    const-string v1, "image"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->image:I

    .line 81
    const-string v1, "title"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->title:Ljava/lang/String;

    .line 82
    const-string v1, "description"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->description:Ljava/lang/String;

    .line 83
    const-string v1, "needed_permission"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->neededPermissions:[Ljava/lang/String;

    .line 84
    const-string v1, "possible_permission"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->possiblePermissions:[Ljava/lang/String;

    .line 86
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->updateViewWithValues()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 68
    sget p3, Lio/github/dreierf/materialintroscreen/R$layout;->fragment_slide:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 69
    sget p2, Lio/github/dreierf/materialintroscreen/R$id;->txt_title_slide:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->titleTextView:Landroid/widget/TextView;

    .line 70
    sget p2, Lio/github/dreierf/materialintroscreen/R$id;->txt_description_slide:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->descriptionTextView:Landroid/widget/TextView;

    .line 71
    sget p2, Lio/github/dreierf/materialintroscreen/R$id;->image_slide:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/SlideFragment;->imageView:Landroid/widget/ImageView;

    .line 72
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->initializeView()V

    return-object p1
.end method
