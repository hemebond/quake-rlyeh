string	sword_hit_stone_sound = "sounds/weapons/swords/sword_strike_stone01.wav";
string	sword_hit_bone_sound = "sounds/weapons/swords/sword_strike_skeleton01.wav";
string	sword_whoosh1_sound = "sounds/weapons/swords/sword_whoosh01.wav";
string	sword_whoosh2_sound = "sounds/weapons/swords/sword_whoosh02.wav";
string	grenade_bounce_sound = "weapons/bounce.wav";
string	grenade_fuse_sound = "sounds/weapons/explosions/bomb_fuse.wav";
string	weapon_empty_sound = "sound/buttons/switch02.wav";

void Prepare_Assets_Weapons() =
{
/*	precache_sound(sword_hit_stone_sound);
	precache_sound(sword_hit_bone_sound);
	precache_sound(sword_whoosh1_sound);
	precache_sound(sword_whoosh2_sound);*/
	precache_sound(grenade_bounce_sound);
	precache_sound(grenade_fuse_sound);
	
	precache_sound(weapon_fire_shotgun_sound);
	precache_sound(weapon_fire_doublebarrelshotgun_sound);
	precache_sound(weapon_fire_nailgun_sound);
	precache_sound(weapon_fire_modifiednailgun_sound);
	precache_sound(weapon_fire_grenadelauncher_sound);
	precache_sound(weapon_fire_rocketlauncher_sound);
	precache_sound(weapon_fire_cellgun_sound);	
	precache_sound(weapon_fire_lightninggun_sound);
	
	precache_sound(weapon_empty_sound);
}

string GetVWepModel(float VAR) =
{
	local string mdl;

	switch(VAR)
	{
		case 0:																				mdl = vwep_fists_model;										break;
		case ITEM_WEAPON_AXE:												mdl = vwep_axe_model;										break;
		case ITEM_WEAPON_SHOTGUN:										mdl = vwep_shotgun_model;								break;
		case ITEM_WEAPON_DOUBLEBARRELSHOTGUN:			mdl = vwep_doublebarrelshotgun_model;			break;
		case ITEM_WEAPON_NAILGUN:										mdl = vwep_nailgun_model;								break;
		case ITEM_WEAPON_MODIFIEDNAILGUN:						mdl = vwep_modifiednailgun_model;					break;
		case ITEM_WEAPON_GRENADELAUNCHER:					mdl = vwep_grenadelauncher_model;				break;
		case ITEM_WEAPON_ROCKETLAUNCHER:						mdl = vwep_rocketlauncher_model;					break;
		case ITEM_WEAPON_CELLGUN:										mdl = vwep_cellgun_model;								break;
		case ITEM_WEAPON_LIGHTNINGGUN:							mdl = vwep_lightninggun_model;						break;		
	}

	return mdl;
}

string GetWeaponSound(float VAR) =
{
	local string snd;

	switch(VAR)
	{
		case ITEM_WEAPON_AXE:												snd = "";															break;
		case ITEM_WEAPON_SHOTGUN:										snd = weapon_fire_shotgun_sound;								break;
		case ITEM_WEAPON_DOUBLEBARRELSHOTGUN:			snd = weapon_fire_doublebarrelshotgun_sound;			break;
		case ITEM_WEAPON_NAILGUN:										snd = weapon_fire_nailgun_sound;								break;
		case ITEM_WEAPON_MODIFIEDNAILGUN:						snd = weapon_fire_modifiednailgun_sound;					break;
		case ITEM_WEAPON_GRENADELAUNCHER:					snd = weapon_fire_grenadelauncher_sound;				break;
		case ITEM_WEAPON_ROCKETLAUNCHER:						snd = weapon_fire_rocketlauncher_sound;					break;
		case ITEM_WEAPON_CELLGUN:										snd = weapon_fire_cellgun_sound;								break;
		case ITEM_WEAPON_LIGHTNINGGUN:							snd = weapon_fire_lightninggun_sound;						break;		
	}

	return snd;
}

float LoopWeaponSound(float VAR) =
{
	local float loop;
	
	switch(VAR)
	{
		case ITEM_WEAPON_LIGHTNINGGUN:			loop = TRUE;		break;
	}

	return loop;
}

#ifdef CODE_CLIENT
float GetWeaponMuzzleEffect(float VAR) =
{
	local float effectnum;

	switch(VAR)
	{
		case ITEM_WEAPON_AXE:												effectnum = -1;			break;
		case ITEM_WEAPON_SHOTGUN:										effectnum = PEF_MUZZLEFLASH_SHOTGUN;			break;
		case ITEM_WEAPON_DOUBLEBARRELSHOTGUN:			effectnum = PEF_MUZZLEFLASH_SHOTGUN;			break;
		case ITEM_WEAPON_NAILGUN:										effectnum = PEF_MUZZLEFLASH_NAILGUN;			break;
		case ITEM_WEAPON_MODIFIEDNAILGUN:						effectnum = PEF_MUZZLEFLASH_NAILGUN;			break;
		case ITEM_WEAPON_GRENADELAUNCHER:					effectnum = PEF_MUZZLEFLASH_GRENADELAUNCHER;			break;
		case ITEM_WEAPON_ROCKETLAUNCHER:						effectnum = PEF_MUZZLEFLASH_GRENADELAUNCHER;			break;
		case ITEM_WEAPON_CELLGUN:										effectnum = PEF_MUZZLEFLASH_CELLGUN;			break;
		case ITEM_WEAPON_LIGHTNINGGUN:							effectnum = PEF_MUZZLEFLASH_LIGHTNINGGUN;			break;
	}

	return effectnum;
}
#endif

vector GetMuzzlePosition(entity e, float wepvar) =
{
	local vector pos;
	local float unfinishedanim;
	
	if(!wepvar || wepvar == ITEM_WEAPON_AXE)
		return e.origin+e.view_ofs;
	
	#ifdef CODE_CLIENT
	if(e == player_ent && !chase_active)
	{
		makevectors(input_angles);
		if(vwepent.frame2 > 0)
			unfinishedanim = TRUE;
	#endif

	#ifdef CODE_SERVER
		makevectors(e.v_angle);
		vector player_vieworg = e.origin+e.view_ofs;
	#endif
	
		pos = player_vieworg + v_forward*28 + v_right*5 + v_up*-10;
		
		if(wepvar == ITEM_WEAPON_SHOTGUN && unfinishedanim) // move back and up during rapid fire
		{
			pos += v_forward*-3 + v_up*2;
		}
		else
		if(wepvar == ITEM_WEAPON_DOUBLEBARRELSHOTGUN)
		{
			pos += v_forward*-10+v_up*1;	
		
			if(unfinishedanim)
				pos += v_forward*-1;
		}
		else
		if(wepvar == ITEM_WEAPON_NAILGUN)
		{
			#ifdef CODE_CLIENT
			if(vwepent.frame2 == 0 || vwepent.frame2 == 2)
				pos += v_right*-4;
			else
				pos += v_right*4;
			#endif
			
			pos += v_forward*6 + v_up*-4;
		}
		else
		if(wepvar == ITEM_WEAPON_MODIFIEDNAILGUN)
			pos += v_forward*8 + v_up*-2;			
		else
		if(wepvar == ITEM_WEAPON_CELLGUN)
			pos += v_up*-4;
		if(wepvar == ITEM_WEAPON_ROCKETLAUNCHER)
			pos += v_forward*12 + v_up*-6;
			
	#ifdef CODE_CLIENT
	}
	else
	{
		makevectors(e.angles);
		pos = e.origin + e.view_ofs + v_forward*16 + v_right*10 + v_up*-10;
	}
	#endif
	
	return pos;
}

void Sword_Event(entity e, float eventid) =
{
	local float r;

	switch(eventid)
	{
	//	case EVENT_HIT_FLESH:		event_sound_name = sword_hit_flesh;
		case EVENT_HIT_STONE:	event_sound_name = sword_hit_stone_sound;	event_sound_ofs = '0 0 0';	event_sound_radius = 800;	break;	
		case EVENT_HIT_BONE:	event_sound_name = sword_hit_bone_sound;	event_sound_ofs = '0 0 0';	event_sound_radius = 400;	break;		
		case EVENT_MELEE_MISS:
			r = max(1, ceil(random()*2));
			if(r == 1)	event_sound_name = sword_whoosh1_sound;
			else
			if(r == 2)	event_sound_name = sword_whoosh2_sound;
			event_sound_ofs = '0 0 0';
			break;
	}
}

void Grenade_Event(entity e, float eventid) =
{
	switch(eventid)
	{
		case EVENT_BOUNCE:		event_sound_name = grenade_bounce_sound;		event_sound_ofs = '0 0 0';	event_sound_radius = 600;	break;	
	}
}


void AttachWeapon(entity e, string tagname) =
{
	if(e.weaponent)
		return;

	e.weaponent = spawn();
	e.weaponent.class = CLASS_WEAPON;
	e.weaponent.weaponclass = WEAPON_SWORD;
	e.weaponent.parent = e;
//	setmodel(e.weaponent, weapon_sword_model);
//	e.weaponent.skeletonindex = skel_create(e.weaponent.modelindex);
	
//	tagindex = gettagindex(self.vwepent, "sword_socket");
	setattachment(e.weaponent, e, tagname);
//	e.weaponent.angles_x = -90;
	#ifdef CODE_SERVER
	e.weaponent.eventfunc = Sword_Event;
	#endif
	
//	skel_build(e.weaponent.skeletonindex, e.weaponent, e.weaponent.modelindex, 0, 1, 100000);	
	ObjChain_Add(e, e.weaponent);
}