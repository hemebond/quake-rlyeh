string	player_footstep_stone1_sound = "sound/footsteps/footstep_stone_1.wav";
string	player_footstep_stone2_sound = "sound/footsteps/footstep_stone_2.wav";
string	player_footstep_dirt1_sound = "sound/footsteps/footstep_dirt_1.wav";
string	player_footstep_dirt2_sound = "sound/footsteps/footstep_dirt_2.wav";
string	player_attack_grunt_sound = "sound/null.wav";
string	player_heartbeat_slow1_sound = "sound/null.wav";
string	player_heartbeat_slow2_sound = "sound/null.wav";
string	player_heartbeat_fast1_sound = "sound/null.wav";
string	player_heartbeat_fast2_sound = "sound/null.wav";
string	player_pain1_sound = "sound/null.wav";
string	player_pain2_sound = "sound/null.wav";
string	player_pain3_sound = "sound/null.wav";
string	player_death1_sound = "sound/null.wav";
string	player_death2_sound = "sound/null.wav";

void Prepare_Assets_Player() =
{
	precache_sound(player_footstep_stone1_sound);
	precache_sound(player_footstep_stone2_sound);
	precache_sound(player_footstep_dirt1_sound);
	precache_sound(player_footstep_dirt2_sound);		
	precache_sound(player_attack_grunt_sound);
	precache_sound(player_heartbeat_slow1_sound);
	precache_sound(player_heartbeat_slow2_sound);	
	precache_sound(player_heartbeat_fast1_sound);
	precache_sound(player_heartbeat_fast2_sound);	
	precache_sound(player_pain1_sound);
	precache_sound(player_pain2_sound);
	precache_sound(player_pain3_sound);
	precache_sound(player_death1_sound);
	precache_sound(player_death2_sound);	
}

.float	firesoundtime;
void Player_Event(entity e, float eventid) =
{
	local float r;

	switch(eventid)
	{
		case EVENT_MELEE_ATTACK:
			event_sound_name = player_attack_grunt_sound;			
			event_sound_ofs = e.view_ofs;
			event_sound_radius = 800;
			break;	

		case EVENT_FIRE_WEAPON:
			event_sound_name = GetWeaponSound(e.weapon);			
			event_sound_ofs = e.view_ofs;
			event_sound_radius = 800;
			event_sound_entchan = CHAN_WEAPON;
			
			if(LoopWeaponSound(e.weapon))
			if(!e.firesoundtime)
			{
				float sounddur = soundlength(event_sound_name)+0.2;
				e.firesoundtime = time + sounddur;
			}
			else
			if(time <= e.firesoundtime + sounddur)
				event_sound_name = "";
			else
				e.firesoundtime = 0;

			#ifdef CODE_CLIENT
		//	Effect_MuzzleFlash(e, e.weapon);
			#endif
			
			break;	
			
		case EVENT_PAIN:
			r = max(1, ceil(random()*3));
			if(r == 1)	event_sound_name = player_pain1_sound;
			else
			if(r == 2)	event_sound_name = player_pain2_sound;
			else
			if(r == 3)	event_sound_name = player_pain3_sound;			
			event_sound_ofs = e.view_ofs;
			event_sound_radius = 1256;
			break;
		
		case EVENT_DEATH:
			r = max(1, ceil(random()*2));
			if(r == 1)	event_sound_name = player_death1_sound;
			else
			if(r == 2)	event_sound_name = player_death2_sound;		
			event_sound_ofs = e.view_ofs;
			event_sound_radius = 1000;
			break;		
	}
}

void SetPlayerInfo() =
{
	self.class = CLASS_PLAYER;

	#ifdef CODE_SERVER
	self.pain_chance = 0.5;
	#endif
	
	self.skin = 2;
	self.view_ofs = '0 0 22';
	
	self.eventfunc = Player_Event;
//	self.gibfunc = Skeleton_Gib;
		
	self.framegroup_idle = '17 28 0';				//0;				// idle
	self.framegroup_idle_sword = '17 28 0';	//24;
//	self.framegroup_move_start = 4;
	self.framegroup_move_default = '0 5 0';	//5;				// walk
	self.framegroup_move_run = '0 5 0';		//23;
	self.numframegroups_pain = 1;				//2;
	self.(framegroup_pain[0]) = '29 35 0';		//13;				// pain
//	self.(framegroup_pain[1]) =  '0 0 0';			//14;				// pain
	self.numframegroups_death = 1;
	self.(framegroup_death[0]) = '42 50 0';	//16;
//	self.framegroup_strafe_left = 12;		// jump/evade left
//	self.framegroup_strafe_right = 11;		// jump/evade right
	self.numframegroups_attack_melee = 4;					//2;		// number of melee attack anims
	self.framegroup_attack_melee[0] = '119 124 0';		//25;		// melee attack 1
	self.framegroup_attack_melee[3] = '125 130 0';		//26;		// melee attack 2	
	self.framegroup_attack_melee[6] = '131 136 0';
	self.framegroup_attack_melee[9] = '137 142 0';
	
	self.framegroup_attack_ranged[0] = '103 104 0';			// nail
	self.framegroup_attack_ranged[3] = '105 106 0';			// lightning
	self.framegroup_attack_ranged[6] = '107 112 0';			// rocket
	self.framegroup_attack_ranged[9] = '113 118 0';			// shotgun
}