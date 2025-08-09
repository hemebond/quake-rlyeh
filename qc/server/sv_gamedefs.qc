#define		CODE_SERVER;

string	world_id;
string	world_version;

float	lastframetime;
float	lastframetime_set;

float	worldtime;
.float	worldtime_reset;
float	RESETTIME_CHEST = 3600;

float	respawntime_ai_miniboss;
float	num_ai_minibosses;

.float	savetime;
.float	playerinfo_initialized;
.float	leavingworld;
.float	exitgame;

// temporary inventory
.float	inventory_bombs;
.float	inventory_potions_health;
.float	inventory_potions_mana;
.string	inventory_string;

.float	blurintensity_start;
.float	blurtime_start;
.float	blurtime;
.float	blur_death_time;

.entity	worlditem;
.float	worlditem_type;
.float	worlditem_variant;
.float	worlditem_stack;
.float	worlditem_time;

//.float	blur_healthblurdecreasetime;
//.float	blur_healthblurdecreasetime_time;

float	DAMAGEPOINTFRAMESPEED = 0.01;

float		MSG_ENTITY = 5;
.float		SendFlags;
.float(entity playerent, float changedflags) SendEntity;

.float		weaponframe_time;
.float		weaponframe_end;
.float		swingtime;
.float		swingtype;
.float		melee_structural_damage;
.float		combat_alerttime;
.float		playingcastsound;
.float		reticleflags;
.float		spell_elements;
.float		spell_speed;
.float		spell_structural_damage;
.float		refiretime;

.entity vwepent;
.float	vwepframe;
.vector	vwepofs;
.entity	beam;
.float	vwepupdatetime;
.float	buttonchat_old;
.float		respawntime;
.float	menus_opened;

.vector	lastframeorigin;
.vector	lastorigin;
.vector	oldangles;
.float	turning;
.float	velent_remove;
.float	chunkspawned;
.vector	chunkposofs;
.float	clientupdateinterval;
.float	clientupdatetime;

.vector	chunkgrouploc;
.entity	inside_tile;
.vector	chunk_topleft;
.float	chance_ai_spawn;
.float	chance_ai_group_spawn;
float	chance_ai_miniboss_spawn;

float	obj_structural_health_prev;

//.float	isworldent;
.float	structural_health;
.float	combatwidth;
.float	roundbboxwidthofs;
.float	chasedelay;
.float	perceptionrange_sight;
.float	perceptionrange_sound;
.float	perceptionrange_spring;
.float	perceptionrate;
.float	investigationrange;
.float	mobility_rate;
.float	mobility_strength;
.float	meleerange;
.float	meleerange_short;
.float	meleerange_min;
.float	rangedrange;
.float	rangedrange_min;
.float	speed_default;
.float	speed_combat;
.float	speed_ranged;
.float(entity ai)	strafe_mov_func;
.float	strafe_mov_onlymelee;
.float	strafespeed;
.float	straferange;
.float	straferange_min;
.float	dodge_rate_min;
.float	dodge_rate_max;
.float	dodge_chance;
.float	jump_speed;
.float	jump_height;
.float	idle_sound_interval;
.float	creep_sound_interval;
.float	pain_chance;
.float	pain_duration;
.float	pain_resistance_time;
.vector	trap_newmaxs;
.float	numbodyparticles;
.float	numdroppeditems_min;
.float	numdroppeditems_max;
	
.float	rangedattack_frequency_min;
.float	rangedattack_frequency_max;
.float	rangedattack_burst_frequency_min;
.float	rangedattack_burst_frequency_max;
.float	rangedattack_burst_shotfrequency;
.float	rangedattack_burst_shotnum_min;
.float	rangedattack_burst_shotnum_max;
.float	rangedattack_time;
.float	rangedattack_burst_time;
.float	rangedattack_burst_starttime;
.float	rangedattack_burst_count;

.void(entity ai, float longattack, float attacknum)	meleeattack_func;
.void(entity ai, float attacknum)	rangedattack_func;

.float	sight_nomove;
.float	sight_time;
.float	framegroup_move_start_dur;

.float	hasdmgpoints;
.float	nextdmgtime;
.float	dmgpoint_index[3];
.string	dmgpoint_soundname[3];
.float	dmgpoint_dmg[3];
.float	dmgpoint_structdmg[3];
.float	dmgpoint_force[3];
.float	dmgpoint_starttime[3];
.float	dmgpoint_endtime[3];
.vector	dmgpoint_dmgpos_old[3];
.vector	dmgpoint_dmgpos_base_old[3];
.entity dmgpoint_lastenthit[3];

.vector	startorigin;
.float	idle_sound_time;
.float	creep_sound_time;
//.float	attackfinish_time;
.float	pain_time;
.float	watchforenemies_time;
//.float	combatnavigation_time;
.float	navigation_time;
.float	alert_time;
.float	combat_time;
.float	attackrepeat_count;
.vector	nav_destination;
.vector	nav_destination_waypoint;
.float	waypointstarttime;
.vector	hunted_waypoint;
.float	huntstarttime;
.float	lasthuntdir;
.float	continuehuntnavpoint;
.float	strafedir;
.float	strafe_time;
.float	jump_time;
.float	dodge_time;
.float	animend_time;
.float	bonegroup1_animend_time;
.float	death_time;
.entity	enemy_lastattacked;
.float	ai_bouncetime;
.float	iscontainer;
.float	liddiffofs;
.float	playerruntime;
.float	playerwalktime;
.float	initial_vlen;
.vector	spellvelocity;
.float	melee_alt;
.float	ranged_alt;
.float	risen;
.float	resethometime;

.float	jump_state;
.float	jumpelevation;
.float	jumpdist;
.float	trytododge;
float	updatenavorder;
entity	navai;
float	navtime;
entity	walkai;
float	walktime;
.float	walkmovevellen;
.float ainum;
float numai;
.vector	lastwalkmoveorigin;
.float	iswalkmoving;
.vector	subvelnextframe;
.float	walkmovetime;
.vector	walkmovevel;
.float	walkmovedist;
.float	istossed;
float	sharedtracetime;
entity	pingai;
.float	lastsolid;
.float	lastmovetype;
.entity	nextenemy;
.entity	forksource;
float	totaldebris;
float	totalaikills;

float	MAXDAMAGEPOINTS	= 2;

.float	aiflags;
float	AIFL_HUNTER			= 1;
float	AIFL_MINIBOSS		= 2;
float	AIFL_TELEKINESIS	= 4;

.float	think_state;
float	THINK_STATE_IDLE			= 0;
float	THINK_STATE_MOVING			= 1;
float	THINK_STATE_MOVEMENT_COMBAT	= 2;
float	THINK_STATE_COMBAT			= 4;
float	THINK_STATE_COMBAT_RANGED	= 8;
float	THINK_STATE_ATTACK			= 16;
float	THINK_STATE_STRAFE			= 32;
float	THINK_STATE_DODGE			= 64;
float	THINK_STATE_STUCK			= 128;
float	THINK_STATE_SIGHT			= 256;
float	THINK_STATE_TRAP			= 512;
float	THINK_STATE_SPRING			= 1024;
float	THINK_STATE_WAYPOINT		= 2048;
float	THINK_STATE_TURNING			= 4096;
float	THINK_STATE_HUNTING			= 8192;
float	THINK_STATE_JUMP				= 16384;

.float	sortstate;
.float	sortstate_prev;
float		SORTSTATE_JUMP		= 1;

.float	caninteract;
.float	caninteracttime;
.float	inventoryspawntime;
.float touchtime;
.entity	droppedby;
entity	item_user;
.entity	user;
.entity	containerobj;
.void()	usefunc;
.string(entity e) savefunc;
.void(entity toucher)	touch_sub;
.void()	structdmgfunc;
.void(entity ai, vector forceorg, vector dmgvel)	gibfunc;

void SpawnPlayer();
void SetInitialPlayerStats();
void SetAnimation(entity e, float startframe, float endframe, float looping, float persistent);
//void UpdateFrameGroup(entity e, float fgnum, float looping, float persistent, float altframegroupdur);
//void UpdateFrameGroup2(entity e, float fgnum_upper, float fgnum_lower, float looping_upper, float looping_lower, float persistent_upper, float persistent_lower);
void ManageChunksForPlayer();
void Kill_Wall();
void SpawnCurrentTile(entity chunk);
vector GetRoomOriginForLoc(vector loc);
//void SpawnThrownFireball(entity e, string tagname, float releasedelay);
entity CastSpell(entity attacker, entity sourceent, entity forkfroment, string tagname, float releasedelay, float fork, float controlmode, float spellelements, float intensity, float numforks, string subrunestring)
void ExplosionDamage(entity sourceent, entity attacker, float dmg, float struct_dmg, float rad);
float SendTossedObject(entity viewer, float sendflags);
float SendObject(entity viewer, float sendflags);
void SetDamagePoint(entity e, string dmg_tag, string soundname, float dmg, float structdmg, float force, float starttime, float endtime);
entity SpawnItem(entity e);
entity SpawnAI(entity e, void() spawn_func);
void Chest_Use();
void Lid_Blocked();
void Lid_Touch();
void UseParent();
string SaveChest(entity e);
string SaveItem(entity e);
string SaveDoor(entity e);
void AlertAI_Sound(vector org, float rad, float distbuffer, float isaisound);
void SetSpellsAsNonSolid(entity e);
void SetSpellsAsSolid(entity e);
void RemoveAIFromThinkOrderChains(entity ai);
void HandleChunks(vector cgloc, float mark);
void AI_Think(entity ai);
void ManageDamagePointsForEnt(entity e);
void BodyParticleThink(entity p);
void CastSpellFromRuneString(entity caster, entity sourceent, entity forkfroment, string runestring, float intensity);

// WEAPONS
void TossGrenade(vector tossvel);