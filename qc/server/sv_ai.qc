float	bla;

float SendAI(entity viewer, float sendflags) =
{
	local vector ofs, ang_ofs, org, dist;
	local float culldist, maxculldist, hide;
	
	culldist = 512;
	maxculldist = 1200;
	
	WriteByte(MSG_ENTITY, ENT_AI);
	
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_CULL))
	{
		org = EntCenter(self);
		ofs = viewer.origin+viewer.view_ofs;
		dist = ofs - org;
		
		if(dist*dist > maxculldist*maxculldist)
			hide = TRUE;
		else
		if(dist*dist > culldist*culldist)
		{
			traceline(org, ofs, FALSE, self);
			if(trace_ent)
			if(trace_ent != viewer)
				hide = TRUE;
		}
	}

	WriteByte(MSG_ENTITY, hide);

	sendflags = sendflags - (sendflags & SFL_CULL);
	if(sendflags & SFL_ISNEW)
		sendflags = SFL_ISNEW | SFL_MOVE | SFL_TURN | SFL_FRAMEGROUP;	

	WriteByte(MSG_ENTITY, sendflags);

	if(sendflags & SFL_ISNEW)
	{
		WriteByte(MSG_ENTITY, self.type);
		WriteByte(MSG_ENTITY, self.variant);
	}

	if(sendflags & SFL_TURN)
	{
		ang_ofs_y = self.angles_y - self.oldangles_y;
		if(frametime)
			ang_ofs_y = ang_ofs_y/frametime;
		WriteCoord(MSG_ENTITY, self.angles_y);
		WriteCoord(MSG_ENTITY, ang_ofs_y);	
	}
	
	if(sendflags & SFL_MOVE)
	{
		ofs = self.origin - self.lastorigin;
		if(frametime)
			ofs = ofs*frametime;//(1/frametime);
		org = self.origin;

		if(self.iswalkmoving)
			ofs = self.walkmovevel;

		WriteLong(MSG_ENTITY, self.iswalkmoving*self.walkmovetime*100);
		if(self.iswalkmoving*self.walkmovetime)
			WriteLong(MSG_ENTITY, self.walkmovedist*100);
		WriteCoord(MSG_ENTITY, org_x);
		WriteCoord(MSG_ENTITY, org_y);
		WriteCoord(MSG_ENTITY, org_z);	
		if(!(self.iswalkmoving*self.walkmovetime))
		{
			WriteCoord(MSG_ENTITY, ofs_x);
			WriteCoord(MSG_ENTITY, ofs_y);
			WriteCoord(MSG_ENTITY, ofs_z);
		}
	}
	
	if(sendflags & SFL_FRAMEGROUP)
	{
		WriteByte(MSG_ENTITY, self.frame);
		WriteByte(MSG_ENTITY, self.finalframe);	
		WriteByte(MSG_ENTITY, self.loopframes);
	}

	/*	if(sendflags & SFL_FRAMEGROUP_BONEGROUP1)
			WriteByte(MSG_ENTITY, self.bonegroup1_frame);*/
	
	return TRUE;
}
float aispawned;
entity SpawnAI(entity e, void() spawn_func) =
{
	if(e)
		setorigin(e, e.origin);
	else
		e = spawn();
		
	Func_oself(e, spawn_func);	
	e.max_health = e.health;
	e.max_mana = e.mana;
	
	e.class = CLASS_AI;
	
	if(e.bodyflags & BFL_NONSOLID)
	{
		e.solid = SOLID_NOT;
	}
	else
		e.solid = SOLID_SLIDEBOX;
	
//	e.skeletonindex = skel_create(e.modelindex);
//	e.skeleton_numbones = skel_get_numbones(e.skeletonindex);
//	skel_build(e.skeletonindex, e, e.modelindex, 0, 1, 100000);	
	e.watchforenemies_time = time+random();
	e.navigation_time = time+random();
	e.strafedir = 1 - min(1, floor(random()*2))*2;
	if(e.framegroup_trap)
		e.think_state = THINK_STATE_TRAP;
		
	e.SendEntity = SendAI;
	e.SendFlags = SFL_ISNEW;
	
	VelocityChain_Add(e);	
	AIChain_Add(e);
	
	if(e.numbodyparticles)
		SpawnBodyParticles(e);
//	aispawned = TRUE;
//	numai+=1;
//	e.ainum = numai;

	if(e.aiflags & AIFL_HUNTER)
		HunterChain_Add(e);
	return e;
}

void RemoveAIFromThinkOrderChains(entity ai) =
{
	NavChain_Remove(ai);
	WalkChain_Remove(ai);
	ai.iswalkmoving = FALSE;
	ai.walkmovetime = 0;
	ai.SendFlags = ai.SendFlags | SFL_MOVE;
}

entity SpawnAIAtRandomPositionForRoom(float aitype, float aivar, vector roomtileorg) =
{
	local entity e;
	local vector ai_ofs, ang;	
	local void() spawnfunc;
	local float count;
	
	GetAIInfo(aitype, aivar);
	e = SpawnAI(world, aiinfo_spawnfunc);
	for(count = 0; count < 20; count+=1)
	{
		ai_ofs = randomvec();
		ai_ofs_z = 0;
		ai_ofs = normalize(ai_ofs)*random()*grid_roomwidth*0.42;	
		ai_ofs_z = (e.mins_z*-1);
		tracebox(roomtileorg+ai_ofs + '0 0 100', e.mins, e.maxs, roomtileorg+ai_ofs+'0 0 -16', FALSE, e);
		
		if(trace_startsolid)
			continue;
		
		if(trace_fraction > 0)
		if(trace_ent.class == CLASS_ROOM)
			break;
	}	
	
	if(count < 20)
	{
		ang = vectoangles(ai_ofs*-1);
		setorigin(e, trace_endpos+'0 0 16');
		e.angles_y = ang_y;
		e.startorigin = e.origin;
	}
	else
		Remove(e);
		
	return e;
}

float SpawnAIGroup(vector roomtileorg, float bosstype, float bossvar, float fightertype, float fightervar, float magetype, float magevar, float leadertype1, float leadervar1, float leadertype2, float leadervar2) =
{
	local float count, maxgroupsize, numbosses, numfighters, nummages, numleaders;
	local entity e;
	
	maxgroupsize = 5;

	if(bosstype)
	{
		numbosses = 1;
		e = SpawnAIAtRandomPositionForRoom(bosstype, bossvar, roomtileorg);
	}
	
	if(fightertype)
	{
		numfighters = 1 + max(1, ceil(random()*2))-1;
		numfighters = min(maxgroupsize-numfighters, numfighters);
		for(count = 0; count < numfighters; count+=1)
			e = SpawnAIAtRandomPositionForRoom(fightertype, fightervar, roomtileorg);
	}
	
	if(magetype)
	{
		if(random() < 0.5)
			nummages = 2;
		else
			nummages = 1;
		
		nummages = min(maxgroupsize-numbosses-numfighters, nummages);
		for(count = 0; count < nummages; count+=1)		
			e = SpawnAIAtRandomPositionForRoom(magetype, magevar, roomtileorg);
	}
	
	if(leadertype1)
	{
	//	if(random() < 0.3)
	//		numleaders = 2;
	//	else
			numleaders = 1;
		
		numleaders = min(maxgroupsize-numbosses-numfighters-nummages, numleaders);
		for(count = 0; count < numleaders; count +=1)
		{
			if(random() <= 0.5 || !leadertype2)
				e = SpawnAIAtRandomPositionForRoom(leadertype1, leadervar1, roomtileorg);
			else
				e = SpawnAIAtRandomPositionForRoom(leadertype2, leadervar2, roomtileorg);
		}
	}
	
	return numbosses+numfighters+nummages+numleaders;
}

void SpawnRandomAI(entity chunk, vector roomtileorg) =
{return;
	local void() spawnfunc;

	local float count, r, t, v, spawnchance, groupnumspawns, spawned_singlespawn, spawned_group, spawned_miniboss;
	local entity e;
	
	if(random() <= chunk.chance_ai_spawn)
	{	
/*		if(random() <= chance_ai_miniboss_spawn && time >= respawntime_ai_miniboss && num_ai_minibosses < 1 && totalaikills >= 10)
		{
			for(count = 0; count < bound(10, ai_numminibossvariants, 10); count+=1)
			{
				r = max(1, ceil(random()*ai_numminibossvariants))-1;
				GetAIInfo_MiniBoss(r);
				
				if(!aiinfo_spawnchance)		{	count-=1;		continue;	}
				if(random() > aiinfo_spawnchance)				continue;
				
				e = SpawnAIAtRandomPositionForRoom(aiinfo_type, aiinfo_var, roomtileorg);
				num_ai_minibosses += 1;		
				chance_ai_miniboss_spawn = CHANCE_AISPAWN_MINIBOSS_MIN;	
				spawned_miniboss = TRUE;
				break;
			}
		}
		else
		if(random() <= chunk.chance_ai_group_spawn)
		{
			groupnumspawns = SpawnAIGroup(roomtileorg, 0, 0, AI_SKELETON, AI_SKELETON_BASE, AI_SKELETON, AI_SKELETON_MAGE, AI_SKELETON, AI_SKELETON_MAGE_LEADER1, AI_SKELETON, AI_SKELETON_MAGE_LEADER2);
			chunk.chance_ai_spawn = CHANCE_AISPAWN_MIN-CHANCE_AISPAWN_INCREMENT*(groupnumspawns-1);	
			chunk.chance_ai_group_spawn = CHANCE_AISPAWN_GROUP_MIN;	
			spawned_group = TRUE;
		}
		else*/
	//	{
			for(count = 0; count < bound(10, ai_numvariants, 10); count+=1)
			{	
			//	t = max(1, ceil(random()*numaitypes));
				t = 1;
				GetAIInfo(t, 0);
				
				v = max(1, ceil(random()*aiinfo_numvariants));
				GetAIInfo(t, v);

				if(!aiinfo_spawnchance)
				{
					count-=1;
					continue;
				}
				
				if(random() > aiinfo_spawnchance)
					continue;
					
				e = SpawnAIAtRandomPositionForRoom(t, v, roomtileorg);
				chunk.chance_ai_spawn = CHANCE_AISPAWN_MIN;	
				spawned_singlespawn = TRUE;
				break;
			}
	//	}
	}
	
	if(!spawned_singlespawn)
		chunk.chance_ai_spawn = min(CHANCE_AISPAWN_MAX, chunk.chance_ai_spawn+CHANCE_AISPAWN_INCREMENT);
		
	if(!spawned_group)	
		chunk.chance_ai_group_spawn = min(CHANCE_AISPAWN_GROUP_MAX, chunk.chance_ai_group_spawn+CHANCE_AISPAWN_GROUP_INCREMENT);
	
	if(!spawned_miniboss)
	if(time >= respawntime_ai_miniboss && num_ai_minibosses < 1)
		chance_ai_miniboss_spawn = min(CHANCE_AISPAWN_MINIBOSS_MAX, chunk.chance_ai_group_spawn+CHANCE_AISPAWN_MINIBOSS_INCREMENT);
}

void RemoveCombatStates(entity ai) =
{
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_COMBAT);
	if(!(ai.think_state & THINK_STATE_HUNTING))
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_MOVEMENT_COMBAT);
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_COMBAT_RANGED);
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_ATTACK);
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_STRAFE);
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_DODGE);
}

void AI_Stop(entity ai) =
{
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_MOVING);
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_MOVEMENT_COMBAT);
	WalkChain_Remove(ai);
	ai.iswalkmoving = FALSE;
	ai.walkmovetime = 0; 
	ai.SendFlags = ai.SendFlags | SFL_MOVE;
	ai.resethometime = time+10;
}

void AlertAI_AttackBegin(float range, float ismeleeattack) =
{
	local vector org, ang;
	local float r;
	
	ang = self.angles;
	ang_x = ang_x*-1;
	makevectors(ang);
	org = self.origin+self.view_ofs;
	traceline(org, org+v_forward*range, FALSE, self);
	
	if(trace_ent)
	if(trace_ent.class == CLASS_AI)
	{
		if(time < trace_ent.alert_time)
			return;
			
		trace_ent.alert_time = time+trace_ent.dodge_rate_min + random()*(trace_ent.dodge_rate_max-trace_ent.dodge_rate_min);
		r = random();

		if(r <= trace_ent.dodge_chance+(trace_ent.dodge_chance)*0.25*ismeleeattack)
			trace_ent.trytododge = TRUE;
	}
}

void AlertAI_Sound(vector org, float rad, float distbuffer, float isaisound) =
{
	local entity ai, nexte;
	local float aisoundrange, navlen, skiptrace, proximityrange, minwalkdist, hunterloop;
	local vector nav_org, sound_org, eyepos, dist, ang;
	
	if(!distbuffer)
		distbuffer = 64;
	
	SetAllBodyParticlesAsNonSolid();

	for(ai = findradius_tofield(org, rad*2, chain_aisoundalert); ai; ai = nexte)
	{
		skiptrace = FALSE;
		
		if(!hunterloop)
		{
			nexte = ai.chain_aisoundalert;
			
			if(!nexte)// && !isaisound)
			{
				hunterloop = TRUE;
				nexte = list_hunterchain;
			}
		}
		else
			nexte = ai.hunterchain;
			
		if(!ai.enemy)
		if(!(ai.think_state & THINK_STATE_TRAP))
		if(!(ai.think_state & THINK_STATE_WAYPOINT) || (ai.think_state & THINK_STATE_HUNTING))
		if(!((ai.aiflags & AIFL_HUNTER) && (!hunterloop || isaisound)))
		{
			dist = EntCenter(ai) - org;
			aisoundrange = rad*ai.perceptionrange_sound;
			if(dist*dist <= aisoundrange*aisoundrange)
			{
				proximityrange = ai.maxs_x+96;
				eyepos = EntCenter(ai);
				nav_org = sound_org = org;		

			//	if(/*dist*dist <= distbuffer*distbuffer ||*/ dist*dist <= proximityrange*proximityrange)
			//		skiptrace = TRUE;			
			//	else
			
				if(!(ai.aiflags & AIFL_HUNTER))
					nav_org += normalize(eyepos-org)*distbuffer;
				
				nav_org_z = sound_org_z = eyepos_z;
				navlen = vlen(eyepos - sound_org);
			
				if(!skiptrace)
				{
					SetBodyParticlesAsNonSolid(ai);
					traceline(eyepos, nav_org+'0 0 8', FALSE, ai);
					SetBodyParticlesAsSolidCorpse(ai);
				}
					
				if((skiptrace || (trace_fraction == 1 && dist*dist <= 1024*1024)) && !(ai.aiflags & AIFL_HUNTER))
				{
					traceline(eyepos, eyepos + normalize(sound_org - eyepos)*min(navlen, ai.investigationrange), FALSE, ai);
					dist = trace_endpos - eyepos;
					
					minwalkdist = ai.maxs_x*4;
					if(dist*dist >= minwalkdist*minwalkdist)
					{
						ai.waypointstarttime = time;
						ai.think_state = ai.think_state | THINK_STATE_MOVING | THINK_STATE_WAYPOINT;
						trace_endpos = trace_endpos - normalize(nav_org - eyepos)*ai.maxs_x*4;
						ai.nav_destination_waypoint = trace_endpos;
						ai.nav_destination_waypoint_z = ai.origin_z;
					}

					ang = vectoangles(sound_org - eyepos);
					ai.ideal_yaw = ang_y;
				//	if(!(ai.think_state & THINK_STATE_MOVING))
						ai.think_state = ai.think_state | THINK_STATE_TURNING;
				}
				else
				if(ai.aiflags & AIFL_HUNTER)
				if(time >= ai.huntstarttime+15)
				{
					dist = sound_org - ai.hunted_waypoint;
					ai.huntstarttime = time;
					ai.hunted_waypoint = sound_org;
				//	if(/*dist*dist >= 512*512*/ trace_fraction < 1 || !(ai.think_state & THINK_STATE_HUNTING))
				//	{
						ai.think_state = ai.think_state | THINK_STATE_HUNTING;
						ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_WAYPOINT);
						ai.waypointstarttime = 0;
						ai.lasthuntdir = -1;
						ai.continuehuntnavpoint = FALSE;
				//	}
				}
			}
		}
	}
	
	SetAllBodyParticlesAsSolidCorpse();
}

void AI_WatchForEnemies(entity ai) =
{
	local entity e, etarg, hadenemy;
	local vector dist, org, ang;
	local float victorious, range, ewidth;
	
	if(time < ai.watchforenemies_time)
		return;
	
	hadenemy = ai.enemy;
	
	if(ai.enemy)
	if(ai.enemy.health <= 0 && ai.enemy.structural_health == 0)
	{
		ai.enemy = world;	
		victorious = TRUE;
	}
	
	if(!ai.enemy)
	{
		if(ai.think_state & THINK_STATE_TRAP)
			range = ai.perceptionrange_spring;
		else
			range = ai.perceptionrange_sight;
			
		org = EntCenter(ai);
		for(e = findradius(org, range); e; e = e.chain)
		{
			dist = e.origin - org;
			if(dist*dist > range*range)
				continue;
		
			if(e == ai)
				continue;
				
			if(e.health > 0)
			{
				ang = vectoangles(e.origin - ai.origin);
				if(PositiveAngleDifference(ai.angles_y, ang_y) <= 105)
				if(e.class == CLASS_AI)
				{
					if(ai.think_state & THINK_STATE_HUNTING)
						continue;
				
					if(e.enemy)
					if((e.enemy.health > 0 || e.enemy.structural_health > 0) && e.enemy.movetype)
					{
						if(e.enemy.class != CLASS_AI)
						{
							etarg = e.enemy;
							break;
						}
					}
					
					if(ai.think_state == THINK_STATE_IDLE || (e.think_state & THINK_STATE_HUNTING))
					if(e.enemy || (e.think_state & THINK_STATE_STUCK) || (e.think_state & THINK_STATE_HUNTING) || (e.think_state & THINK_STATE_WAYPOINT) || (e.think_state & THINK_STATE_MOVING))
					{
						dist = e.origin - ai.origin;
						ewidth = e.maxs_x+ai.maxs_x*4;
						if(dist*dist <= ewidth*ewidth)
						{
							org = ai.origin + normalize(ai.origin-e.origin)*96;
							org_z = ai.origin_z;
							tracebox(ai.origin+'0 0 8', ai.mins, ai.maxs, org+'0 0 8', FALSE, ai);
							org = trace_endpos;
							org_z = ai.origin_z;
							ai.waypointstarttime = time;
							ai.think_state = ai.think_state | THINK_STATE_MOVING | THINK_STATE_WAYPOINT;
							ai.nav_destination_waypoint = org;
						}
					}
				}
				else
				if(e.class == CLASS_PLAYER)
				{
					if(e != ai.enemy)
					{
						traceline(EntCenter(ai), EntCenter(e), FALSE, ai);
						if(trace_ent == e)
						{
							etarg = e;
							break;
						}
					}
				}
			}
		}
	
		if(etarg)
		{
			if(ai.think_state & THINK_STATE_TRAP)
			{
				ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_TRAP);
				ai.think_state = ai.think_state | THINK_STATE_SPRING;
			//	UpdateFrameGroup(ai, ai.framegroup_spring, FALSE, TRUE, 0);
				SetAnimation(ai, ai.framegroup_spring_x, ai.framegroup_spring_y, FALSE, TRUE);
			}
			
			if(ai.framegroup_sight_x && !(ai.think_state & THINK_STATE_SPRING))
				ai.think_state = ai.think_state | THINK_STATE_SIGHT;
			else
				Event(ai, EVENT_SIGHT);
			ai.enemy = etarg;
			
			if(etarg.class == CLASS_PLAYER)
			{
				ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_HUNTING);
				ai.huntstarttime = 0;
			}
		}
		
		if(hadenemy)
		if(!ai.enemy)
		{
			RemoveCombatStates(ai);
			ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_STUCK);
			AI_Stop(ai);
		}
	}

	if(victorious)
		ai.think_state = ai.think_state | THINK_STATE_SIGHT;	
		
	ai.watchforenemies_time = time + ai.perceptionrate;
}

vector	ai_nav_shortestdiff;
float	ai_nav_shortestdircount;
vector	ai_nav_shortestdest;
float	tracespernavtime;
float	tracesperframe;

float AI_SetStrafeDestValues(entity ai, vector targetorg, float disttotarg, entity obstacle, float circlestrafe) =
{
	local vector baseang, org, ang, trace_ofs, diff, e_mins, e_maxs, dist;
	local float count, dircount, dircount_circlestrafe, onesided, foundnewdest, search_range, reverse, startangadd, countangadd, minwidth, checkreardest;
	
	trace_ofs = '0 0 8';
	baseang = vectoangles(targetorg - ai.origin);// - targetorg);
	
	ai_nav_shortestdiff = '0 0 0';
	ai_nav_shortestdircount = 0;
	ai_nav_shortestdest = '0 0 0';
	minwidth = ai.maxs_x*3;
	
	if(list_navchain)
	if(ai != list_navchain || time < navtime)
	{	
		NavChain_Append(ai);
		return FALSE;
	}
	
	updatenavorder = TRUE;
		
	search_range = disttotarg - ai.straferange_min - ai.meleerange;
	search_range = bound(0, (search_range/ai.maxs_x*2)*ai.straferange_min, ai.straferange_min*2.5);

	for(dircount_circlestrafe = 0; (dircount_circlestrafe < 1+circlestrafe && !foundnewdest) || (!foundnewdest && !checkreardest); dircount_circlestrafe+=1)
	{
		if(obstacle.class == CLASS_SPELL)
			onesided = TRUE;
		else
		{
			count = 0;
			dircount = 0;
		}

		if(!(dircount_circlestrafe < 1+circlestrafe && !foundnewdest))
		{
			circlestrafe = FALSE;
			onesided = FALSE;
			checkreardest = TRUE;
		}
		
		if(checkreardest)
		{
			startangadd = 90;
			countangadd = 0;
		}
		else
		{
			startangadd = (1-min(1, (disttotarg/ai.straferange_min)))*40;
		
			if(!(ai.think_state & THINK_STATE_DODGE) && !ai.trytododge)
		//	if(obstacle.max_health)
			{
				startangadd -= 67.5;
			}
			
			countangadd = (135-(90+startangadd))/3;//-(startangadd/4);
		}
		
		for(count = 0; count < 3-2*checkreardest && !foundnewdest;)
		{
			for(dircount = 0; dircount < 2-circlestrafe-onesided-checkreardest; dircount+=1)
			{
				ang_y = baseang_y;
				ang_y = ang_y+(90+startangadd+countangadd*count)*ai.strafedir*(1+-2*(dircount+dircount_circlestrafe));
				makevectors(ang);
				org = ai.origin+v_forward*ai.straferange_min*(1+(count*0.25*search_range));//(dist*(count*1.34+1));//+dist*(0.4+random()*0.2));
				e_mins = ai.mins;
				e_maxs = ai.maxs;
				e_mins_x = e_mins_y = e_mins_x*0.9;
				e_maxs = e_maxs*0.9;
				tracebox(ai.origin+trace_ofs+normalize(ai.origin-org)*5, e_mins, e_maxs, org+trace_ofs, FALSE, ai);
//te_spark(trace_endpos, '0 0 1000', 100);
				dist = (ai.origin+trace_ofs)-trace_endpos;

				if(dist*dist > minwidth*minwidth)
				{
				//	tracebox(ai.origin+trace_ofs+normalize(ai.origin-org)*5, e_mins*0.5, e_maxs*0.5, org+trace_ofs, FALSE, ai);
				//	dist = (ai.origin+trace_ofs)-trace_endpos;
					
				//	if(dist*dist > minwidth*minwidth)
				//	{
						if(trace_fraction < 1)
							trace_endpos += normalize(dist)*ai.maxs_x*3.1;

						if(dist*dist < ai_nav_shortestdiff*ai_nav_shortestdiff || ai_nav_shortestdiff == '0 0 0')
						{
							org = trace_endpos;

							ai_nav_shortestdiff = dist;
							if(circlestrafe)
								ai_nav_shortestdircount = dircount_circlestrafe;
							else
								ai_nav_shortestdircount = dircount;
							ai_nav_shortestdest = org;
							
							foundnewdest = TRUE;
						}
				//	}
				}
			}
			
			if(reverse)
				count-=1;
			else
				count+=1;
		}
	}

	return foundnewdest;
}

float AI_UpdateCombatStatus(entity ai) =
{
	local vector targetorg, disttotarg, dist_melee_alt;
	local float combatrange, combatrange_min, combatrange_initial, foundnewdest, roundbboxwidth, dist_combatrange_alt, combatrange_alt_initial, combatrange_alt_min, maxchasedist;
	
	ai.think_state = ai.think_state | THINK_STATE_MOVEMENT_COMBAT;
	
	maxchasedist = 512*5;
	
	if(!ai.enemy.movetype)
	{
		targetorg = GetWallCombatOrigin(ai.enemy);	
		roundbboxwidth = ai.enemy.combatwidth;
	}
	else
	{
		roundbboxwidth = ai.enemy.maxs_x*1.414;
		roundbboxwidth += ai.enemy.roundbboxwidthofs;
		targetorg = ai.enemy.origin;
	}
				
//	targetorg += ai.enemy.velocity*0.2;			
				
	combatrange = ai.meleerange + roundbboxwidth;
	combatrange_min = ai.meleerange_min + roundbboxwidth;
//	combatrange_ranged = ai.rangedrange + ai.enemy.maxs_x*1.414;
//	combatrange_ranged_min = ai.rangedrange_min + ai.enemy.maxs_x*1.414;

	combatrange_initial = combatrange+ai.maxs_x*0.5;//-1;// - ai.maxs_x*1.414*0.1;
	
	targetorg_z = targetorg_z + ai.enemy.mins_z - ai.mins_z; // adjust z origin to match ai
	
	disttotarg = targetorg - ai.origin;

	if(ai.melee_alt)
	{
		dist_melee_alt = (ai.right_hand.origin - targetorg);
		dist_combatrange_alt = 256 + roundbboxwidth;
	//	combatrange_alt_initial = 30 + roundbboxwidth;
		combatrange_alt_min = 8 + roundbboxwidth;
	}
	
/*	if(ai.think_state & THINK_STATE_HUNTING)
	{
		if(disttotarg*disttotarg > maxchasedist*maxchasedist)
		{
			ai.huntstarttime = time;
			ai.hunted_waypoint = ai.enemy.origin;
			ai.think_state = ai.think_state | THINK_STATE_HUNTING;
			ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_WAYPOINT);
			ai.waypointstarttime = 0;
			ai.lasthuntdir = -1;
			ai.continuehuntnavpoint = FALSE;	
			ai.enemy = world;
			RemoveCombatStates(ai);
			return TRUE;
		}
	}
	else*/
	if(!(ai.think_state & THINK_STATE_HUNTING))
	if(!(ai.think_state & THINK_STATE_JUMP))
	if(disttotarg*disttotarg > maxchasedist*maxchasedist)
	{
		ai.enemy = world;
		AI_Stop(ai);
		return TRUE;
	}
	
	if((!ai.melee_alt && disttotarg*disttotarg >= combatrange_min*combatrange_min) || (ai.melee_alt && dist_melee_alt*dist_melee_alt >= combatrange_alt_min*combatrange_alt_min))
	if((!ai.melee_alt && disttotarg*disttotarg <= combatrange*combatrange) || (ai.melee_alt && dist_melee_alt*dist_melee_alt <= dist_combatrange_alt*dist_combatrange_alt))	
	{
		ai.think_state = ai.think_state | THINK_STATE_COMBAT;
		foundnewdest = TRUE;
	}

	return foundnewdest;
}

float AI_SetJumpValues(entity ai, vector targetorg, vector tracehitorg, vector obstacledist) =
{
	local vector ang, surfacetracestart, surfacetraceend, trace_ofs;
	local float foundnewdest, maxdirtraces, count, uptraces, downtraces;
	
	trace_ofs = '0 0 16';
	
	if(list_navchain)
	if(ai != list_navchain || time < navtime)
	{	
		NavChain_Append(ai);
		return FALSE;
	}	
	
	if(ai.sortstate_prev == SORTSTATE_JUMP)
		return FALSE;
	
	ai.sortstate = SORTSTATE_JUMP;
	updatenavorder = TRUE;
	
	maxdirtraces =  3;
	
	ang = vectoangles(targetorg - ai.origin);
	ang_x = 0;
	ang_z = 0;
	makevectors(ang);
	surfacetracestart = surfacetraceend = tracehitorg + v_forward*16;
	
	for(count = 0; count < maxdirtraces*2-1; count+=1)
	{	
		if(uptraces <= downtraces)
		{
			surfacetracestart_z = surfacetraceend_z+ai.jump_height*(1-(uptraces/maxdirtraces))*0.5;
			uptraces+=1;
		}
		else
		{
			surfacetracestart_z = surfacetraceend_z+ai.jump_height*(downtraces/maxdirtraces)*0.5;
			downtraces+=1;
		}
		
		traceline(ai.origin+trace_ofs, surfacetracestart, FALSE, ai);	

		if(trace_fraction == 1)
		{
			foundnewdest = TRUE;
			surfacetracestart = trace_endpos;
			break;
		}
	}
	
	if(!foundnewdest)
		return FALSE;
	
	surfacetracestart += v_forward*-16.5;
	tracebox(surfacetracestart, '-16 -16 -16', '16 16 16', surfacetraceend, FALSE, ai);
	
	ai.jumpelevation = trace_endpos_z+16;
	ai.jumpdist = vlen(obstacledist)*2;
	if(obstacledist*obstacledist <= 16*16)
		ai.jumpdist = ai.jumpdist + 32;
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_DODGE);
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_STRAFE);
	ai.trytododge = FALSE;
	ai.think_state = ai.think_state | THINK_STATE_JUMP;
	ai.jump_state = 0;
	ai.jump_time = 0;

	return TRUE;
}

void AI_CombatNavigation(entity ai, float foundnewdest) =
{
	local vector tracehitpos, org, diff, trace_ofs, targetorg, disttotarg, combatorg, baseang, ang, obsang, obstacledist, predictedobstacledist, shortestdiff, shortestdest, shot_ofs, shot_mins, shot_maxs, dist_ranged_alt, letfhanddisttotarg, dist, enemymid, entcenter;
	local float count, dircount, combatrange, combatrange_min, combatrange_ranged, combatrange_ranged_min, combatrange_initial, shortestdircount, len_disttotarg, roundbboxwidth, walktodoor, interactwidth, strafe;
	local entity obstacle, e;

	ai.think_state = ai.think_state | THINK_STATE_MOVEMENT_COMBAT;

	trace_ofs = '0 0 16';
	
	if(!ai.enemy.movetype)
	{
		targetorg = GetWallCombatOrigin(ai.enemy);
		roundbboxwidth = ai.enemy.combatwidth;
	}
	else
	{
		roundbboxwidth = ai.enemy.maxs_x*1.414;
		roundbboxwidth += ai.enemy.roundbboxwidthofs;
		targetorg = ai.enemy.origin;	
	}
	
//	targetorg += ai.enemy.velocity*0.2;		
	
	combatrange = ai.meleerange + roundbboxwidth;
	combatrange_min = ai.meleerange_min + roundbboxwidth;
	combatrange_ranged = ai.rangedrange + roundbboxwidth;
	combatrange_ranged_min = ai.rangedrange_min + roundbboxwidth;
	combatrange_initial = combatrange_min+(combatrange-combatrange_min)*0.5;//combatrange-ai.maxs_x*0.5;//-1;// - ai.maxs_x*1.414*0.1;
	interactwidth = ai.maxs_x+64;
	
	targetorg_z = targetorg_z + ai.enemy.mins_z - ai.mins_z; // adjust z origin to match ai
	
	enemymid = targetorg;
	entcenter = EntCenter(ai.enemy);
	enemymid_z = entcenter_z;
	
	disttotarg = targetorg - ai.origin;
	
	if(ai.ranged_alt)
		letfhanddisttotarg = targetorg - ai.left_hand.origin;

	if(!foundnewdest)
	{
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_COMBAT);
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_COMBAT_RANGED);	
		ai.think_state = ai.think_state | THINK_STATE_MOVING;

		combatorg = targetorg + normalize(ai.origin - targetorg)*combatrange_initial;	// set the destination in front of the enemy at combat range
		tracebox(ai.origin+trace_ofs, ai.mins, ai.maxs, combatorg+trace_ofs, FALSE, ai);	// check for a direct path
		obstacle = trace_ent;
		tracehitpos = trace_endpos;
		
		if(ai.think_state & THINK_STATE_HUNTING)
		if(obstacle.health > 0 || obstacle.structural_health > 0)
			ai.nextenemy = obstacle;
		
		if(obstacle.class == CLASS_SPELL)
		if(obstacle.parent.class == CLASS_PLAYER)
		{
			if(random() <= ai.dodge_chance)
				ai.think_state = ai.think_state | THINK_STATE_DODGE;
		}
		else
			obstacle = world;
			
		if(obstacle)
			obstacledist = (combatorg-ai.origin)*trace_fraction;

		if(obstacle.class == CLASS_OBJ && obstacle.type == OBJ_DOOR)
		if(!(obstacle.entflags & EFL_ISOPENED))
		{
			walktodoor = TRUE;
			if((ai.aiflags & AIFL_TELEKINESIS) || obstacledist*obstacledist <= interactwidth*interactwidth)
			{
				item_user = ai;
				Func_oself(trace_ent, trace_ent.usefunc);
				item_user = world;
			}
		}	
			
		if(trace_fraction == 1 || walktodoor || trace_ent == ai.enemy)
		{
			if(letfhanddisttotarg)
				dist = letfhanddisttotarg;
			else
				dist = disttotarg;
		
			if(dist*dist <= combatrange_ranged*combatrange_ranged)
			if(dist*dist > combatrange_ranged_min*combatrange_ranged_min || !ai.enemy.movetype)
			{	
				shot_mins = '-16 -16 -16';
				shot_maxs = '16 16 16';

				if(ai.left_hand)
					e = ai.left_hand;
				else
					e = ai;
			
				if(ai.ranged_alt)
					SetBodyParticlesAsSolidCorpse(ai);
				
				tracebox(e.origin+shot_ofs, shot_mins, shot_maxs, enemymid+normalize(enemymid-(e.origin+shot_ofs))*64, FALSE, e);
					
				if(ai.ranged_alt)
					SetBodyParticlesAsNonSolid(ai);

				if(trace_ent == ai.enemy)
					ai.think_state = ai.think_state | THINK_STATE_COMBAT_RANGED;
			}
			foundnewdest = TRUE;
			ai.nav_destination = combatorg;
		}
		else
		if(trace_fraction < 1)
		if(disttotarg*disttotarg <= ai.straferange*ai.straferange)
		if(!trace_ent.movetype)
		if(AI_SetJumpValues(ai, targetorg, tracehitpos, obstacledist))
		{
			foundnewdest = TRUE;
			ai.nav_destination = combatorg;
		}
	}
	
	if(!ai.sortstate)
	if(!foundnewdest || ai.trytododge || (ai.think_state & THINK_STATE_DODGE) || obstacle.class == CLASS_SPELL)
	{
		if(ai.trytododge || obstacle.class == CLASS_SPELL)
			ai.think_state = ai.think_state | THINK_STATE_DODGE;
	
		if(obstacle.class == CLASS_SPELL)
		{
			obsang = vectoangles(obstacle.velocity*-1);
			obsang_y = ai.angles_y - obsang_y;
			if(obsang_y >= 180)
				obsang_y -= 365;
			else
			if(obsang_y <= -180)
				obsang_y += 360;
				
			if(obsang_y > 0)
				ai.strafedir = -1;
			else
			if(obsang_y < 0)
				ai.strafedir = 1;
		}
		
		len_disttotarg = vlen(disttotarg);
		
	//	if(!foundnewdest || ai.trytododge)
		if(!(obstacle.class == CLASS_SPELL) && (disttotarg*disttotarg <= ai.straferange*ai.straferange || !obstacle.movetype))
		{
			if(AI_SetStrafeDestValues(ai, targetorg, len_disttotarg, obstacle, TRUE)) // circle strafe
			{
				foundnewdest = TRUE;
				ai.nav_destination = ai_nav_shortestdest;
				ai.strafedir = ai.strafedir*(1-2*ai_nav_shortestdircount);
				strafe = TRUE;
			}		
		}
		else
		if(AI_SetStrafeDestValues(ai, targetorg, len_disttotarg, obstacle, FALSE))// look for normal strafe position
		{
			foundnewdest = TRUE;
			ai.nav_destination = ai_nav_shortestdest;
			ai.strafedir = ai.strafedir*(1-2*ai_nav_shortestdircount);	
			strafe = TRUE;
		}
		
		if(time >= ai.animend_time)
		if(strafe)
		{
			ai.think_state = ai.think_state | THINK_STATE_STRAFE;
			ai.walkmovetime = 0;
		}
	}
	
	if(!foundnewdest)
	if(obstacledist*obstacledist >= ai.straferange*ai.straferange)
	{
		foundnewdest = TRUE;
		ai.nav_destination = targetorg;
	}
	
	if(foundnewdest)
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_STUCK);
	else
	{
		ai.nav_destination = targetorg;
		predictedobstacledist = obstacledist + obstacle.velocity;
		if(obstacledist*obstacledist < 1)
		if(predictedobstacledist*predictedobstacledist <= obstacledist*obstacledist)
			ai.think_state = ai.think_state | THINK_STATE_STUCK;
	}
	
	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_WAYPOINT);
	ai.waypointstarttime = 0;
}

float AI_UpdateWaypointStatus(entity ai) =
{
	local vector targetorg, disttotarg, distfromhome;

	targetorg = ai.nav_destination_waypoint;
	disttotarg = targetorg - ai.origin;
	distfromhome = ai.origin - ai.startorigin;
	
//	te_spark(ai.nav_destination_waypoint, '0 0 1000', 100);
	
	if(disttotarg*disttotarg <= 64*64 || ((ai.think_state & THINK_STATE_HUNTING) && disttotarg*disttotarg <= 64*64) || (!(ai.aiflags & AIFL_HUNTER) && distfromhome*distfromhome >= 512*512))// || (ai.waypointstarttime && time >= ai.waypointstarttime+15))
	{
		RemoveCombatStates(ai);
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_WAYPOINT);
		ai.nav_destination_waypoint = '0 0 0';
		ai.waypointstarttime = 0;

		if(!ai.enemy)
		{
		//	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_MOVING);
		//	ai.walkmovetime = 0;
			ai.nav_destination = ai.origin;
		}
		
		AI_Stop(ai);

		return TRUE;
	}
	
	return FALSE;
}

void AI_WalkNavigation(entity ai, float foundnewdest) =
{
	local vector tracehitpos, trace_ofs, targetorg, disttotarg, obstacledist, predictedobstacledist;
	local float len_disttotarg, walktodoor, interactwidth;
	local entity obstacle;

	trace_ofs = '0 0 16';

	targetorg = ai.nav_destination_waypoint;
	disttotarg = targetorg - ai.origin;
	interactwidth = ai.maxs_x+64;

	if(!foundnewdest)
	{
		tracebox(ai.origin+trace_ofs, ai.mins, ai.maxs, targetorg+trace_ofs, FALSE, ai);	// check for a direct path
		tracehitpos = trace_endpos;

		if(trace_ent)
		{
			obstacle = trace_ent;
			obstacledist = (targetorg-ai.origin)*trace_fraction;
		}

		if(ai.think_state & THINK_STATE_HUNTING)
		if(obstacle.health > 0 || obstacle.structural_health > 0)
			ai.nextenemy = obstacle;
	
		if(obstacle.class == CLASS_OBJ && obstacle.type == OBJ_DOOR)
		if(!(obstacle.entflags & EFL_ISOPENED))
		{
			walktodoor = TRUE;
			if((ai.aiflags & AIFL_TELEKINESIS) || obstacledist*obstacledist < interactwidth*interactwidth)
			{
				item_user = ai;
				Func_oself(trace_ent, trace_ent.usefunc);
				item_user = world;
			}
		}
		
		if(trace_fraction == 1 || walktodoor)
		{
			foundnewdest = TRUE;
			ai.nav_destination = targetorg;
		}
		else
		if(trace_fraction < 1)
		if(disttotarg*disttotarg <= ai.straferange*ai.straferange)
		if(!obstacle.movetype)
		if(AI_SetJumpValues(ai, targetorg, tracehitpos, obstacledist))
		{
			foundnewdest = TRUE;
			ai.nav_destination = targetorg;
		}
	}

	if(!ai.sortstate)
	if(!foundnewdest)
	if(time >= ai.animend_time)
	if(obstacledist*obstacledist <= ai.straferange*ai.straferange)
	{
		len_disttotarg = vlen(disttotarg);
		if(AI_SetStrafeDestValues(ai, targetorg, len_disttotarg, obstacle, TRUE))// circle strafe //look for normal strafe position
		{
			foundnewdest = TRUE;
			ai.nav_destination = ai_nav_shortestdest;
			ai.strafedir = ai.strafedir*(1-2*ai_nav_shortestdircount);	
			ai.think_state = ai.think_state | THINK_STATE_STRAFE;
		}
	}
	
	if(foundnewdest)
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_STUCK);
	else
	{
		ai.nav_destination = ai.origin;
		predictedobstacledist = obstacledist + trace_ent.velocity;
		if(obstacledist*obstacledist < 1)
		if(predictedobstacledist*predictedobstacledist <= obstacledist*obstacledist)
			ai.think_state = ai.think_state | THINK_STATE_STUCK;
	}
}

void AI_Combat(entity ai) =
{
	local float r, attackframe_lower, attackdur, longattack, numattacks, distbuffer, attackrange_short;
	local vector attackframe, disttotarg;

	if(time < ai.animend_time)
		return;

	if(!(ai.think_state & THINK_STATE_ATTACK))
		return;	
		
	// the following allows for rapid fire of any speed until time passed from the last attack is greater than the normal tick rate, then tick rate is restored to normal
/*	if(time >= ai.animend_time+ai.perceptionrate)
	if(time < ai.combat_time)
		return;
	else
		ai.combat_time = time+ai.perceptionrate;*/

	if(ai.think_state & THINK_STATE_COMBAT)
	{
		if(!ai.enemy.movetype)
		{
			disttotarg = GetWallCombatOrigin(ai.enemy) - ai.origin;	
			distbuffer = ai.enemy.combatwidth;
		}
		else
		{
			distbuffer = ai.enemy.maxs_x*1.414;
			distbuffer += ai.enemy.roundbboxwidthofs;
			disttotarg = ai.enemy.origin - ai.origin;
		}
		
		attackrange_short = ai.meleerange_short+distbuffer;
	
		if(disttotarg*disttotarg > attackrange_short*attackrange_short)
		{
			longattack = TRUE;
			numattacks = ai.numframegroups_attack_melee;
			r = min(ai.numframegroups_attack_melee-1, floor(random()*ai.numframegroups_attack_melee));
			attackframe = ai.(framegroup_attack_melee[r]);
		}
		else
		{
			numattacks = ai.numframegroups_attack_melee_short;
			r = min(ai.numframegroups_attack_melee_short-1, floor(random()*ai.numframegroups_attack_melee_short));
			attackframe = ai.(framegroup_attack_melee_short[r]);	
		}
		
		if(attackframe_x == ai.beginframe)
			ai.attackrepeat_count += 1;
		else
			ai.attackrepeat_count = 0;
			
		if(ai.attackrepeat_count > 1)	
		if(random() < ai.attackrepeat_count*0.3)
		{
			r+= 1 - min(1, floor(random()*2))*2;
			if(r > numattacks-1)
				r = 0;
			if(r < 0)
				r = numattacks-1;
				
			if(longattack)
				attackframe = ai.(framegroup_attack_melee[r]);
			else
				attackframe = ai.(framegroup_attack_melee_short[r]);
			ai.attackrepeat_count = 0;
		}

//		attackframe_lower = attackframe;
			
//		UpdateFrameGroup2(ai, attackframe, attackframe_lower, FALSE, FALSE, TRUE, TRUE);
//		UpdateFrameGroup(ai, attackframe, FALSE, TRUE, 0);
		SetAnimation(ai, attackframe_x, attackframe_y, FALSE, TRUE);
		
		if(ai.weaponent)
			ClearAllDamagePoints(ai.weaponent);
		ClearAllDamagePoints(ai);
		ai.meleeattack_func(ai, longattack, r);
	}
	else
	if(ai.think_state & THINK_STATE_COMBAT_RANGED)
	{
		if(time >= ai.rangedattack_time)
		{
			attackframe = ai.(framegroup_attack_ranged[0]);
		//	UpdateFrameGroup(ai, attackframe, FALSE, TRUE, 0);
			SetAnimation(ai, attackframe_x, attackframe_y, FALSE, TRUE);
			ai.rangedattack_func(ai, 0);
			
			ai.rangedattack_time = time + ai.rangedattack_frequency_min + random()*(ai.rangedattack_frequency_max-ai.rangedattack_frequency_min);
			
			if(ai.rangedattack_burst_shotnum_min)
			if(time >= ai.rangedattack_burst_time)
			{
				if(!ai.rangedattack_burst_starttime)
					ai.rangedattack_burst_starttime = time;
					
				ai.rangedattack_burst_count = ai.rangedattack_burst_count + 1;
				
				if(ai.rangedattack_burst_count < ai.rangedattack_burst_shotnum_min + max(1, ceil(random()*(ai.rangedattack_burst_shotnum_max-ai.rangedattack_burst_shotnum_min+1)))-1)
					ai.rangedattack_time = time + ai.rangedattack_burst_shotfrequency;
				else
				{
					ai.rangedattack_burst_time = ai.rangedattack_burst_starttime + ai.rangedattack_burst_frequency_min + random()*(ai.rangedattack_burst_frequency_max-ai.rangedattack_burst_frequency_min);
					ai.rangedattack_burst_starttime = 0;
					ai.rangedattack_burst_count = 0;
				}
			}
		}
		else
			ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_COMBAT_RANGED);
	}
	
	if(ai.enemy != ai.enemy_lastattacked)
		Event(ai, EVENT_MELEE_ATTACK_INITIAL);	
	ai.enemy_lastattacked = ai.enemy;
}

.vector walkvel;
float	aihasnavigatedthisframe;
void WalkMove(entity e, float angyaw, float dist) =
{
	local float walked, incrementsize, totaldist, foundpos;
	local vector ang, groundpos, lastfoundpos, pos;
	local entity oself;

	oself = e;
	self = e;
	walked = walkmove(angyaw, dist);
	self = oself;

/*	ang = e.angles;
	ang_x = ang_x*-1;
	makevectors(ang);

	incrementsize = e.maxs_x;
	pos = e.origin;
	
	for(totaldist = 0; totaldist < dist; totaldist+=incrementsize)
	{
		incrementsize = min(dist-totaldist, incrementsize);
		pos += v_forward*incrementsize;
	
		tracebox(pos+'0 0 16', e.mins, e.maxs, pos, FALSE, e);
		
		if(!trace_fraction)
			break;
			
		foundpos = TRUE;
		lastfoundpos = trace_endpos;
	}

	if(foundpos)
		setorigin(e, lastfoundpos);*/
	
	if(!walked)
	if(!e.risen)
	{
		ang_y = angyaw;
		makevectors(ang);
		e.velocity += v_forward*15+'0 0 15';
	}
}

void AI_HandleJumpState(entity ai) =
{
	if(!ai.jump_state)
	{
		ai.jump_state = 1;
		ai.jump_time = time+26/30;//frameduration(ai.modelindex, ai.framegroup_jump_start);
	//	UpdateFrameGroup(ai, ai.framegroup_jump_start, FALSE, TRUE, 0);	
		SetAnimation(ai, ai.framegroup_jump_start_x, ai.framegroup_jump_start_y, FALSE, TRUE);
	}
	else
	if(ai.jump_state == 1 && time >= ai.animend_time)
	{
		ai.jump_state = 2;
	//	UpdateFrameGroup(ai, ai.framegroup_jump_mid, TRUE, TRUE, 0);	
		SetAnimation(ai, ai.framegroup_jump_mid_x, ai.framegroup_jump_mid_y, TRUE, TRUE);
	}
	else
	if(ai.jump_state == 2 && (ai.flags & FL_ONGROUND))
	{
		ai.jump_state = 3;
	//	UpdateFrameGroup(ai, ai.framegroup_jump_end, FALSE, TRUE, 0);	
		SetAnimation(ai, ai.framegroup_jump_end_x, ai.framegroup_jump_end_y, FALSE, TRUE);
	}
}

float AI_ApplyMovement_Jump(entity ai) =
{
	if((ai.jump_time && time >= ai.jump_time) || !(ai.flags & FL_ONGROUND))
		return ai.jumpdist;
		
	return 0;
}

void AI_ApplyMovement(entity ai) =
{
	local vector ang, targetorg, enemyorg, vieworg, dist, movevec, vel, org, ai_vel, veca, vecb, dist_melee_alt, dist_ranged_alt, maxdist;
	local float isattacking, dist_combatrange, combatrange_min, dist_rangedcombatrange, dist_straferange, strafemove, ai_forwardspeed, roundbboxwidth, movspeed, mobiledist, jumping, walkdist, walkvelmovevelocity, dist_combatrange_alt, combatrange_alt_min, moveitorloseit, walkmoved;

	ai.risen = FALSE;

	ai.velocity = ai.velocity - ai.subvelnextframe;
	ai.subvelnextframe = '0 0 0';
	
	if(ai.enemy)
	{
		if(!ai.enemy.movetype)
		{
			enemyorg = GetWallCombatOrigin(ai.enemy);		
			roundbboxwidth = ai.enemy.combatwidth;
		}
		else
		{
			roundbboxwidth = ai.enemy.maxs_x*1.414;
			roundbboxwidth += ai.enemy.roundbboxwidthofs;
			enemyorg = ai.enemy.origin;
		}

		org = enemyorg;
		org_z = org_z + ai.enemy.mins_z - ai.mins_z;
		dist = (ai.origin - org);
			
		dist_combatrange = ai.meleerange + roundbboxwidth;
		combatrange_min = ai.meleerange_min + roundbboxwidth;
		dist_rangedcombatrange = ai.rangedrange + roundbboxwidth;
		dist_straferange = ai.straferange + roundbboxwidth;
		
		if(ai.melee_alt)
		{
			dist_melee_alt = (ai.right_hand.origin - org);
			dist_combatrange_alt = 256 + roundbboxwidth;
			combatrange_alt_min = 8 + roundbboxwidth;
		}
		
		if(ai.ranged_alt)
			dist_ranged_alt = (ai.left_hand.origin - org);
	}

	if(ai.enemy)
	if(!(ai.think_state & THINK_STATE_JUMP))
	if(!(ai.think_state & THINK_STATE_DODGE))
	if(!ai.trytododge)
	if(	(((!ai.melee_alt && dist*dist <= dist_combatrange*dist_combatrange) || (ai.melee_alt && dist_melee_alt*dist_melee_alt <= dist_combatrange_alt*dist_combatrange_alt)) && (ai.think_state & THINK_STATE_COMBAT))
		||	(((!ai.ranged_alt && dist*dist <= dist_rangedcombatrange*dist_rangedcombatrange) || (ai.ranged_alt && dist_ranged_alt*dist_ranged_alt <= dist_rangedcombatrange*dist_rangedcombatrange)) && (ai.think_state & THINK_STATE_COMBAT_RANGED))	)
	if((!ai.melee_alt && dist*dist >= combatrange_min*combatrange_min) || (ai.melee_alt && dist_melee_alt*dist_melee_alt >= combatrange_alt_min*combatrange_alt_min))
		isattacking = TRUE;
	
	if(isattacking)
	{
		ai.think_state = ai.think_state | THINK_STATE_ATTACK;
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_STRAFE);
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_DODGE);
		ai.strafe_time = 0;
		ai.jump_time = 0;
		ai.dodge_time = 0;
		targetorg = enemyorg;
	}
	else
	{
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_ATTACK);
		targetorg = ai.nav_destination;
	}
	
	if(ai.think_state & THINK_STATE_JUMP)
		vieworg = enemyorg;	
	else
	if((ai.think_state & THINK_STATE_STRAFE) && (!ai.strafe_mov_onlymelee || (ai.think_state & THINK_STATE_DODGE)))
	{
		strafemove = TRUE;
		
	//	if(ai.jump_height)
	//		vieworg = ai.nav_destination;
	//	else
			vieworg = enemyorg;
	}
	else
	if(ai.enemy && dist*dist <= dist_combatrange*dist_combatrange)
	{
		strafemove = TRUE;
		vieworg = enemyorg;
	}
	else
		vieworg = ai.nav_destination;		

	ang = vectoangles(vieworg - ai.origin);
	ai.ideal_yaw = ang_y;
	
//	if(((ai.think_state & THINK_STATE_COMBAT) || (ai.think_state == THINK_STATE_IDLE)) && !(ai.think_state & THINK_STATE_STRAFE))
	if(isattacking || (ai.think_state == THINK_STATE_IDLE))	
		vel = '0 0 0';
	else
	{
		movevec = normalize(ai.nav_destination-ai.origin);

		if(ai.think_state & THINK_STATE_JUMP)
			movspeed = AI_ApplyMovement_Jump(ai);
		else
		if((ai.think_state & THINK_STATE_STRAFE) && strafemove)
			movspeed = ai.strafe_mov_func(ai);
		else
		if(ai.think_state & THINK_STATE_COMBAT_RANGED)
			movspeed = ai.speed_ranged;
		else		
		if(ai.think_state & THINK_STATE_MOVEMENT_COMBAT)
			movspeed = ai.speed_combat;
		else
		if(ai.think_state & THINK_STATE_HUNTING)
			movspeed = ai.speed_combat;
		else
			movspeed = ai.speed_default;

		if(!strafemove)
		{
			ang = ai.angles;
			ang_x = ang_x*-1;
			makevectors(ang);
			ai_forwardspeed = movspeed;
		}
		
		if(ai.jump_time)
		if(time >= ai.jump_time)
		{
			jumping = TRUE;
			ai.jump_time = 0;
//			movspeed = ai.jump_speed/ai.strafespeed;
			ai.flags = ai.flags - (ai.flags & FL_ONGROUND);
		}		
		
		vel = v_forward*ai_forwardspeed*(1-ai.strafespeed)+movevec*movspeed*ai.strafespeed;

//		if(strafemove)
//			vel = movevec*movspeed*ai.strafespeed;
//		else
//			vel = movevec*movspeed;//*(1-ai.strafespeed)+movevec*movspeed*ai.strafespeed;
		vel_z = 0;
	}
	
//	te_spark(ai.nav_destination, '0 0 1000', 100);
	Func_oself(ai, ChangeYaw);
	
	mobiledist = vlen(vel - ai.walkvel);
	mobiledist = min(mobiledist, ai.mobility_strength*frametime);
	ai_vel = '0 0 0';
	
	if(jumping)
	{
	//	vel_z = ai.jump_height;
		vel_z = (ai.jumpelevation-ai.origin_z)*4;
		ai.angles_y = ai.ideal_yaw;
		ai.velocity = vel;
		ai_vel = vel;
	}
	else
	if((ai.think_state & THINK_STATE_JUMP) && !(ai.flags & FL_ONGROUND))
	{
		ai.velocity_x = vel_x;
		ai.velocity_y = vel_y;
	}
	else
	if((ai.flags & FL_ONGROUND) || time < ai.strafe_time)
		ai.walkvel = ai_vel = vel;

	if(ai.movetype == MOVETYPE_WALK && (ai.flags & FL_ONGROUND))
	//	ai.walkvel = ai_vel = ai.walkvel + normalize(vel - ai.walkvel)*mobiledist;
		ai.velocity = ai.walkvel;
	else
	if(ai.flags & FL_ONGROUND)
	{
		if(time >= ai.strafe_time)
			ai.velocity = ai.velocity - normalize(ai.velocity)*min(vlen(ai.velocity), 500*frametime);
	
		if((ai.walkvel+ai.velocity)*(ai.walkvel+ai.velocity) > 0)
		{			
			if(time >= ai.walkmovetime+0.2 || !ai.walkmovetime || ai.istossed)
			if((aiwalkedthisframe < 1 && (time >= walktime && (ai == list_walkchain || !list_walkchain || ai.istossed))) || (time >= ai.walkmovetime+0.4))	
			{
				walkmoved = TRUE;
				
				if(ai.istossed)
				{
					ai.walkmovetime = 0;
					ai.istossed = FALSE;
				}
			
				if(ai.enemy.structural_health)
				if(dist*dist <= 128*128)
				{
					org = GetWallCombatOrigin(ai.enemy);
					if(org_z > ai.origin_z)
					{
						ai.risen = TRUE;
						setorigin(ai, ai.origin+'0 0 2');
					}
				}
			
				ang = vectoangles(ai.walkvel+ai.velocity);
				if(!ai.walkmovetime)
					walkdist = 0.2;
				else
					walkdist = time - ai.walkmovetime;

				maxdist = targetorg - ai.origin;
				walkdist = min(walkdist, 0.25);	
					
				ai.lastwalkmoveorigin = ai.origin;
				org = ai.origin;
				
				vel = (ai.walkvel+ai.velocity)*walkdist;
				if(vel*vel > maxdist*maxdist)
					vel = maxdist;
				
				walkvelmovevelocity = vlen(vel);
				WalkMove(ai, ang_y, walkvelmovevelocity);
				ai.walkmovevel = (ai.origin - org)*(1/0.2);
				ai.walkmovedist = vlen(ai.origin - org)/walkvelmovevelocity;
				ai.walkmovetime = time;
				ai.iswalkmoving = TRUE;
				aiwalkedthisframe+=1;
			//	walktime = time+frametime*2;
			//	WalkChain_Remove(ai);
				
				if(!ai.walkmovedist)
				{
					ai.iswalkmoving = FALSE;
					ai.SendFlags = ai.SendFlags | SFL_MOVE;
				}				
			}
			else
			{
				ai.walkmovetime = 0;
				WalkChain_Append(ai);
			}
		}
		else
		if(ai.iswalkmoving)
		{
			ai.iswalkmoving = FALSE;
			ai.walkmovetime = 0;
			ai.SendFlags = ai.SendFlags | SFL_MOVE;
			WalkChain_Remove(ai);
		}
	}
	else
	{
		ai.iswalkmoving = FALSE;
		ai.walkmovetime = 0;
		ai.istossed = TRUE;
		if(time < ai.strafe_time)
		{
			ai.subvelnextframe = ai.walkvel;
			ai.velocity = ai.velocity + ai.walkvel;
		}
			WalkChain_Remove(ai);
		
	}
}

float printed;
.float	isskippednavai;

void AI_Navigation(entity ai) =
{
	local float founddest, updateorder, moved, advancewalklist;

/*	if(!(ai.think_state & THINK_STATE_JUMP))
	{
		ai.jumpelevation = ai.origin_z+80;
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_DODGE);
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_STRAFE);
		ai.trytododge = FALSE;
		ai.think_state = ai.think_state | THINK_STATE_JUMP;
		ai.jump_state = 0;
		ai.jump_time = 0;	
	}*/
	
	if(ai.think_state & THINK_STATE_JUMP)
	if(ai.jump_state == 3)
	if(time >= ai.animend_time)	
	{
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_JUMP);
		ai.jump_state = 0;
		ai.jumpelevation = 0;
	}	
	
	if(time >= ai.navigation_time)
		ai.trytododge = FALSE;	
	
	if(ai.strafe_time)
	if(time >= ai.strafe_time)
	{
		ai.strafe_time = 0;
		ai.jump_time = 0;
		ai.dodge_time = 0;
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_DODGE);
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_STRAFE);	
	}

	if(!(ai.think_state & THINK_STATE_SPRING))
	if(!(ai.think_state & THINK_STATE_JUMP))
	{
		if(!((ai.think_state & THINK_STATE_SIGHT) && ai.sight_nomove && time < ai.sight_time))
		{
			if(time >= ai.navigation_time || ai.trytododge)
			if(!ai.strafe_time)
			{
				if(ai.think_state & THINK_STATE_WAYPOINT)
				if(!ai.enemy)
					updateorder = TRUE;
					
				if(ai.enemy)
					updateorder = TRUE;
					
				if(time >= ai.navigation_time)
				if(ai.think_state & THINK_STATE_MOVING)
					updateorder = TRUE;
					
				if(updateorder)
				{
					if(ai.think_state & THINK_STATE_WAYPOINT)
					if(!ai.enemy)
						founddest = AI_UpdateWaypointStatus(ai);

					if(ai.enemy)
					if(!(ai.think_state & THINK_STATE_DODGE))
						founddest = AI_UpdateCombatStatus(ai);			

					if(ai.enemy)
						AI_CombatNavigation(ai, founddest);
					else
					if(time >= ai.navigation_time)
					if(ai.think_state & THINK_STATE_MOVING)
						AI_WalkNavigation(ai, founddest);

					ai.trytododge = FALSE;
					ai.navigation_time = time + ai.mobility_rate;
				
					if(updatenavorder)
					{
						ai.sortstate_prev = ai.sortstate;
						ai.sortstate = 0;
					
						updatenavorder = FALSE;
						navtime = time+frametime*4;
						NavChain_Remove(ai);
					}
				}
			}
		}
	}
	
	if(time >= walktime)
		advancewalklist = TRUE;
	
	if(!(ai.think_state & THINK_STATE_MOVING))
	if(ai.walkchain || ai.walkchain_prev || ai == list_walkchain)
	{
		WalkChain_Remove(ai);
		ai.iswalkmoving = FALSE;
		ai.walkmovetime = 0; 
		ai.SendFlags = ai.SendFlags | SFL_MOVE;
	}
	
	if(!(ai.think_state & THINK_STATE_SPRING))
	if(ai.think_state & THINK_STATE_MOVING)
	{
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_TURNING);
		AI_ApplyMovement(ai);
		moved = TRUE;
	}
	else
	if(ai.think_state & THINK_STATE_TURNING)
	if(ai.angles_y - ai.ideal_yaw > 0.5 || ai.angles_y - ai.ideal_yaw < -0.5)
		Func_oself(ai, ChangeYaw);
	else
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_TURNING);
		
	if(ai == list_walkchain)
	if(advancewalklist)
		WalkChain_Remove(ai);
}

void AI_Hunt(entity ai) =
{
	local vector eyepos, soundpos, dist, ang, org, distfrominsidetile, traceend;
	local float founddist, neardist, angfloor, angceil, angfloordiff, angceildiff, wallnum, secondarywallnum, foundorg, attilecenter, oppositedir, sthealth;
	local entity tile;

	if(!(ai.think_state & THINK_STATE_SIGHT))
	if(!(ai.think_state & THINK_STATE_WAYPOINT))
	if(!ai.enemy)
	{
		eyepos = EntCenter(ai);
		soundpos = ai.hunted_waypoint;
		soundpos_z = ai.origin_z;//eyepos_z;
		traceend = soundpos;
		traceend_z = eyepos_z;

		founddist = 96+ai.maxs_x;
		neardist = 411;//300+ai.maxs_x;
		dist = soundpos - eyepos;
		distfrominsidetile = soundpos - ai.inside_tile.origin;

		if(dist*dist <= founddist*founddist)
		{
			ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_HUNTING);
			ai.huntstarttime = 0;
			RemoveCombatStates(ai);
		//	ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_MOVING);
			return;
		}
		
		if(!ai.enemy)
		{
			traceline(eyepos, traceend, FALSE, ai);
		
			if(trace_fraction < 1 || dist*dist > grid_roomwidth*grid_roomwidth)//*neardist ||*/ distfrominsidetile*distfrominsidetile > 411*411)
			{
				ang = vectoangles(dist);
				angfloor = floor(ang_y/90);
				angceil = ceil(ang_y/90);
				
				angfloordiff = PositiveAngleDifference(ang_y/90, angfloor);
				angceildiff = PositiveAngleDifference(angceil, ang_y/90);
				
				if(angfloordiff <= angceildiff)
				{
					wallnum = angfloor;
					secondarywallnum = angceil;
				}
				else
				{
					wallnum = angceil;
					secondarywallnum = angfloor;
				}
				
				if(wallnum > 3)
					wallnum -= 4;
				if(secondarywallnum > 3)
					secondarywallnum -= 4;
			
				if(ai.continuehuntnavpoint)
				if(ai.lasthuntdir != -1)
					wallnum = ai.lasthuntdir;
			
				if(ai.inside_tile)
				{
					foundorg = TRUE;
						
					dist = ai.inside_tile.origin-ai.origin;
					if(dist*dist <= 96*96)
						attilecenter = TRUE;

					if(attilecenter || ai.continuehuntnavpoint)
					{
						if(ai.lasthuntdir != -1)
						{
							oppositedir = ai.lasthuntdir+2;
							if(oppositedir > 3)
								oppositedir -= 4;
						}
						
						if(oppositedir == wallnum && ai.lasthuntdir != -1)	// don't run back and forth
						{
							wallnum = secondarywallnum;
							sthealth = ai.inside_tile.(tile_room_side_structural_health[wallnum]);	
						}
						else	// forward left or right
						{
							sthealth = ai.inside_tile.(tile_room_side_structural_health[wallnum]);	
							
							if(sthealth == -1)
							if(secondarywallnum != ai.lasthuntdir)	//don't go back yet
							{
								wallnum = secondarywallnum;
								sthealth = ai.inside_tile.(tile_room_side_structural_health[wallnum]);
							}
						}

						if(sthealth == -1)	// try to continue straight
						{
							wallnum = ai.lasthuntdir;
							sthealth = ai.inside_tile.(tile_room_side_structural_health[wallnum]);	
						}
						
						if(sthealth == -1)	// try to go the long way around
						{
							wallnum = secondarywallnum + 2;	
							if(wallnum > 3)
								wallnum -= 4;
							
							sthealth = ai.inside_tile.(tile_room_side_structural_health[wallnum]);
							
							if(sthealth == -1)				// go back
							{
								if(ai.lasthuntdir != -1)
									wallnum = oppositedir;
								else
									foundorg = FALSE;
							}
						}						
						
						if(foundorg)
						{
							ang_y = wallnum*90;
							makevectors(ang);
							org = ai.inside_tile.origin+v_forward*grid_roomwidth;
							
							ai.lasthuntdir = wallnum;
						}
					}
					else
						org = ai.inside_tile.origin;
				}
			}
			
			if(!foundorg)
				org = soundpos;
			
			ai.waypointstarttime = time;
			ai.think_state = ai.think_state | THINK_STATE_MOVING | THINK_STATE_MOVEMENT_COMBAT | THINK_STATE_WAYPOINT;
			ai.nav_destination_waypoint = org;					
		}
		
		ai.continuehuntnavpoint = FALSE;
	}
}

void AI_SortPriorities(entity ai) =
{
	local float badyaw;
	local vector ang;

	if(ai.resethometime)
	if(time >= ai.resethometime)
	{
		ai.resethometime = 0;
		ai.startorigin = ai.origin;
	}
	
	if(ai.nextenemy)
	{
		ai.enemy = ai.nextenemy;
		ai.nextenemy = world;
	}

	AI_WatchForEnemies(ai);

	if(ai.think_state & THINK_STATE_HUNTING)
		AI_Hunt(ai);	
	
	if(ai.think_state & THINK_STATE_SIGHT)
	{
		RemoveCombatStates(ai);
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_WAYPOINT);
		ai.waypointstarttime = 0;
		AI_Stop(ai);
	
		if(!ai.sight_time)
		{
			ai.sight_time = time+1;//frameduration(ai.modelindex, ai.framegroup_sight);
			if(ai.enemy)
			{
				if(!ai.enemy.movetype)
					ang = vectoangles(GetWallCombatOrigin(ai.enemy) - ai.origin);
				else
					ang = vectoangles(ai.enemy.origin - ai.origin);
				
				ang_y = ai.angles_y - ang_y;
				if(ang_y > 180)
					ang_y -= 360;
				if(ang_y < -180)
					ang_y += 360;
				if(ang_y < -55 || ang_y > 55)
					badyaw = TRUE;
			}	

			if(badyaw || !ai.framegroup_sight)
				Event(ai, EVENT_SIGHT);
		}
		
		if(time >= ai.sight_time || badyaw)
		{
			ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_SIGHT);
			ai.sight_time = 0;
		}
	}
	
	if(ai.think_state & THINK_STATE_SPRING)
	if(time >= ai.animend_time)
	{
		ai.think_state = ai.think_state - (ai.think_state & THINK_STATE_SPRING);
		setsize(ai, ai.mins, ai.trap_newmaxs);
	}
}

void AI_Animate(entity ai) =
{
	local float fg_upper, fg_upper_alt, fg_lower, fg_lower_alt, fg_strafe, distcreepstart, distcreepend, roundbboxwidth;
	local vector dist, enemyorg;
	
	if(ai.think_state & THINK_STATE_JUMP)
		AI_HandleJumpState(ai);
	
	if(ai.think_state & THINK_STATE_JUMP)
		return;
	
	if(ai.think_state & THINK_STATE_ATTACK)
		return;

	if(time < ai.animend_time)
		return;
		
	if(ai.think_state == THINK_STATE_IDLE)
	{
	//	UpdateFrameGroup2(ai, ai.framegroup_idle, ai.framegroup_idle, TRUE, TRUE, FALSE, FALSE);
	//	UpdateFrameGroup(ai, ai.framegroup_idle, TRUE, FALSE, 0);
		SetAnimation(ai, ai.framegroup_idle_x, ai.framegroup_idle_y, TRUE, FALSE);
	}
	else
	if(ai.think_state & THINK_STATE_SIGHT)
	//	UpdateFrameGroup(ai, ai.framegroup_sight, FALSE, TRUE, 0);	
		SetAnimation(ai, ai.framegroup_sight_x, ai.framegroup_sight_y, FALSE, TRUE);
	else
	if(ai.think_state & THINK_STATE_MOVING)
	{
		if(time < ai.animend_time)
			return;
		
		if((ai.think_state & THINK_STATE_STUCK))// && ai.velocity*ai.velocity < 0.01)//ai.lastorigin == ai.origin)
		//	UpdateFrameGroup(ai, ai.framegroup_idle, TRUE, FALSE, 0);
			SetAnimation(ai, ai.framegroup_idle_x, ai.framegroup_idle_y, TRUE, FALSE);
		else
		{
			if(ai.think_state & THINK_STATE_MOVEMENT_COMBAT)
				SetAnimation(ai, ai.framegroup_move_run_x, ai.framegroup_move_run_y, TRUE, FALSE);
			else
				SetAnimation(ai, ai.framegroup_move_default_x, ai.framegroup_move_default_y, TRUE, FALSE);
		}
/*		if(ai.frame != ai.framegroup_move_default && ai.frame != ai.framegroup_move_combat && ai.frame != ai.framegroup_move_start && !(ai.think_state & THINK_STATE_MOVEMENT_COMBAT)) 
		{
		//	UpdateFrameGroup(ai, ai.framegroup_move_start, FALSE, FALSE, 0);
			SetAnimation(ai, ai.framegroup_move_start_x, ai.framegroup_move_start_y, FALSE, FALSE);
			}
		else
		if(!(ai.frame == ai.framegroup_move_start && time < ai.frame1time+ai.framegroup_move_start_dur))
		{
			if(!ai.enemy.movetype)
			{
				enemyorg = GetWallCombatOrigin(ai.enemy);			
				roundbboxwidth = ai.enemy.combatwidth;
			}
			else
			{
				roundbboxwidth = ai.enemy.maxs_x*1.414;
				roundbboxwidth += ai.enemy.roundbboxwidthofs;
				enemyorg = ai.enemy.origin;
			}
		
			dist = ((ai.origin+'0 0 1'*ai.mins_z) - (enemyorg+'0 0 1'*ai.enemy.mins_z));
			if(ai.think_state & THINK_STATE_MOVEMENT_COMBAT)
			{
				distcreepstart = ai.meleerange + roundbboxwidth;
				distcreepend = 0;
			}
			else
			{
				distcreepstart = 196 + roundbboxwidth;
				distcreepend = 128 + roundbboxwidth;
			}			
			
			if(ai.think_state & THINK_STATE_MOVEMENT_COMBAT)
				UpdateFrameGroup(ai, ai.framegroup_move_run, TRUE, FALSE, 0);
			else
			if ((ai.frame != ai.framegroup_move_combat && dist*dist > distcreepstart*distcreepstart)
			|| (ai.frame == ai.framegroup_move_combat && dist*dist > distcreepend*distcreepend))
				UpdateFrameGroup(ai, ai.framegroup_move_combat, TRUE, FALSE, 0);
			else
			//	UpdateFrameGroup2(ai, fg_upper, fg_lower, TRUE, TRUE, FALSE, FALSE);	
				UpdateFrameGroup(ai, ai.framegroup_move_default, TRUE, FALSE, 0);
		}*/
	}	
	else
	if(ai.think_state & THINK_STATE_TRAP)
	//	UpdateFrameGroup(ai, ai.framegroup_trap, TRUE, FALSE, 0);	
		SetAnimation(ai, ai.framegroup_trap_x, ai.framegroup_trap_y, TRUE, FALSE);
}

void AI_ClearTimers(entity ai) =
{
//	if(ai.frame != ai.framegroup_idle)
//		ai.idle_sound_time = 0;
	
//	if(ai.frame != ai.framegroup_move_combat)
//		ai.creep_sound_time = 0;
}

void AI_Sound(entity ai) =
{
	if((ai.think_state == THINK_STATE_IDLE) && time >= ai.idle_sound_time)
	{
		ai.idle_sound_time = time+ai.idle_sound_interval*0.5+random()*0.5*ai.idle_sound_interval;
		Event(ai, EVENT_IDLE);
	}
	else
	if((ai.think_state & THINK_STATE_WAYPOINT) && time >= ai.creep_sound_time)
	{
		ai.creep_sound_time = time+ai.creep_sound_interval*0.5+random()*0.5*ai.creep_sound_interval;
		Event(ai, EVENT_CREEP);
	}	
}

void AI_Think(entity ai) =
{
	local float falling;

//	if(ai.health <= 0)
		return;

	if(ai.movetype == MOVETYPE_STEP)
	if(!(ai.flags & FL_ONGROUND))
		falling = TRUE;
	
	if(!falling)
		AI_SortPriorities(ai);
	
	AI_Navigation(ai);
	
	if(!falling)
		AI_Combat(ai);

	AI_Animate(ai);
	AI_Sound(ai);
}