float	EVENT_IDLE					= 100;
float	EVENT_SIGHT					= 101;
float	EVENT_CREEP					= 102;
float	EVENT_ATTACK_RANGED			= 103;
float	EVENT_PAIN					= 104;
float	EVENT_DEATH					= 105;
float	EVENT_MELEE_ATTACK			= 106;
float	EVENT_MELEE_MISS			= 107;
float	EVENT_HIT_FLESH				= 108;
float	EVENT_HIT_STONE				= 109;
float	EVENT_HIT_BONE				= 110;
float	EVENT_BOUNCE				= 111;
float	EVENT_MELEE_ATTACK_INITIAL	= 112;
float	EVENT_FIRE_WEAPON	= 113;

string	event_sound_name;
vector	event_sound_ofs;
float	event_sound_radius;
float	event_sound_entchan;

.void(entity e, float eventid)	eventfunc;

float GetEventForFrameGroup(entity e, float eventid) =
{
	float count;
	float fg;

	if(eventid == self.framegroup_idle_x || eventid == self.framegroup_idle_sword_x)
		return EVENT_IDLE;
		
	if(eventid == self.framegroup_sight_x)
		return EVENT_SIGHT;
		
/*	nail_event = e.framegroup_attack_ranged[0];	
	lightning_event = e.framegroup_attack_ranged[3];	
	rocket_event = e.framegroup_attack_ranged[6];	
	shotgun_event = e.framegroup_attack_ranged[9];	
		
	if(eventid == nail_event_x)	*/
		
/*	if(eventid == self.framegroup_move_start)
		return eventid;

	if(eventid == self.framegroup_move_default)
		return eventid;
		
	if(eventid == self.framegroup_move_combat)
		return eventid;
*/
	for(count = 0; count < e.numframegroups_pain; count+=1)
	{
		fg = e.(framegroup_pain[count].x);
		if(eventid == fg)
			return EVENT_PAIN;
	}	

	for(count = 0; count < e.numframegroups_death; count+=1)
	{
		fg = e.(framegroup_death[count].x);
		if(eventid == fg)
			return EVENT_DEATH;
	}
	
/*	if(eventid == self.framegroup_strafe_left)
		return eventid;
		
	if(eventid == self.framegroup_strafe_right)
		return eventid;*/
	
	for(count = 0; count < e.numframegroups_attack_melee_short; count+=1)
	{
		fg = e.(framegroup_attack_melee_short[count].x);
		if(eventid == fg)
			return EVENT_MELEE_ATTACK;
	}	
	
	for(count = 0; count < e.numframegroups_attack_melee; count+=1)
	{
		fg = e.(framegroup_attack_melee[count].x);
		if(eventid == fg)
			return EVENT_MELEE_ATTACK;
	}	
	
/*	for(count = 0; count < e.numframegroups_attack_ranged; count+=1)
	{
		fg = e.(framegroup_attack_ranged[count]);
		if(eventid == fg)
			return eventid;
	}
*/	
	return eventid;
}

void Event(entity e, float eventid) =
{
	local vector org;
	local entity parentent;
	
	if(e.parent)
		parentent = e.parent;
	else
		parentent = e;
	
	event_sound_name = "";
	event_sound_ofs = '0 0 0';
	event_sound_radius = 0;
	event_sound_entchan = 0;
	
	eventid = GetEventForFrameGroup(e, eventid);
	if(e.eventfunc)
		e.eventfunc(e, eventid);
		
	if(e.tag_entity)
		org = gettaginfo(e.tag_entity, e.tag_index);
	else
		org = e.origin;
		
	if(event_sound_name != "")
	{
		if(event_sound_entchan)
			sound(e, event_sound_entchan, event_sound_name, 1, ATTN_NORM);
		else
			pointsound(org+event_sound_ofs, event_sound_name, 1, ATTN_NORM);
	}
	
	#ifdef CODE_SERVER
	if(event_sound_radius)
		AlertAI_Sound(org+event_sound_ofs, event_sound_radius, 0, parentent.class != CLASS_PLAYER);
	#endif
}