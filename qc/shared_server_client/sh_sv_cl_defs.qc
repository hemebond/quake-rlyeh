float	CHUNK_NUMTILESFORWIDTH	= 6;	
float	CHUNK_NUMTILESFORHEIGHT	= 1;	

float	chunkblockwidth = 3;
float	chunkblockheight = 3;

float	grid_roomwidth	= 512;
float	grid_roomheight = 224;	

float	grid_chunkwidth;
float	grid_chunkheight;

vector	dungeon_start = '0 0 0';//'2048 2048 0';

float	debug_walls;

//stats

string	DT_ROOMNUM				= "@R";
string	DT_ORIGIN					= "@O";
string	DT_AREATYPE					= "@T";
string	DT_TILENUM					= "@N";
string	DT_TILECATEGORY				= "@C";
string	DT_TILEMAPFLAGS				= "@M";
string	DT_TILEANGLE				= "@A";
string	DT_TILEFOG					= "@F";
string	DT_TILETERRAIN				= "@G";
string	DT_TILESIDES				= "@S";
string	DT_TILESIDES_VARIANT		= "@V";
string	DT_TILESIDES_STRUCTHEALTH	= "@H";
string	DT_TILESIDES_DEBUG_CMOD		= "@D";
string	DT_TILEOBJECTS				= "@I";
string	DT_OBJ_START				= "&S";
string	DT_OBJ_END					= "&E";
string	DT_OBJ_SLOT					= "&L";
string	DT_OBJ_CLASS				= "&C";	
string	DT_OBJ_TYPE					= "&T";
string	DT_OBJ_VARIANT				= "&V";
string	DT_OBJ_STACK				= "&N";
string	DT_OBJ_OFFSET				= "&O";
string	DT_OBJ_ANGLES				= "&A";
string	DT_OBJ_FLAGS				= "&F";
string	DT_OBJ_RESETTIME		= "&R";
string	DT_OBJ_INVENTORY_START		= "~S";
string	DT_OBJ_INVENTORY_END		= "~E";

.float	mana;
.float	max_mana;

float	STAT_CHUNK_LEFT		= 32;
float	STAT_CHUNK_TOP		= 33;

float	STAT_HEALTH_MAX		= 34;
float	STAT_MANA			= 35;
float	STAT_MANA_MAX		= 36;

float	STAT_SPELL_INTENSITY	= 37;
float	STAT_SPELL_CONTROL		= 38;
float	STAT_SPELL_ELEMENTS		= 39;

float	STAT_BOMBS_NUM				= 40;
float	STAT_POTIONS_HEALTH_NUM		= 41;
float	STAT_POTIONS_MANA_NUM		= 42;

float	STAT_VWEPFRAME		= 43;

float	STAT_BLURTIME				= 44;
float	STAT_BLURTIME_START			= 45;
float	STAT_BLURINTENSITY_START	= 46;

float	STAT_RETICLEFLAGS			= 47;

//float	STAT_HEALTHBLURDECREASETIME_TIME	= 47;
//float	STAT_HEALTHBLURDECREASETIME			= 48;

float	STAT_VWEPOFSX	= 49;
float	STAT_VWEPOFSY	= 50;
float	STAT_VWEPOFSZ	= 51;

float	STAT_DEATHTIME	= 52;

float	STAT_WORLDITEM_TYPE			= 53;
float	STAT_WORLDITEM_VARIANT		= 54;
float	STAT_WORLDITEM_STACK			= 55;
float	STAT_WORLDITEM_TIME			= 56;

float	STAT_RUNEFLAGS_CONTROL	= 57;
float	STAT_RUNEFLAGS_FORK	= 58;
float	STAT_RUNEFLAGS_ELEMENT	= 59;

// BYTES	0-255		char = -128 to 127 or max or positive 7 bits or 8 -bits
float		SFL_ISNEW					= 1;
float		SFL_MOVE					= 2;
float		SFL_TURN					= 4;
float		SFL_PUSHVEL					= 4;
float		SFL_TRANSITION				= 8;	// players and tossed objects
float		SFL_USE								= 8;
float		SFL_ATTACHMENT				= 16;
float		SFL_FRAMEGROUP				= 32;
float		SFL_GIB						= 64;
float		SFL_ENTFLAGS				= 128;

// SHORTS	0-32768
float		SFL_WHATEVER								= 256;
float		SFL_FRAMEGROUP_VWEP			= 512;
float		SFL_MOVESTART				= 1024;
float		SFL_STATE					= 2048;
float		SFL_RUNESTRING				= 4096;
float		SFL_REFRESH					= 8192;
float		SFL_ENTERWORLD				= 16384;
float		SFL_CULL					= 32768;

// LONGS 	0-16777215

/*256
512
1024
2048
4096
8192
16384
32768
65536
131072
262144
524288
1048576
2097152
4194304
8388608*/
//float		SFL_NEWTOCLIENT				= 16777215;

float	RETFL_USE		= 1;
float	RETFL_GRAB		= 2;

float	SOUND_ITEM_USE_POTION_HEALTH			= 1;
float	SOUND_ITEM_USE_POTION_MANA				= 2;
float	SOUND_ITEM_USE_POTION_UPGRADE_HEALTH	= 3;
float	SOUND_ITEM_USE_POTION_UPGRADE_MANA		= 4;

.float	entflags;
float	EFL_ISOPENED	= 1;
float	EFL_ISLOCKED	= 2;

float	ENT_TILE			= 1;
float	ENT_PLAYER			= 2;
float	ENT_AI				= 3;
float	ENT_WOUND			= 4;
float	ENT_BEAM				= 5;
float	ENT_PROJECTILE	= 6;
float	ENT_TOSS			= 7;
float	ENT_OBJ				= 8;
float	ENT_BODYPARTICLE	= 9;
float ENT_INVENTORYSLOT		= 10;
float	ENT_SPELLBOOKSLOT	= 11;
float	ENT_QUICKBARSLOT		= 12;

.float	class;
.float	qbclass;
.float	type;
.float	variant;

.float	weaponclass;
float	WEAPON_SWORD;

float	ROOM_CARVED			= 1;

float	PROJ_GRENADE			= 1;
float	PROJ_ROCKET		= 2;
float	PROJ_CELL_ELECTRICITY		= 3;

float	BEAM_ELECTRICITY	= 1;

float	TOSS_DEBRIS_BRICK		= 1;
float	TOSS_DEBRIS_SOIL		= 2;

.float	bodyparticletype;
float	BODYPARTICLE_PAIN		= 1;

.float	bodyflags;
float	BFL_INVISIBLE			= 1;
float	BFL_NONSOLID			= 2;
float	BFL_ALWAYSGIB			= 3;


// WORLD GEN STATS

float	NUMAREATYPES = 4;	

float	AREA_CATEGORY_ROOM		= 1;
float	AREA_CATEGORY_HALL		= 2;
float	AREA_CATEGORY_STAIRS	= 4;
float	AREA_CATEGORY_CORNER	= 8;
float	AREA_CATEGORY_SURFACE	= 16;
float	AREA_CATEGORY_ENTRANCE_DUNGEON	= 32;
float	AREA_CATEGORY_ENTRANCE	= 64;
	
float	AREATYPE_STAIRS_DOWN		= -1;	
float	AREATYPE_SURFACE_ENTRANCETODUNGEON	= -2;
float	AREATYPE_STARTROOM		= -99;
float	AREATYPE_CARVED			= -100;
float	AREA_CATEGORY_CARVED	= -16;	
	
string	AREASTATS_TOKEN				= "A";
string	AREASTAT_AREATYPE			= "T";
string	AREASTAT_ANGLE					= "V";
string	AREASTAT_MAXCONNECTIONS		= "M";
string	AREASTAT_NEXTCONNECTOR		= "N";
string	AREASTAT_NUMTORCHES			= "L";	
string	AREASTAT_AREAGROUPNUM		= "G";	

float		WALL_DEFAULT					= 0;
float		WALL_CARVED					= 1;
float		WALL_SURFACE_ROCK		= 2;

float		RAMP_RIGHT	= 0;
float		RAMP_LEFT		= 1;
float		RAMP_BIG		= 2;

float		OPENFLOOR_BASE				= 0;
float		OPENFLOOR_TOBIGRAMP	= 1;

.float	tile_room_fog;
float		FOG_DEFAULT									= 0;
float		FOG_DUNGEON_ENTRANCE_CLOSE	= 1;
float		FOG_DUNGEON_ENTRANCE_FAR		= 2;
float		FOG_SURFACE									= 3;

.entity	terrain_ent;
.float	tile_room_terrain;
float		TERRAIN_FLAT			= 1;
float		TERRAIN_FLAT_OPEN	= 2;

.float	tile_room_side[8];
.float	tile_room_side_variant[6];
.float	tile_room_side_structural_health[6];
.vector	tile_room_side_debug_cmod[6];
float	ROOMSIDE_WALL		= 1;	
float	ROOMSIDE_CONNECTOR	= 2;
float	ROOMSIDE_TORCH		= 4;
float	ROOMSIDE_ARCH		= 8;
float	ROOMSIDE_OPEN		= 16;
float	ROOMSIDE_STAIRS		= 32;
float	ROOMSIDE_WALL_RIGHT = 64;
float	ROOMSIDE_WALL_LEFT = 128;
float	ROOMSIDE_ROOF		= 256;
float	ROOMSIDE_PRECONNECTED	= 512;
float	ROOMSIDE_EXITONLY		= 1024;
float	ROOMSIDE_NOTORCH		= 2048;
//float	ROOMSIDE_WALL_DAMAGED	= 8;
//float	ROOMSIDE_WALL_BROKEN	= 16;

float	PILLARSIDE_PILLAR_SMALL		= 1;
float	PILLARSIDE_PILLAR_MED		= 2;
float	PILLARSIDE_PILLAR_LARGE		= 4;
float	PILLARSIDE_TORCH_0	= 8;
float	PILLARSIDE_TORCH_1	= 16;
float	PILLARSIDE_TORCH_2	= 32;
float	PILLARSIDE_TORCH_3	= 64;

.float	tile_areanum;
.float	tile_area_category;
.float	tile_room_category;
float	ROOM_CATEGORY_CARVED				= 1;
float	ROOM_CATEGORY_HALL					= 2;
float	ROOM_CATEGORY_ARCH					= 4;
float	ROOM_CATEGORY_NOMODEL	= 8;
float	ROOM_CATEGORY_CORNER				= 16;
float	ROOM_CATEGORY_SURFACE				= 32;
float	ROOM_CATEGORY_OFFSETFROMCENTER		= 64;
float	ROOM_CATEGORY_CORNERCONNECTOR		= 128;
float	ROOM_CATEGORY_POOL1					= 256;
float	ROOM_CATEGORY_ROOMCORNERINVERSION	= 512;

.float	tile_room_mapflags;
float	MF_RAMP_L	= 1;
float	MF_RAMP_R	= 2;
float	MF_UP				= 4;
float	MF_DOWN		= 8;

.float	fleshtype;
float	FLESHTYPE_FLESH		= 1;
float	FLESHTYPE_STONE		= 2;
float	FLESHTYPE_BONE		= 3;
float	FLESHTYPE_DIRT		= 4;
float	FLESHTYPE_WOOD		= 5;
float	FLESHTYPE_METAL		= 6;

.entity	tile_door;

float	door_movespeed = 20;
.float	ent_movetime;
.float	door_num;
//.float	isopened;
.entity	linkedtoent;
.entity	hingeent;

//float		TE_BLADEHITTOSOFT	= 100;
//float		TE_BLADEHITTOSOLID	= 101;
float		TE_CENTERPRINT							= 100;
float		TE_CENTERPRINT_ITEMPICKUP		= 101;
float		TE_CENTERPRINT_ITEMUSED			= 102;
float		TE_SOUND										= 103;
float		TE_SAVECHARACTER						= 104;
float		TE_GETPLAYERINFO						= 105;
float		TE_CENTERPRINT_RUNELEARNED	= 106;
float		TE_AREASPELL								= 107;
float		TE_CHAINSPELL								= 108;

float	ai_numvariants;
float	ai_numminibossvariants;
float	item_numvariants;
float	obj_numvariants;

float	aiinfo_numvariants;
float	aiinfo_type;
float	aiinfo_var;
float	aiinfo_spawnchance;
var void()	aiinfo_spawnfunc;

vector	MINS_ITEM_SMALL		= '-4 -4 0';
vector	MAXS_ITEM_SMALL		= '4 4 0';
vector	MINS_ITEM_MED		= '-8 -8 0';
vector	MAXS_ITEM_MED		= '8 8 0';

float	ITEM_WEAPON							= 1;
float	ITEM_WEAPON_AXE										= 1;
float	ITEM_WEAPON_SHOTGUN								= 2;
float	ITEM_WEAPON_DOUBLEBARRELSHOTGUN	= 3;
float	ITEM_WEAPON_NAILGUN								= 4;
float	ITEM_WEAPON_MODIFIEDNAILGUN				= 5;
float	ITEM_WEAPON_GRENADELAUNCHER				= 6;
float	ITEM_WEAPON_ROCKETLAUNCHER				= 7;
float	ITEM_WEAPON_CELLGUN								= 8;
float	ITEM_WEAPON_LIGHTNINGGUN						= 9;

float	ITEM_AMMO								= 4;
float	ITEM_AMMO_SHELL							= 1;
float	ITEM_AMMO_NAIL								= 2;
float ITEM_AMMO_GRENADE						= 3;
float	ITEM_AMMO_ROCKET							= 4;
float	ITEM_AMMO_CELL								= 5;

float	ITEM_POTION								= 2;
float	ITEM_POTION_HEALTH						= 1;
float	ITEM_POTION_MANA							= 2;
float	ITEM_POTION_UPGRADE_HEALTH		= 3;
float	ITEM_POTION_UPGRADE_MANA			= 4;

float	ITEM_RUNE										= 3;

float	ITEM_RUNE_CTRL_SELF							= 1;
float	ITEM_RUNE_CTRL_TOUCH						= 2;
float	ITEM_RUNE_CTRL_THROW						= 3;
float	ITEM_RUNE_CTRL_FLY							= 4;	
float	ITEM_RUNE_CTRL_GUIDE						= 5;
float	ITEM_RUNE_CTRL_DIRECT						= 6;
float	ITEM_RUNE_FORK_SPLIT						= 7;
float ITEM_RUNE_FORK_REPEAT					= 8;
float	ITEM_RUNE_FORK_CHAIN						= 9;
float	ITEM_RUNE_FORK_AREA						= 10;
float	ITEM_RUNE_ELEMENT_EARTH				= 11;
float	ITEM_RUNE_ELEMENT_WIND					= 12;
float	ITEM_RUNE_ELEMENT_FIRE					= 13;
float	ITEM_RUNE_ELEMENT_WATER				= 14;
float	ITEM_RUNE_ELEMENT_ELECTRICITY		= 15;
float	ITEM_RUNE_ELEMENT_LIFE					= 16;
float	ITEM_RUNE_ELEMENT_DEATH				= 17;
float	ITEM_RUNE_ELEMENT_SPACE				= 18;

/*float	ITEM_RUNE_CONTROL				= 3;

float	ITEM_RUNE_FORK						= 4;

float	ITEM_RUNE_ELEMENT					= 5;*/

float	iteminfo_numvariants;
string	iteminfo_name;
string	iteminfo_icon;
string	iteminfo_description;
float	iteminfo_type;
float	iteminfo_var;
float	iteminfo_size;
float	iteminfo_stack;
float	iteminfo_spawnchance;
var void()	iteminfo_spawnfunc;
var float() iteminfo_usefunc;

string	spellinfo_name;
string	spellinfo_icon;
string	spellinfo_description;
string	spellinfo_castsound;
string	spellinfo_flightsound;
string	spellinfo_impactsound;
vector	spellinfo_rgb;
float		spellinfo_cost;
float	spellinfo_flightfx_small;
float	spellinfo_flightfx_med;
float	spellinfo_flightfx_large;
float	spellinfo_impactfx_small;
float	spellinfo_impactfx_med;
float	spellinfo_impactfx_large;

.float	stack;
.float	spellbookid;

var void()	objinfo_spawnfunc;

void() NULLSUB = {};
//var void()	spawnfunc_ai[15];// = {NULLSUB}
//float	spawnchance_ai[15];

//var void()	spawnfunc_item[15];
//float	spawnchance_item[15];

//var void()	spawnfunc_object[15];
//float	spawnchance_object[15];

.float	finalframe;
.float	beginframe;
.float	loopframes;
.vector	framegroup_idle;
.vector	framegroup_idle_sword;
.vector	framegroup_trap;
.vector	framegroup_spring;
.vector	framegroup_sight;
//.vector	framegroup_move_start;
.vector	framegroup_move_default;
.vector	framegroup_move_combat;
.vector	framegroup_move_run;
.float	numframegroups_pain;
.vector	framegroup_pain[5];
.float	numframegroups_death;
.vector	framegroup_death[5];
.vector	framegroup_strafe_left;
.vector	framegroup_strafe_right;
.float	numframegroups_attack_melee;
.float	numframegroups_attack_melee_short;
.float	numframegroups_attack_ranged;
//.float	attack_duration[2];
.vector	framegroup_attack_melee[12];
.vector	framegroup_attack_melee_short[5];
.vector	framegroup_attack_ranged[12];
.vector	framegroup_jump_start;
.vector	framegroup_jump_mid;
.vector	framegroup_jump_end;	
.vector	framegroup_close;
.vector	framegroup_closed;
.vector	framegroup_open;
.vector	framegroup_opened;
float	lerpdur = 0.1;
.float	bonegroup0_frame;
.float	bonegroup0_frame2;
.float	bonegroup0_frame1time;
.float	bonegroup0_frame2time;
.float	bonegroup1_frame;
.float	bonegroup1_frame2;
.float	bonegroup1_frame1time;
.float	bonegroup1_frame2time;

.float	closetime;
.float	opentime;
.float	transitiontime;
.float	idletime;

.entity	parent;
.float	slot_number;
.entity	weaponent;
.float	shotlen;
.float	spawntime;
.vector	woundinfo;
.vector	woundofs;
//.float	skeleton;
.float	skeleton_numbones;
.float	entscale;
.float	bodyparticlelimb;
.entity	left_hand;
.entity	right_hand;
.float	nextbonenum;
.float	positionset;
.vector	pushvel;
.float	moving;
.float	ishitting;

void Remove(entity e);
string GetWeaponSound(float VAR);
float LoopWeaponSound(float VAR);