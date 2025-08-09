float SendWound(entity viewer, float sendflags) =
{
	WriteByte(MSG_ENTITY, ENT_WOUND);	
	WriteEntity(MSG_ENTITY, self.parent);
	WriteLong(MSG_ENTITY, self.spawntime*10);
	WriteCoord(MSG_ENTITY, self.angles_y);
	WriteShort(MSG_ENTITY, self.woundinfo_x);	// bone number
//	WriteShort(MSG_ENTITY, self.woundinfo_y);	// extension bone number
//	WriteShort(MSG_ENTITY, self.woundinfo_z);	// dist from source bone
	WriteCoord(MSG_ENTITY, self.woundofs_x);
	WriteCoord(MSG_ENTITY, self.woundofs_y);
	WriteCoord(MSG_ENTITY, self.woundofs_z);
	
	return TRUE;
}

void SpawnWound(entity victim, float bonenum, vector ofs, float angyaw) =//float distfromsourcebone, float angyaw) =
{
	local entity e;
	e = spawn();
	setmodel(e, ammo_grenade_model);
//	setattachment(e, victim, bonenum);
	e.tag_entity = victim;
	e.tag_index = bonenum;
	setorigin(e, ofs);
	e.scale = 0.2;
//	setorigin(e, woundofs);
	e.angles_y = angyaw;
	e.spawntime = time;
	e.woundinfo_x = bonenum;
//	e.woundinfo_y = extensionbonenum;
//	e.woundinfo_z = distfromsourcebone;
	e.woundofs = ofs;
//	print("angy: ");print(ftos(e.angles_y));print("\n");
	e.parent = victim;
	e.SendEntity = SendWound;
	e.SendFlags = SFL_ISNEW;
	e.nextthink = time + (0.05 + 0.395 + 0.3)*8 + 1;
	e.think = Remove_self;
}

//skel_build(); parent.skeletonindex = 0; gettaginfo(); parent.skeletonindex = properskeletonindex; entattag.origin = gettaginfo(); entattag.angles = vectoangles(v_forward, v_up);

void InflictWound(entity e, vector hitpos, vector hit_surface_normal) =
{
	local vector org, ofs, ang, diff, shortest_diff, sourcebone_ofs, distfromsourcebone_diff, b_ang, bone_org, bone_angles, ent_forward, ent_right, ent_up, b_forward, b_right, b_up, sourcebone_forward, sourcebone_right, sourcebone_up;
	local float count, dist, closest_bone, boneindex;

//	ang = e.angles;
//	ang_x = ang_x*-1;
//	makevectors(ang);
//	ent_forward = v_forward;
//	ent_right = v_right;
//	ent_up = v_up;

	for(count = 1; count <= e.skeleton_numbones; count+=1)
	{
/*		ofs = skel_get_boneabs(e.skeletonindex, count);
		
		b_forward = v_forward;
		b_right = v_right;
		b_up = v_up;
		
		dist = vlen(ofs);
		ang = vectoangles(ent_forward*ofs_x - ent_right*ofs_y + ent_up*ofs_z);//vectoangles(ofs); // angle from ent origin to bone in worldspace
	//	ang += e.angles;
	//	b_ang = ang;
		ang_x = ang_x*-1;
		makevectors(ang);
		org = e.origin+v_forward*dist;*/

		org = gettaginfo(e, count);
		
		diff = hitpos - org;
		if((diff*diff < shortest_diff*shortest_diff && closest_bone) || !closest_bone)
		{
			closest_bone = count;
		//	sourcebone_forward = b_forward;
		//	sourcebone_right = b_right;
		//	sourcebone_up = b_up;
		//	sourcebone_ofs = ofs;
		//	bone_angles = b_ang;
		//	distfromsourcebone_diff = diff;
		//	bone_org = org;
			shortest_diff = diff;
		}
	}

/*	gettaginfo(e, boneindex);
	ang = vectoangles(v_forward);
	b_ang_x += ang_x;
	b_ang_y += ang_y;
	ang = vectoangles(v_up);
	b_ang_z += ang_x+90;
	
	ang = vectoangles(shortest_diff);
	ang = ang - b_ang;
	
	ang_x = ang_x*-1;
	makevectors(ang);
	ofs = v_forward*vlen(shortest_diff);*/
	
//	cb_org = gettaginfo(e, closest_bone);
//	cbp_org = gettaginfo(e, gettaginfo_parent);
	
	b_ang = vectoangles2(v_forward, v_up);
	ang = vectoangles(shortest_diff);
	ang = ang - b_ang;
	ang_x = ang_x*-1;
	makevectors(ang);
	ofs = v_forward*vlen(shortest_diff);

	
/*	ang = vectoangles(v_forward*shortest_diff_x + v_right*shortest_diff_y + v_up*shortest_diff_z);
	ang_x = ang_x*-1;
	makevectors(ang);
	ofs = v_forward*vlen(shortest_diff);*/
	
/*	for(boneindex = closest_bone; boneindex; boneindex = gettaginfo_parent)
	{
		gettaginfo(e, boneindex);
		ang = vectoangles(gettaginfo_forward);
		b_ang_x += ang_x;
		b_ang_y += ang_y;
		ang = vectoangles(gettaginfo_up);
		b_ang_z += ang_z;
	}
	
	b_ang += e.angles;
	b_ang_x = b_ang_x*-1;
	
	makevectors(b_ang);
	ang = vectoangles(v_forward*shortest_diff_x -v_right*shortest_diff_y + v_up*shortest_diff_z);
	
	ang_x = ang_x*-1;
	makevectors(ang);
	ofs = v_forward*vlen(shortest_diff);*/
	
/*	ofs = hitpos - e.origin;
	ang = vectoangles(ofs);
//	ang += e.angles;
	ang_x = ang_x*-1;
	makevectors(ang);
	ofs = v_forward*vlen(ofs); // wound origin in modelspace
	
	b_ang = vectoangles(sourcebone_forward*sourcebone_forward_x - sourcebone_right*sourcebone_forward_y + sourcebone_up*sourcebone_forward_z);	//angle of bone in modelspace
	
	ang = vectoangles(ofs - sourcebone_ofs);
	
	ang = ang - b_ang; // angle from bone to wound in modelspace;
	
	
//		ang = vectoangles(sourcebone_forward*distfromsourcebone_diff_x - sourcebone_right*distfromsourcebone_diff_y + sourcebone_up*distfromsourcebone_diff_z);	//angle from bone to wound in modelspace
	ang_x = ang_x*-1;
	makevectors(ang);
	ofs = v_forward*vlen(distfromsourcebone_diff);*/
	ang = vectoangles(hit_surface_normal) - e.angles;

	SpawnWound(e, closest_bone, ofs, ang_y);//distfromsourcebone, ang_y-trace_ent.angles_y);
}

void TossObject(entity e, vector dmgvel) =
{
	if(e.movetype == MOVETYPE_WALK
	|| e.movetype == MOVETYPE_STEP
	|| e.movetype == MOVETYPE_FLY
	|| e.movetype == MOVETYPE_TOSS
	|| e.movetype == MOVETYPE_FLYMISSILE
	|| e.movetype == MOVETYPE_BOUNCE
	|| e.movetype == MOVETYPE_BOUNCEMISSILE)
	{
	/*	if(e.movetype == MOVETYPE_STEP)
		{
			e.movetype = MOVETYPE_BOUNCE;
			e.ai_bouncetime = time+0.2;
		}*/
								
		if(e.health <= 0)
		if(time >= e.death_time)
			e.avelocity_y = (100+random()*150)*(1 - 2*min(1, floor(random()*2)));
			
		if(e.class == CLASS_BODYPARTICLE)
		{
			e.pushvel = e.pushvel + dmgvel*3;
			e.SendFlags = e.SendFlags | SFL_PUSHVEL;
		}
		else
		{
			if(e.health <= 0)
				e.velent_remove = TRUE;
			e.velocity = e.velocity + dmgvel;
		}
		
		e.flags = e.flags - (e.flags & FL_ONGROUND);
		VelocityChain_Add(e);
	}
}

vector AnimateDeath(entity victim) =
{
	local float r;
	local vector deathframe, e_mins, e_maxs;

	if(victim.numframegroups_death)
	{
		r = min(victim.numframegroups_death-1, floor(random()*victim.numframegroups_death));
		deathframe = victim.(framegroup_death[r]);
	}
	else
		deathframe = victim.(framegroup_death[0]);

	e_maxs = victim.maxs;
	e_mins = victim.mins;
	e_maxs_z = victim.mins_z+victim.maxs_x*0.75;
	victim.solid = SOLID_CORPSE;
	victim.movetype = MOVETYPE_BOUNCE;
	setsize(victim, e_mins, e_maxs);	
	victim.death_time = time+1;//frameduration(victim.modelindex, deathframe);
		
	return deathframe;
}

void Kill(entity victim) =
{
	local vector deathframe;

	if(victim.class == CLASS_PLAYER)
	{
		deathframe = AnimateDeath(victim);
		victim.blur_death_time = time;
	//	victim.movetype = MOVETYPE_TOSS;
		victim.respawntime = time + 5;
//		Event(victim, EVENT_DEATH);
//		UpdateFrameGroup2(victim, deathframe, deathframe, FALSE, FALSE, TRUE, TRUE);
		SetAnimation(victim, deathframe_x, deathframe_y, FALSE, TRUE);
	}
	else
	if(victim.class == CLASS_AI)
	{
		deathframe = AnimateDeath(victim);
	//	UpdateFrameGroup(victim, deathframe, FALSE, TRUE, 0);
		SetAnimation(victim, deathframe_x, deathframe_y, FALSE, TRUE);
	}
	else
	if(victim.class == CLASS_WALL)
	{
	//	victim.nextthink = time+frametime;
	//	victim.think = Kill_Wall;
		Func_oself(victim, Kill_Wall);
	}
	else
	if(victim.class == CLASS_ROOM)
	{
	//	victim.nextthink = time+frametime;
	//	victim.think = Kill_Wall;
		Func_oself(victim, Kill_Wall);
	}
}

vector GetWallCombatOrigin(entity wall) =
{
	local entity tile;
	local float wallnum, side, distfromcenter;
	local vector ang, org;
	
	if(wall.class == CLASS_ROOM && wall.variant == ROOM_CARVED)
	{
		if(wall.parent)
			tile = wall.parent;
		else
			tile = wall;
		wallnum = wall.angles_y/90;
		side = tile.(tile_room_side[wallnum]);
		if(wall.structural_health == 2 || ((side & ROOMSIDE_WALL) && wall.structural_health == 1))
			distfromcenter = 0.3;
		else
			distfromcenter = 0.49;

		ang_y = wall.angles_y;
		makevectors(ang);				
		org = wall.origin+v_forward*grid_roomwidth*distfromcenter+'0 0 24';	
		wall.combatwidth = 8;
	}
	else
	{
		ang = wall.angles;
		makevectors(ang);
		if(wall.structural_health == 3)
		{
			wall.combatwidth = 12;
			org = wall.origin+v_forward*-16;
		}
		else
		if(wall.structural_health == 2)
		{
			wall.combatwidth = 8;
			org = wall.origin+v_forward*-24+v_right*(16-random()*32)+'0 0 38';
		}
		else
		{
			wall.combatwidth = 0;
			org = wall.origin+v_forward*-48+'0 0 64';
		}
	//	te_spark(org, '0 0 1000', 100);
	}
		
	return org;
}

void DropEnt() =
{
	droptofloor();//self.angles_y, 100);
}

void Damage(entity victim, entity sourceent, entity attacker, float dmg, float struct_dmg, vector dmgorg, vector dmgvel) =
{
	local float fg_lower, objrange, distfromcenter, wallnum, side, r, punchforce, velforce, causepain, punchyawdir, paineffectratio, justdied, gibbing, btimeleft, btimeadd, timeleft, timetotal, blurintensity, dmgratio;
	local vector painframe, ang, org, diff, obsang, deathvelsource, normdmgvel;
	local entity tile, damagevictim;

	if(victim.class == CLASS_BODYPARTICLE)
		damagevictim = victim.parent;
	else
		damagevictim = victim;
	
	if(sourceent.class == CLASS_WEAPON)
	if(victim.fleshtype == FLESHTYPE_FLESH)
		Event(sourceent, EVENT_HIT_FLESH);
	else
	if(victim.fleshtype == FLESHTYPE_BONE)
		Event(sourceent, EVENT_HIT_BONE);
	else
	if(victim.fleshtype == FLESHTYPE_STONE)
		Event(sourceent, EVENT_HIT_STONE);
	else
	if(victim.fleshtype == FLESHTYPE_DIRT)
		Event(sourceent, EVENT_HIT_STONE);
	else
	if(victim.fleshtype == FLESHTYPE_WOOD)
		Event(sourceent, EVENT_HIT_STONE);
	else
	if(victim.fleshtype == FLESHTYPE_METAL)
		Event(sourceent, EVENT_HIT_STONE);
		
	if(dmgvel_z < 0)
		dmgvel_z = dmgvel_z*-1;
//	if(victim.flags & FL_ONGROUND)
//	if(victim.health <= 0)
	//	dmgvel_z = bound(20, dmgvel_z*0.5, 40);
//	else
//	if(sourceent.class == CLASS_WEAPON)
//		dmgvel_z = dmgvel_z*0.5;
	
	if(!damagevictim.max_health && !damagevictim.structural_health)
		velforce = 1.5;
	else	
	if(struct_dmg && damagevictim.structural_health > 0)
	{
		if(sourceent.class != CLASS_SPELL && sourceent.class != CLASS_WEAPON)		// is radius damage
		if(victim.class == CLASS_ROOM && victim.variant == ROOM_CARVED)
		{
			if(victim.parent)
				tile = victim.parent;
			else
				tile = victim;
			wallnum = victim.angles_y/90;
			side = tile.(tile_room_side[wallnum]);
			if(victim.structural_health == 2 || ((side & ROOMSIDE_WALL) && victim.structural_health == 1))
				distfromcenter = 0.25;
			else
				distfromcenter = 0.45;

			ang_y = victim.angles_y;
			makevectors(ang);				
			org = victim.origin+v_forward*grid_roomwidth*distfromcenter+'0 0 32';	
			objrange = 96;
		}
		else
		{
			if(victim.class == CLASS_WALL)
				objrange = 128;
		
			org = victim.origin;
		}
			
		diff = org - sourceent.origin;

		if(!objrange || diff*diff <= objrange*objrange)
		{
			obj_structural_health_prev = damagevictim.structural_health;
			damagevictim.structural_health = max(0, damagevictim.structural_health - struct_dmg);
			
			if(victim.structdmgfunc)
				Func_oself(victim, victim.structdmgfunc);
				
			if(damagevictim.max_health)
			{
				causepain = 2;
				if(damagevictim.structural_health == 0)
				{
					punchforce = 4;
					velforce = 1;
				}
				else
				{
					punchforce = 1;
					velforce = 0.5;
				}
			}
			else
			if(damagevictim.structural_health == 0)
			{
				Kill(damagevictim);
			//	if(attacker.risen)
				if(attacker.movetype == MOVETYPE_STEP)
				if(sourceent.class != CLASS_SPELL)
				{
					if(attacker.think_state & THINK_STATE_HUNTING)
					if(damagevictim == attacker.inside_tile || damagevictim.inside_tile == attacker.inside_tile)
						attacker.continuehuntnavpoint = TRUE;
					
					attacker.velocity += '0 0 1';
				}
			}
		}
	}
	else
	if(dmg && damagevictim.max_health && damagevictim.health > damagevictim.max_health*-0.25)		// has not gibbed yet
	{
		damagevictim.health = damagevictim.health - dmg;	// damage

		if(damagevictim.health <= 0)	// is dead now or was already dead
		{
			punchforce = 4;
		
			if((damagevictim.health <= damagevictim.max_health*-0.25 && damagevictim.gibfunc) || (damagevictim.bodyflags & BFL_ALWAYSGIB))	// is gibbing
				gibbing = TRUE;
				
			if(damagevictim.health+dmg > 0)	// just died
			{
				justdied = TRUE;
			
				if(damagevictim.aiflags & AIFL_MINIBOSS)
					respawntime_ai_miniboss = time+120+random()*360;
			
				if(!gibbing)
				if(sourceent.class == CLASS_PROJECTILE && sourceent.variant == PROJ_GRENADE)
					velforce = 1;
				else
				if(sourceent.class == CLASS_WEAPON)
				{
					if(sourceent.class == CLASS_WEAPON)
					{
						velforce = 1;
						deathvelsource = attacker.origin;
					}
					else
					{
						deathvelsource = sourceent.origin;
						velforce = 1;	
					}
					
					normdmgvel = normalize(dmgvel);
					deathvelsource_z = victim.origin_z;
					ang = vectoangles(deathvelsource - victim.origin);
					
					ang_y = AngleDifference(damagevictim.angles_y, ang_y);

					if(ang_y > -55 && ang_y < 55)
					{
						ang = vectoangles(dmgvel*-1);
						ang_y = AngleDifference(damagevictim.angles_y, ang_y);
						damagevictim.angles_y = damagevictim.angles_y+ang_y*-0.5;
						damagevictim.ideal_yaw = damagevictim.angles_y;
						makevectors(damagevictim.angles);
					}
					else
						makevectors(ang);

					if(sourceent.class == CLASS_WEAPON)	
						dmgvel = normalize(v_forward*-1 + v_up*1.5)*vlen(dmgvel);
					else
						dmgvel = normalize(v_forward*-1 + '0 0 1'*normdmgvel_z)*vlen(dmgvel);
				}
				else
					velforce = 1;
					
				if(damagevictim.class == CLASS_AI)
					SpawnRandomItems(damagevictim, EntCenter(damagevictim), dmgorg, dmgvel);
			}
			else	// was already dead and not gibbing
			if(!gibbing)
			{
				dmgvel_z = max(50, dmgvel_z);
				velforce = 0.65;
			}

			if(damagevictim.class == CLASS_AI)
				RemoveAIFromThinkOrderChains(damagevictim);
			
			if(gibbing)	// is gibbing
			{
				damagevictim.gibfunc(damagevictim, dmgorg, dmgvel);
				damagevictim.SendFlags = damagevictim.SendFlags | SFL_GIB;
				setmodel(damagevictim, "null");
				damagevictim.solid = SOLID_NOT;
				damagevictim.movetype = MOVETYPE_NONE;
				VelocityChain_Remove(damagevictim);
				if(damagevictim.class != CLASS_PLAYER)
				{
					damagevictim.nextthink = time+1;
					damagevictim.think = Remove_self;
					return;
				}
			}
			else
			if(damagevictim.health+dmg > 0)	// is playing death anim
				Kill(damagevictim);
				
			if(damagevictim.class == CLASS_AI)
			if(attacker.class == CLASS_PLAYER)
				totalaikills+=1;
		}
		else	// is not dead
			causepain = 1;
	}
	else
	if(!damagevictim.max_health)	// object
		velforce = 1;
	
	if(causepain)	// victim is in pain
	if(time > damagevictim.pain_time+damagevictim.pain_resistance_time && random() < damagevictim.pain_chance && time > damagevictim.strafe_time)
	{
		if(causepain == 1)
		{
			velforce = 1;
			punchforce = 2;
		}
		
		if(damagevictim.numframegroups_pain)
		{
			r = min(damagevictim.numframegroups_pain-1, floor(random()*damagevictim.numframegroups_pain));
			painframe = damagevictim.(framegroup_pain[r]);
		}
		else
			painframe = damagevictim.(framegroup_pain[0]);
	
		if(damagevictim.framegroup_pain[0].x && !(damagevictim.think_state & THINK_STATE_TRAP) && !(damagevictim.think_state & THINK_STATE_SPRING))
		{
		/*	if(damagevictim.class == CLASS_PLAYER)
				UpdateFrameGroup2(damagevictim, -1, painframe, FALSE, FALSE, FALSE, TRUE);
			else
				UpdateFrameGroup(damagevictim, painframe, FALSE, TRUE, 0);*/
			SetAnimation(damagevictim, painframe_x, painframe_y, FALSE, TRUE);
		}
		else
			Event(damagevictim, EVENT_PAIN);
			
		if(damagevictim.class == CLASS_AI)
			damagevictim.pain_time = time+6*(1/10);//frameduration(damagevictim.modelindex, painframe);
	}
	else
	{
		if(causepain == 1)	// resisted pain
		{
			punchforce = 1;	
			velforce = 0.8;
		}
		
		if(time > damagevictim.pain_time+damagevictim.pain_resistance_time)
			Event(damagevictim, EVENT_PAIN);
	}
	
	if(damagevictim.health > 0 || justdied)
	{
		if(damagevictim.max_health <= 100)
			paineffectratio = 1 + ((1-(damagevictim.max_health/100))*0.5);
		else
			paineffectratio = 1-((1-(100/damagevictim.max_health))*0.5);

		if(!justdied)
		if(!(damagevictim.bodyflags & BFL_NONSOLID))
			velforce = velforce*paineffectratio*min(1,(dmg/(damagevictim.max_health*0.2)));
		punchforce = punchforce*paineffectratio;
		punchforce = punchforce*(1 + ((1-(damagevictim.health/damagevictim.max_health))*0.5));
	}
	
	if(punchforce)
	if(damagevictim.class == CLASS_PLAYER)
	{
		obsang = vectoangles(dmgvel*-1);
		obsang_y = damagevictim.angles_y - obsang_y;
		if(obsang_y >= 180)
			obsang_y -= 365;
		else
		if(obsang_y <= -180)
			obsang_y += 360;
			
		if(obsang_y > 0)
			punchyawdir = 1;
		else
		if(obsang_y < 0)
			punchyawdir = -1;
			
		damagevictim.punchangle_x = bound(-90, damagevictim.punchangle_x-dmg*punchforce, 90);
		damagevictim.punchangle_y = bound(-90, damagevictim.punchangle_y+dmg*punchyawdir*punchforce, 90);
		
		timeleft = max(0, damagevictim.blurtime-time);
		timetotal = damagevictim.blurtime-damagevictim.blurtime_start;
		blurintensity = (timeleft/timetotal)*damagevictim.blurintensity_start;
	//	print(ftos(blurintensity));print("\n");
		damagevictim.blurintensity_start = min(20, blurintensity+punchforce*4);
	//	victim.blurintensity = victim.blurintensity_start;
		btimeleft = max(0, damagevictim.blurtime-time);
		dmgratio = (dmg/damagevictim.max_health)*10;
		btimeadd = (dmgratio*dmgratio)*0.5+dmgratio;
		btimeadd = min(30-btimeleft, btimeadd);
		damagevictim.blurtime = time+max(0.3, btimeadd+btimeleft);
		damagevictim.blurtime_start = time;
	//	victim.blur_healthblurdecreasetime = 0;
	//	victim.blur_healthblurdecreasetime_time = 0;
	}
	else
	if(damagevictim.class == CLASS_AI)
	if(damagevictim.health > 0)
	if(damagevictim != attacker)
	if(attacker.class != CLASS_AI || random() <= 0.2)
	{
		if(!damagevictim.enemy)
		if(damagevictim.think_state & THINK_STATE_TRAP)
		{
			damagevictim.think_state = damagevictim.think_state - (damagevictim.think_state & THINK_STATE_TRAP);
			damagevictim.think_state = damagevictim.think_state | THINK_STATE_SPRING;
		//	UpdateFrameGroup(damagevictim, damagevictim.framegroup_spring, FALSE, TRUE, 0);
			SetAnimation(damagevictim, damagevictim.framegroup_spring_x, damagevictim.framegroup_spring_y, FALSE, TRUE);
		}
		else
			damagevictim.think_state = damagevictim.think_state | THINK_STATE_SIGHT;
		damagevictim.enemy = attacker;
	}
		
	if(velforce)
		TossObject(victim, dmgvel*velforce);	
}

void ExplosionDamage(entity sourceent, entity attacker, float dmg, float struct_dmg, float rad) =
{
	local entity e, nexte;
	local float dist, targdmg;
	local vector dmgvel, start, end;

	for(e = findradius_tofield(sourceent.origin, rad, chain_radiusdamage); e; e = nexte)
	{
		nexte = e.chain_radiusdamage;
	
		if(e == sourceent)
			continue;
	
		dist = vlen(e.origin - sourceent.origin);
		if(dist <= rad)
		{	
			targdmg = dmg*(1-(dist/rad));
			end = e.origin;
			end_z = 0;
			start = sourceent.origin;
			start_z = 0;
			dmgvel = normalize(end-start)*targdmg*3;
			dmgvel_z += 200*(1-(dist/rad));

			Damage(e, sourceent, attacker, targdmg, struct_dmg, EntCenter(sourceent), dmgvel);
		}
	}
}

void ClearDamagePoint(entity e, float dmgpointnum) =
{
	local float starttime;

	e.(dmgpoint_index[dmgpointnum])			= 0;
	e.(dmgpoint_soundname[dmgpointnum])		= "";
	e.(dmgpoint_dmg[dmgpointnum])			= 0;
	e.(dmgpoint_structdmg[dmgpointnum])		= 0;
	e.(dmgpoint_force[dmgpointnum])			= 0;
	e.(dmgpoint_starttime[dmgpointnum])		= 0;
	e.(dmgpoint_endtime[dmgpointnum])		= 0;
	e.(dmgpoint_dmgpos_old[dmgpointnum])	= '0 0 0';
	e.(dmgpoint_lastenthit[dmgpointnum])	= world;
	
	for(dmgpointnum = 0; dmgpointnum < MAXDAMAGEPOINTS; dmgpointnum+=1)
	{
		starttime = e.(dmgpoint_starttime[dmgpointnum]);
		if(starttime)
			return;
	}
	
	e.hasdmgpoints = FALSE;
}

void ClearAllDamagePoints(entity e) =
{
	local float count;
	
	for(count = 0; count < MAXDAMAGEPOINTS; count+=1)
		ClearDamagePoint(e, count);
}

void SetDamagePoint(entity e, string dmg_tag, string soundname, float dmg, float structdmg, float force, float starttime, float endtime) =
{
	local float dmgpointnum, dmgpointexists;
	
	for(dmgpointnum = 0; dmgpointnum < MAXDAMAGEPOINTS; dmgpointnum+=1)
	{
		dmgpointexists = e.(dmgpoint_starttime[dmgpointnum]);
		if(!dmgpointexists)
			break;
	}
	
	if(dmgpointnum >= MAXDAMAGEPOINTS)
	{
		print("ERROR: SetDamagePoint: Too many damage points set.\n");
		return;
	}

	e.hasdmgpoints = TRUE;
	e.(dmgpoint_index[dmgpointnum])			= gettagindex(e, dmg_tag);
	e.(dmgpoint_soundname[dmgpointnum])		= soundname;
	e.(dmgpoint_dmg[dmgpointnum])			= dmg;
	e.(dmgpoint_structdmg[dmgpointnum])		= structdmg;
	e.(dmgpoint_force[dmgpointnum])			= force;
	e.(dmgpoint_starttime[dmgpointnum])		= time + starttime;
	e.(dmgpoint_endtime[dmgpointnum])		= time + endtime;
}

void TraceDamagePoint(entity e, float dmgpointnum) =
{
	local float oldsolid, dmgindex, dmgpointtime_starttime, dmgpointtime_endtime, numframes, dmg, struct_dmg, force, count, weapontraces, escale;
	local vector dmgpos, dmgpos_base, dmgpos_old, dmgpos_base_old, pos_start, pos_end, dmg_endpos, dmg_plane_normal, parentorg;
	local entity lasthitent, attacker, victim;
	local string soundname;

	if(e.class == CLASS_WEAPON)
		attacker = e.parent;	
	else
		attacker = e;
		
	if(attacker.entscale)
		escale = attacker.entscale;
	else
		escale = 1;
		
	parentorg = attacker.origin;
	parentorg_z += attacker.mins_z;	
	
	dmgindex = e.(dmgpoint_index[dmgpointnum]);
	dmgpos = gettaginfo(e, dmgindex);
	dmgpos = parentorg + (dmgpos-parentorg)*escale;
	dmgpos_old = e.(dmgpoint_dmgpos_old[dmgpointnum]);

	if(e.class == CLASS_WEAPON)
	{
		dmgpos_base = gettaginfo(e.tag_entity, e.tag_index);
		dmgpos_base = parentorg + (dmgpos_base-parentorg)*escale;
		
		if(attacker.right_hand)
		{
			dmgpos += attacker.right_hand.origin - dmgpos_base;
			dmgpos_base = attacker.right_hand.origin;
		}
		
		weapontraces = floor(vlen(dmgpos-dmgpos_base)/8);
		dmgpos = dmgpos + normalize(dmgpos_base-dmgpos)*4;
	//	dmgpos_base = dmgpos_base + normalize(dmgpos-dmgpos_base)*bladestart;	
		dmgpos_base_old = e.(dmgpoint_dmgpos_base_old[dmgpointnum]);
		dmgpos_base = dmgpos + normalize(dmgpos_base-dmgpos)*weapontraces*8;
	}
	else	
		weapontraces = 1;
	
	if(dmgpos_old != '0 0 0')
	{
		dmgpointtime_starttime = e.(dmgpoint_starttime[dmgpointnum]);
		dmgpointtime_endtime = e.(dmgpoint_endtime[dmgpointnum]);
		numframes = (dmgpointtime_endtime-dmgpointtime_starttime)/DAMAGEPOINTFRAMESPEED;
	
		dmg = e.(dmgpoint_dmg[dmgpointnum]);
	//	dmg = dmg/numframes;
		struct_dmg = e.(dmgpoint_structdmg[dmgpointnum]);
		struct_dmg = max(struct_dmg, attacker.melee_structural_damage);
		force = e.(dmgpoint_force[dmgpointnum]);

		for(count = 1; count <= weapontraces; count+=1)
		{
			pos_start = dmgpos_base_old + (dmgpos_old - dmgpos_base_old)*(count/weapontraces);
			pos_end = dmgpos_base + (dmgpos - dmgpos_base)*(count/weapontraces);
		
		//	oldsolid = e.solid;
		//	e.solid = SOLID_BBOX;
			tracebox(pos_start, '-4 -4 -4', '4 4 4', pos_end, SOLID_BSP, attacker);
		//	e.solid = oldsolid;
			
			if(trace_ent)
			{
				victim = trace_ent;
				lasthitent = e.(dmgpoint_lastenthit[dmgpointnum]);
				if(victim != lasthitent)
				if(victim != e.parent)
				{
					dmg_endpos = trace_endpos;
					dmg_plane_normal = trace_plane_normal;
				
					traceline(EntCenter(attacker), trace_endpos, FALSE, attacker);
					if(trace_ent == victim || trace_fraction == 1)
					{
						soundname = e.(dmgpoint_soundname[dmgpointnum]);
						if(strlen(soundname) > 0)
							pointsound(dmg_endpos, soundname, 1, ATTN_NORM);
					
						Damage(victim, e, attacker, dmg, struct_dmg, dmg_endpos, normalize(dmgpos-dmgpos_old)*dmg*force);
						if(victim.think != Remove_self)
						{
							InflictWound(victim, dmg_endpos, dmg_plane_normal);
							e.(dmgpoint_lastenthit[dmgpointnum]) = victim;
						}

						e.(dmgpoint_structdmg[dmgpointnum]) = 0;
						
						AlertAI_Sound(dmg_endpos, 600, 0, attacker.class == CLASS_AI);
						break;
					}
				}
			}
		}
	}
	
	e.(dmgpoint_dmgpos_old[dmgpointnum]) = dmgpos;
	e.(dmgpoint_dmgpos_base_old[dmgpointnum]) = dmgpos_base;
}

void ManageDamagePointsForEnt(entity e) =
{
	local float count, hit, dmgpointtime_starttime, dmgpointtime_endtime;
	local entity hitent;
	
	if(e.weaponent)
		ManageDamagePointsForEnt(e.weaponent);	
	
	if(!e.hasdmgpoints)
		return;
	
	if(time < e.nextdmgtime)	
		return;
		
	e.nextdmgtime = time+DAMAGEPOINTFRAMESPEED;	
		
	for(count = 0; count < MAXDAMAGEPOINTS; count+=1)
	{
		dmgpointtime_starttime = e.(dmgpoint_starttime[count]);
		dmgpointtime_endtime = e.(dmgpoint_endtime[count]);
		
		if(dmgpointtime_starttime)
		{
			if(time >= dmgpointtime_starttime)
		//	if(time < dmgpointtime_endtime)
				TraceDamagePoint(e, count);
				
			if(time >= dmgpointtime_endtime)
			{
				hitent = e.(dmgpoint_lastenthit[count]);
				if(!hitent)
					Event(e, EVENT_MELEE_MISS);
				ClearDamagePoint(e, count);
			}				
		}
	}
}