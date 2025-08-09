string	gib1_model	= "progs/gib1.mdl";
string	gib2_model	= "progs/gib2.mdl";
string	gib3_model	= "progs/gib3.mdl";

void Precache_Assets_Gibs() =
{
	precache_model(gib1_model);
	precache_model(gib2_model);
	precache_model(gib3_model);
}
	

float	AI_DOG								= 1;							// ai variant
float	AI_DOG_BASE						= 1;
float AI_DOG_HELLHOUND			= 2;

//float	AI_ELEMENTAL						= 2;
//float	AI_ELEMENTAL_PAIN						= 1;

float	numaitypes = 1;

string	dog_model = "progs/dog.mdl";
string	dog_gib_head_model = "progs/h_dog.mdl";

string	ai_dog_idle1_sound = "dog/idle.wav";
string	ai_dog_sight1_sound = "dog/dsight.wav";
string	ai_dog_bite_sound = "dog/dattack1.wav";
string	ai_dog_pain_sound = "dog/dpain1.wav";
string	ai_dog_death_sound = "dog/ddeath.wav";
//string	ai_skeleton_footstep1_sound = "sounds/enemies/skeleton/skel_footstep01.wav";
//string	ai_skeleton_footstep2_sound = "sounds/enemies/skeleton/skel_footstep02.wav";

#ifdef CODE_CLIENT
float	PEF_DOG_GIB;
float	PEF_ELECTRIC_GREEN_AURA;
float	PEF_FLAME_AURA;
float	PEF_BURNING_ALIVE_FLAME;
float	PEF_BURNING_ALIVE_SPARK;
float	PEF_BURNING_ALIVE_ASH;
float	PEF_BURNING_ALIVE_SMOKE;
float	PEF_ELEMENTAL_DEATH = -10;
float	PEF_PAIN_ELEMENTAL_DEATH;
float	PEF_PAIN_ELEMENTAL_DEATH_END;
#endif

void Precache_Assets_Dog() =
{
	precache_model(dog_model);
	precache_model(dog_gib_head_model);
	precache_sound(ai_dog_idle1_sound);
	precache_sound(ai_dog_sight1_sound);
	precache_sound(ai_dog_bite_sound);	
	precache_sound(ai_dog_pain_sound);
	precache_sound(ai_dog_death_sound);
	
	#ifdef CODE_CLIENT
	PEF_DOG_GIB = particleeffectnum("PEF_DOG_GIB");
	PEF_ELECTRIC_GREEN_AURA = particleeffectnum("PEF_ELECTRIC_GREEN_AURA");
	PEF_FLAME_AURA = particleeffectnum("PEF_FLAME_AURA");
	PEF_BURNING_ALIVE_FLAME = particleeffectnum("PEF_BURNING_ALIVE_FLAME");
	PEF_BURNING_ALIVE_SPARK = particleeffectnum("PEF_BURNING_ALIVE_SPARK");
	PEF_BURNING_ALIVE_ASH = particleeffectnum("PEF_BURNING_ALIVE_ASH");
	PEF_BURNING_ALIVE_SMOKE = particleeffectnum("PEF_BURNING_ALIVE_SMOKE");
	PEF_PAIN_ELEMENTAL_DEATH = particleeffectnum("PEF_PAIN_ELEMENTAL_DEATH");	
	PEF_PAIN_ELEMENTAL_DEATH_END = particleeffectnum("PEF_PAIN_ELEMENTAL_DEATH_END");	
	#endif
}

#ifdef CODE_SERVER
float Imp_Strafe(entity ai) =
{
	local float movspeed, fg_strafe, fg_strafe_final;

	if(!ai.strafe_time)
	{
		ai.jump_time = time+0.3;
		ai.strafe_time = ai.jump_time;
	}
		
	if(ai.jump_time)	
		ai.ideal_yaw = ai.ideal_yaw+ai.strafedir*-65;
		
	if(ai.jump_time)
	if(time < ai.jump_time)
		movspeed = ai.speed_combat;

	if(time >= ai.animend_time)
	{
		if(ai.strafedir == 1)
		{
			fg_strafe = ai.framegroup_strafe_left_x;
			fg_strafe_final = ai.framegroup_strafe_left_y;
		}
		else
		if(ai.strafedir == -1)
		{
			fg_strafe = ai.framegroup_strafe_right_x;
			fg_strafe_final = ai.framegroup_strafe_right_y;
		}
				
//		UpdateFrameGroup(ai, fg_strafe, FALSE, TRUE, 0);
		SetAnimation(ai, fg_strafe, fg_strafe_final, FALSE, TRUE);
	}	
		
	return movspeed;
}

/*float Skeleton_Strafe(entity ai) =
{
	local float movspeed, fg_strafe, fg_strafe_final;
	local vector ang;
	
	if((ai.think_state & THINK_STATE_DODGE) && !(!ai.strafe_time && time < ai.animend_time))
	{
		movspeed = 400;//ai.speed_alt;

		if(time >= ai.animend_time)
		{
			if(ai.strafedir == 1)
			{
				fg_strafe = ai.framegroup_strafe_left_x;
				fg_strafe_final = ai.framegroup_strafe_left_y;
			}
			else
			if(ai.strafedir == -1)
			{
				fg_strafe = ai.framegroup_strafe_right_x;
				fg_strafe_final = ai.framegroup_strafe_right_y;
			}
			
		//	UpdateFrameGroup(ai, fg_strafe, FALSE, TRUE, 0);
			SetAnimation(ai, fg_strafe, fg_strafe_final, FALSE, TRUE);
		}

		if(!ai.strafe_time)
			ai.strafe_time = time+0.6;//frameduration(ai.modelindex, fg_strafe);
	}
	else
		movspeed = ai.speed_combat;
		
	return movspeed;
}

void Skeleton_Melee(entity ai, float longattack, float attacknum) =
{
	if(!longattack)
	{
		if(attacknum == 0)
			SetDamagePoint(ai, "hand.R", ai_skeleton_claw_sound, 8, 0, 15, 14/30, 19/30);
		else
		if(attacknum == 1)
			SetDamagePoint(ai, "hand.L", ai_skeleton_punch_sound, 8, 0, 15, 13/30, 20/30);
	}
	else
	if(attacknum == 0)
		SetDamagePoint(ai, "hand.R", ai_skeleton_claw_sound, 12, 0, 30, 16/30, 19/30);
	else
	if(attacknum == 1)
		SetDamagePoint(ai, "hand.L", ai_skeleton_punch_sound, 12, 0, 30, 14/30, 18.5/30);		
}

void Skeleton_WeaponMelee(entity ai, float longattack, float attacknum) =
{
	if(attacknum == 1)
		SetDamagePoint(ai.weaponent, "tag_blade_tip", "", 20, 0, 15, 16/30, 23/30);
	else
	if(attacknum == 2)
		SetDamagePoint(ai.weaponent, "tag_blade_tip", "", 20, 0, 15, 12/30, 20/30);	
	else	
	if(longattack)
		SetDamagePoint(ai, "hand.L", ai_skeleton_punch_sound, 8, 0, 15, 13/30, 20/30);	
	else
		SetDamagePoint(ai, "hand.L", ai_skeleton_punch_sound, 12, 0, 30, 14/30, 18.5/30);		
}*/

void Dog_Strafe(entity ai) = {}

void Dog_Melee(entity ai, float longattack, float attacknum) = {}

void Dog_Ranged(entity ai, float attacknum) =	{	CastSpell(ai, ai, world, "", 17/30, 0, ai.spell_control, ai.spell_elements, ai.spell_intensity, 1, "");		}

void SpawnGib(entity e, string tagname, string mdlname, void(entity a, float b) gibeventfunc, vector gib_mins, vector gib_maxs, vector forceorg, vector dmgvel, float yawadd, float giborg_jitter, float gibscale) =
{
	local float tagindex;
	local vector giborg, vel, ofs;
	local entity gib;
	
	tagindex = gettagindex(e, tagname);
	giborg = gettaginfo(e, tagindex);
	
	if(giborg_jitter)
	{
		ofs = randomvec()*(giborg_jitter*0.5+random()*giborg_jitter*0.5);
		ofs_z = 0;
		giborg = giborg + ofs;
	}
	
	giborg_z = max(e.origin_z+1, giborg_z);
	
	vel = (normalize(giborg-forceorg)+normalize(dmgvel)+randomvec()*0.25)*vlen(dmgvel)*0.5;
	
	if(vel_z < 0)
		vel_z = vel_z*-1;
		
	if(vel_z < 100)
		vel_z = 100+random()*100;
	
	tracebox(EntCenter(e)+'0 0 1'*-gib_mins_z, gib_mins, gib_maxs, giborg, FALSE, e);
	giborg = trace_endpos;
	
	gib = spawn();
	gib.class = CLASS_GIB;
	setmodel(gib, mdlname);
	setsize(gib, gib_mins, gib_maxs);
	gib.movetype = MOVETYPE_BOUNCE;
	gib.solid = SOLID_BBOX;
	setorigin(gib, giborg);
	gib.angles_y = e.angles_y+yawadd;
	gib.velocity = vel;
	gib.avelocity_y = 150 - random()*300;
	gib.eventfunc = gibeventfunc;
	gib.colormod = e.colormod;
	gib.scale = gibscale;
//	gib.nextthink = time+10;
//	gib.think = Remove_self;
	
	gib.SendEntity = SendTossedObject;
	VelocityChain_Add(gib);	
	gib.velent_remove = TRUE;
}

void HeadGib_Event(entity e, float eventid) =
{
	switch(eventid)
	{
//		case EVENT_BOUNCE:		event_sound_name = ai_bonegib_impact_sound;		event_sound_ofs = '0 0 0';		event_sound_radius = 500;	break;	
	}
}

void Dog_Break(entity ai, vector forceorg, vector dmgvel, float gibscale) =
{
	SpawnGib(ai, "",		dog_gib_head_model,	HeadGib_Event,	'-6 -6 0',		'6 6 6',	forceorg, dmgvel, 0, 0, gibscale);
	SpawnGib(ai, "",		gib1_model,	HeadGib_Event,	'-3 -3 0',		'3 3 4',	forceorg, dmgvel, 0, 12, gibscale);
	SpawnGib(ai, "",		gib2_model,	HeadGib_Event,	'-3 -3 0',		'3 3 2',	forceorg, dmgvel, 165, 12, gibscale);	
	SpawnGib(ai, "",		gib2_model,	HeadGib_Event,	'-3 -3 0',		'3 3 2',	forceorg, dmgvel, -15, 12, gibscale);
	SpawnGib(ai, "",		gib3_model,	HeadGib_Event,	'-3 -3 0',		'3 3 2',	forceorg, dmgvel, 0, 0, gibscale);	
	SpawnGib(ai, "",		gib3_model,	HeadGib_Event,	'-3 -3 0',		'3 3 3',	forceorg, dmgvel, 0, 0, gibscale);	
	SpawnGib(ai, "",		gib3_model,	HeadGib_Event,	'-3 -3 0',		'3 3 5',	forceorg, dmgvel, 0, 0, gibscale);	
}

void Dog_Gib(entity ai,  vector forceorg, vector dmgvel) =			{	Dog_Break(ai, forceorg, dmgvel, 0);	}
void Dog_Large_Gib(entity ai,  vector forceorg, vector dmgvel) =	{	Dog_Break(ai, forceorg, dmgvel, 1.2);	}

#endif

void Dog_Event(entity e, float eventid) =
{
	local vector ang;
	local float r;
//	if(e.variant == AI_IMP)
//	{
		switch(eventid)
		{
			case EVENT_IDLE:	event_sound_name = ai_dog_idle1_sound;	event_sound_ofs = '0 0 60';		break;
		/*		r = max(1, ceil(random()*2));
				if(r == 1)	event_sound_name = ai_skeleton_idle1_sound;
				else
				if(r == 2)	event_sound_name = ai_skeleton_idle2_sound;
				event_sound_ofs = '0 0 60';
				break;*/
				
			case EVENT_SIGHT:				event_sound_name = ai_dog_sight1_sound;			event_sound_ofs = '0 0 60';			event_sound_radius = 2048;			break;

			case EVENT_PAIN:
				event_sound_name = ai_dog_pain_sound;
				event_sound_ofs = '0 0 60';
				event_sound_radius = 1024;
				break;
				
	//		case EVENT_MELEE_ATTACK_INITIAL:	event_sound_name = ai_skeleton_melee_attack1_sound;		event_sound_ofs = '0 0 60';		event_sound_radius = 1256;	break;
				
		/*	case EVENT_MELEE_ATTACK:
				r = max(1, ceil(random()*2));
				if(r == 1)
					event_sound_name = ai_skeleton_melee_attack1_sound;
				else
				if(r == 2)
					event_sound_name = ai_skeleton_sight2_sound;
				event_sound_ofs = '0 0 60';
				break;	*/	
				
	//		case EVENT_MELEE_MISS:			event_sound_name = ai_skeleton_melee_miss_sound;	event_sound_ofs = '0 0 40';						break;	
			case EVENT_DEATH:
				event_sound_name = ai_dog_death_sound;
				event_sound_ofs = '0 0 50';
				e.skin = 1;
				event_sound_radius = 0;
				#ifdef CODE_CLIENT
				e.(particle_effects[0]) = 0;
				e.(particle_effects[1]) = 0;
				e.(particle_effects[2]) = 0;
				e.(particle_effects[3]) = 0;
				e.(particle_effects[4]) = 0;
				e.light_lev = 0;
				e.light_absofs = '0 0 0';
				e.light_shake = '0 0 0';
				e.light_shake_interval = 0;
				e.color = '0 0 0';
				e.pflags = 0;	
				EffectChain_Remove(e);	
				#endif
				break;
		}
//	}
}

void AISpawn_Dog() =
{
//	BASIC ENTITY SETUP	
	setmodel(self, dog_model);		
	setsize(self, '-32 -32 -24', '32 32 32');
	self.eventfunc = Dog_Event;
	
//	FRAMEGROUPS
	self.framegroup_idle = '0 0 0';//0;				// idle
	self.framegroup_sight = '0 0 0';//1;				// spotting an enemy
//	self.framegroup_move_start = '0 0 0';//4;
	self.framegroup_move_default = '0 0 0';//5;		// walk
	self.framegroup_move_combat = '0 0 0';//6;		// walk (combat)
	self.framegroup_move_run = '0 0 0';//23;
	self.numframegroups_pain = 2;
	self.(framegroup_pain[0]) = '0 0 0';//13;				// pain
	self.(framegroup_pain[1]) = '0 0 0';//14;				// pain
//	self.(framegroup_pain[2]) = 15;				// pain
	self.numframegroups_death = 1;
	self.(framegroup_death[0]) = '0 0 0';//16;
	self.framegroup_strafe_left = '0 0 0';//12;		// jump/evade left
	self.framegroup_strafe_right = '0 0 0';//11;		// jump/evade right
	self.numframegroups_attack_melee_short = 2;		// number of melee attack anims
	self.(framegroup_attack_melee_short[0]) = '0 0 0';//7;		// melee attack 1
	self.(framegroup_attack_melee_short[1]) = '0 0 0';//9;		// melee attack 2
	self.numframegroups_attack_melee = 2;		// number of melee attack anims
	self.(framegroup_attack_melee[0]) = '0 0 0';//8;		// melee attack 1
	self.(framegroup_attack_melee[1]) = '0 0 0';//10;		// melee attack 2	
	self.framegroup_jump_start = '0 0 0';//20;
	self.framegroup_jump_mid = '0 0 0';//21;
	self.framegroup_jump_end = '0 0 0';//22;	
	
	#ifdef CODE_SERVER
	self.movetype = MOVETYPE_STEP;			// Avoid MOVETYPE_WALK! MOVETYPE_STEP is much faster when walking/standing on SOLID_BSP entities.	
	self.fleshtype = FLESHTYPE_FLESH;
	self.sight_nomove = TRUE;
//	self.framegroup_move_start_dur = frameduration(self.modelindex, self.framegroup_move_start);
	self.idle_sound_interval = 6;							// maximum interval between idle sound plays
//	self.creep_sound_interval = 9;
	
//	STATS
	self.type = AI_DOG;								// ai type
	self.variant = AI_DOG_BASE;					// ai variant
	self.health = 50;					// ai physical health
	self.structural_health = 0;			// structural damage (only for heavily armored units; bombs inflict 1 structural damage)
	self.perceptionrange_sight = 650;			// range at which ai can spot targets
	self.perceptionrange_sound = 1;
	self.perceptionrate = 0.2;				// default tick rate at which ai will try to perform attacks
	self.investigationrange = 350;
	self.meleerange = 50;					// maximum range for ai to be from target to perform a melee attack
	self.meleerange_short = 28;
	self.meleerange_min = 16;
	self.meleeattack_func = Dog_Melee;		// function to call when performing melee attacks
	self.speed_default = 90;				// movement speed for walking anim
	self.speed_combat = 180;					// movement speed for combat movement anim
	self.mobility_rate = 0.2;				// tick rate for navigation calculation
	self.mobility_strength = 900;			// distance in velocity that can be corrected per second (strength against inertia)
	self.strafespeed = 0.5;				// percent of movement that is not forward that can be applied during strafing
	self.straferange = 512;				// maximum range from an obstacle at which ai will try to strafe to get around
	self.straferange_min = 200;			// minimum range from ai to target destination at which ai will try to strafe
	self.strafe_mov_onlymelee = TRUE;
	self.strafe_mov_func = Dog_Strafe;		// function to call when ai strafes (sets anims and other effects such as jumping)
	self.dodge_rate_min = 0.5;
	self.dodge_rate_max = 0.8;
	self.dodge_chance = 0.4;				// the percent change ai will try to doge/strafe when you begin a swing directly facing that ai (x axis of trace is based on player model not player view)
	self.jump_speed = 800;					// forward velocity when jumping
	self.jump_height = 150;	
	self.yaw_speed = 4;					// turn speed
	self.pain_chance = 0.3;												// percent chance ai will play a pain animation when damaged
	self.pain_duration = 6*(1/10);// frameduration(self.modelindex, self.framegroup_pain);	// duration ai becomes stunned during a pain animation
	self.pain_resistance_time = 0.2;										// minumum duration between pain animations
	self.gibfunc = Dog_Gib;
	#endif
	
	#ifdef CODE_CLIENT
	self.gib_effect = PEF_DOG_GIB;
	self.wound_effect = PEF_BLEED;
	#endif
}

/*void AISpawn_Skeleton_Pile() =
{
	AISpawn_Skeleton();
	self.framegroup_trap = '0 0 0';//18;
	self.framegroup_spring = '0 0 0';//17;
	self.variant = AI_SKELETON_PILE;	
	
	#ifdef CODE_SERVER
	self.trap_newmaxs = self.maxs;
	setsize(self, '-10 -10 0', '10 10 8');
	self.perceptionrange_spring = 128;
	#endif
}*/

void AISpawn_Dog_HellHound() =
{
	AISpawn_Dog();
	self.numframegroups_attack_ranged = 1;			// number of ranged attack anims
	self.(framegroup_attack_ranged[0]) = '0 0 0';//8;			// ranged attack (throw)
	
	#ifdef CODE_SERVER
	self.speed_ranged = 0;							// movement speed for ranged attack anim		
	self.rangedattack_burst_shotfrequency = 4;//frameduration(self.modelindex, 8);	// duration between ranged attacks during a burst
	self.rangedattack_func = Dog_Ranged;		// function to call when performing a ranged attack		
	#endif
}

void AISpawn_Dog_HellHound1() =
{
	AISpawn_Dog_HellHound();
	self.variant = AI_DOG_HELLHOUND;	

	self.colormod = '0.9 0.73 0.65';
	
	#ifdef CODE_CLIENT
	self.(particle_effects[0]) = PEF_FLAME_AURA;
/*	self.light_lev = 60;
	self.light_absofs = EntCenter(self)-self.origin;
	self.light_shake = '2 2 2';
	self.light_shake_interval = 0.1;
	self.color = self.colormod*0.2;
	self.pflags = PFLAGS_NOSHADOW | PFLAGS_FULLDYNAMIC;	*/
	EffectChain_Add(self);	
	#endif	
	
	#ifdef CODE_SERVER
	self.health = 75;	
	self.spell_intensity = 2.5;
	self.spell_control = RUNE_CTRL_THROW;
	self.spell_elements = RUNE_ELEMENT_FIRE;
	self.spell_speed = 0.5;
	self.rangedrange = 400;							// maximum range for ai to be from target to attempt a ranged attack
	self.rangedrange_min = 128;
	self.rangedattack_frequency_min = 2;			// minimum amount of time between ranged attacks
	self.rangedattack_frequency_max = 3;			// maximum amount of time between ranged attacks
	self.rangedattack_burst_frequency_min = 10;		// minimum amount of time between ranged burst frenzies
	self.rangedattack_burst_frequency_max = 15;		// maximum amount of time between ranged burst frenzies
	self.rangedattack_burst_shotnum_min = 2;		// minimum number of ranged attacks during a burst
	self.rangedattack_burst_shotnum_max = 3;		// maximum number of ranged attacks during a burst
	#endif
}

/*void AISpawn_Skeleton_Mage_Leader() =
{
	AISpawn_Skeleton_Mage();

	setmodel(self, skeleton_leader_model);		
	setsize(self, '-10 -10 0', '10 10 85');	
	
	#ifdef CODE_SERVER	
	self.health = 150;	
	self.speed_default = 100;			
	self.speed_combat = 230;
	self.meleerange = 62;					// maximum range for ai to be from target to perform a melee attack
	self.meleerange_short = 34;
	self.meleerange_min = 20;	
	self.gibfunc = Skeleton_Tall_Gib;	
	#endif	
}

void AISpawn_Skeleton_Mage_Leader1() =
{
	AISpawn_Skeleton_Mage_Leader();
	self.variant = AI_SKELETON_MAGE_LEADER1;	
	
	self.colormod = '0.78 0.6 0.6';
	
	#ifdef CODE_CLIENT
	self.(particle_effects[0]) = PEF_BURNING_ALIVE_FLAME;
	self.(particle_effects[1]) = PEF_BURNING_ALIVE_SPARK;
	self.(particle_effects[2]) = PEF_BURNING_ALIVE_ASH;
	self.(particle_effects[3]) = PEF_BURNING_ALIVE_SMOKE;	
	self.(particle_effects[4]) = PEF_FLAME_AURA;
	self.light_lev = 60;
	self.light_absofs = EntCenter(self)-self.origin;
//	self.light_shake = '10 10 10';
//	self.light_shake_interval = 0.5;
	self.color = self.colormod*0.5;
	self.pflags = PFLAGS_NOSHADOW | PFLAGS_FULLDYNAMIC;	
	EffectChain_Add(self);	
	#endif	
	
	#ifdef CODE_SERVER	
	self.spell_intensity = 5;
	self.spell_control = RUNE_CTRL_GUIDE;
	self.spell_elements = RUNE_ELEMENT_FIRE;	
	self.spell_speed = 0.2;
	self.rangedrange = 600;							// maximum range for ai to be from target to attempt a ranged attack
	self.rangedrange_min = 128;	
	self.rangedattack_frequency_min = 4;			// minimum amount of time between ranged attacks
	self.rangedattack_frequency_max = 6;			// maximum amount of time between ranged attacks
	self.rangedattack_burst_frequency_min = 10;		// minimum amount of time between ranged burst frenzies
	self.rangedattack_burst_frequency_max = 15;		// maximum amount of time between ranged burst frenzies
	self.rangedattack_burst_shotnum_min = 2;		// minimum number of ranged attacks during a burst
	self.rangedattack_burst_shotnum_max = 4;		// maximum number of ranged attacks during a burst	
	#endif
}

void AISpawn_Skeleton_Mage_Leader2() =
{
	AISpawn_Skeleton_Mage_Leader();
	self.variant = AI_SKELETON_MAGE_LEADER2;	

	self.colormod = '0.53 0.65 0.53';
	
	#ifdef CODE_CLIENT
	self.(particle_effects[0]) = PEF_ELECTRIC_GREEN_AURA;
	self.particle_effects_ofs = EntCenter(self) - self.origin;		
	self.light_lev = 60;
	self.light_absofs = EntCenter(self)-self.origin;
//	self.light_shake = '10 10 10';
//	self.light_shake_interval = 0.5;
	self.color = self.colormod*0.5;
	self.pflags = PFLAGS_NOSHADOW | PFLAGS_FULLDYNAMIC;	
	EffectChain_Add(self);	
	#endif	
	
	#ifdef CODE_SERVER	
	self.spell_intensity = 5;
	self.spell_control = RUNE_CTRL_DIRECT;
	self.spell_elements = RUNE_ELEMENT_FIRE;	
	self.spell_speed = 0.15;
	self.rangedrange = 200;							// maximum range for ai to be from target to attempt a ranged attack
	self.rangedrange_min = 96;	
	self.rangedattack_frequency_min = 5;			// minimum amount of time between ranged attacks
	self.rangedattack_frequency_max = 12;			// maximum amount of time between ranged attacks
	self.rangedattack_burst_frequency_min = 18;		// minimum amount of time between ranged burst frenzies
	self.rangedattack_burst_frequency_max = 26;		// maximum amount of time between ranged burst frenzies
	self.rangedattack_burst_shotnum_min = 3;		// minimum number of ranged attacks during a burst
	self.rangedattack_burst_shotnum_max = 3;		// maximum number of ranged attacks during a burst	
	#endif
}*/

/*
#ifdef CODE_SERVER
void Elemental_Gib(entity ai,  vector forceorg, vector dmgvel) =
{
	local entity eobj, nexte;

}
#endif

#ifdef CODE_CLIENT
void Elemental_Gib(entity ai) =
{
	local entity e, eobj, nexte;
	local float count;
	
	for(count = 0; count < 7; count+=1)
	{
		e = spawn();
		e.spawntime = time;
		
		e.deatheffect = ai.deatheffect;
		e.deatheffect_end = ai.deatheffect_end;
		e.(particle_effects[0]) = PEF_ELEMENTAL_DEATH;
		e.origin = ai.origin+'0 0 4'+'0 0 8'*random();
	
		if(count == 0)
			e.head = true;
	
		if(count < 3)
		{
			e.light_lev = 120;
//			e.light_falloff = 260/5;
		//	e.light_absofs = '0 0 4';
			e.light_shake = '20 20 3';
		//	e.light_shake_interval = 0.1;
			e.color = '0.3 0 0';
			e.pflags = PFLAGS_FULLDYNAMIC;
		}			
		EffectChain_Add(e);	
	}
	
	Remove(ai);
}
#endif

void AISpawn_Elemental_Pain() =
{
	AISpawn_Skeleton_Mage();

	self.type = AI_ELEMENTAL;
	self.variant = AI_ELEMENTAL_PAIN;	
//	self.entscale = 1.2;
	self.bodyflags = BFL_INVISIBLE | BFL_NONSOLID | BFL_ALWAYSGIB;
	self.bodyparticletype = BODYPARTICLE_PAIN;
	
	self.framegroup_idle = '0 0 0';//24;

	self.numframegroups_attack_melee_short = 3;		// number of melee attack anims
	self.(framegroup_attack_melee_short[0]) = '0 0 0';//9;		// melee attack 1
	self.(framegroup_attack_melee_short[1]) = '0 0 0';//25;		// melee attack 1
	self.(framegroup_attack_melee_short[2]) = '0 0 0';//26;		// melee attack 2	
	self.numframegroups_attack_melee = 3;		// number of melee attack anims
	self.(framegroup_attack_melee[0]) = '0 0 0';//10;		// melee attack 1
	self.(framegroup_attack_melee[1]) = '0 0 0';//25;		// melee attack 1
	self.(framegroup_attack_melee[2]) = '0 0 0';//26;		// melee attack 2	
	self.(framegroup_attack_ranged[0]) = '0 0 0';//10;	
	
	#ifdef CODE_SERVER
	self.health = 2000;
	self.numbodyparticles = 13;
//	self.speed_default = 100;			
//	self.speed_combat = 230;
	self.numdroppeditems_min = 5;
	self.numdroppeditems_max = 7;
	
	self.aiflags = self.aiflags | AIFL_HUNTER | AIFL_MINIBOSS | AIFL_TELEKINESIS;
	
	self.perceptionrange_sight = 850;			// range at which ai can spot targets
	self.perceptionrange_sound = 6.25;
	
	self.meleerange = 54;					// maximum range for ai to be from target to perform a melee attack
	
//	self.gibfunc = Elemental_Gib;		
	self.meleeattack_func = Skeleton_WeaponMelee;		// function to call when performing melee attacks
	self.melee_structural_damage = 1;	
		
	self.spell_intensity = 10;
	self.spell_control = RUNE_CTRL_FLY;
	self.spell_elements = RUNE_ELEMENT_FIRE;	
	self.spell_structural_damage = 9;
	self.spell_speed = 1;
	self.rangedrange = 10000;							// maximum range for ai to be from target to attempt a ranged attack
	self.rangedrange_min = 200;	
	self.rangedattack_frequency_min = 4;			// minimum amount of time between ranged attacks
	self.rangedattack_frequency_max = 8;			// maximum amount of time between ranged attacks
	self.rangedattack_burst_frequency_min = 12;		// minimum amount of time between ranged burst frenzies
	self.rangedattack_burst_frequency_max = 18;		// maximum amount of time between ranged burst frenzies
	self.rangedattack_burst_shotnum_min = 3;		// minimum number of ranged attacks during a burst
	self.rangedattack_burst_shotnum_max = 5;		// maximum number of ranged attacks during a burst	
	#endif

	self.gibfunc = Elemental_Gib;	
	AttachWeapon(self, "hand_sword.R");	
	
	#ifdef CODE_CLIENT
		self.deatheffect = PEF_PAIN_ELEMENTAL_DEATH;
		self.deatheffect_end = PEF_PAIN_ELEMENTAL_DEATH_END;
	#endif
}
*/

void GetAIInfo_MiniBoss(float BOSSNUM) =
{
	switch(BOSSNUM)
	{
	//	case 0:		aiinfo_type = AI_ELEMENTAL;		aiinfo_var = AI_ELEMENTAL_PAIN;		aiinfo_spawnchance = 1;			aiinfo_spawnfunc = AISpawn_Elemental_Pain;			break;
	}
}

void GetAIInfo(float TYPE, float VAR) =
{
	if(TYPE == AI_DOG)
	{
		aiinfo_numvariants = 2;
	
		switch(VAR)
		{
			case AI_DOG_BASE:						aiinfo_spawnchance = 1;			aiinfo_spawnfunc = AISpawn_Dog;									break;
			case AI_DOG_HELLHOUND:						aiinfo_spawnchance = 0.15;	aiinfo_spawnfunc = AISpawn_Dog_HellHound1;						break;
		}
	}
/*	else
	if(TYPE == AI_ELEMENTAL)
	{
		aiinfo_numvariants = 1;
	
		switch(VAR)
		{
			case AI_ELEMENTAL_PAIN:						aiinfo_spawnchance = 0;			aiinfo_spawnfunc = AISpawn_Elemental_Pain;						break;		
		}
	}		*/
}

/*void SetupAIVariant(float VAR, void() precache_func, void() spawn_func, float spawn_chance) =
{
	precache_func();
	spawnfunc_ai[VAR-1] = spawn_func;	
//	#ifdef CODE_SERVER
		spawnchance_ai[VAR-1] = spawn_chance;
//	#endif
	ai_numvariants+=1;
}*/

void Prepare_Assets_AI() =
{
/*	SetupAIVariant(AI_SKELETON, Precache_Assets_Skeleton, AISpawn_Skeleton, 1);
	SetupAIVariant(AI_SKELETON_PILE, SUB_Null, AISpawn_Skeleton_Pile, 0.15);
	SetupAIVariant(AI_SKELETON_MAGE, SUB_Null, AISpawn_Skeleton_Mage1, 0.75);
	SetupAIVariant(AI_SKELETON_MAGE_LEADER1, SUB_Null, AISpawn_Skeleton_Mage_Leader1, 0);
	SetupAIVariant(AI_SKELETON_MAGE_LEADER2, SUB_Null, AISpawn_Skeleton_Mage_Leader2, 0);	
	SetupAIVariant(AI_ELEMENTAL_FIRE, SUB_Null, AISpawn_Elemental_Fire, 0);*/
	
	Precache_Assets_Gibs();
	Precache_Assets_Dog();
	
	ai_numvariants = 2;
	ai_numminibossvariants = 0;
}