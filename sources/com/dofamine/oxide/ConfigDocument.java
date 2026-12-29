package com.dofamine.oxide;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Set;
import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
final class ConfigDocument {
    static final Set<String> BOOLS = new HashSet(Arrays.asList("ma_enabled ma_scoped nonroot_full_visuals vip_predict armor death_loot unlock_fps menu_animations menu_dim_background spin movement_boost player_arrows player_clan player_status hide_allies bot_lines bot_rig bot_names bot_distance bot_arrows world_distance sticky_aim aim_marker no_spread fast_switch fast_draw ignore_team ignore_clan sky_tint aim_animals aim_bots no_sway fast_reload rapid_fire hand_position trigger trigger_ads container_boxes cupboard_boxes box name health distance lines skeleton weapon small large cupboard rgb aim no_recoil draw_fov freecam debug watermark free_button custom_fov thirdperson sulfur stone metal barrels wood highmetal animals autofarm quickloot calibration always_day farm_sulfur farm_stone farm_metal farm_barrels farm_wood farm_highmetal bots vehicles sleepers turrets aim_visibility vip_box_glow vip_chams_glow vip_hit_mark vip_kill_sound vip_touch_aim vip_aim_360 vip_silent vip_chams vip_autoheal vip_build_hp vip_loot_contents vip_melee vip_tracers vip_daylight vip_home_search vip_player_outline vip_loot_outline name_background distance_background actor_badge".split(" ")));
    static final Set<String> INTS = new HashSet(Arrays.asList("ma_smooth ui_revision fps_limit menu_animation_percent spin_speed player_model movement_percent arrow_radius world_limit world_range world_mode day_hour box_style line_weight fire_multiplier hand_x hand_y hand_z trigger_delay trigger_interval max_distance aim_distance fov smooth target_bone target_mode free_speed scrollbar menu_theme open_method activation recoil_x recoil_y language camera_fov third_distance third_height third_shoulder watermark_style joy_x joy_y joy_radius look_x look_y hit_x hit_y turn_scale farm_reach menu_scale menu_opacity menu_x menu_y vip_c4_damage vip_rocket_damage aim_area_ax aim_area_ay aim_area_bx aim_area_by aim_touch_gain heal_slot_x heal_slot_y heal_use_x heal_use_y vip_lead_ms vip_animals snow_size snow_speed caption_transparency actor_badge_scale line_origin".split(" ")));
    static final int MAX = 16384;
    static final Set<String> REMOVED;
    private String magic;
    final LinkedHashMap<String, String> rows = new LinkedHashMap<>();

    ConfigDocument() {
    }

    static {
        for (String str : "vip_magic_bullets trigger_ignore_team trigger_ignore_clan trigger_animals trigger_bots".split(" ")) {
            BOOLS.add(str);
        }
        for (String str2 : "trigger_distance heal_threshold heal_interval tracer_length tracer_lifetime tracer_width".split(" ")) {
            INTS.add(str2);
        }
        String[] strArr = {"silent_", "magic_", "touch_", "aim360_"};
        for (int i = 0; i < 4; i++) {
            String str3 = strArr[i];
            for (String str4 : "visibility animals bots ignore_team ignore_clan predict sticky draw_fov marker".split(" ")) {
                BOOLS.add(str3 + str4);
            }
            for (String str5 : "fov distance bone mode activation smooth lead_ms".split(" ")) {
                INTS.add(str3 + str5);
            }
        }
        for (String str6 : "ta_enabled ta_visibility ta_ignore_team ta_ignore_clan ta_bots ta_draw_fov".split(" ")) {
            BOOLS.add(str6);
        }
        for (String str7 : "ta_activation ta_bone ta_fov ta_distance ta_gain ta_speed ta_smoothing ta_anchor_x ta_anchor_y ta_hold_x ta_hold_y ta_left ta_right ta_top ta_bottom".split(" ")) {
            INTS.add(str7);
        }
        REMOVED = new HashSet(Arrays.asList("aim no_recoil no_spread fast_switch fast_draw no_sway fast_reload rapid_fire hand_position unlock_fps movement_boost freecam free_button custom_fov thirdperson sky_tint always_day quickloot vip_silent vip_magic_bullets vip_touch_aim vip_aim_360 vip_melee vip_recoil vip_daylight aim_visibility vip_predict sticky_aim aim_marker draw_fov aim_animals aim_bots ignore_team ignore_clan fps_limit movement_percent day_hour camera_fov third_distance third_height third_shoulder free_speed recoil_x recoil_y fire_multiplier hand_x hand_y hand_z fov smooth aim_distance target_bone target_mode activation vip_lead_ms free_position aim_touch_gain aim_area_ax aim_area_ay aim_area_bx aim_area_by".split(" ")));
    }

    private static boolean removed(String str) {
        return REMOVED.contains(str) || str.startsWith("ma_") || str.startsWith("ta_") || str.startsWith("silent_") || str.startsWith("magic_") || str.startsWith("touch_") || str.startsWith("aim360_");
    }

    static byte[] bounded(InputStream inputStream, int i) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[2048];
        while (true) {
            int i2 = inputStream.read(bArr);
            if (i2 == -1) {
                return byteArrayOutputStream.toByteArray();
            }
            if (byteArrayOutputStream.size() + i2 > i) {
                throw new IOException("File too large");
            }
            byteArrayOutputStream.write(bArr, 0, i2);
        }
    }

    static ConfigDocument parse(byte[] bArr) throws IOException {
        String str;
        if (bArr.length == 0 || bArr.length > 16384) {
            throw new IOException("Invalid config size");
        }
        String str2 = new String(bArr, StandardCharsets.UTF_8);
        if (str2.indexOf(0) >= 0) {
            throw new IOException("Invalid config");
        }
        String[] strArrSplit = str2.split(ShellUtils.COMMAND_LINE_END, -1);
        if (!strArrSplit[0].matches("OxideConfig [1-6]") || strArrSplit.length > 514) {
            throw new IOException("Unsupported config");
        }
        ConfigDocument configDocument = new ConfigDocument();
        configDocument.magic = strArrSplit[0];
        for (int i = 1; i < strArrSplit.length; i++) {
            String strTrim = strArrSplit[i].trim();
            if (!strTrim.isEmpty()) {
                if (strTrim.length() > 256) {
                    throw new IOException("Config row too long");
                }
                String[] strArrSplit2 = strTrim.split("\\s+");
                String str3 = strArrSplit2[0];
                try {
                    if (BOOLS.contains(str3)) {
                        if (strArrSplit2.length != 2 || (!strArrSplit2[1].equals("0") && !strArrSplit2[1].equals("1"))) {
                            throw new IllegalArgumentException();
                        }
                    } else if (INTS.contains(str3)) {
                        if (strArrSplit2.length != 2) {
                            throw new IllegalArgumentException();
                        }
                        int i2 = Integer.parseInt(strArrSplit2[1]);
                        if (i2 < 0 || i2 > 10000) {
                            throw new IllegalArgumentException();
                        }
                    } else {
                        if (str3.equals("free_position")) {
                            if (strArrSplit2.length == 3) {
                                range(strArrSplit2[1], 0.0f, 1.0f);
                                range(strArrSplit2[2], 0.0f, 1.0f);
                            } else {
                                throw new IllegalArgumentException();
                            }
                        } else if (str3.equals("point")) {
                            if (strArrSplit2.length != 4) {
                                throw new IllegalArgumentException();
                            }
                            int i3 = Integer.parseInt(strArrSplit2[1]);
                            if (i3 < 0 || i3 > 7) {
                                throw new IllegalArgumentException();
                            }
                            range(strArrSplit2[2], -1.0f, 100.0f);
                            range(strArrSplit2[3], -1.0f, 100.0f);
                            str = str3 + " " + i3;
                        } else {
                            if (!str3.equals("color")) {
                                throw new IllegalArgumentException();
                            }
                            if (strArrSplit2.length != 6) {
                                throw new IllegalArgumentException();
                            }
                            int i4 = Integer.parseInt(strArrSplit2[1]);
                            if (i4 < 0 || i4 > 24) {
                                throw new IllegalArgumentException();
                            }
                            for (int i5 = 2; i5 < 6; i5++) {
                                range(strArrSplit2[i5], 0.0f, 1.0f);
                            }
                            str = str3 + " " + i4;
                        }
                        if (!removed(str3) && configDocument.rows.put(str, strTrim) != null) {
                            throw new IOException("Duplicate config field");
                        }
                    }
                    str = str3;
                    if (!removed(str3)) {
                        throw new IOException("Duplicate config field");
                    }
                    continue;
                } catch (IllegalArgumentException e) {
                    throw new IOException("Invalid config row: " + str3);
                }
            }
        }
        if (configDocument.rows.isEmpty()) {
            throw new IOException("Empty config");
        }
        return configDocument;
    }

    private static void range(String str, float f, float f2) {
        float f3 = Float.parseFloat(str);
        if (!Float.isFinite(f3) || f3 < f || f3 > f2) {
            throw new IllegalArgumentException();
        }
    }

    int number(String str, int i) {
        String str2 = this.rows.get(str);
        return str2 == null ? i : Integer.parseInt(str2.substring(str.length() + 1));
    }

    void setNumber(String str, int i) {
        if (!INTS.contains(str) || removed(str)) {
            throw new IllegalArgumentException();
        }
        this.rows.put(str, str + " " + i);
    }

    byte[] bytes() throws IOException {
        StringBuilder sbAppend = new StringBuilder(this.magic).append('\n');
        Iterator<String> it = this.rows.values().iterator();
        while (it.hasNext()) {
            sbAppend.append(it.next()).append('\n');
        }
        byte[] bytes = sbAppend.toString().getBytes(StandardCharsets.UTF_8);
        parse(bytes);
        return bytes;
    }
}
