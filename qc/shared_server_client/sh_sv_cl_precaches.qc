void Prepare_Assets_Weapons();
void Prepare_Assets_Objects();
void Prepare_Assets_Items();
void Prepare_Assets_AI();
void Prepare_Assets_Spells();
void Prepare_Assets_Player();

string	weapon_axe_model = "mdl/items/axe.mdl";
string	weapon_shotgun_model = "mdl/items/g_shotty.mdl";
string	weapon_doublebarrelshotgun_model = "progs/g_shot.mdl";
string	weapon_grenadelauncher_model = "progs/g_rock.mdl";
string	weapon_rocketlauncher_model = "progs/g_rock2.mdl";
string	weapon_nailgun_model = "progs/g_nail.mdl";
string	weapon_modifiednailgun_model = "progs/g_nail2.mdl";
string	weapon_cellgun_model = "mdl/items/g_lance.mdl";
string	weapon_lightninggun_model = "progs/g_light.mdl";

string	weapon_fire_shotgun_sound = "weapons/guncock.wav";
string	weapon_fire_doublebarrelshotgun_sound = "weapons/shotgn2.wav";
string	weapon_fire_nailgun_sound = "weapons/rocket1i.wav";
string	weapon_fire_modifiednailgun_sound = "weapons/spike2.wav";
string	weapon_fire_grenadelauncher_sound = "weapons/grenade.wav";
string	weapon_fire_rocketlauncher_sound = "weapons/sgun1.wav";
string	weapon_fire_cellgun_sound = "weapons/lstart.wav";
string	weapon_fire_lightninggun_sound = "weapons/lhit.wav";

string	ammo_shell_model = "maps/b_shell0.bsp";
string	ammo_nail_model = "maps/b_nail0.bsp";
string	ammo_grenade_model = "progs/grenade.mdl";
string	ammo_grenade_fired_model = "progs/grenade.mdl";
string	ammo_rocket_model = "maps/b_rock0.bsp";
string	ammo_rocket_fired_model = "progs/missile.mdl";
string	ammo_cell_model = "maps/b_batt0.bsp";

string	weapon_effect_beam_model = "progs/bolt2.mdl";

string	item_potion_health_model = "mdl/items/medkit.mdl";//"maps/b_bh25.bsp";
string	item_potion_mana_model = "mdl/items/mana.mdl";
string	item_misc_bag_model = "mdl/items/bag.mdl";

string	item_spawn_sound = "sound/items/itembk2.wav";
string	item_pickup_sound = "sound/items/r_item1.wav";
string	item_use_potion_health_sound = "sound/items/r_item2.wav";
string	item_use_potion_upgrade_health_sound = "sound/items/suit.wav";
string	item_use_potion_mana_sound = "sound/items/r_item2.wav";
string	item_use_potion_upgrade_mana_sound = "sound/items/suit2.wav";

// MODELS
string	player_model = "progs/player.mdl";
string	vwep_fists_model = "mdl/player/v_fists.mdl";
string	vwep_axe_model = "progs/v_axe.mdl";
string	vwep_shotgun_model = "mdl/player/v_shot.mdl";
string	vwep_doublebarrelshotgun_model = "mdl/player/v_shot2.mdl";
string	vwep_nailgun_model = "mdl/player/v_nail.mdl";
string	vwep_modifiednailgun_model = "mdl/player/v_nail2.mdl";
string	vwep_grenadelauncher_model = "mdl/player/v_rock.mdl";
string	vwep_rocketlauncher_model = "mdl/player/v_rock2.mdl";
string	vwep_cellgun_model = "mdl/player/v_lance.mdl";
string	vwep_lightninggun_model = "mdl/player/v_light.mdl";
//string	player_vwep_arms_model = "progs/v_axe.mdl";//"models/weapons/arms/arms_view.iqm";
//string	weapon_vwep_short_sword_model = "models/weapons/swords/short_sword_view.iqm";

string	sky_model = "mdl/tiles/sky.bsp";

string	surface_tile_dirt_flat = "mdl/tiles/surface_dirt.bsp";
string	surface_tile_dirt_open = "mdl/tiles/surface_dirt_entrance_dungeon.bsp";
string	surface_wall_model = "mdl/tiles/surface_wall1.bsp";

string	room_tile_type1_model = "mdl/tiles/roomtile2b.bsp";
//string	room_floor_model = "models/dungeon_floors/dungeon_ceilfloor01.iqm";
/*string	room_floor_hall_model = "models/dungeon_floors/dungeon_roof01.iqm";
string	room_floor_hall_2pillars_model = "models/dungeon_floors/dungeon_roof01_2columns.iqm";
string	room_floor_hall_L_model = "models/dungeon_floors/dungeon_roof01_l.iqm";
string	room_floor_hall_T_model = "models/dungeon_floors/dungeon_roof01_t.iqm";
string	room_floor_hall_X_model = "models/dungeon_floors/dungeon_roof01_x.iqm";*/
string	room_floor_corner_pillar_model = "mdl/tiles/roomtile2_corner_round_pillars.bsp";
string	room_floor_corner_model = "mdl/tiles/roomtile2_corner_round.bsp";

string	room_tile_type1_openfloor_model = "mdl/tiles/roomtile2__openfloor4.bsp";
string	room_tile_type1_stairs1_model = "mdl/tiles/roomtile2_stairs4.bsp";
string	room_tile_type1_openfloor_tobigramp_model = "mdl/tiles/roomtile2__openfloor4_tobigramp.bsp";
string	room_tile_type1_stairs2_model = "mdl/tiles/roomtile2_stairs5.bsp";
/*string	room_floor_arch_model = "models/dungeon_floors/dungeon_roof01_archWay1.iqm";
string	room_floor_center_model = "models/dungeon_floors/dungeon_roof01_hallCenter.iqm";
string	room_floor_center_pool1_model = "models/dungeon_floors/dungeon_roof01_hallCenter_pool1.iqm";
string	room_floor_corner_model = "models/dungeon_floors/dungeon_roof01_hallCorner.iqm";
string	room_floor_corner_1pillar_model = "models/dungeon_floors/dungeon_roof01_hallCorner_1column.iqm";
string	room_floor_perimeter_model = "models/dungeon_floors/dungeon_roof01_hallPerimeter.iqm";
string	room_floor_perimeter_1pillar_model = "models/dungeon_floors/dungeon_roof01_hallPerimeter_1column.iqm";
string	room_floor_perimeter_2pillars_model = "models/dungeon_floors/dungeon_roof01_hallPerimeter_2columns.iqm";
string	room_floor_cornerinversion_model = "models/dungeon_floors/dungeon_roof01_hallCorner_inverted.iqm";
string	room_floor_opening_model = "models/dungeon_floors/dungeon_roof01_hallOpening.iqm";
string	room_floor_opening_corner_L_model = "models/dungeon_floors/dungeon_roof01_hallCorner_openingL.iqm";
string	room_floor_opening_corner_R_model = "models/dungeon_floors/dungeon_roof01_hallCorner_openingR.iqm";
string	room_floor_opening_corner_D_model = "models/dungeon_floors/dungeon_roof01_hallCorner_openings.iqm";*/

//string	room_floor_carved_model = "models/dungeon_caves/dungeon_cave01.iqm";

/*string	room_floor_carved_short_closed_model = "models/dungeon_caves/dungeon_cave02_cap_short.iqm";
string	room_floor_carved_short_opened_model = "models/dungeon_caves/dungeon_cave02_short.iqm";
string	room_floor_carved_long_closed_model = "models/dungeon_caves/dungeon_cave02_cap_long.iqm";
string	room_floor_carved_long_opened_model = "models/dungeon_caves/dungeon_cave02_long.iqm";*/

string	room_roof_model = "mdl/tiles/roof_small1.bsp";
string	room_wall_doorway_model = "mdl/tiles/doorway2.bsp";
string	room_wall_model = "mdl/tiles/wall2.bsp";
string	room_wall_health_0_model = "mdl/tiles/wall2_health_0.bsp";
string	room_wall_corner_right_model = "mdl/tiles/wall3_corner_round_right.bsp";
string	room_wall_corner_right_health_0_model = "mdl/tiles/wall3_corner_round_right_health_0.bsp";
string	room_wall_corner_left_model = "mdl/tiles/wall3_corner_round_left.bsp";
string	room_wall_corner_left_health_0_model = "mdl/tiles/wall3_corner_round_left_health_0.bsp";
string	carved_wall_model = "mdl/tiles/wall_carved.bsp";
string	carved_wall_health_0_model = "mdl/tiles/doorway_carved.bsp";
string	carved_floor_model = "mdl/tiles/roomtile_carved.bsp";

//string	room_wall_health_1_model = "models/dungeon_walls/dungeon_wall01_damaged2.iqm";
//string	room_wall_health_2_model = "models/dungeon_walls/dungeon_wall01_damaged3.iqm";
/*string	room_wall_damaged1_L_model = "models/dungeon_walls/dungeon_wall01_corner_L_damaged1.iqm";
string	room_wall_damaged2_L_model = "models/dungeon_walls/dungeon_wall01_corner_L_damaged2.iqm";
string	room_wall_damaged3_L_model = "models/dungeon_walls/dungeon_wall01_corner_L_damaged3.iqm";
string	room_wall_damaged1_R_model = "models/dungeon_walls/dungeon_wall01_corner_R_damaged1.iqm";
string	room_wall_damaged2_R_model = "models/dungeon_walls/dungeon_wall01_corner_R_damaged2.iqm";
string	room_wall_damaged3_R_model = "models/dungeon_walls/dungeon_wall01_corner_R_damaged3.iqm";*/

//string	room_wall_deco_damaged1_model = "models/dungeon_walls/dungeon_wall01_damaged1.iqm";

string	obj_debris_brick1_model = "mdl/tiles/brick_2.bsp";
/*string	obj_debris_brick2_model = "models/objects/debris/debris_brick2.iqm";
string	obj_debris_brick3_model = "models/objects/debris/debris_brick3.iqm";
string	obj_debris_brick4_model = "models/objects/debris/debris_brick4.iqm";*/

string	obj_debris_soil_model = "mdl/tiles/dirt1.bsp";

string	room_torch_wall_model = "mdl/items/torch.mdl";
//string	room_campfire_wallbrick_model = "models/objects/campfires/campfire1.iqm";
//string	door_wood_L_model = "models/dungeon_doors/dungeon_door1_archWay1_left.iqm";
//string	door_wood_R_model = "models/dungeon_doors/dungeon_door1_archWay1_right.iqm";
//string	door_metal_grate_model = "models/dungeon_doors/dungeon_door2_archWay1.iqm";

//string	effect_explosion_model = "progs/s_explod.spr";

// SOUNDS

string	player_jump_sound = "player/plyrjmp8.wav";

//string	obj_debris_pebbles_sound = "sounds/world/debris_impact_pebbles.wav";
//string	debris_dust_settling_sound = "sounds/world/debris_impact_dirt_settling.wav";
string	obj_debris_brick_bounce_sound = "sound/player/axhit2.wav";
string	obj_debris_soil_bounce_sound = "sound/weapons/tink1.wav";

string	effect_explosion1_sound = "sound/weapons/r_exp3.wav";
//string	effect_explosion2_sound = "sound/weapons/r_exp3.wav";

string	obj_torch_burn_sound = "sound/ambience/fire1.wav";
string	obj_campfire_burn1_sound = "sound/ambience/fire1.wav";
//string	obj_campfire_burn2_sound = "sounds/world/campfire02.wav";

string	obj_door_toggle_sound = "sound/doors/ddoor2.wav";//"sound/doors/latch2.wav";
string	obj_door_open_sound = "sound/doors/winch2.wav";//"sound/doors/ddoor1.wav";//"sound/doors/stndr1.wav";
string	obj_door_stop_sound = "sound/doors/drclos4.wav";
string	obj_chest_toggle_sound = "sound/doors/runeuse.wav";

//string	ambient_rat1_sound = "sounds/world/rat01.wav";
//string	ambient_rat2_sound = "sounds/world/rat02.wav";
//string	ambient_rat3_sound = "sounds/world/rat03.wav";

//string	character1_rottenbones1_sound = "sounds/characters/character1/dun1_spawn_voice1.wav";
//string	character1_rottenbones2_sound = "sounds/characters/character1/dun1_spawn_voice2.wav";

void precaches() =
{
	// MODELS
	precache_model("null");
	precache_sound("sound/null.wav");

	precache_model(player_model);	
	precache_model(vwep_fists_model);
	precache_model(vwep_axe_model);
	precache_model(vwep_shotgun_model);
	precache_model(vwep_doublebarrelshotgun_model);
	precache_model(vwep_nailgun_model);
	precache_model(vwep_modifiednailgun_model);
	precache_model(vwep_grenadelauncher_model);
	precache_model(vwep_rocketlauncher_model);
	precache_model(vwep_cellgun_model);
	precache_model(vwep_lightninggun_model);
	
	precache_model(weapon_effect_beam_model);
	
	precache_model(sky_model);
	
	precache_model(surface_tile_dirt_flat);
	precache_model(surface_tile_dirt_open);
	precache_model(surface_wall_model);
	
	precache_model(room_roof_model);
	
	precache_model(room_tile_type1_model);
//	precache_model(room_floor_model);
/*	precache_model(room_floor_hall_model);
	precache_model(room_floor_hall_2pillars_model);
	precache_model(room_floor_hall_L_model);
	precache_model(room_floor_hall_T_model);
	precache_model(room_floor_hall_X_model);*/
	precache_model(room_floor_corner_pillar_model);
	precache_model(room_floor_corner_model);
	precache_model(room_tile_type1_openfloor_model);
	precache_model(room_tile_type1_stairs1_model);
	precache_model(room_tile_type1_openfloor_tobigramp_model);
	precache_model(room_tile_type1_stairs2_model);
	
/*	precache_model(room_floor_arch_model);
	precache_model(room_floor_center_model);
	precache_model(room_floor_center_pool1_model);
	precache_model(room_floor_corner_model);
	precache_model(room_floor_corner_1pillar_model);
	precache_model(room_floor_perimeter_model);
	precache_model(room_floor_perimeter_1pillar_model);
	precache_model(room_floor_perimeter_2pillars_model);
	precache_model(room_floor_cornerinversion_model);
	precache_model(room_floor_opening_model);	
	precache_model(room_floor_opening_corner_L_model);
	precache_model(room_floor_opening_corner_R_model);
	precache_model(room_floor_opening_corner_D_model);	*/
	
//	precache_model(room_floor_carved);
	
/*	precache_model(room_floor_carved_short_closed_model);
	precache_model(room_floor_carved_short_opened_model);
	precache_model(room_floor_carved_long_closed_model);
	precache_model(room_floor_carved_long_opened_model);	*/

	precache_model(room_wall_doorway_model);	
	precache_model(room_wall_model);
	precache_model(room_wall_health_0_model);
	precache_model(room_wall_corner_right_model);
	precache_model(room_wall_corner_right_health_0_model);
	precache_model(room_wall_corner_left_model);
	precache_model(room_wall_corner_left_health_0_model);
	precache_model(carved_wall_model);
	precache_model(carved_wall_health_0_model);
	precache_model(carved_floor_model);

	
//	precache_model(room_wall_deco_damaged1_model);
	
	precache_model(obj_debris_brick1_model);
/*	precache_model(obj_debris_brick2_model);
	precache_model(obj_debris_brick3_model);
	precache_model(obj_debris_brick4_model);*/
	
	precache_model(obj_debris_soil_model);
	
	precache_model(room_torch_wall_model);
//	precache_model(room_campfire_wallbrick_model);
//	precache_model(door_wood_L_model);
//	precache_model(door_wood_R_model);
//	precache_model(door_metal_grate_model);
	
//	precache_model(effect_explosion_model);
	
	//SOUNDS

	precache_sound(player_jump_sound);
	
//	precache_sound(obj_debris_pebbles_sound);
//	precache_sound(debris_dust_settling_sound);	
	precache_sound(obj_debris_brick_bounce_sound);
	precache_sound(obj_debris_soil_bounce_sound);
	
	precache_sound(effect_explosion1_sound);
//	precache_sound(effect_explosion2_sound);
	
	precache_sound(obj_torch_burn_sound);
	precache_sound(obj_campfire_burn1_sound);
//	precache_sound(obj_campfire_burn2_sound);
	
	precache_sound(obj_door_toggle_sound);
	precache_sound(obj_door_open_sound);
	precache_sound(obj_door_stop_sound);
	precache_sound(obj_chest_toggle_sound);
	
//	precache_sound(ambient_rat1_sound);
//	precache_sound(ambient_rat2_sound);
//	precache_sound(ambient_rat3_sound);	

//	precache_sound(character1_rottenbones1_sound);
//	precache_sound(character1_rottenbones2_sound);
	
	Prepare_Assets_Weapons();	
	Prepare_Assets_Objects();
	Prepare_Assets_Items();
	Prepare_Assets_AI();
	Prepare_Assets_Spells();
	Prepare_Assets_Player();
}