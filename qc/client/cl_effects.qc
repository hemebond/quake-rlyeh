void DrawBoneAttachmentParticle(entity e, float pef, float force, float numparticles) =
{
	local vector org, ang, vel;
	
	org = gettaginfo(e, 1);
	ang_x = -45;
	ang_y = e.angles_y + e.parent.angles_y;
	ang_z = 0;
	makevectors(ang);
	vel = v_forward*force + e.parent.velocity;
	pointparticles(pef, org, vel, numparticles);
}

entity DrawBleed(entity e) =
{
	local float effecttime_passed, infotime_passed, spurtlength, spurtnum, spurts_total, spurtintensity_max, intensityincrement, spurtintensity, spurtrange, boneindex, dist;
	local vector org, ang, b_ang, ofs, vel, sourcebone_ofs, extensionbone_ofs, boneang, woundang, wound_ofs, ent_forward, ent_right, ent_up, b_forward, b_right, b_up;

	effecttime_passed = time - e.spawntime;	
	
	if(e.parent.drawmask || e.parent == player_ent)
	{
		spurtintensity_max = 300;	
		
		spurtlength = e.effect_info_x + e.effect_info_y + e.effect_info_z;
		spurtnum = floor(effecttime_passed/spurtlength);
		spurts_total = floor(e.effecttime/spurtlength);
		intensityincrement = spurtintensity_max/spurts_total;
		spurtintensity = spurtintensity_max - spurtnum*intensityincrement;
		infotime_passed = effecttime_passed - spurtnum*spurtlength;
		
		if(infotime_passed < e.effect_info_x)
			spurtrange = (infotime_passed/e.effect_info_x)*spurtintensity;
		else
		if(infotime_passed < e.effect_info_x + e.effect_info_y)
			spurtrange = spurtintensity - (infotime_passed/e.effect_info_y)*spurtintensity;
		
		if(spurtrange > 0)
		{
	/*		org = gettaginfo(e.parent, e.woundinfo_x);
			ang = vectoangles(v_forward);
			b_ang_x += ang_x;
			b_ang_y += ang_y;
			ang = vectoangles(v_up);
			b_ang_z += ang_x+90;	
		
			ang = vectoangles(e.woundofs);
			ang += b_ang;
			ang_x = ang_x*-1;
			makevectors(ang);
			org = org + v_forward*vlen(e.woundofs);*/
		
	/*		org = gettaginfo(e.parent, e.woundinfo_x);
			ang = vectoangles(v_forward);
	//		ang = vectoangles(v_forward*e.woundofs_x -v_right*e.woundofs_y + v_up*e.woundofs_z);
			ang_x = ang_x*-1;
			makevectors(ang);
			org = org+v_forward*vlen(e.woundofs);*/
			
	/*		for(boneindex = e.woundinfo_x; boneindex; boneindex = gettaginfo_parent)
			{
				gettaginfo(e, boneindex);
				ang = vectoangles(gettaginfo_forward);
				b_ang_x += ang_x;
				b_ang_y += ang_y;
				ang = vectoangles(gettaginfo_up);
				b_ang_z += ang_z;
			}
			
			b_ang += e.parent.angles;
			
			ang = vectoangles(e.woundofs);
			ang = ang+b_ang;
			ang_x = ang_x*-1;
			makevectors(ang);
			print(vtos(org));print(" - ");
			org = org+v_forward*vlen(e.woundofs);
			print(vtos(org));print("\n");*/
		//	print(skel_get_bonename(e.parent.skeletonindex, e.woundinfo_x));print(" -- ");
		//	print(vtos(gettaginfo(e.tag_entity, e.tag_index)));print(" - "); print(gettaginfo_name);print(" - ");
			
			DrawBoneAttachmentParticle(e, PEF_BLEED, 100, spurts_total-spurtnum);
		}
	}
	
	if(effecttime_passed >= e.effecttime || (!e.parent.drawmask && e.parent != player_ent))
	{
		Remove(e);
		return world;
	}	

	return e;
}

entity DrawBoneWound(entity e) =
{
	local vector org, ang, vel;
	local float effecttime_passed;
	
	effecttime_passed = time - e.spawntime;	
	
	if(e.parent.drawmask)
		DrawBoneAttachmentParticle(e, PEF_BONEWOUND, 100, 1);
	
	if(effecttime_passed >= e.effecttime || !e.parent.drawmask)
	{
		Remove(e);
		return world;
	}	

	return e;
}

void UpdateWound() =
{
	local float parentnum;

	parentnum = ReadShort();
	self.spawntime = ReadLong()/10;
	self.angles_y =  ReadCoord();
	self.woundinfo_x = ReadShort();	// bone number
//	self.woundinfo_y = ReadShort();	// extension bone number
//	self.woundinfo_z = ReadShort(); // dist from source bone
	
	self.woundofs_x = ReadCoord();
	self.woundofs_y = ReadCoord();
	self.woundofs_z = ReadCoord();
//	self.woundofs = '20 0 0';
	self.homeentid = parentnum;
	HomelessWoundChain_Add(self);
//	self.parent = findfloat(world, entnum, parentnum);
}

void SpawnWound(entity wound) =
{
	local float numspurts;
	local vector org, ang;
	
/*	ang_y = self.woundinfo_y;
	makevectors(ang);
	org = v_forward*self.parent.maxs_x*0.25;	
	org_z = self.woundinfo_z;

	setmodel(self, wepon_bomb_model);
	setattachment(self, self.parent, "");
	setorigin(self, org);
	self.drawmask = MASK_NORMAL;*/

	setmodel(wound, "null");
	wound.tag_entity = wound.parent;
	wound.tag_index = wound.woundinfo_x;
	
	if(wound.parent.wound_effect == PEF_BLEED)
	{
		if(wound.parent.class == CLASS_PLAYER)
		{
			wound.effect_info = '0.05 0.595 0.3';
			numspurts = 1;
		}
		else
		{
			wound.effect_info = '0.05 0.395 0.3';
			numspurts = 8;
		}
		
		wound.effecttime = (wound.effect_info_x + wound.effect_info_y + wound.effect_info_z)*numspurts;
	}
	else
	if(wound.parent.wound_effect == PEF_BONEWOUND)
	{
		wound.effecttime = 0.2;
		DrawBoneAttachmentParticle(wound, PEF_BONEWOUND_CHUNKS, 100, 1);
	}
	
	wound.(particle_effects[0]) = wound.parent.wound_effect;
	EffectChain_Add(wound);
	
	
//	makevectors('-90 0 0');
//	skel_mul_bone(self.parent.skeletonindex, self.woundinfo_x, '0 0 0');
//	skel_set_bone(self.parent.skeletonindex, self.woundinfo_x, '0 0 0');
//	skel_build(self.parent.skeletonindex, self.parent, self.parent.modelindex, 0, 1, 100000);
}

void TE_BladeHit(float HITTYPE) =
{
/*	local vector org, dir;
	
	org_x = ReadCoord();
	org_y = ReadCoord();
	org_z = ReadCoord();
	dir_x = ReadCoord();
	dir_y = ReadCoord();
	dir_z = ReadCoord();

	switch(HITTYPE)
	{
		case TE_BLADEHITTOSOFT:		sound = "";		PEF = PEF_BLA;		break;
		case TE_BLADEHITTOSOLID:	sound = "";		PEF = PEF_BLA;		break;
	}
	
	pointparticles(PEF, org, dir, 1);*/
}

entity DrawShockwave(entity e) =
{
	local float n, count, PEF, effecttime_passed, particle_spacing, rad;
	local vector org;
	
	effecttime_passed = time - e.spawntime;
	rad = e.effectradius*(effecttime_passed/e.effecttime);
	particle_spacing = 250/rad;

	n = 180/PI;
	org_z = e.origin_z;
		
	if(effecttime_passed >= e.effecttime)
		PEF = PEF_SHOCKWAVE_END;
	else
		PEF = PEF_SHOCKWAVE;
		
	for(count = 0; count < 360; count+=particle_spacing)
	{
		org_x = e.origin_x + sin(count*n) * rad;
		org_y = e.origin_y + cos(count*n) * rad;
		pointparticles(PEF, org, normalize(org - e.origin), 1);
	}
	
	if(effecttime_passed >= e.effecttime)
	{
		Remove(e);
		return world;
	}
	
	return e;
}

void SpawnBombShockwave(entity e) =
{
	local entity shockwave;

	shockwave = spawn();
	shockwave.origin = e.origin;
	shockwave.spawntime = e.spawntime + e.fusetime + 0.15;
	shockwave.effectradius = 200;
	shockwave.effecttime = 0.5;
	shockwave.(particle_effects[0]) = PEF_SHOCKWAVE;
	EffectChain_Add(shockwave);
}

entity DrawCeilingDust(entity e) =
{
	local float n, count, rad, ang;
	local vector org;
	
	n = 180/PI;
	org_z = e.origin_z;

	rad = random()*e.effectradius;
	for(count = 0; count < 24; count+=1)
	{
		ang = random()*360;
		org_x = e.origin_x + sin(ang*n) * rad;
		org_y = e.origin_y + cos(ang*n) * rad;
		pointparticles(PEF_CEILING_DUST, org, '0 0 1', 1);
		
		rad = random()*e.effectradius;
	}
	
	if(time - e.spawntime >= e.effecttime)
	{
		Remove(e);
		return world;
	}
	
	return e;
}

void SpawnCeilingDust(entity e) =
{
	local entity dust, tile;
	local vector org, dist;
	
	org = e.origin;
	
	for(tile = findradius(e.origin, grid_roomwidth*0.5); tile; tile = tile.chain)
	{
		dist = tile.origin - e.origin;
		if(dist*dist > (grid_roomwidth*0.5)*(grid_roomwidth*0.5))
			continue;
	}
	
	if(tile)
		org_z = tile.origin_z + grid_roomheight;
	else
		org_z = e.origin_z + grid_roomheight;
		
	dust = spawn();
	dust.origin = org;
	dust.spawntime = e.spawntime + e.fusetime + 0.15;
	dust.effectradius = 800;
	dust.effecttime = 2;
	dust.(particle_effects[0]) = PEF_CEILING_DUST;
	EffectChain_Add(dust);	
}

entity DrawFloorSmoke(entity e) =
{
	local float n, count, rad, ang;
	local vector org;
	
	n = 180/PI;
	org_z = e.origin_z;

	rad = random()*e.effectradius;
	ang = random()*360;
	org_x = e.origin_x + sin(ang*n) * rad;
	org_y = e.origin_y + cos(ang*n) * rad;
	pointparticles(PEF_FLOOR_SMOKE, org+'0 0 -32', '0 0 1', 1);
	
	if(time - e.spawntime >= e.effecttime)
	{
		Remove(e);
		return world;
	}
	
	return e;
}

void SpawnFloorSmoke(entity e) =
{
	local entity dust, tile;
	local vector org, dist;
	
	org = e.origin;
	
	for(tile = findradius(e.origin, grid_roomwidth*0.5); tile; tile = tile.chain)
	{
		dist = tile.origin - e.origin;
		if(dist*dist > (grid_roomwidth*0.5)*(grid_roomwidth*0.5))
			continue;
	}
	
	if(tile)
		org_z = tile.origin_z;
	else
		org_z = e.origin_z;
		
	dust = spawn();
	dust.origin = org;
	dust.spawntime = e.spawntime + e.fusetime + 0.15;
	dust.effectradius = 80;
	dust.effecttime = 4;
	dust.(particle_effects[0]) = PEF_FLOOR_SMOKE;
	EffectChain_Add(dust);	
}

/*float DrawFuseEffect_Bomb(entity e, float PEF) =
{
	local float fusetimeleft, fuselength, currentfuselength, totalfuselength, dist, dist1, dist2;
	local vector ofs, vel, ang, A, B, C, startpoint, endpoint;
	

//	totalfuselength = 16;
	fusetimeleft = e.fusetime - (time - e.spawntime);
	fuselength = fusetimeleft/e.fusetime;
	
	if(fuselength <= 0)
	{
		if(PEF == PEF_BOMB_FUSE_SMOKE)
		{
			e.(particle_effects[0]) = PEF_BOMB_EXPLODE; 
			e.(effectdrawtime[0]) = e.spawntime + e.fusetime;
			e.(particle_effects[1]) = false; 
			e.(effectdrawtime[1]) = 0;
			
			e.light_lev = 0;
			e.light_ofs = '0 0 32';
			e.color = e.color*3;
		//	e.pflags = false;	
			e.predraw = world.predraw;
		//	e.drawmask = false;
			setmodel(e, "null");
		//	sound(e, CHAN_BODY, "sound/null.wav", 0, ATTN_NONE);
		//	pointsound(e.origin, debris_dust_settling_sound, 1, ATTN_NORM);
		}
		
		return true;
	}	
	
	A = gettaginfo(e, gettagindex(e, "fuse_start"));
	B = gettaginfo(e, gettagindex(e, "fuse_arch"));
	C = gettaginfo(e, gettagindex(e, "fuse_end"));
	dist1 = vlen(A-B);
	dist2 = vlen(B-C);
	totalfuselength = dist1+dist2;
	currentfuselength = fuselength*totalfuselength;
	
	if(currentfuselength >= dist2)
	{
		startpoint = B;
		endpoint = A;
		dist = currentfuselength - dist2;
	}
	else
	{
		startpoint = C;
		endpoint = B;
		dist = currentfuselength;
	}
	
	ofs = startpoint + normalize(endpoint-startpoint)*dist;
	
	if(PEF == PEF_BOMB_FUSE_SPARK)
	{
		e.light_absofs = ofs-e.origin+ normalize(B-C)*3;
		vel = normalize(endpoint-startpoint);
	}
	else
		vel = '0 0 1';
		
	pointparticles(PEF, ofs, vel, 1);	
	
	return false;
}*/

float SpawnExplosion_Bomb(entity e) =
{
	local entity explosion;
	
	if(time - e.spawntime - 0.2 < e.fusetime+0.15)
	{
		e.light_lev = 400;
		e.light_falloff = 400/0.9;
		
		explosion = spawn();
		
	//	explosion.drawmask = MASK_NORMAL;
	//	setmodel(explosion, effect_explosion_model);
		setorigin(explosion, e.origin);
		
		explosion.nextthink = time + 60/30;
		explosion.think = Remove_self;	
		
		pointparticles(PEF_BOMB_EXPLODE, e.origin, '0 0 1', 1);	
		SpawnShaker(e.origin, '0.2 0.4 2048', 5000);
		SpawnShaker(e.origin, '0.2 3.2 4096', 320);
	}
	
	if(time - e.spawntime > e.fusetime+0.15)
	{
		if(explosion)
		{
	//		pointsound(e.origin, effect_explosion2_sound, 1, ATTN_NORM);
			explosion.scale = 4;
		}
		
		if(e.variant == PROJ_GRENADE)
			SpawnBombShockwave(e);
		SpawnCeilingDust(e);
		SpawnFloorSmoke(e);
		
		e.(particle_effects[0]) = false; 
		e.(effectdrawtime[0]) = 0;
	//	EffectChain_Remove(e);
		return true;
	}
	else
	if(explosion)
	{
		pointsound(e.origin, effect_explosion1_sound, 1, ATTN_NORM);
		explosion.scale = 2;
	}
	
	return false;
}

void SpawnFlash(vector org, float lightlev, vector rgb, float lightfalloff) =
{
	local entity e;
	e = spawn();

	e.origin = org;
	e.light_lev = lightlev;
	e.light_falloff = lightfalloff;
	e.color = rgb;
	e.removeatnolight = true;
	e.pflags = PFLAGS_FULLDYNAMIC;
	
	EffectChain_Add(e);
}

entity DrawElementalDeath(entity e) =
{
	local float n, yaw, rad, r, hd, e_height, aurawidthratio, fx_height, deathtime, deathtime_passed, stretchheight, timeratio, areawidth, wobbletime;
	local vector org, e_center;

	deathtime = 9;	
	wobbletime = 4;
	e_height = 72;
//	stretchheight = 72;
	areawidth = 64;
	
	if(time >= e.spawntime+deathtime)
	{
		if(e.head)
			SpawnFlash(e.origin+e.light_absofs, 600, '0.4 0 0', 400/2);
		pointparticles(e.deatheffect_end, e.origin+'0 0 1'*e_height, '0 0 0', 1);	
		Remove(e);
		return world;
	//	e.spawntime = time;
	}
	
	if(!e.fx_randyaw_aura)
		e.fx_randyaw_aura = random()*360;
	
	aurawidthratio = areawidth/e_height;

	rad = max(e_height*aurawidthratio, e.maxs_x);
//	rad += 12;
	n = 180/PI;		
	yaw = (time-e.spawntime)*0.1+e.fx_randyaw_aura;
	org = e.origin;
	hd = org_z;

	deathtime_passed = time-e.spawntime;
	timeratio = min(1, deathtime_passed/deathtime);
	fx_height = timeratio*e_height;
	org_z += fx_height;
	
	hd = e_height-fx_height;
	
//	if(hd < 0)
//		hd = hd*-1;
	hd = hd*aurawidthratio;
	r = rad-sqrt(rad*rad-hd*hd)+2;
	org_x = e.origin_x + sin(yaw*n) * r;
	org_y = e.origin_y + cos(yaw*n) * r;

	if(time >= e.spawntime+wobbletime)
		org += randomvec()*((time-(e.spawntime+wobbletime))/(deathtime-wobbletime))*12;
	
	e.light_absofs = org-e.origin;
	pointparticles(e.deatheffect, org, '0 0 1', 1);	
	
	return e;
}

void DrawWallDamageEffects(entity tile, float wallnum, float wallhealth, float oldwallhealth) =
{
	local vector playerorg, efforg, dist;
	local float effectdist, drawrangedist_particles;
	
	playerorg = pmove_org+player_ent.origin;
	drawrangedist_particles = DRAWRANGE_PARTICLES*DRAWRANGE_PARTICLES;
	efforg = tile.origin;
	dist = playerorg - efforg;
	effectdist = dist*dist;		

	if(effectdist > drawrangedist_particles)
		return;

	local float stone_dust, soil_dust;	
	local vector ang;
	
	if(oldwallhealth > 2)
	if(wallhealth <= 2)
		stone_dust = true;
		
	if(oldwallhealth > 1)
	if(wallhealth <= 1)
	{
		stone_dust = true;
		soil_dust = true;
	}

	if(oldwallhealth > 0)
	if(wallhealth <= 0)
		soil_dust = true;
	
	ang_y = wallnum*90;
	makevectors(ang);
	efforg = efforg + v_forward*(grid_roomwidth*0.5-32) + v_up*grid_roomheight*0.45;
	
	if(stone_dust)
		pointparticles(PEF_STONE_DUST_EXPLOSION, efforg, '0 0 0', 1);
		
	if(soil_dust)
		pointparticles(PEF_SOIL_EXPLOSION, efforg, '0 0 0', 1);
}

void DrawUpgradeEffect(entity e, float pef) =
{
	local float n, yaw;
	local vector org;
	
	if(!e.spawntime)
		e.spawntime = time;

	n = 180/PI;		
	yaw = (time-e.spawntime)*1;
	org_z = e.origin_z;
	org_x = e.origin_x + sin(yaw*n) * 3;
	org_y = e.origin_y + cos(yaw*n) * 3;
	org_z += 6;
	pointparticles(pef, org, normalize(org-e.origin), 1);
}

void DrawAuraEffect(entity e, float pef) =
{
	local float n, yaw, rad, r, hd, e_height, aurawidthratio, fx_height, pulsetime, pulsetime_passed, pulsetime_passed_total;
	local vector org, e_center;

	pulsetime = 2;
	aurawidthratio = 0.7;
	
	if(!e.spawntime)
		e.spawntime = time;

	if(!e.fx_pulsetime_aura)	
		e.fx_pulsetime_aura = time+random()*pulsetime;
		
	if(!e.fx_randyaw_aura)
		e.fx_randyaw_aura = random()*360;
		
	e_height = e.maxs_z - e.mins_z;
	rad = max(e_height*aurawidthratio*0.5, e.maxs_x);
	rad += 2;
	n = 180/PI;		
	yaw = (time-e.spawntime)*0.1+e.fx_randyaw_aura;
	org = e_center = EntCenter(e);
	hd = org_z;
//	org_z += e_height*0.5 - random()*e_height;
	
	if(time >= e.fx_pulsetime_aura)
		e.fx_pulsetime_aura = time + pulsetime;

	pulsetime_passed_total = time - (e.fx_pulsetime_aura-pulsetime);
	pulsetime_passed = min(pulsetime*0.5, pulsetime_passed_total);
	pulsetime_passed -= max(0, pulsetime_passed_total - pulsetime*0.5);
	fx_height = min(pulsetime_passed, pulsetime*0.5)/(pulsetime*0.5);
	fx_height = fx_height*e_height;
	org_z += e_height*0.5 - fx_height;
	hd = hd-org_z;
	if(hd < 0)
		hd = hd*-1;
	hd = hd*aurawidthratio;
	r = sqrt(rad*rad-hd*hd);
	org_x = e.origin_x + sin(yaw*n) * r;
	org_y = e.origin_y + cos(yaw*n) * r;

	pointparticles(pef, org, normalize(org-e_center), 1);
}

float DrawParticleTrail(entity e, float pef, float slotnum) =
{
	if(time > e.spawntime+1)
	if(e.velocity*e.velocity <= 0.001)
	{
		e.(particle_effects[slotnum]) = false; 
		e.(effectdrawtime[slotnum]) = 0;
		e.lastparticletrailorg = '0 0 0';
		EffectChain_Remove(e);
		return true;
	}
	
	trailparticles(e, pef, e.origin, e.lastparticletrailorg);
	e.lastparticletrailorg = e.origin;	
	return false;
}

void TE_Sound() =
{
	local float soundnum;
	local vector org;
	local string soundname;

	soundnum = ReadByte();
//	org_x = ReadCoord();
//	org_y = ReadCoord();
//	org_z = ReadCoord();

	switch(soundnum)
	{
		case SOUND_ITEM_USE_POTION_HEALTH:				soundname = item_use_potion_health_sound;			break;
		case SOUND_ITEM_USE_POTION_MANA:				soundname = item_use_potion_mana_sound;				break;
		case SOUND_ITEM_USE_POTION_UPGRADE_HEALTH:		soundname = item_use_potion_upgrade_health_sound;	break;
		case SOUND_ITEM_USE_POTION_UPGRADE_MANA:		soundname = item_use_potion_upgrade_mana_sound;		break;
	}
	
	pointsound('0 0 0', soundname, 1, ATTN_NONE);
}

void TE_AreaSpellEffect() =
{
	local entity e;
	local vector org;

	e = spawn();
	e.class = CLASS_AREASPELLEFFECT;
	e.spawntime = time;
	org_x = ReadCoord();
	org_y = ReadCoord();
	org_z = ReadCoord();
	e.effectradius = ReadByte();
	e.variant = ReadLong();
	e.effecttime = 1.2;
	
	setorigin(e, org);
	
	GetSpellInfo(e.variant, 0);
	
	e.(particle_effects[0]) = PEF_AREASPELL;//spellinfo_flightfx_large;
	
	if(spellinfo_rgb != '0 0 0')
	{
		e.light_lev = e.effectradius;
		e.color = spellinfo_rgb;
		e.pflags = PFLAGS_FULLDYNAMIC | PFLAGS_NOSHADOW;	
	}
	
	e.adddrawrange = 2000;	
	EffectChain_Add(e);
//	e.think = Remove_self;
//	e.nextthink = time+0.1;
}

void TE_ChainSpellEffect() =
{
	local float VAR, count, pef, spacing, jitterspace, range, numparticles;
	local vector start, end, org, mid, dist;

	start_x = ReadCoord();
	start_y = ReadCoord();
	start_z = ReadCoord();
	end_x = ReadCoord();
	end_y = ReadCoord();
	end_z = ReadCoord();
	VAR = ReadLong();
	
	GetSpellInfo(VAR, 0);
	pef = spellinfo_flightfx_med;
	
	mid = start+(end-start)*0.5;
	dist = (pmove_org+player_ent.origin)-mid;
	range = DRAWRANGE_PARTICLES+2000;
	if(dist*dist >= range*range)
		return;
	
	spacing = 30;
	jitterspace = 15;
	vectorvectors(end-start);
	numparticles = floor(vlen(start-end)/spacing);
	for(count = 0; count < numparticles; count+=1)
	{
		org = start+v_forward*spacing*count;
		org += v_right*(jitterspace-random()*jitterspace*2);
		org += v_up*(jitterspace-random()*jitterspace*2);
		pointparticles(pef, org, v_forward, 1);
	}
}

entity DrawAreaSpellEffect(entity e) =
{
	local float n, count, dircount, yaw, pef, effecttime_passed, rad, pulsetime, pulsetime_passed, timeratio;
	local vector org, ang;
	
	pulsetime = 0.8;
	
	effecttime_passed = time - e.spawntime;
	pulsetime_passed = ((effecttime_passed/pulsetime)-floor(effecttime_passed/pulsetime))*pulsetime;
	rad = e.effectradius;

	GetSpellInfo(e.variant, 0);
	
	timeratio = effecttime_passed/e.effecttime;
	
	if(timeratio <= 0.7)
		pef = spellinfo_flightfx_large;	
	else
	if(timeratio <= 0.9)
		pef = spellinfo_flightfx_med;
	else
		pef = spellinfo_flightfx_small;
		
	if(!e.fx_randyaw_aura)
		e.fx_randyaw_aura = random()*360;

	n = 180/PI/3600;
	
	for(dircount = 0; dircount <= 1; dircount+=1)
	{
		yaw = ((timeratio)*1.8*360+e.fx_randyaw_aura+180*dircount);//*(1-dircount*2);	
	
		for(count = 0; count <= 1; count+=1)
		{
			org_x = e.origin_x + sin(yaw*n) * rad;
			org_y = e.origin_y + cos(yaw*n) * rad;
			org_z = e.origin_z;

			ang_y = yaw;
			ang_z = 360*(pulsetime_passed/pulsetime);

			makevectors(ang);
			org = org+v_right*48*(1-timeratio*0.5)*(1-count*2);

			pointparticles(pef, org, v_forward, 1);		
		}
	}
	
	if(effecttime_passed >= e.effecttime)
	{
		Remove(e);
		return world;
	}
	
	return e;	
}

float DrawGrenadeTrail(float pef, entity e) =
{
	local float basedrawtime, drawduration, alivetime, timeratio, nextdrawtime;
	
	basedrawtime = 0.01;
	drawduration = 1;
	
	alivetime = time-e.spawntime;
	
	if(alivetime > drawduration)
	{
		e.(particle_effects[0]) = false; 
		e.(effectdrawtime[0]) = 0;
		return 0;
	}
	
	pointparticles(pef, e.origin, '0 0 0', 1);		
	
	timeratio = alivetime/drawduration;
	nextdrawtime = random()*(basedrawtime + 0.2*timeratio) + 0.01;
	
	return nextdrawtime;
}

float GetHitEffectForFleshType(float flesh_type) =
{
	local float effectnum;
	
	switch(flesh_type)
	{
		case FLESHTYPE_FLESH	:			effectnum = PEF_HIT_BLOOD;		break;
		case FLESHTYPE_STONE:			effectnum = PEF_HIT_SPARK;		break;
		case FLESHTYPE_DIRT:				effectnum = PEF_HIT_DIRT;			break;
		case FLESHTYPE_WOOD:			effectnum = PEF_HIT_DIRT;			break;
		case FLESHTYPE_METAL:			effectnum = PEF_HIT_SPARK;		break;
		default:										effectnum = PEF_HIT_SPARK;		break;
	}
	
	return effectnum;
}

void TraceWeaponHit(vector start, vector end, entity ignoreent) =
{
	local vector vel;
	local float effectnum;
	
	traceline(start, end, SOLID_BSP, ignoreent);
	
	if(!trace_ent)
		return;

	vel = v_forward;
	vel = -2*(vel*trace_plane_normal)*trace_plane_normal + vel;	

	effectnum = GetHitEffectForFleshType(trace_ent.fleshtype);
	pointparticles(effectnum, trace_endpos, vel, 1);	
}

void WeaponShotEffects(entity e, float wepvar) =
{
	local vector pos, effpos, start, end, ang;
	local float effectnum, firstperson, count, range, traces, spread, barrelnum;
	
	e.shottime = 0;
	
	pos = GetMuzzlePosition(e, wepvar);
	effectnum = GetWeaponMuzzleEffect(wepvar);
	pointparticles(effectnum, pos, v_forward, 1);	
	
	if(e == player_ent)
		ang = input_angles;
	else
	{
		ang_x = e.shotpitch;
		ang_y = e.angles_y;
	}
	
	makevectors(ang);
	
	// we're assuming v_forward hasn't been modified yet
	if(!wepvar || wepvar == ITEM_WEAPON_AXE)
	{
		range = 64;
		end =  pos+v_forward*range;
		TraceWeaponHit(pos, end, e);
	}
	else
	if(wepvar == ITEM_WEAPON_SHOTGUN)
	{
		range = 1000;
		spread = 64;
		traces = 6;
				
		for(count = 0; count < traces; count+=1)
		{
			end = pos + v_forward*range + randomvec()*spread;
			TraceWeaponHit(pos, end, e);
		}
	}
	else
	if(wepvar == ITEM_WEAPON_DOUBLEBARRELSHOTGUN)
	{
		range = 1000;
		spread = 64;
		traces = 6;
		
		for(barrelnum = 0; barrelnum < 2; barrelnum+=1)
		{
			if(barrelnum == 0)
				start = pos + v_right*2;
			else
				start = pos - v_right*2;
				
			for(count = 0; count < traces; count+=1)
			{
				end = start + v_forward*range + randomvec()*spread;
				TraceWeaponHit(start, end, e);
			}
		}	
	}
	else
	if(wepvar == ITEM_WEAPON_NAILGUN || wepvar == ITEM_WEAPON_MODIFIEDNAILGUN)
	{
		range = 1000;
	
		end =  pos+v_forward*range;
		TraceWeaponHit(pos, end, e);
	}
}

void R_AddEffects() =
{
	local entity e, nexte;
	local vector playerorg, dist, efforg, ofs, ang, shk_ofs, r_vec, fang;
	local float count, skipnextdraw, pef, effdrawtime, effectdist, nextdrawtime, drawrangedist_light, drawrangedist_light_fadedist, drawrangedist_particles, distbrightness, torchofsdist, angratio;
	
	if(!frametime)
		return;
	
	playerorg = pmove_org+player_ent.origin;
	drawrangedist_light = DRAWRANGE_LIGHT*DRAWRANGE_LIGHT;
	drawrangedist_light_fadedist = DRAWRANGE_LIGHT-DRAWRANGE_LIGHT_FADESPACE;
	drawrangedist_light_fadedist = drawrangedist_light_fadedist*drawrangedist_light_fadedist;
	drawrangedist_particles = DRAWRANGE_PARTICLES*DRAWRANGE_PARTICLES;
	
	for(e = list_effectchain; e; e = nexte)
	{
		nexte = e.effectchain;
	
		ofs = '0 0 0';
		distbrightness = 1;
					
		if(e.tag_entity)
			efforg = gettaginfo(e.tag_entity, e.tag_index);
		else
		if(e.parent)
			efforg = e.parent.origin;
		else
			efforg = e.origin;
	
		dist = playerorg - efforg;
		effectdist = dist*dist - e.adddrawrange*e.adddrawrange;		

		if(effectdist <= drawrangedist_particles)
		if(time >= e.light_delay)
		{
			if(e.particle_effects_ofs_x || e.particle_effects_ofs_y)
			{
				ang = e.angles;
				ang_x*=-1;
				makevectors(ang);
				ofs = v_forward*e.particle_effects_ofs_x + v_right*e.particle_effects_ofs_y + v_up*e.particle_effects_ofs_z;
			}
			else
			if(e.particle_effects_ofs_z)
				ofs_z = e.particle_effects_ofs_z;
			
			for(count = 0; count <= 4; count+=1)
			{
				skipnextdraw = false;
			
				pef = e.(particle_effects[count]);
				if(pef)
				{
					effdrawtime = e.(effectdrawtime[count]);
					if(effdrawtime <= time)
					if(!(e.drawonvelocity && e.velocity == '0 0 0'))
					{
						if(e.class == CLASS_SPELL)
						{
							switch(pef)
							{
								default:		pointparticles(pef, efforg+ofs, normalize(e.velocity)*-1, 1);			nextdrawtime = 0.005 + random()*0.01;	break;
							}
						}
						else
						if(e.class == CLASS_BODYPARTICLE)
						{
							pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.025 + random()*0.0125;	
						}
						else
						switch(pef)
						{
							case PEF_AREASPELL:								e = DrawAreaSpellEffect(e);	nextdrawtime = 0.005 + random()*0.01;		break;
						
							case PEF_TORCH_SMALL_FLAME:				pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.005 + random()*0.01;		break;	
							case PEF_TORCH_SMALL_FLAME_SPARK:		pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.05	+ random()*0.1;			break;
							case PEF_TORCH_SMALL_FLAME_ASH:			pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 2	+ random()*3;			break;	
							
							case PEF_CAMPFIRE_LARGE_FLAME:			pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.005 + random()*0.01;		break;	
							case PEF_CAMPFIRE_LARGE_FLAME_SPARK:	pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.05	+ random()*0.1;			break;
							case PEF_CAMPFIRE_LARGE_FLAME_ASH:		pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.5	+ random()*2;			break;	
							case PEF_CAMPFIRE_LARGE_FLAME_SMOKE:	pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.5	+ random()*0.5;			break;	
							
						//	case PEF_BOMB_FUSE_SPARK:				skipnextdraw = DrawFuseEffect_Bomb(e, pef);			nextdrawtime = 1/60;						break;	
						//	case PEF_BOMB_FUSE_SMOKE:				skipnextdraw = DrawFuseEffect_Bomb(e, pef);			nextdrawtime = 0.05	+ random()*0.1;			break;	
							case PEF_ROCKET_TRAIL_SMOKE:			pointparticles(pef, e.origin+ofs, '0 0 1', 1);												nextdrawtime = 0.01	+ random()*0.01;			break;	
							case PEF_ROCKET_TRAIL_FLAME:			pointparticles(pef, e.origin+ofs, normalize(e.velocity*-1), 1);					nextdrawtime = 0.005 + random()*0.01;		break;	
							case PEF_GRENADE_TRAIL:					nextdrawtime = DrawGrenadeTrail(pef, e);						break;	
							case PEF_BOMB_EXPLODE:					skipnextdraw = SpawnExplosion_Bomb(e);				nextdrawtime = 0.05	+ random()*0.1;			break;
							
							case PEF_ELEMENTAL_DEATH:				e = DrawElementalDeath(e);							nextdrawtime = 0.01 + random()*0.008;		break;
							
							case PEF_SHOCKWAVE:						e = DrawShockwave(e);								nextdrawtime = 0.005 + random()*0.01;		break;
							case PEF_CEILING_DUST:					e = DrawCeilingDust(e);								nextdrawtime = 0.2	+ random()*0.1;			break;
							case PEF_FLOOR_SMOKE:					e = DrawFloorSmoke(e);								nextdrawtime = 0.5	+ random()*0.5;			break;
							
							case PEF_BLEED:							e = DrawBleed(e);									nextdrawtime = 0.01 + random()*0.02;		break;
							case PEF_BONEWOUND:						e = DrawBoneWound(e);								nextdrawtime = 0.05 + random()*0.01;		break;
							
							case PEF_STONE_DUST_TRAIL:				skipnextdraw = DrawParticleTrail(e, pef, count);	nextdrawtime = 0.005 + random()*0.01;		break;
							case PEF_SOIL_TRAIL:					skipnextdraw = DrawParticleTrail(e, pef, count);	nextdrawtime = 0.005 + random()*0.01;		break;
							
							case PEF_UPGRADE_HEALTH:				DrawUpgradeEffect(e, pef);							nextdrawtime = 0.005 + random()*0.01;		break;
							case PEF_UPGRADE_MANA:					DrawUpgradeEffect(e, pef);							nextdrawtime = 0.005 + random()*0.01;		break;
							
							case PEF_ELECTRIC_GREEN_AURA:			DrawAuraEffect(e, pef);								nextdrawtime = 0.025 + random()*0.0125;		break;
							case PEF_FLAME_AURA:					DrawAuraEffect(e, pef);								nextdrawtime = 0.025 + random()*0.0125;		break;
							
							case PEF_BURNING_ALIVE_FLAME:			pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.005 + random()*0.01;		break;	
							case PEF_BURNING_ALIVE_SPARK:			pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.05	+ random()*0.1;			break;
							case PEF_BURNING_ALIVE_ASH:				pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 3	+ random()*3;			break;	
							case PEF_BURNING_ALIVE_SMOKE:			pointparticles(pef, e.origin+ofs, '0 0 1', 1);		nextdrawtime = 0.5	+ random()*0.5;			break;							
							
							case PEF_CELL_ELECTRICITY:					pointparticles(pef, efforg+ofs, normalize(e.velocity)*-1, 1);			nextdrawtime = 0.005 + random()*0.01;	break;
							case PEF_CELL_ELECTRICITY2:					pointparticles(pef, efforg+ofs, normalize(e.velocity)*-1, 1);			nextdrawtime = 0.005 + random()*0.01;	break;
						}

						if(e)
						{
							if(e.effectspeed)
								nextdrawtime = nextdrawtime/e.effectspeed;

							if(!skipnextdraw)
								e.(effectdrawtime[count]) = time + nextdrawtime;
						}
					}
				}
			}	
		}
		
		if(e)
		if(e.light_lev)
		if(time >= e.light_delay)
		if(effectdist <= drawrangedist_light)
		{
			if(e.light_absofs != '0 0 0')
				ofs = e.light_absofs;
			else
			if(e.light_ofs != '0 0 0')
			{
				ang = vectoangles(e.light_ofs);
				ang += e.angles;
				ang_x = -ang_x;
				makevectors(ang);
				ofs = v_forward*vlen(e.light_ofs);
			}
			else
				ofs = e.light_ofs;
		
			if(e.light_shake != '0 0 0')
			{
				if(e.light_shake_time <= time)
				{
					e.light_shake_time = time+e.light_shake_interval;
					e.light_shake_ofs_prev = e.light_shake_ofs;
					r_vec = randomvec();
					e.light_shake_ofs_targ_x = r_vec_x*e.light_shake_x;
					e.light_shake_ofs_targ_y = r_vec_y*e.light_shake_y;
					e.light_shake_ofs_targ_z = r_vec_z*e.light_shake_z;
				}
			
				shk_ofs = (e.light_shake_ofs_targ-e.light_shake_ofs_prev)*min(1, ((1/e.light_shake_interval)*frametime));
				e.light_shake_ofs = e.light_shake_ofs + shk_ofs;
			
				ofs += e.light_shake_ofs;
			}
			
			if(e.light_delay)
			{
				e.light_delay = 0;
				e.draw_fadeintime = time+DRAW_ROOM_FADE_TIME;
			}

			if(effectdist >= drawrangedist_light_fadedist)
				distbrightness = (DRAWRANGE_LIGHT - vlen((efforg+ofs)-playerorg))/DRAWRANGE_LIGHT_FADESPACE;

			if(e.draw_fadeintime)
			{
				distbrightness = min(distbrightness, 1-((e.draw_fadeintime-time)/DRAW_ROOM_FADE_TIME));
				if(e.draw_fadeintime <= time)
					e.draw_fadeintime = 0;
			}
			else
			if(e.draw_fadetime)
			{
				distbrightness = min(distbrightness, (e.draw_fadetime-time)/DRAW_ROOM_FADE_TIME);
				if(e.draw_fadetime <= time)
					continue;
			}
				
			if(e.hack_lighthack)
			{		
				fang = e.angles;
				makevectors(fang);
			
				ang = vectoangles(playerorg-(efforg+ofs+v_forward*-156));
				ang_x = ang_z = 0;
				if(ang_y > 180)
					ang_y -= 360;
				else
				if(ang_y < -180)
					ang_y += 360;
				ang_y = ang_y-e.angles_y;
				if(ang_y < -180)
					ang_y += 360;			

				if(ang_y > 0 || ang_y < 0)
				{
					if(ang_y > 0)
					{
						angratio = min(1, (ang_y)/90);
						torchofsdist = -7.2*angratio;
					}
					else
					{
						angratio = min(1, (ang_y)/-90);
						torchofsdist = 7.2*angratio;	
					}						

					ofs+=v_right*torchofsdist+'0 0 -8'*angratio;	
				}
				
				ang = vectoangles(ofs);
				ang += e.angles;
				ang_x = -ang_x;
				makevectors(ang);
			}
			
		//	ang = vectoangles(ofs);
		//	ang += e.angles;
		//	ang_x = -ang_x;
		//	makevectors(ang);
			adddynamiclight2(efforg+ofs, e.light_lev*1, e.color*distbrightness, e.style, "", e.pflags);
		//	adddynamiclight(efforg+ofs, e.light_lev*1, e.color*distbrightness);
			e.light_lev = max(0, e.light_lev - e.light_falloff*frametime);
			if(e.removeatnolight)
			if(!e.light_lev)
				Remove(e);
		}
	}
		
	if(player_ent)
	{	
		ang = player_ent.angles;
	//	ang_x = ang_x*-1;
		makevectors(ang);
		ofs = stov(cvar_string("cl_fx_torchlight_ofs"));
		adddynamiclight2(playerorg+(v_forward*ofs_x)+(v_up*ofs_z)+(v_right*ofs_y), 200, '1 1 1'/* '1 0.77 0.33'*/, 1, "", PFLAGS_NOSHADOW | PFLAGS_FULLDYNAMIC);
	//	adddynamiclight2(playerorg+'0 0 48', 60, '1 0.77 0.33'*0.4, 1, "", PFLAGS_NOSHADOW | PFLAGS_FULLDYNAMIC);		
//		adddynamiclight2(playerorg+'0 0 56', ambient_radius, ambient_color, 0, "", PFLAGS_NOSHADOW | PFLAGS_FULLDYNAMIC);
	}
}