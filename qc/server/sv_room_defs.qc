//	BEGIN SETTINGS
	
float	corners_enabled = TRUE;

float	MAXGENERATEDTILESFORSURFACE;
float	MAXGENERATEDDUNGEONS;	
float	MAXGENERATEDFLOORS;	
float	MAXGENERATEDRAMPSDOWNPERFLOOR;
float	MAXGENERATEDTILESPERFLOOR;
float	MAXGENERATEDTILESPERTICK;
float	TILEGENERATIONTICKRATE;

float	CHANCE_ROOMSPLIT;
float	CHANCE_HALLSPLIT;	
float	CHANCE_SURFACESPLIT;
float	CHANCE_CREATEROOMFROMROOM;
float	CHANCE_CREATEROOMFROMHALL;
float	CHANCE_STRAIGHTHALLS;
float	CHANCE_HALLDOOR;
float	CHANCE_WALLDECO_MAX			= 1;
float	CHANCE_WALLDECO_INCREMENT	= 0.2;
float	CHANCE_WALLDECO_MIN			= 0;
float	CHANCE_AISPAWN_MAX			= 1;
float	CHANCE_AISPAWN_INCREMENT	= 0.8;
float	CHANCE_AISPAWN_MIN			= -0.2;
float	CHANCE_AISPAWN_GROUP_MAX		= 1;
float	CHANCE_AISPAWN_GROUP_INCREMENT	= 0.2;
float	CHANCE_AISPAWN_GROUP_MIN		= -2;
float	CHANCE_AISPAWN_MINIBOSS_MAX			= 1;
float	CHANCE_AISPAWN_MINIBOSS_INCREMENT	= 1;
float	CHANCE_AISPAWN_MINIBOSS_MIN			= -9;


//	END SETTINGS
	


float		worldstat_numdungeons;
float		worldstat_numareagroups;
float		worldstat_numsurfacetiles;
float		worldstat_lowestfloor;
entity	current_areagroup;
.float	areagroup_num;
.float	areagroup_root_num;
.float	areagroup_floornum;
.float	areagroup_numramps_down;
.float	areagroup_maxramps_down;
.float	areagroup_maxtilesperfloor;
.float	areagroup_maxfloorsperdungeon;
.float	areagroup_pendingconnections;
.float	areagroup_pendingremove;

float	tiles_total;
.float	tiles_onfloor;
float	prev_tiles_total;
float	area_angle;
float	newareanum;
//float	dungeon_elevation;
.float	sealfloor;

float	area_rarity;
float	area_category;
float	area_numrooms;
float	area_maxconnections;
float	area_maxtorches;
float	area_numtorches;
float	area_torchends_chancebonus;
float	area_pillarchance;
float	newarea_numtorches;
float	newarea_walldecochance;
float	room_category;
float	room_mapflags;
float	room_side[8];
float	room_side_variant[8];
vector	room_loc;
float	room_fog;
float	room_terrain;
vector	room_loc_short;
float	room_angle;
//entity	room_wallent[6];
float	room_connection[10];
float	room_minconnections;
float	room_numconnections;
float	room_pillarchance;
vector	door_loc;

float	current_tile_exists;
vector	current_tile_origin;
float	current_tile_areanum;
float	current_tile_areatype;
float	current_tile_roomnum;
float	current_tile_roomcategory;
float	current_tile_mapflags;
float	current_tile_angle;
float	current_tile_room_fog;
float	current_tile_room_terrain;
float	current_tile_side[8];
float	current_tile_side_variant[6];
float	current_tile_side_structural_health[6];
vector	current_tile_side_debug_cmod[6];
string	current_tile_objects;

float	temp_tile_exists;
float	temp_tile_areatype;
float	temp_tile_roomcategory;

.float	tile_areatype;
.float	tile_roomnum;
.float	tile_angle;

float	buf_roomgenerationchain;

float	generatingobjectsforwall;
.float	sealdungeon;
float	roomgenerationtime;

string	world_name;

float	world_initialized;
.float	initialized;
.float	occupation;

float	con_dungeongenmsgtime;
float	con_dungeongenmsgstate;