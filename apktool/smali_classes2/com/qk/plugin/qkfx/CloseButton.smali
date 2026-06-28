.class Lcom/qk/plugin/qkfx/CloseButton;
.super Landroid/widget/Button;
.source "AlertDialog.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/16 v1, 0x3c

    .line 177
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 178
    const/16 v0, 0x1a

    invoke-direct {p0, v1, v1, v0}, Lcom/qk/plugin/qkfx/CloseButton;->getMyBackground(III)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/qk/plugin/qkfx/CloseButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 179
    return-void
.end method

.method private getMyBackground(III)Landroid/graphics/drawable/Drawable;
    .locals 7
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "size"    # I

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 188
    new-instance v1, Lcom/qk/plugin/qkfx/CloseDrawable;

    invoke-direct {v1}, Lcom/qk/plugin/qkfx/CloseDrawable;-><init>()V

    .line 189
    .local v1, "normalDrawable":Lcom/qk/plugin/qkfx/CloseDrawable;
    const-string v3, "#e026adf0"

    invoke-virtual {v1, p1, p2, p3, v3}, Lcom/qk/plugin/qkfx/CloseDrawable;->init(IIILjava/lang/String;)V

    .line 191
    new-instance v2, Lcom/qk/plugin/qkfx/CloseDrawable;

    invoke-direct {v2}, Lcom/qk/plugin/qkfx/CloseDrawable;-><init>()V

    .line 192
    .local v2, "pressedDrawable":Lcom/qk/plugin/qkfx/CloseDrawable;
    const-string v3, "#e01974a1"

    invoke-virtual {v2, p1, p2, p3, v3}, Lcom/qk/plugin/qkfx/CloseDrawable;->init(IIILjava/lang/String;)V

    .line 194
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 195
    .local v0, "drawable":Landroid/graphics/drawable/StateListDrawable;
    new-array v3, v6, [I

    const v4, 0x10100a7

    aput v4, v3, v5

    invoke-virtual {v0, v3, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 197
    new-array v3, v6, [I

    const v4, -0x101009e

    aput v4, v3, v5

    invoke-virtual {v0, v3, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 199
    return-object v0
.end method


# virtual methods
.method public init(III)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "size"    # I

    .prologue
    .line 183
    invoke-direct {p0, p1, p2, p3}, Lcom/qk/plugin/qkfx/CloseButton;->getMyBackground(III)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/qk/plugin/qkfx/CloseButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 184
    return-void
.end method
