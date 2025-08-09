void GuidedSpellThink() =
{
	local vector start, end, vel, dist, ang, angtotarg, angfromparenttotarg, loc, angfromparenttospell, enemyorg, entcenter, enemymid;
	local float spellspeed;
	
	if(self.parent.spell_speed)
		spellspeed = self.parent.spell_speed;
	else
		spellspeed = 1;	

	if(self.parent.class == CLASS_PLAYER)
	{
		ang = self.parent.v_angle;
		start = self.parent.origin+self.parent.view_ofs;
	}
	else
	{
		ang = self.parent.angles;
		ang_x = ang_x*-1;
		start = EntCenter(self.parent);
		start_z += (self.parent.maxs_z-self.parent.mins_z)*0.4;
	}
	
	dist = self.origin - start;
	if(dist*dist > 5000*5000)
		return;
	
	if(self.parent.class == CLASS_AI)
	{
		makevectors(ang);
		end = start + v_forward*5500;
		
		if(!self.parent.enemy.movetype)
			enemyorg = GetWallCombatOrigin(self.parent.enemy);
		else
			enemyorg = self.parent.enemy.origin;
		
		entcenter = EntCenter(self.parent.enemy);
		enemymid = enemyorg;
		enemymid_z = entcenter_z;
		
		angtotarg = vectoangles(enemyorg - self.origin);
		angfromparenttotarg = vectoangles(enemyorg - self.parent.origin);
		angfromparenttospell = vectoangles(self.origin - self.parent.origin);
		
		if(PositiveAngleDifference(angtotarg_y, angfromparenttotarg_y) >= 45 || PositiveAngleDifference(self.parent.angles_y, angfromparenttospell_y) >= 80)//disttoparent > distfromparenttotarget && disttotarget < disttoparent)
			vel = normalize(end-start)*spellspeed*650;
		else
		{	
			loc = normalize(enemymid - self.origin)*5500;
			end_z = loc_z;
			SetSpellsAsNonSolid(self.parent);
			traceline(start, end, FALSE, self);
			SetSpellsAsSolid(self.parent);
			end = trace_endpos;		
			vel = normalize(end - self.origin)*spellspeed*650;
		}
	}
	else
	{	
		makevectors(ang);
		end = start + v_forward*5500;
		SetSpellsAsNonSolid(self.parent);
		traceline(start, end, FALSE, self);
		SetSpellsAsSolid(self.parent);
		end = trace_endpos;
		vel = normalize(end - self.origin)*spellspeed*650;
	}
	
	if(vel != self.velocity)
	{
	//	if(vel*vel <= 1)
	//		vel = normalize(self.velocity);	
	
		self.velocity = vel;
		self.SendFlags = self.SendFlags | SFL_MOVE | SFL_TURN;
	}
	
	if(vel*vel > 0)
	{
		self.think = GuidedSpellThink;
		self.nextthink = time+0.02;
	}
}

void ReturnSpellToSolid() =
{
	self.solid = SOLID_BBOX;
	self.velocity = self.spellvelocity;
	setorigin(self, self.origin+self.spellvelocity*frametime);
	if(self.spell_control == RUNE_CTRL_GUIDE)
	{
		self.think = GuidedSpellThink;
		self.nextthink = time+0.02;
	}
}

void SpellContact(entity spell, entity hitent) =
{
	local float count, rad, dmg, velforce, st_dmg, lastotherst_health;
	local vector org, ang, dmgvel;

	if(spell.spell_control == RUNE_CTRL_THROW
	|| spell.spell_control == RUNE_CTRL_FLY
	|| spell.spell_control == RUNE_CTRL_GUIDE)
	if(hitent == spell.parent || ((hitent.class == CLASS_BODYPARTICLE || hitent.class == CLASS_SPELL) && hitent.parent == spell.parent) || hitent == spell.forksource)
	{
		spell.velocity = spell.spellvelocity;
		
	//	if(hitent.class == CLASS_SPELL)
	//	{
			spell.solid = SOLID_NOT;
			spell.think = ReturnSpellToSolid;
			spell.nextthink = time+frametime;
	//	}
		
		setorigin(spell, spell.origin+spell.spellvelocity*frametime);
		
		return;
	}
		
//	if(trace_ent)//.max_health)
//	if(!(hitent.class == CLASS_BODYPARTICLE && hitent.parent == spell.parent))
//	{
		dmg = spell.spell_intensity*4;
	
		ang = vectoangles(spell.velocity);
		if(ang_x > 180)
			ang_x -= 360;
	
		ang_x = max(25, ang_x+35);
//		ang_x = max(ang_x, 25);
	//	print(vtos(ang));print("\n");
	
		ang_x = ang_x*-1;
		makevectors(ang);
		dmgvel = v_forward*(vlen(spell.velocity)*0.1+dmg*5);
	//	if(dmgvel_z
	//	dmgvel_z = max(dmgvel_z, 50 + dmg*10);

	//	print(vtos(dmgvel));print("\n");
	
		lastotherst_health = hitent.structural_health;
		st_dmg = min(hitent.structural_health, spell.spell_structural_damage);
	
		Damage(hitent, spell, spell.parent, dmg, st_dmg, spell.origin, dmgvel);

		spell.spell_structural_damage = spell.spell_structural_damage - st_dmg;
		
		if(hitent.think != Remove_self)
		{
			rad = 12;
			for(count = 0; count < 3; count+=1)
			{
			//	org = spell.origin + v_forward*-8 + v_right*rad*random() + v_up*rad*random();
				org = spell.origin + v_forward*-8 + normalize(v_right*(random()-0.5) + v_up*(random()-0.5))*rad;
				tracebox(org, '-4 -4 -4', '4 4 4', org+v_forward*26, FALSE, spell);
				if(trace_ent == hitent)
					InflictWound(trace_ent, trace_endpos, trace_plane_normal);
				else
				if(trace_ent.class == CLASS_BODYPARTICLE)
				{
					Damage(trace_ent, spell, spell.parent, dmg, 0, spell.origin, dmgvel);
					InflictWound(trace_ent, trace_endpos, trace_plane_normal);
				}
			}
		}
//	}
	
/*	if(hitent.class == CLASS_BODYPARTICLE)
	{
		hitent.movetype = MOVETYPE_NOCLIP;
		hitent.solid = SOLID_NOT;
		spell.velocity = spell.lastframevelocity;
		spell.oldvelocity = spell.lastframevelocity;
	}
	else
	{*/
	
	if(spell.spell_structural_damage && st_dmg && hitent.structural_health != lastotherst_health)
	{
		if(hitent.class == CLASS_WALL || (hitent.class == CLASS_ROOM && hitent.variant == ROOM_CARVED))
		{
			if(hitent.class == CLASS_WALL)
				ang_y = hitent.angles_y+180;
			else
				ang_y = hitent.angles_y;
			makevectors(ang);
			spell.velocity_z = 0;//spell.lastframevelocity_z;
			spell.velocity_x = v_forward_x*spell.initial_vlen;
			spell.velocity_y = v_forward_y*spell.initial_vlen;
			spell.spellvelocity = spell.velocity;
			setorigin(spell, spell.origin - v_forward);
		}
		else
			spell.velocity = spell.spellvelocity;//normalize(spell.lastframevelocity)*spell.initial_vlen;
	}
	else
	{
		spell.SendFlags = spell.SendFlags | SFL_GIB;
		spell.solid = SOLID_NOT;
		spell.movetype = MOVETYPE_NONE;
		spell.touch = world.touch;
		VelocityChain_Remove(spell);
		spell.nextthink = time+0.1;
		spell.think = Remove_self;
		if(strlen(spell.spell_runestring))
			CastSpellFromRuneString(spell.parent, hitent, spell, spell.spell_runestring, spell.spell_intensity);
	}
	
	AlertAI_Sound(spell.origin, 800, 0, spell.parent.class == CLASS_AI);
}

void SpellTouch() =	{	SpellContact(self, other);		}

void SetSpellsAsNonSolid(entity e) =
{
	local entity spell;

	for(spell = e.list_spellchain; spell; spell = spell.spellchain)
	{
		spell.lastsolid = spell.solid;
		spell.solid = SOLID_NOT;
	}
}

void SetSpellsAsSolid(entity e) =
{
	local entity spell;
	
	for(spell = e.list_spellchain; spell; spell = spell.spellchain)
		spell.solid = spell.lastsolid;
}



void SetSpellVelocityAndMoveType(entity e, entity attacker, entity sourceent, entity forkfroment, float controlmode, float fork, vector org, vector ang, float forknum, float numforks) =
{
	local vector targetorg, ofs, pos, arcpos, aimorg, enemyorg, entcenter, enemymid, baseang, forkang;
	local float n, spellspeed, dist, traveltime, falldist, angdiff;
	
	if(forkfroment.spell_control == RUNE_CTRL_THROW
	|| forkfroment.spell_control == RUNE_CTRL_GUIDE)
		forkang = normalize(forkfroment.velocity);
	else
		forkang = normalize(forkfroment.spellvelocity);
		
	if(fork)
	if(!controlmode)
		org = EntCenter(sourceent);
	else
	if(sourceent.max_health)
	{
		org =  sourceent.origin;
		org_z = forkfroment.origin_z;
	}
	else
		org = forkfroment.origin;
	
	if(fork == RUNE_FORK_SPLIT)
//	if(controlmode == RUNE_CTRL_FLY)
	{
		if(sourceent.max_health)
		{
			if(!forkfroment.spell_control)
			{
				ang = '0 0 0';
				ang_y = random()*360;
			}
			else
			{
				ang = vectoangles(forkang);
				ang_x = 0;
				ang_z = 0;
				angdiff = 36;
				ang_y = ang_y - floor(numforks/2)*angdiff + (forknum)*angdiff;
			}
			ang_x = ang_x*-1;
			makevectors(ang);
			org = org+v_forward*(sourceent.maxs_x*1.5+e.maxs_x*1.5);
		}
		else
		{
			tracebox(forkfroment.origin, forkfroment.mins*0.5, forkfroment.maxs*0.5, forkfroment.origin+forkang*100, FALSE, forkfroment);
			org = org+trace_plane_normal*forkfroment.maxs_x*1.5;

			if(trace_plane_normal_x < 0.1 && trace_plane_normal_x > -0.1 && trace_plane_normal_y < 0.1 && trace_plane_normal_y > -0.1 && trace_plane_normal_z > 0.9)
			{
				ang = vectoangles(forkang);
				ang_x = 0;
				ang_z = 0;
			
				if(forkfroment.spell_control == RUNE_CTRL_DIRECT)
				{
					angdiff = 360/numforks;
					ang_y += angdiff*0.5 - random()*angdiff;
				}
				else
					angdiff = 20;
				
				ang_y = ang_y - numforks*angdiff*0.5 + (forknum+0.5)*angdiff;
			}
			else
			if(trace_plane_normal_x < 0.1 && trace_plane_normal_x > -0.1 && trace_plane_normal_y < 0.1 && trace_plane_normal_y > -0.1 && trace_plane_normal_z < -0.9)
			{
			//	if(forkfroment.spell_control == RUNE_CTRL_DIRECT)
					angdiff = 360/numforks;
			//	else
			//		angdiff = 20;
				ang_y = ang_y - numforks*angdiff*0.5 + (forknum+0.5)*angdiff;
				ang_y += angdiff*0.5 - random()*angdiff;
				
				baseang = vectoangles(forkang);
				makevectors(baseang);
				pos = org+v_forward*100;
				
				ang_y+=baseang_y;
				
				n = 180/PI;
						
				pos_x = pos_x + sin(ang_y*n)*20;
				pos_y = pos_y + cos(ang_y*n)*20;
					
				ang = vectoangles(pos-org);
				ang_x = ang_x*-1;
			}
			else
			{
				angdiff = min(36, 135/numforks);
				ang = vectoangles(trace_plane_normal);
				ang_x = ang_x*-1;

				ang_y = ang_y - numforks*angdiff*0.5 + (forknum+0.5)*angdiff;
			}
		}
	}
	
	if(controlmode)
	{
		aimorg = org;
		e.touch = SpellTouch;
		e.solid = SOLID_BBOX;
		
		if(e.parent.spell_speed)
			spellspeed = e.parent.spell_speed;
		else
			spellspeed = 1;
		
		if(controlmode == RUNE_CTRL_THROW)
			e.movetype = MOVETYPE_TOSS;
		else
		if(controlmode == RUNE_CTRL_FLY || controlmode == RUNE_CTRL_GUIDE || controlmode == RUNE_CTRL_DIRECT)
			e.movetype = MOVETYPE_FLY;

		if(e.enemy)
		{
			if(!e.parent.enemy.movetype)
				enemyorg = GetWallCombatOrigin(e.parent.enemy);
			else
				enemyorg = e.parent.enemy.origin;
			
			if(e.parent.enemy.class == CLASS_WALL)
				entcenter_z = enemyorg_z+64;
			else
				entcenter = EntCenter(e.parent.enemy);
			enemymid = enemyorg;
			enemymid_z = entcenter_z;
		}
		
		if(controlmode == RUNE_CTRL_THROW)
		{
			if(e.parent.class == CLASS_AI)
			{
				dist = vlen(enemymid - org);
				ang_x = bound(0, (dist-e.parent.rangedrange_min)/(e.parent.rangedrange-e.parent.rangedrange_min), 1)*-45;
			//	print(ftos(dist));print(" :dist\n");
			//	traveltime = dist/(spellspeed*1000);
			//	print(ftos(traveltime));print(" :traveltime\n");
			//	falldist = traveltime*800;
			//	arcpos = enemymid;// + org)*0.5;
			//	arcpos_z += falldist;
			//	ang = vectoangles(arcpos - org);
			//	ang_x = min(45, ang_x*-1);
				makevectors(ang);
			}
			else
				makevectors(ang+'-10 0 0');
			e.velocity = v_forward*spellspeed*1000;
		}
		else
		if(controlmode == RUNE_CTRL_DIRECT || fork == RUNE_FORK_REPEAT)
		{
			if(fork == RUNE_FORK_REPEAT)
				tracebox(forkfroment.origin, forkfroment.mins, forkfroment.maxs, forkfroment.origin+forkang*100, FALSE, forkfroment);
			else
			if(e.parent.class == CLASS_AI)
			{
				ang = vectoangles(enemymid - org);
				ang_x = ang_x*-1;
				makevectors(ang);
				traceline(aimorg, aimorg+v_forward*vlen(enemymid - org), FALSE, sourceent);
			}
			else
			{
				makevectors(ang);
				traceline(aimorg, aimorg+v_forward*2000, FALSE, sourceent);
			}
			
			if(trace_ent.max_health)
			{
				targetorg = EntCenter(trace_ent);
				ofs = randomvec();
				ofs_z = random()*0.5+0.5;
				org = targetorg + ofs*100;
			}
			else
			{
				targetorg = trace_endpos;
				if(trace_fraction == 1)
					org = trace_endpos + '0 0 100';
				else
				{

				
					if(fork == RUNE_FORK_REPEAT)			
					{
						ang = vectoangles(trace_plane_normal);
						
						if(trace_plane_normal_x < 0.1 && trace_plane_normal_x > -0.1 && trace_plane_normal_y < 0.1 && trace_plane_normal_y > -0.)
						{
							ang_x += random()*160-80;
							ang_z += random()*160-80;
						}
						else
						{
							ang_x += random()*160-80;
							ang_y += random()*160-80;
						}
						
						ang_x = ang_x*-1;
						makevectors(ang);
						org = trace_endpos + v_forward*100;					
					}
					else
						org = trace_endpos + trace_plane_normal*100;
				}
			}

			e.velocity = normalize(targetorg - org)*spellspeed*1000;
		}
		else
		{
			makevectors(ang);
			if(controlmode == RUNE_CTRL_GUIDE)
				e.velocity = v_forward*spellspeed*650;
			else
				e.velocity = v_forward*spellspeed*1000;
		}
	}
	
	setorigin(e, org);
	
	if(!controlmode)
	{
		SpellContact(e, sourceent);
	}
	else
	{
		e.spellvelocity = e.velocity;
		e.initial_vlen = vlen(e.velocity);
		VelocityChain_Add(e);
		
		if(controlmode == RUNE_CTRL_GUIDE)
		{
			e.think = GuidedSpellThink;
			e.nextthink = time+0.02;
		}
	}
}

void ReleaseThrownSpell_AI() =
{
	local vector rangedframegroup, org, aimorg, ang, entcenter, enemymid, enemyorg;
	local entity parentent, sourceent;
	
	parentent = self.parent;
	rangedframegroup = parentent.(framegroup_attack_ranged[0]);
	
	if(self.parent.beginframe != rangedframegroup_x)// || !(self.parent.think_state & THINK_STATE_COMBAT_RANGED))
	{
		Remove(self);
		return;
	}
	
	if(!parentent.enemy.movetype)
		enemyorg = GetWallCombatOrigin(parentent.enemy);
	else
		enemyorg = parentent.enemy.origin;
	
	entcenter = EntCenter(parentent.enemy);
	enemymid = enemyorg;
	enemymid_z = entcenter_z;
		
//	self.movetype = MOVETYPE_TOSS;
//	self.solid = SOLID_TRIGGER;
//	self.touch = SpellTouch;

	if(parentent.left_hand)
	{
		ang = parentent.angles;
		ang_x = ang_x*-1;
		makevectors(ang);
		org = parentent.left_hand.origin+v_forward*24;
		sourceent = parentent.left_hand;
		ang = vectoangles(enemymid - org);
		ang_x = ang_x*-1;
	}
	else
	{
		org = gettaginfo(self.tag_entity, self.tag_index);
		sourceent = parentent;
		ang = parentent.angles;
		ang_x = ang_x*-1;
	}
	
	self.tag_entity = world;
	self.tag_index = 0;	
//	setorigin(self, org);
	
	aimorg = EntCenter(parentent);
	aimorg_z += (parentent.maxs_z-parentent.mins_z)*0.4;
	
//	ang = vectoangles(enemymid - org);
//	ang_x += 15;
//	ang_x = ang_x*-1;
//	makevectors(ang);
//	self.velocity = v_forward*1000;
//	VelocityChain_Add(self);


	
	SetSpellVelocityAndMoveType(self, parentent, sourceent, world, self.spell_control, 0, org, ang, 0, 1);
	self.SendFlags = self.SendFlags | SFL_ATTACHMENT | SFL_MOVE;
}

entity CastSpell(entity attacker, entity sourceent, entity forkfroment, string tagname, float releasedelay, float fork, float controlmode, float spellelements, float intensity, float numforks, string subrunestring) =
{
	local entity e, oself;
	local float count;
	
	if(!numforks)
		numforks = 1;

	if(fork == RUNE_FORK_SPLIT)
		controlmode = RUNE_CTRL_FLY;
	else
	if(fork == RUNE_FORK_REPEAT)
		controlmode = RUNE_CTRL_DIRECT;	
		
	for(count = 0; count < numforks; count+=1)
	{
		e = spawn();
		e.class = CLASS_SPELL;
		e.variant = spellelements;
		setmodel(e, "null");
		setsize(e, '-8 -8 -8', '8 8 8');
		e.spawntime = time;
		e.parent = attacker;
		e.forksource = sourceent;
		e.spell_intensity = intensity;
		e.spell_control = controlmode;
		e.spell_structural_damage = attacker.spell_structural_damage;
		e.spell_runestring = zonecpy(e.spell_runestring, subrunestring);
		SpellChain_Add(attacker, e);
		MasterSpellChain_Add(e);
			
		if(attacker.class == CLASS_PLAYER || fork)
			SetSpellVelocityAndMoveType(e, attacker, sourceent, forkfroment, controlmode, fork, attacker.origin+attacker.view_ofs, attacker.v_angle, count, numforks);
		else
		if(attacker.class == CLASS_AI)
		{
			e.enemy = attacker.enemy;
			if(attacker.bodyparticletype)
				e.tag_entity = attacker.left_hand;
			else
			{
				e.tag_entity = attacker;
				e.tag_index = gettagindex(attacker, tagname);
			}
			e.nextthink = time + releasedelay;
			e.think = ReleaseThrownSpell_AI;
		}
		
		if(controlmode == RUNE_CTRL_DIRECT)
		{
			GetSpellInfo(spellelements, 0);
			pointsound(attacker.origin, spellinfo_castsound, 1, ATTN_NORM);
		}
		
		e.SendEntity = SendTossedObject;
		e.SendFlags = SFL_ISNEW;
	}
	
	return e;
}

float IsValidSpellForkEnt(entity e, entity sourceent, entity caster, entity forkfroment, float rad) =
{
	local vector dist;

	if(e.health <= 0 || e == sourceent || e == caster)
		return FALSE;
		
	if(e == list_spellforkchain || e.spellforkchain || e.spellforkchain_prev)
		return FALSE;
		
	dist = EntCenter(e)-forkfroment.origin;
	if(dist*dist > rad*rad)
		return FALSE;
		
	return TRUE;
}

void SpellAreaEffect(vector org, float rad, float elements) =
{
	WriteByte(MSG_BROADCAST, SVC_TEMPENTITY);
	WriteByte(MSG_BROADCAST, TE_AREASPELL);
	WriteCoord(MSG_BROADCAST, org_x);
	WriteCoord(MSG_BROADCAST, org_y);
	WriteCoord(MSG_BROADCAST, org_z);
	WriteByte(MSG_BROADCAST, rad);
	WriteLong(MSG_BROADCAST, elements);	
}

void SpellChainEffect(vector start, vector end, float elements) =
{
	WriteByte(MSG_BROADCAST, SVC_TEMPENTITY);
	WriteByte(MSG_BROADCAST, TE_CHAINSPELL);
	WriteCoord(MSG_BROADCAST, start_x);
	WriteCoord(MSG_BROADCAST, start_y);
	WriteCoord(MSG_BROADCAST, start_z);
	WriteCoord(MSG_BROADCAST, end_x);
	WriteCoord(MSG_BROADCAST, end_y);
	WriteCoord(MSG_BROADCAST, end_z);
	WriteLong(MSG_BROADCAST, elements);
}

void CastSpellFromRuneString(entity caster, entity sourceent, entity forkfroment, string runestring, float intensity) =
{
	local string s, subrunestring;
	local float count, element, elements, control, fork, numforks, cutrunestring, runetype, numspellchains, forked, rad, chaincheck, chaincount, skipcount;
	local entity e, nexte, starte;
	local vector dist;
	
	tokenize(runestring);
	subrunestring = "";
	cutrunestring = 0;
	element = 0;
	elements = 0;
	control = 0;
	fork = 0;
	numforks = 0;
	runetype = 0;
	
	count = 0;
	for(runetype = stof(argv(count)); runetype; runetype = stof(argv(count)))
	{
		if(!cutrunestring)
		if(runetype == RUNETYPE_ELEMENT)
		{
			element = stof(argv(count+1));
			elements = elements | element;
		}
		else
		if(elements)
			cutrunestring = TRUE;
		else
		if(runetype == RUNETYPE_CONTROL)
			control = stof(argv(count+1));
		else
		if(runetype == RUNETYPE_FORK)
		{
			fork = stof(argv(count+1));
			numforks+=1;
		}
			
		if(cutrunestring)
		{
			if(subrunestring)
				subrunestring = strcat(subrunestring, " ");
			subrunestring = strcat(subrunestring, ftos(runetype), " ", argv(count+1));
		}

		count+=2;
	}

	if(fork == RUNE_FORK_AREA)
	{
		rad = numforks*200;
		
		SpellAreaEffect(forkfroment.origin, rad, elements);
		
		for(e = findradius(forkfroment.origin, rad); e; e = e.chain)
		{
			if(!e.health || e == caster)
				continue;
			dist = EntCenter(e)-forkfroment.origin;
			if(dist*dist > rad*rad)
				continue;
					
			CastSpell(caster, e, forkfroment, "", 0,  fork, control, elements, intensity, 1, subrunestring);
		}
	}
	else
	if(fork == RUNE_FORK_CHAIN)
	{
		forked = TRUE;
		for(numspellchains = 0; numspellchains < numforks && forked; )
		{
			forked = FALSE;

			rad = 200;
			for(chaincheck = 0; chaincheck < 3; chaincheck+=1)
			{
				e = starte = findradius(forkfroment.origin, rad);
				
				if(random() < 0.75 - 0.375*chaincheck)
				{
					for(chaincount = 0; e; e = e.chain)
					{
						if(IsValidSpellForkEnt(e, sourceent, caster, forkfroment, rad))
							chaincount += 1;
					}
					
					skipcount = min(floor(random()*chaincount), chaincount-1);	
					
					e = starte;
					for(chaincount = 0; chaincount < skipcount; e = e.chain)
					{
						if(IsValidSpellForkEnt(e, sourceent, caster, forkfroment, rad))
							chaincount+=1;
					}
				}
				
				for(; e; e = e.chain)
				{
					if(!IsValidSpellForkEnt(e, sourceent, caster, forkfroment, rad))
						continue;
						
					if(random() <= 0.5+0.25*chaincheck)
					{				
						numspellchains+=1;
						forked = TRUE;
						SpellForkChain_Add(e);
						SpellChainEffect(EntCenter(forkfroment), EntCenter(e), elements);
						forkfroment = CastSpell(caster, e, forkfroment, "", 0,  fork, control, elements, intensity, 1, subrunestring);
						break;
					}
				}
			}
		}
		
		for(e = list_spellforkchain; e; e = nexte)
		{
			nexte = e.spellforkchain;
			SpellForkChain_Remove(e);
		}
	}	
	else
		CastSpell(caster, sourceent, forkfroment, "", 0,  fork, control, elements, intensity, numforks, subrunestring);
}

void FireWeapon_Fists() =
{
	local vector start, end;
	local float range, dmg, struct_dmg, force;
	
	range = 48;
	dmg = 8;
	struct_dmg = 0;
	force = 8;
	
	makevectors(self.v_angle);
	start = self.origin+self.view_ofs;	
	end = start + v_forward*range;
	traceline(start, end, SOLID_BSP, self);
	
	if(trace_ent)
	{
		Damage(trace_ent, self.vwepent, self, dmg, struct_dmg, trace_endpos, v_forward*dmg*force);
	}	
}

void FireWeapon_Axe() =
{
	local vector start, end;
	local float range, dmg, struct_dmg, force;
	
	range = 64;
	dmg = 20;
	struct_dmg = 0;
	force = 10;
	
	makevectors(self.v_angle);
	start = self.origin+self.view_ofs;
	end = start + v_forward*range;
	traceline(start, end, SOLID_BSP, self);
	
	if(trace_ent)
	{
		Damage(trace_ent, self.vwepent, self, dmg, struct_dmg, trace_endpos, v_forward*dmg*force);
//		if(!trace_ent.health)
//			te_spark(trace_endpos, v_forward*force*-1, 5);
	}	
}

float FireWeapon_Shotgun() =
{
	local vector start, end;
	local float count, range, spread, dmg, struct_dmg, traces, force;
	
	range = 1000;
	spread = 64;
	dmg = 10;
	struct_dmg = 0;
	traces = 6;
	force = 15;
	dmg = dmg/traces;
	struct_dmg = struct_dmg/traces;
	
	if(!SubtractAmmo(ITEM_AMMO_SHELL, 1))
	{
		sound(self, CHAN_WEAPON, weapon_empty_sound, 1, ATTN_NORM);
		return FALSE;
	}
	
	makevectors(self.v_angle);
	start = self.origin+self.view_ofs + v_right*5;
		
	for(count = 0; count < traces; count+=1)
	{
		end = start + v_forward*range + randomvec()*spread;
		traceline(start, end, SOLID_BSP, self);

		if(trace_ent)
		{
			Damage(trace_ent, self.vwepent, self, dmg, struct_dmg, trace_endpos, v_forward*dmg*force);
		//	if(!trace_ent.health)
		//		te_spark(trace_endpos, v_forward*force*-1, 5);
		}
	}
	
	return TRUE;
}

float FireWeapon_DoubleBarrelShotgun() =
{
	local vector start, end;
	local float count, barrelnum, range, spread, dmg, struct_dmg, traces, force;
	
	range = 1000;
	spread = 64;
	dmg = 10;
	struct_dmg = 0;
	traces = 6;
	force = 15;
	dmg = dmg/traces;
	struct_dmg = struct_dmg/traces;
	
	if(!SubtractAmmo(ITEM_AMMO_SHELL, 2))
	{
		sound(self, CHAN_WEAPON, weapon_empty_sound, 1, ATTN_NORM);
		return FALSE;
	}	
	
	makevectors(self.v_angle);
	
	for(barrelnum = 0; barrelnum < 2; barrelnum+=1)
	{
		start = self.origin+self.view_ofs + v_right*5;
	
		if(barrelnum == 0)
			start += v_right*2;
		else
			start -= v_right*2;
			
		for(count = 0; count < traces; count+=1)
		{
			end = start + v_forward*range + randomvec()*spread;
			traceline(start, end, SOLID_BSP, self);

			if(trace_ent)
			{
				Damage(trace_ent, self.vwepent, self, dmg, struct_dmg, trace_endpos, v_forward*dmg*force);
			//	if(!trace_ent.health)
			//		te_spark(trace_endpos, v_forward*force*-1, 5);
			}
		}
	}
	
	return TRUE;
}

float FireWeapon_Nailgun() =
{
	local vector start, end;
	local float count, barrelnum, range, spread, dmg, struct_dmg, force;
	
	range = 1000;
	spread = 16;
	dmg = 5;
	struct_dmg = 0;
	force = 15;

	if(!SubtractAmmo(ITEM_AMMO_NAIL, 1))
	{
		sound(self, CHAN_WEAPON, weapon_empty_sound, 1, ATTN_NORM);
		return FALSE;
	}
	
	makevectors(self.v_angle);
//	start = self.origin+self.view_ofs+v_right*5;
	start = GetMuzzlePosition(self, self.weapon);
	end = start + v_forward*range + randomvec()*spread;
	traceline(start, end, SOLID_BSP, self);

	if(trace_ent)
	{
		Damage(trace_ent, self.vwepent, self, dmg, struct_dmg, trace_endpos, v_forward*dmg*force);
		self.ishitting = trace_ent.fleshtype;
	}
	else
		self.ishitting = FALSE;
	
	return TRUE;
}

void GrenadeExplode() =
{
	AlertAI_Sound(self.origin, 2000, 128, self.parent.class == CLASS_AI);
	ExplosionDamage(self, self.parent, 200, 1, 300);
	VelocityChain_Remove(self);
	self.movetype = MOVETYPE_NONE;
	self.solid = SOLID_NOT;
	self.nextthink = time + 12;
	self.think = Remove_self;
	self.SendFlags = self.SendFlags | SFL_GIB;
}	
	
void TossGrenade(vector tossvel) =
{
	local entity e;
	
	e = spawn();
	e.class = CLASS_PROJECTILE;
	e.variant = PROJ_GRENADE;
	setmodel(e, ammo_grenade_fired_model);
	e.movetype = MOVETYPE_BOUNCE;
	e.solid = SOLID_BBOX;
	makevectors(self.v_angle);
	setorigin(e, self.origin+v_forward*8 + v_right*5);//+self.view_ofs);
	e.mins = e.mins_z*'0 0 1' + MINS_ITEM_MED;
	e.maxs = e.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(e, e.mins, e.maxs);
	e.angles_y = self.v_angle_y;
//	e.angles_x *= -1;
	e.velocity = v_forward*tossvel_x + '0 0 1'*tossvel_y;
	e.spawntime = time;
	e.eventfunc = Grenade_Event;
	
	e.parent = self;
	e.SendEntity = SendTossedObject;
	e.SendFlags = SFL_ISNEW;
	
	VelocityChain_Add(e);
	e.velent_remove = TRUE;
	
	e.nextthink = time + 2.5;
	e.think = GrenadeExplode;
}

float FireWeapon_GrenadeLauncher() =
{
	if(!SubtractAmmo(ITEM_AMMO_GRENADE, 1))
	{
		sound(self, CHAN_WEAPON, weapon_empty_sound, 1, ATTN_NORM);
		return FALSE;
	}

	TossGrenade('600 200 0');
	return TRUE;
}

void RocketExplode() =
{
	if(other == self.parent)
		return;
		
	AlertAI_Sound(self.origin, 2000, 128, self.parent.class == CLASS_AI);
	ExplosionDamage(self, self.parent, 200, 1, 300);
	VelocityChain_Remove(self);
	self.movetype = MOVETYPE_NONE;
	self.solid = SOLID_NOT;
	self.nextthink = time + 12;
	self.think = Remove_self;
	self.SendFlags = self.SendFlags | SFL_GIB;
}	

float FireWeapon_RocketLauncher() =
{
	local entity e;
	
	if(!SubtractAmmo(ITEM_AMMO_ROCKET, 1))
	{
		sound(self, CHAN_WEAPON, weapon_empty_sound, 1, ATTN_NORM);
		return FALSE;
	}	
	
	e = spawn();
	e.class = CLASS_PROJECTILE;
	e.variant = PROJ_ROCKET;
	setmodel(e, ammo_rocket_fired_model);
	e.movetype = MOVETYPE_FLY;
	e.solid = SOLID_BBOX;
	makevectors(self.v_angle);
	setorigin(e, self.origin+v_forward*8 + v_right*5 + '0 0 8');//+self.view_ofs);
	e.mins = e.mins_z*'0 0 1' + MINS_ITEM_MED;
	e.maxs = e.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(e, e.mins, e.maxs);
	e.angles = self.v_angle;
	e.angles_x = e.angles_x*-1;
	e.velocity = v_forward*1000;
	e.spawntime = time;
//	e.eventfunc = Grenade_Event;
	
	e.parent = self;
	e.SendEntity = SendProjectile;
	e.SendFlags = SFL_ISNEW;
	
//	VelocityChain_Add(e);
//	e.velent_remove = TRUE;
	
	e.touch = RocketExplode;
	
//	e.nextthink = time + 5;
//	e.think = BombExplode;

	return TRUE;
}

void CellExplode() =
{
	local float dmg, force;
	
	if(other == self.parent)
		return;

	dmg = 20;
	force = 20;
	
	AlertAI_Sound(self.origin, 2000, 128, self.parent.class == CLASS_AI);
	Damage(other, self.parent.vwepent, self, dmg, 0, self.origin, normalize(self.velocity)*dmg*force);
	VelocityChain_Remove(self);
	self.movetype = MOVETYPE_NONE;
	self.solid = SOLID_NOT;
	self.nextthink = time + 4;
	self.think = Remove_self;
	self.SendFlags = self.SendFlags | SFL_GIB;
}	

float FireWeapon_Cellgun() =
{
	local entity e;
	
	if(!SubtractAmmo(ITEM_AMMO_CELL, 1))
	{
		sound(self, CHAN_WEAPON, weapon_empty_sound, 1, ATTN_NORM);
		return FALSE;
	}	
	
	e = spawn();
	e.class = CLASS_PROJECTILE;
	e.variant = PROJ_CELL_ELECTRICITY;
	setmodel(e, "null");
	e.movetype = MOVETYPE_FLY;
	e.solid = SOLID_BBOX;
	makevectors(self.v_angle);
	setorigin(e, self.origin+v_forward*8 + v_right*5+'0 0 8');
	e.mins = e.mins_z*'0 0 1' + MINS_ITEM_MED;
	e.maxs = e.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(e, e.mins, e.maxs);
	e.angles = self.v_angle;
	e.angles_x = e.angles_x*-1;
	e.velocity = v_forward*3000;
	e.spawntime = time;

	e.parent = self;
	e.SendEntity = SendProjectile;
	e.SendFlags = SFL_ISNEW;
	
//	VelocityChain_Add(e);
//	e.velent_remove = TRUE;
	
	e.touch = CellExplode;
	
	return TRUE;
}

void RemoveBeam() =
{
	self.parent.beam = world;
	Remove(self);
}

float FireWeapon_LightningGun() =
{
	local vector start, end;
	local float count, barrelnum, range, spread, dmg, struct_dmg, force;
	
	range = 1000;
	spread = 0;
	dmg = 5;
	struct_dmg = 0;
	force = 15;

	if(!SubtractAmmo(ITEM_AMMO_CELL, 1))
	{
		sound(self, CHAN_WEAPON, weapon_empty_sound, 1, ATTN_NORM);
		return FALSE;
	}	
	
	if(!self.beam)
	{
		self.beam = spawn();
		self.beam.class = CLASS_BEAM;
		self.beam.variant = BEAM_ELECTRICITY;
		setmodel(self.beam, "null");		
		self.beam.parent = self;
	}
	
	makevectors(self.v_angle);
	start = self.origin+self.view_ofs;
	end = start + v_forward*range;
	traceline(start, end, SOLID_BSP, self);

	setorigin(self.beam, trace_endpos);	
	
	if(trace_ent)
	{
		Damage(trace_ent, self.vwepent, self, dmg, struct_dmg, trace_endpos, v_forward*dmg*force);
		self.beam.ishitting = TRUE;
	}
	else
		self.beam.ishitting = FALSE;
	
	self.beam.nextthink = time+0.2;
	self.beam.think = RemoveBeam;
	self.beam.SendEntity = SendBeam;
	self.beam.SendFlags = SFL_ISNEW;
	
	return TRUE;
}

.float	firetime;
.void()	firefunc;

void FireWeapons() =
{
	local float r, resetanim, fired;
	local vector externalframe;

	if(self.firetime)
	if(time >= self.firetime)
	{
		self.firefunc();
		self.firetime = 0;
		self.firefunc = world.firefunc;
	}
	
	if(time < self.refiretime)
		return;

	if(!self.button0)
		return;

	if(time >= self.weaponframe_time)
		resetanim = TRUE;		
		
	if(!self.weapon) // fist
	{
		if(random() < 0.5)
		{
			self.vwepent.beginframe = 1;
			self.vwepent.finalframe = 4;
		}
		else
		{
			self.vwepent.beginframe = 5;
			self.vwepent.finalframe = 8;
		}
		
		r = max(1, ceil(random()*self.numframegroups_attack_melee))-1;
		self.weaponframe_time = self.refiretime = time+0.4;
		externalframe = self.framegroup_attack_melee[r];
		self.firetime = time + 0.1;
		self.firefunc = FireWeapon_Fists;	
		fired = TRUE;
	}
	else
	if(self.weapon == ITEM_WEAPON_AXE)
	{
		if(random() < 0.5)
		{
			self.vwepent.beginframe = 1;
			self.vwepent.finalframe = 4;
		}
		else
		{
			self.vwepent.beginframe = 5;
			self.vwepent.finalframe = 8;
		}
		
		r = max(1, ceil(random()*self.numframegroups_attack_melee))-1;
		self.weaponframe_time = self.refiretime = time+0.4;
		externalframe = self.framegroup_attack_melee[r];
		self.firetime = time + 0.3;
		self.firefunc = FireWeapon_Axe;		
		fired = TRUE;
	}
	else
	if(self.weapon == ITEM_WEAPON_SHOTGUN)
	{
		self.refiretime = self.weaponframe_time = time+0.5;		
		self.vwepent.beginframe = 1;
		self.vwepent.finalframe = 6;
		externalframe = self.framegroup_attack_ranged[9];
		fired = FireWeapon_Shotgun();
	}
	else
	if(self.weapon == ITEM_WEAPON_DOUBLEBARRELSHOTGUN)
	{
		self.refiretime = self.weaponframe_time = time+0.7;		
		self.vwepent.beginframe = 1;
		self.vwepent.finalframe = 6;
		externalframe = self.framegroup_attack_ranged[9];
		fired = FireWeapon_DoubleBarrelShotgun();
	}					
	else
	if(self.weapon == ITEM_WEAPON_NAILGUN)
	{
		self.refiretime = time+0.1;
		if(resetanim)
			self.weaponframe_time = time+0.2;	
		self.vwepent.beginframe = 1;
		self.vwepent.finalframe = 2;
		externalframe = self.framegroup_attack_ranged[0];
		fired = FireWeapon_Nailgun();
	}			
	else
	if(self.weapon == ITEM_WEAPON_MODIFIEDNAILGUN)
	{
		self.refiretime = time+0.08;
		if(resetanim)
			self.weaponframe_time = time+0.8;	
		self.vwepent.beginframe = 1;
		self.vwepent.finalframe = 8;
		externalframe = self.framegroup_attack_ranged[0];
		fired = FireWeapon_Nailgun();
	}								
	else
	if(self.weapon == ITEM_WEAPON_GRENADELAUNCHER)
	{
		self.refiretime = self.weaponframe_time = time+0.6;	
		self.vwepent.beginframe = 1;
		self.vwepent.finalframe = 6;
		externalframe = self.framegroup_attack_ranged[6];
		fired = FireWeapon_GrenadeLauncher();
	}	
	else
	if(self.weapon == ITEM_WEAPON_ROCKETLAUNCHER)
	{
		self.refiretime = time+0.8;	
		if(resetanim)
			self.weaponframe_time = time+0.5;	
		self.vwepent.beginframe = 1;
		self.vwepent.finalframe = 5;
		externalframe = self.framegroup_attack_ranged[6];
		fired = FireWeapon_RocketLauncher();
	}						
	else
	if(self.weapon == ITEM_WEAPON_CELLGUN)
	{
		self.refiretime = time+0.1;
		if(resetanim)
			self.weaponframe_time = time+0.5;	
		self.vwepent.beginframe = 1;
		self.vwepent.finalframe = 5;
		externalframe = self.framegroup_attack_ranged[3];
		fired = FireWeapon_Cellgun();
	}	
	else
	if(self.weapon == ITEM_WEAPON_LIGHTNINGGUN)
	{
		self.refiretime = time+0.1;
		if(resetanim)
			self.weaponframe_time = time+0.4;	
		self.vwepent.beginframe = 1;
		self.vwepent.finalframe = 4;
		externalframe = self.framegroup_attack_ranged[3];
		fired = FireWeapon_LightningGun();
	}	
	
	if(fired)
	{
		Event(self, EVENT_FIRE_WEAPON);
		
	//	if(resetanim)
			self.SendFlags = self.SendFlags | SFL_FRAMEGROUP_VWEP;
			
		SetAnimation(self, externalframe_x, externalframe_y, FALSE, TRUE);
	}
}