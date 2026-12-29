###### Class com.dofamine.oxide.ConfigDocument (com.dofamine.oxide.ConfigDocument)
.class final Lcom/dofamine/oxide/ConfigDocument;
.super Ljava/lang/Object;
.source "ConfigDocument.java"


# static fields
.field static final BOOLS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final INTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final MAX:I = 0x4000

.field static final REMOVED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private magic:Ljava/lang/String;

.field final rows:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 8
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "ma_enabled ma_scoped nonroot_full_visuals vip_predict armor death_loot unlock_fps menu_animations menu_dim_background spin movement_boost player_arrows player_clan player_status hide_allies bot_lines bot_rig bot_names bot_distance bot_arrows world_distance sticky_aim aim_marker no_spread fast_switch fast_draw ignore_team ignore_clan sky_tint aim_animals aim_bots no_sway fast_reload rapid_fire hand_position trigger trigger_ads container_boxes cupboard_boxes box name health distance lines skeleton weapon small large cupboard rgb aim no_recoil draw_fov freecam debug watermark free_button custom_fov thirdperson sulfur stone metal barrels wood highmetal animals autofarm quickloot calibration always_day farm_sulfur farm_stone farm_metal farm_barrels farm_wood farm_highmetal bots vehicles sleepers turrets aim_visibility vip_box_glow vip_chams_glow vip_hit_mark vip_kill_sound vip_touch_aim vip_aim_360 vip_silent vip_chams vip_autoheal vip_build_hp vip_loot_contents vip_melee vip_tracers vip_daylight vip_home_search vip_player_outline vip_loot_outline name_background distance_background actor_badge"

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/dofamine/oxide/ConfigDocument;->BOOLS:Ljava/util/Set;

    .line 9
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "ma_smooth ui_revision fps_limit menu_animation_percent spin_speed player_model movement_percent arrow_radius world_limit world_range world_mode day_hour box_style line_weight fire_multiplier hand_x hand_y hand_z trigger_delay trigger_interval max_distance aim_distance fov smooth target_bone target_mode free_speed scrollbar menu_theme open_method activation recoil_x recoil_y language camera_fov third_distance third_height third_shoulder watermark_style joy_x joy_y joy_radius look_x look_y hit_x hit_y turn_scale farm_reach menu_scale menu_opacity menu_x menu_y vip_c4_damage vip_rocket_damage aim_area_ax aim_area_ay aim_area_bx aim_area_by aim_touch_gain heal_slot_x heal_slot_y heal_use_x heal_use_y vip_lead_ms vip_animals snow_size snow_speed caption_transparency actor_badge_scale line_origin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/dofamine/oxide/ConfigDocument;->INTS:Ljava/util/Set;

    .line 10
    const-string v0, "vip_magic_bullets trigger_ignore_team trigger_ignore_clan trigger_animals trigger_bots"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_2d
    if-ge v4, v1, :cond_39

    aget-object v5, v0, v4

    sget-object v6, Lcom/dofamine/oxide/ConfigDocument;->BOOLS:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2d

    :cond_39
    const-string v0, "trigger_distance heal_threshold heal_interval tracer_length tracer_lifetime tracer_width"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    move v4, v3

    :goto_41
    if-ge v4, v1, :cond_4d

    aget-object v5, v0, v4

    sget-object v6, Lcom/dofamine/oxide/ConfigDocument;->INTS:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_41

    :cond_4d
    const-string v0, "touch_"

    const-string v1, "aim360_"

    const-string v4, "silent_"

    const-string v5, "magic_"

    filled-new-array {v4, v5, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    move v1, v3

    :goto_5a
    const/4 v4, 0x4

    if-ge v1, v4, :cond_ac

    aget-object v4, v0, v1

    const-string v5, "visibility animals bots ignore_team ignore_clan predict sticky draw_fov marker"

    invoke-virtual {v5, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v7, v3

    :goto_67
    if-ge v7, v6, :cond_84

    aget-object v8, v5, v7

    sget-object v9, Lcom/dofamine/oxide/ConfigDocument;->BOOLS:Ljava/util/Set;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_67

    :cond_84
    const-string v5, "fov distance bone mode activation smooth lead_ms"

    invoke-virtual {v5, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v7, v3

    :goto_8c
    if-ge v7, v6, :cond_a9

    aget-object v8, v5, v7

    sget-object v9, Lcom/dofamine/oxide/ConfigDocument;->INTS:Ljava/util/Set;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_8c

    :cond_a9
    add-int/lit8 v1, v1, 0x1

    goto :goto_5a

    .line 11
    :cond_ac
    const-string v0, "ta_enabled ta_visibility ta_ignore_team ta_ignore_clan ta_bots ta_draw_fov"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    move v4, v3

    :goto_b4
    if-ge v4, v1, :cond_c0

    aget-object v5, v0, v4

    sget-object v6, Lcom/dofamine/oxide/ConfigDocument;->BOOLS:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_b4

    :cond_c0
    const-string v0, "ta_activation ta_bone ta_fov ta_distance ta_gain ta_speed ta_smoothing ta_anchor_x ta_anchor_y ta_hold_x ta_hold_y ta_left ta_right ta_top ta_bottom"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    :goto_c7
    if-ge v3, v1, :cond_d3

    aget-object v4, v0, v3

    sget-object v5, Lcom/dofamine/oxide/ConfigDocument;->INTS:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_c7

    .line 12
    :cond_d3
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "aim no_recoil no_spread fast_switch fast_draw no_sway fast_reload rapid_fire hand_position unlock_fps movement_boost freecam free_button custom_fov thirdperson sky_tint always_day quickloot vip_silent vip_magic_bullets vip_touch_aim vip_aim_360 vip_melee vip_recoil vip_daylight aim_visibility vip_predict sticky_aim aim_marker draw_fov aim_animals aim_bots ignore_team ignore_clan fps_limit movement_percent day_hour camera_fov third_distance third_height third_shoulder free_speed recoil_x recoil_y fire_multiplier hand_x hand_y hand_z fov smooth aim_distance target_bone target_mode activation vip_lead_ms free_position aim_touch_gain aim_area_ax aim_area_ay aim_area_bx aim_area_by"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/dofamine/oxide/ConfigDocument;->REMOVED:Ljava/util/Set;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/dofamine/oxide/ConfigDocument;->rows:Ljava/util/LinkedHashMap;

    return-void
.end method

.method static bounded(Ljava/io/InputStream;I)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x800

    new-array v1, v1, [B

    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_24

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p1, :cond_1c

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    :cond_1c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "File too large"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_24
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method static parse([B)Lcom/dofamine/oxide/ConfigDocument;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    array-length v0, p0

    if-eqz v0, :cond_1b6

    array-length v0, p0

    const/16 v1, 0x4000

    if-gt v0, v1, :cond_1b6

    .line 19
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_1ae

    const-string v1, "\n"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 20
    aget-object v1, v0, p0

    const-string v2, "OxideConfig [1-6]"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a6

    array-length v1, v0

    const/16 v2, 0x202

    if-gt v1, v2, :cond_1a6

    .line 21
    new-instance v1, Lcom/dofamine/oxide/ConfigDocument;

    invoke-direct {v1}, Lcom/dofamine/oxide/ConfigDocument;-><init>()V

    aget-object v2, v0, p0

    iput-object v2, v1, Lcom/dofamine/oxide/ConfigDocument;->magic:Ljava/lang/String;

    .line 22
    const/4 v2, 0x1

    move v3, v2

    :goto_37
    array-length v4, v0

    if-ge v3, v4, :cond_195

    .line 23
    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_48

    goto/16 :goto_155

    :cond_48
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x100

    if-gt v5, v6, :cond_18d

    .line 24
    const-string v5, "\\s+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v6, v5, p0

    .line 26
    :try_start_58
    sget-object v7, Lcom/dofamine/oxide/ConfigDocument;->BOOLS:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x2

    if-eqz v7, :cond_7f

    array-length v7, v5

    if-ne v7, v8, :cond_79

    aget-object v7, v5, v2

    const-string v8, "0"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_78

    aget-object v5, v5, v2

    const-string v7, "1"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_79

    :cond_78
    goto :goto_bc

    :cond_79
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 27
    :cond_7f
    sget-object v7, Lcom/dofamine/oxide/ConfigDocument;->INTS:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a3

    array-length v7, v5

    if-ne v7, v8, :cond_9d

    aget-object v5, v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_97

    const/16 v7, 0x2710

    if-gt v5, v7, :cond_97

    goto :goto_bc

    :cond_97
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    :goto_9c
    throw p0

    :cond_9d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    goto :goto_9c

    .line 28
    :cond_a3
    const-string v7, "free_position"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v9, 0x3

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    if-eqz v7, :cond_c5

    array-length v7, v5

    if-ne v7, v9, :cond_bf

    aget-object v7, v5, v2

    invoke-static {v7, v11, v10}, Lcom/dofamine/oxide/ConfigDocument;->range(Ljava/lang/String;FF)V

    aget-object v5, v5, v8

    invoke-static {v5, v11, v10}, Lcom/dofamine/oxide/ConfigDocument;->range(Ljava/lang/String;FF)V

    .line 32
    :goto_bc
    move-object v5, v6

    goto/16 :goto_145

    .line 28
    :cond_bf
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 29
    :cond_c5
    const-string v7, "point"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_cb
    .catch Ljava/lang/IllegalArgumentException; {:try_start_58 .. :try_end_cb} :catch_173

    const-string v12, " "

    if-eqz v7, :cond_10e

    :try_start_cf
    array-length v7, v5

    const/4 v10, 0x4

    if-ne v7, v10, :cond_108

    aget-object v7, v5, v2

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_102

    const/4 v10, 0x7

    if-gt v7, v10, :cond_102

    aget-object v8, v5, v8

    const/high16 v10, 0x42c80000    # 100.0f

    const/high16 v11, -0x40800000    # -1.0f

    invoke-static {v8, v11, v10}, Lcom/dofamine/oxide/ConfigDocument;->range(Ljava/lang/String;FF)V

    aget-object v5, v5, v9

    invoke-static {v5, v11, v10}, Lcom/dofamine/oxide/ConfigDocument;->range(Ljava/lang/String;FF)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_145

    :cond_102
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    :goto_107
    throw p0

    :cond_108
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    goto :goto_107

    .line 30
    :cond_10e
    const-string v7, "color"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_16d

    array-length v7, v5

    const/4 v9, 0x6

    if-ne v7, v9, :cond_167

    aget-object v7, v5, v2

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_161

    const/16 v13, 0x18

    if-gt v7, v13, :cond_161

    :goto_126
    if-ge v8, v9, :cond_130

    aget-object v13, v5, v8

    invoke-static {v13, v11, v10}, Lcom/dofamine/oxide/ConfigDocument;->range(Ljava/lang/String;FF)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_126

    :cond_130
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_145
    .catch Ljava/lang/IllegalArgumentException; {:try_start_cf .. :try_end_145} :catch_173

    .line 32
    :goto_145
    nop

    .line 33
    invoke-static {v6}, Lcom/dofamine/oxide/ConfigDocument;->removed(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_14d

    goto :goto_155

    .line 34
    :cond_14d
    iget-object v6, v1, Lcom/dofamine/oxide/ConfigDocument;->rows:Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v5, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_159

    .line 22
    :goto_155
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_37

    .line 34
    :cond_159
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Duplicate config field"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 30
    :cond_161
    :try_start_161
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    :goto_166
    throw p0

    :cond_167
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    goto :goto_166

    .line 31
    :cond_16d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
    :try_end_173
    .catch Ljava/lang/IllegalArgumentException; {:try_start_161 .. :try_end_173} :catch_173

    .line 32
    :catch_173
    move-exception p0

    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid config row: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 23
    :cond_18d
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Config row too long"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 36
    :cond_195
    iget-object p0, v1, Lcom/dofamine/oxide/ConfigDocument;->rows:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_19e

    return-object v1

    :cond_19e
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Empty config"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 20
    :cond_1a6
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Unsupported config"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 19
    :cond_1ae
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid config"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 18
    :cond_1b6
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid config size"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static range(Ljava/lang/String;FF)V
    .registers 4

    .line 38
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_13

    cmpg-float p1, p0, p1

    if-ltz p1, :cond_13

    cmpl-float p0, p0, p2

    if-gtz p0, :cond_13

    return-void

    :cond_13
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method private static removed(Ljava/lang/String;)Z
    .registers 2

    .line 13
    sget-object v0, Lcom/dofamine/oxide/ConfigDocument;->REMOVED:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "ma_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "ta_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "silent_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "magic_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "touch_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "aim360_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_39

    goto :goto_3b

    :cond_39
    const/4 p0, 0x0

    goto :goto_3c

    :cond_3b
    :goto_3b
    const/4 p0, 0x1

    :goto_3c
    return p0
.end method


# virtual methods
.method bytes()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/dofamine/oxide/ConfigDocument;->magic:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/dofamine/oxide/ConfigDocument;->rows:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_17

    :cond_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/dofamine/oxide/ConfigDocument;->parse([B)Lcom/dofamine/oxide/ConfigDocument;

    return-object v0
.end method

.method number(Ljava/lang/String;I)I
    .registers 4

    .line 39
    iget-object v0, p0, Lcom/dofamine/oxide/ConfigDocument;->rows:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_b

    goto :goto_19

    :cond_b
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    :goto_19
    return p2
.end method

.method setNumber(Ljava/lang/String;I)V
    .registers 6

    .line 40
    sget-object v0, Lcom/dofamine/oxide/ConfigDocument;->INTS:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-static {p1}, Lcom/dofamine/oxide/ConfigDocument;->removed(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/dofamine/oxide/ConfigDocument;->rows:Ljava/util/LinkedHashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_2b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
