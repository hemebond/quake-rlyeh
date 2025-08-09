#define		CODE_CLIENT;

.float	hack_lighthack;

// engine fields
.float renderflags;

float	tiltview;
float	viewtilt;
float	hide_reticle;
.float	hide_reticle_for_menu;

entity	menu_inventory;
entity	menu_inventory_sub;
entity	menu_quickbar;
entity	menu_container;

float	MOVETYPE_NONE			= 0;	// never moves
float   MOVETYPE_ANGLENOCLIP    = 1;
float   MOVETYPE_ANGLECLIP              = 2;
float	MOVETYPE_WALK			= 3;	// players only
float	MOVETYPE_STEP			= 4;	// discrete, not real time unless fall
float	MOVETYPE_FLY			= 5;
float	MOVETYPE_TOSS			= 6;	// gravity
float	MOVETYPE_PUSH			= 7;	// no clip to world, push and crush
float	MOVETYPE_NOCLIP			= 8;
float	MOVETYPE_FLYMISSILE		= 9;	// fly with extra size against monsters
float	MOVETYPE_BOUNCE			= 10;
float	MOVETYPE_BOUNCEMISSILE	= 11;	// bounce with extra size

float	input_buttons_button_3_time;
float	BUTTON_ATTACK			= 1;
float	BUTTON_JUMP				= 2;
float	BUTTON_USE				= 256;
float	BUTTON_3				= 4;
float	BUTTON_4				= 8;
float	BUTTON_5				= 16;
float	BUTTON_6				= 32;
float	BUTTON_7				= 64;
float	BUTTON_8				= 128;
float	BUTTON_9				= 2048;
float	BUTTON_10				= 4096;
float	BUTTON_11				= 8192;
float	BUTTON_12				= 16384;
float	BUTTON_13				= 32768;
float	BUTTON_14				= 65536;
float	BUTTON_15				= 131072;
float	BUTTON_16				= 262144;

float	minimap_slide_speed		= 0.5;
float	map_toggled;
float	hide_minimap;
float	minimap_initialized;
vector	minimap_topleft;
string	minimap_tile_row[18];
string	minimap_tile_row_slide[36];
vector	minimap_slide;
vector	minimap_slide_time;

float	DRAWRANGE_TERRAIN		= 6000;
float	DRAWRANGE_TILE				= 1524;//2176;
float	DRAWRANGE_TILE_FADESPACE	= 128;
float	DRAWRANGE_LIGHT				= 1224;//1800;
float	DRAWRANGE_LIGHT_FADESPACE	= 256;
float	DRAWRANGE_PARTICLES			= 1800;
float	DRAWRANGE_AI				= 1200;
float	DRAWRANGE_OBJECT			= 1200;
float	AMBIENT_SOUND_RANGE_RAT		= 1024;

float	drawingsurfacetile;
float	insidesurfacetile;
entity	sky_ent;

.vector	particle_effects_ofs;
.float	effectdrawtime[5];
.float	particle_effects[5];

float	PEF_AREASPELL = -11;

float	PEF_TORCH_SMALL_FLAME;
float	PEF_TORCH_SMALL_FLAME_SPARK;
float	PEF_TORCH_SMALL_FLAME_ASH;

float	PEF_CAMPFIRE_LARGE_FLAME;
float	PEF_CAMPFIRE_LARGE_FLAME_SPARK;
float	PEF_CAMPFIRE_LARGE_FLAME_ASH;
float	PEF_CAMPFIRE_LARGE_FLAME_SMOKE;

float	PEF_ROCKET_TRAIL_SMOKE;
float	PEF_ROCKET_TRAIL_FLAME;
float	PEF_GRENADE_TRAIL;
float	PEF_BOMB_EXPLODE;
float	PEF_SHOCKWAVE;	
float	PEF_SHOCKWAVE_END;	
float	PEF_CEILING_DUST;
float	PEF_FLOOR_SMOKE;
float	PEF_CELL_ELECTRICITY;
float	PEF_CELL_ELECTRICITY2;
float	PEF_CELL_ELECTRICITY_HIT;
float	PEF_LIGHTNING_HIT;

float	PEF_MUZZLEFLASH_SHOTGUN;
float	PEF_MUZZLEFLASH_NAILGUN;
float	PEF_MUZZLEFLASH_GRENADELAUNCHER;
float	PEF_MUZZLEFLASH_CELLGUN;
float	PEF_MUZZLEFLASH_LIGHTNINGGUN;

float PEF_HIT_BLOOD;
float PEF_HIT_SPARK;
float PEF_HIT_DIRT;

float	PEF_BLEED;
float	PEF_BONEWOUND;
float	PEF_BONEWOUND_CHUNKS;

float	PEF_STONE_DUST_TRAIL;
float	PEF_SOIL_TRAIL;
float	PEF_STONE_DUST_EXPLOSION;
float	PEF_SOIL_EXPLOSION;

.float	draw_fadeintime;
.float	draw_fadetime;

float	DRAW_ROOM_FADE_TIME = 0.3;

float	ambient_radius;
vector	ambient_color;

vector	view_shake_ofs;
float	view_shake_time;
.float	shake_time;
.vector	shake_info;
.float	shake_intensity;

entity	player_ent;
vector	player_vieworg;
.float	weapon;
.vector	origin_previous;
.vector	origin_current;
.vector	origin_next;
.vector	velocity_previous;
.vector	velocity_current;
.vector	velocity_next;
.vector	velocity_next_predict;
.float	velocity_stopping;
.float	vel_frametime;
.float	vel_stopped;
.vector	lastvelused;
.float	velstage;
.float	vel_movetime;
.float	updaterate;
entity	vwepent;
entity	cl_weaponent;
vector	vwep_targetofs;
vector	vwep_ofs;
.entity	ofs_ent;
.float	adddrawrange;
.float	isself;
.float	isshared;
.float	inworld;
.float	animating;
.float	hidden;
.float	hasmoved;
.float	homeentid;
.float	hometagindex;
.vector	effect_info;
.float	effecttime;
.float	effectradius;
.float	effectspeed;
.vector	lastparticletrailorg;
.float	light_delay;
.vector	light_ofs;
.vector	light_absofs;
.float	light_falloff;
.vector	light_shake;
.float	light_shake_interval;
.float	light_shake_time;
.vector	light_shake_ofs;
.vector	light_shake_ofs_targ;
.vector light_shake_ofs_prev;
.vector	realorigin;
.vector	origin_ofs;
.vector	lastorigin_ofs;
.vector	lastorigin;
.vector	normalorigin;
.vector	push_ofs;
.float	isdrifting;
.float	shottime;
.float	shotpitch;
//.float	velocity_stop;
.float	tiltwhenmoving;
.float	gib_effect;
.float	wound_effect;
.float	roomwallnum;
.float	doormovesoundtime;
.entity	doorent;
.float	predrawinvisible;
.entity	scaled_tag_entity;
.float	scaled_tag_index;
.float	removeatnolight;
.float	head;
.float	drawonvelocity;
.float	fusetime;

float	refiretime;
float	weaponframe_time;

.float	fx_pulsetime_aura;
.float	fx_randyaw_aura;

.float	deatheffect;
.float	deatheffect_end;
.void(entity e)	gibfunc;

float	pp_blurtime_build;
float	pp_blurtime_start;
float	blurtime_start;
float	blurtime;
float	blurintensity_start;
float	health_cur;
float	health_cur_old;
float	health_max;
float	mana_cur;
float	mana_max;
float	sp_intensity;
//float	blur_healthblurdecreasetime_time;
//float	blur_healthblurdecreasetime;
float	death_time;
float	reticleflags;
float	chase_active;
float	getqbstacks;

entity	inv_listslot;
entity	inv_dragslotstart;
entity	inv_dragslot;
entity	inv_splitfromslot;
entity	inv_splittoslot;
entity	containerinv_listslot;
entity	containerinv_dragslotstart;
entity	containerinv_dragslot;
entity	containerinv_splitfromslot;
entity	containerinv_splittoslot;
entity	spell_listslot;
entity	spell_dragslotstart;
entity	spell_dragslot;
entity	spell_deleteslot;
entity	qb_listslot;
entity	qb_dragslot;
entity	qb_dragslotstart;

entity	drawinfoforobj;
entity	drawinfoforobj_last;
float		drawinfo_stack;
float		drawinfo_descontents;
vector	drawinfo_boxsize;
float		drawinfo_spellcost;
string	drawinfo_spellrunetext;
float		drawinfo_worlditem_type;
float		drawinfo_worlditem_variant;
float		drawinfo_worlditem_stack;
float		drawinfo_worlditem_time;
float		drawinfo_worlditem_time_last;
.float	slotclass;

float	visibletiles_inside_areanum;
vector	visibletiles_inside_org;
float	visibletiles_inside_fog;
float	drawfog;

.entity	tile_area;
.float	area_numconnections;
.float	area_areanum;
.float	connection[12];
.float	numconnections;
.float	numtilesforarea;
.float	drawarea;

float	status_tab;
float	STAB_INVENTORY	= 0;
float	STAB_SPELLBOOK	= 1;

void DespawnTileObjects();
void SpawnShaker(vector org, vector inf, float shakeinten);
//void SetHingePosition(entity hinge);
void Hinge_Move();
void Door_Move();
void TE_CenterPrintMessage();
void SpawnVWep();
void UpdateVWepFrameGroup(entity vwep, float wepframe, float wepfinalframe);
void PostProcesss_Reset();
void SH_MenuControls();
void SH_PreMenuControls();
void UpdateBindMap();
void SpawnDoor(entity sourcedoor);
void GetAttachments();
void Predraw_Object();
void UseItem();
void SetSpell();
void RemoveAreas(entity tile);
void CreateContainerSlotsFromInventoryString(string inv_string);
void CallContainerMenu(string inv_string);
void ESC_Func_Inventory();
void HideReticleForMenu();
void SetVWepFrames();