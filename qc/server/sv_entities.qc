void Remove(entity e) =
{
	entity eobj, nexte;

	if(e.aiflags & AIFL_MINIBOSS)
		num_ai_minibosses -= 1;
	
	if(e.parent)
	{
		WallChain_Remove(e.parent, e);
		ObjChain_Remove(e.parent, e);
		SpellChain_Remove(e.parent, e);
		BodyParticleChain_Remove(e.parent, e);
	}
	
	if(self.user)
	if(self.user.containerobj == self)
		self.user.containerobj = world;
	
	if(e.inside_tile)
		ObjChain_Remove(e.inside_tile, e);
		
	if(e.list_objchain)
	for(eobj = e.list_objchain; eobj; eobj = nexte)
	{
		nexte = eobj.objchain;
		Remove(eobj);
	}		
		
	VelocityChain_Remove(e);
	AIChain_Remove(e);
	HunterChain_Remove(e);
	NavChain_Remove(e);
	WalkChain_Remove(e);
	MasterSpellChain_Remove(e);
	MasterBodyParticleChain_Remove(e);
	e.inventory_string = freezone(e.inventory_string);
	e.spell_runestring = freezone(e.spell_runestring);
	
	if(e.tag_entity)
		setattachment(e, world, "");
	
	if(e.class == CLASS_DEBRIS)
	{
		DebrisChain_Remove(e);
		totaldebris-=1;
	}
	
	remove(e);
}

void SetAnimation(entity e, float startframe, float endframe, float looping, float persistent) =
{
	if((startframe < e.beginframe || endframe > e.finalframe) || !looping)
	{
		if(persistent)
		{
	//		if(altframegroupdur)
	//			e.animend_time = time+altframegroupdur;
	//		else
				e.animend_time = time+(endframe-startframe+1)*1/10;
		}
		
		e.frame = e.beginframe = startframe;
		e.finalframe = endframe;
		e.loopframes = looping;
		e.SendFlags = e.SendFlags | SFL_FRAMEGROUP;
	}
}

/*void UpdateFrameGroup(entity e, float fgnum, float looping, float persistent, float altframegroupdur) =
{
	local float lastframe;
	
	lastframe = e.frame;
	
	if(fgnum != lastframe || !looping)
	{
		if(persistent)
		{
			if(altframegroupdur)
				e.animend_time = time+altframegroupdur;
			else
				e.animend_time = time+frameduration(e.modelindex, fgnum);
		}
		
		e.SendFlags = e.SendFlags | SFL_FRAMEGROUP;
		
	//	if(fgnum == lastframe)
	//		e.effects += (EF_RESTARTANIM_BIT - 2 * (e.effects & EF_RESTARTANIM_BIT));
		
	//		e.effects = e.effects | EF_RESTARTANIM_BIT;
	//	else
	//		e.effects = e.effects - (e.effects & EF_RESTARTANIM_BIT);
			
		e.frame1time = time;	
	}

	e.frame = fgnum;	
}

void UpdateFrameGroup2(entity e, float fgnum_main, float fgnum_bonegroup1, float looping_main, float looping_bonegroup1, float persistent_main, float persistent_bonegroup1) =
{
	local float lastframe;
	
	if(fgnum_main != -1)
	{
		lastframe = e.frame;
		e.frame = fgnum_main;
		
		if(e.frame != lastframe || !looping_main)
		{
			e.frame1time = time;
			if(persistent_main)
				e.animend_time = time+frameduration(e.modelindex, fgnum_main);
			e.SendFlags = e.SendFlags | SFL_FRAMEGROUP;
		}
	}
	
	if(fgnum_bonegroup1 != -1)
	{
		lastframe = e.bonegroup1_frame;
		e.bonegroup1_frame = fgnum_bonegroup1;
		
		if(e.bonegroup1_frame != lastframe || !looping_bonegroup1)
		{
			e.bonegroup1_frame1time = time;
			if(persistent_bonegroup1)
				e.bonegroup1_animend_time = time+frameduration(e.modelindex, fgnum_bonegroup1);
			e.SendFlags = e.SendFlags | SFL_FRAMEGROUP_UPPER;
		}
	}	
}*/

void SetAllSpellsAsNonSolid() =
{
	local entity spell;

	for(spell = masterlist_spellchain; spell; spell = spell.masterspellchain)
	{
		spell.lastsolid = spell.solid;
		spell.solid = SOLID_NOT;
	}
}

void SetAllSpellsAsSolid() =
{
	local entity spell;
	
	for(spell = masterlist_spellchain; spell; spell = spell.masterspellchain)
		spell.solid = spell.lastsolid;
}

void SetAllBodyParticlesAsNonSolid() =
{
	local entity p;

	for(p = masterlist_bodyparticlechain; p; p = p.masterbodyparticlechain)
	{
		p.lastsolid = p.solid;
		p.solid = SOLID_NOT;
	}
}

void SetAllBodyParticlesAsSolidCorpse() =
{
	local entity p;
	
	for(p = masterlist_bodyparticlechain; p; p = p.masterbodyparticlechain)
		p.solid = p.lastsolid;
}

.float	lookfortiletime;
.vector	lasttileorigin;
.vector	oldvelocity;
.vector	lastframevelocity;
.entity	oldgroundentity;
float	bouncesoundtime;
float	aiwalkedthisframe;

.float	ddd;
void UpdateVelocityEnts() =
{
	local entity e, nexte, tile, tent;
	local vector movement_ofs, old_roomloc, loc, ofs, dist, org;
	local float count, diff, lookfortile, wasmoving;//, walkchaincount, aivelcount;
	
	aiwalkedthisframe = 0;
	
//	aihasnavigatedthisframe = FALSE;
	
//	for(e = list_walkchain; e; e = e.walkchain)
//		walkchaincount+=1;
	
	for(e = list_velocitychain; e; e = nexte)
	{
		nexte = e.velocitychain;
	
//	if(e.class == CLASS_AI)
//	if(e.walkchain || e.walkchain_prev || e == list_walkchain)
//		aivelcount+=1;
	
		// BUILD SKELETONS	
//		if(e.skeletonindex)
//			skel_build(e.skeletonindex, e, e.modelindex, 0, 1, 100000);	
	
	/*	if(e.flags & FL_ONGROUND)
		if(e.groundentity)
		if(e.groundentity == list_velocitychain || e.groundentity.velocitychain_prev)
			e.flags = e.flags - (e.flags & FL_ONGROUND);*/
		
		if(time >= bouncesoundtime)
		if((e.velocity_z > 0 && e.oldvelocity_z <= 0) || (e.groundentity && e.groundentity != e.oldgroundentity))
		{
			bouncesoundtime = time+0.16;
			Event(e, EVENT_BOUNCE);
		}
		
		e.lastframevelocity = e.oldvelocity;
		e.oldvelocity = e.velocity;
		e.oldgroundentity = e.groundentity;

		if(e.health > 0)
		{
			// AI LOGIC
			if(e.class == CLASS_AI)
			{
				SetSpellsAsNonSolid(e);
				SetBodyParticlesAsNonSolid(e);
				AI_Think(e);
		
				// APPLY TAG MOVEMENT DAMAGE
		//		ManageDamagePointsForEnt(e);	
				
				SetSpellsAsSolid(e);	
				SetBodyParticlesAsSolidCorpse(e);
			}
		}	
	}
	
//	print(ftos(walkchaincount));print(" - ");print(ftos(aivelcount));print("\n");
	
	SetAllSpellsAsNonSolid();
	SetAllBodyParticlesAsNonSolid();
	
	for(e = list_velocitychain; e; e = nexte)
	{
		nexte = e.velocitychain;
		lookfortile = FALSE;

		if(e.class != CLASS_DEBRIS)
		if(e.class != CLASS_SPELL)	
		if(e.class != CLASS_BODYPARTICLE)
		{
			ofs = e.origin - e.lasttileorigin;//e.lastorigin;
		//	if(ofs*ofs > 0.01 || !e.inside_tile)
		//	{
		//		lookfortile = TRUE;
		//		if(e.inside_tile)
		//			old_roomloc = e.inside_tile.origin;
		//		loc = GetRoomOriginForLoc(e.origin);
		//		ofs = loc - old_roomloc;
		//	}
			

			if(ofs_x > grid_roomwidth*0.5 || ofs_x < grid_roomwidth*-0.5 || 
			ofs_y > grid_roomwidth*0.5 || ofs_y < grid_roomwidth*-0.5 || 
			ofs_z > grid_roomheight || ofs_z < 0
			|| !e.inside_tile)
		//	if(lookfortile)
			if(time >= e.lookfortiletime)
//			if(ofs*ofs > 0 || !e.inside_tile)
			{
				if(e.inside_tile)
					e.lasttileorigin = e.inside_tile.origin;
				e.lookfortiletime = time+0.2;//+random()*1;
				
				
				
				
				
			/*	loc = GetRoomOriginForLoc(e.origin);
			
				for(tile = findradius(loc, 1); tile; tile = tile.chain)
				{
					dist = tile.origin - loc;
					if(tile.class == CLASS_ROOM)
					if(dist*dist < 1)
						break;
				}*/
				
			//	if(e.groundentity.class == CLASS_ROOM || e.groundentity.class == CLASS_WALL)
			//		tile = e.groundentity;
			//	else
			//	if(e.groundentity)
			//	{
					for(tile = e.groundentity; tile && tile.class != CLASS_ROOM && tile.class != CLASS_WALL; tile = tile.groundentity)
					{
					//	if(!tile.groundentity)
						if(tile.inside_tile)
						{
							tile = tile.inside_tile;
							break;
						}
					}
			//	}
				
				if(!tile)
				{
				//	e.dphitcontentsmask = DPCONTENTS_SOLID;
					org = EntCenter(e);
					traceline(org, org+'0 0 -1'*grid_roomheight, FALSE, e);
					
					if(trace_ent && (trace_ent.class == CLASS_ROOM || trace_ent.class == CLASS_WALL))
						tile = trace_ent;
					else
					if(trace_ent.inside_tile)
						tile = trace_ent.inside_tile;
					
				//	e.dphitcontentsmask = FALSE;
/*					while(trace_ent && trace_ent.class != CLASS_ROOM && trace_ent.class != CLASS_WALL && trace_fraction > 0)
					{
						if(trace_ent.inside_tile)
						{
							tile = trace_ent.inside_tile;
							break;
						}
						else
						if(trace_ent.groundentity)
						{
							for(tile = trace_ent.groundentity; tile && tile.class != CLASS_ROOM && tile.class != CLASS_WALL; tile = tile.groundentity)
							{
								if(!tile.groundentity)
								if(tile.inside_tile)
								{
									tile = tile.inside_tile;
									break;
								}
							}
						
							if(tile)
								break;
						}
					
						tent = trace_ent;
						tent.dphitcontentsmask = DPCONTENTS_SOLID;
						org = trace_endpos;
					//	org_z -=1;
						traceline(org, org+'0 0 -256', SOLID_BSP, tent);
						tent.dphitcontentsmask = FALSE;
					}

					if(!tile)
					if(trace_ent.class == CLASS_ROOM || trace_ent.class == CLASS_WALL)
						tile = trace_ent;*/
				}
				
		//		if(tile.inside_tile)
		//				tile = tile.inside_tile;
				
/*				if(!tile)
				{
					if(!e.inside_tile)
					if(e.parent.inside_tile)
						tile = e.parent.inside_tile;
				//	else
				//	{	dprint("object moved out of tile space with no parent at ");	dprint(vtos(loc)); dprint("\n");	}
				}*/
				
				if(tile)
				{
					if(e.class != CLASS_PLAYER)
				//	if(e.class != CLASS_AI)
					{
						if(e.inside_tile)
							ObjChain_Remove(e.inside_tile, e);
						ObjChain_Add(tile, e);
					}
					e.inside_tile = tile;	
				}
				else
				{
			//		eprint(e);
			//		print("looking for tile\n");
				}
				
	/*			if(!tile)
				{
					if(e.class != CLASS_PLAYER)
					{
						eprint(e);
						print("Could not find initial tile. Removing object.\n");
						Remove(e);
					}
					continue;
				}*/
			
			}
		}
		
		// NETWORKING
		
		if(!e.clientupdateinterval || time >= e.clientupdatetime)
		{
			if(e.clientupdateinterval)
				e.clientupdatetime = time+e.clientupdateinterval;
		
			movement_ofs = e.origin - e.lastorigin;	
			diff = movement_ofs*movement_ofs;
		
			wasmoving = e.moving;
		
			if(diff > 0)
				e.moving = TRUE;
		
			if(e.class != CLASS_PLAYER)
			if(e.moving)
				e.SendFlags = e.SendFlags | SFL_MOVE;
		
			if(diff == 0)
			{
				e.moving = FALSE;
				if(e.movetype == MOVETYPE_BOUNCE)
					e.avelocity = '0 0 0';
			}
		
			if(e.class == CLASS_PLAYER)
			if(e.moving)
			{
				e.SendFlags = e.SendFlags | SFL_MOVE;

				if(!wasmoving)
					e.SendFlags = e.SendFlags | SFL_MOVESTART;
			}
		
			e.lastframeorigin = e.lastorigin;
			e.lastorigin = e.origin;
			
			if(e.angles_y != e.oldangles_y)
				e.turning = TRUE;
			
			if(e.turning)
				e.SendFlags = e.SendFlags | SFL_TURN;
				
			if(e.angles_y == e.oldangles_y)
				e.turning = FALSE;
				
			e.oldangles = e.angles;	
			
			// REMOVE IMMOBILE VELOCITY ENTS FROM THE LOOP
		//	if(e.velent_remove)
			if(e.health <= 0)
			if(!(e.death_time && time < e.death_time))
			if(!e.moving && !e.turning && (e.flags & FL_ONGROUND))
			if(e.class != CLASS_BODYPARTICLE)
			if(e.inside_tile)
	//		|| ! && e.groundentity == list_velocitychain || e.groundentity.velocitychain_prev)))
			{
				if(e.velent_remove < 5)	// check this for 5 frames just to make sure
					e.velent_remove += 1;
				else
				{
		/*			for(tile = e.groundentity; tile && tile.class != CLASS_ROOM && tile.class != CLASS_WALL; tile = tile.groundentity)
					{
						if(!tile.groundentity)
						if(tile.inside_tile)
						{
							tile = tile.inside_tile;
							break;
						}
					}*/
				
		/*			if(e.inside_tile)//tile)
					{
						if(e.class != CLASS_PLAYER)
						{
				//			if(e.inside_tile)
								ObjChain_Remove(e.inside_tile, e);
							ObjChain_Add(tile, e);
						}
						e.inside_tile = tile;	
					}
					else
					if(e.class != CLASS_PLAYER)
					{
						Remove(e);
						eprint(e);
						print("Removed a velocity ent because it had no .inside_tile set.\n");
					}*/
					
					e.velent_remove = FALSE;
					VelocityChain_Remove(e);
					
					if(e.class == CLASS_AI)
						RemoveAIFromThinkOrderChains(e);
				}
			}
			else
				e.velent_remove = FALSE;
		}
	}	
	
	SetAllSpellsAsSolid();	
	SetAllBodyParticlesAsSolidCorpse();
	
	for(e = masterlist_bodyparticlechain; e; e = e.masterbodyparticlechain)
		BodyParticleThink(e);
	
/*	for(e = list_skippednavaichain; e; e = e.skippednavaichain)
	{
		if(!(e.velocitychain || e.velocitychain_prev || e == list_velocitychain))
			continue;
		VelocityChain_Remove(e);
		VelocityChain_Add(e);
	}*/
	

	if(list_aichain)
	if(time >= sharedtracetime)	
	{
		for(count = 0; count < 3; count+=1)
		{
			if(pingai)
				pingai = pingai.aichain;
			if(!pingai)
				pingai = list_aichain;
		
			pingai.SendFlags = pingai.SendFlags | SFL_CULL;
		}
		
		sharedtracetime = time+frametime;
	}
}

float SendProjectile(entity viewer, float sendflags) =
{
	local float isclientprojectile;

	if(self.think != Remove_self)
		sendflags = sendflags - (sendflags & SFL_GIB);
		
	if(viewer == self.parent)
		isclientprojectile = TRUE;
		
	WriteByte(MSG_ENTITY, ENT_PROJECTILE);
	WriteByte(MSG_ENTITY, sendflags);
	
	WriteCoord(MSG_ENTITY, self.origin_x);
	WriteCoord(MSG_ENTITY, self.origin_y);
	WriteCoord(MSG_ENTITY, self.origin_z);	
	
	if(sendflags & SFL_ISNEW)
	{
		WriteByte(MSG_ENTITY, isclientprojectile);
		WriteByte(MSG_ENTITY, self.variant);
		
		if(self.variant == PROJ_ROCKET)
		{
			WriteCoord(MSG_ENTITY, self.angles_x);
			WriteCoord(MSG_ENTITY, self.angles_y);
		}
	}

	if(!(sendflags & SFL_GIB))
	{
		WriteCoord(MSG_ENTITY, self.velocity_x);
		WriteCoord(MSG_ENTITY, self.velocity_y);
		WriteCoord(MSG_ENTITY, self.velocity_z);
	}
	
	return TRUE;
}

float SendBeam(entity viewer, float sendflags) =
{
	WriteByte(MSG_ENTITY, ENT_BEAM);

	WriteEntity(MSG_ENTITY, self.parent);

	WriteCoord(MSG_ENTITY, self.origin_x);
	WriteCoord(MSG_ENTITY, self.origin_y);
	WriteCoord(MSG_ENTITY, self.origin_z);
	
	WriteByte(MSG_ENTITY, self.ishitting);
	
	return TRUE;
}

float SendTossedObject(entity viewer, float sendflags) =
{
	local vector ofs;

	if(sendflags & SFL_ISNEW)
	{
		sendflags = SFL_ISNEW;// | SFL_TURN | SFL_MOVE;
		if(self.tag_entity)
			sendflags = sendflags | SFL_ATTACHMENT;
			
		if(self.transitiontime)
		if(time < self.transitiontime+1)
			sendflags = sendflags | SFL_TRANSITION;			
	}

	WriteByte(MSG_ENTITY, ENT_TOSS);
	WriteByte(MSG_ENTITY, sendflags);
	
	if(sendflags & SFL_ISNEW)
	{
		WriteShort(MSG_ENTITY, self.class);
		
		if(self.class == CLASS_BODYPARTICLE)
		{
			WriteByte(MSG_ENTITY, self.variant);
			WriteByte(MSG_ENTITY, self.bodyparticlelimb);
			if(self.bodyparticlelimb == 2+1)
				WriteEntity(MSG_ENTITY, self.parent);
		}
		else
		if(self.class == CLASS_ITEM)
		{
			WriteByte(MSG_ENTITY, self.type);
			WriteByte(MSG_ENTITY, self.variant);
		}
		else
		if(self.class == CLASS_PROJECTILE || self.class == CLASS_DEBRIS || self.class == CLASS_SPELL)// || self.class == CLASS_ITEM)
		{
		//	if(self.class == CLASS_ITEM)
		//		WriteShort(MSG_ENTITY, self.variant);
		//	else
			{
				WriteLong(MSG_ENTITY, self.spawntime*10);
				WriteShort(MSG_ENTITY, self.variant);
			}
			
			if(self.class == CLASS_SPELL)
			{
				WriteByte(MSG_ENTITY, self.spell_intensity);
				WriteByte(MSG_ENTITY, self.spell_control);
			}
		}
		else
		{
			WriteShort(MSG_ENTITY, self.modelindex);
			if(self.class == CLASS_GIB)
			{
				WriteByte(MSG_ENTITY, self.scale*100);
				WriteByte(MSG_ENTITY, self.colormod_x*100);
				WriteByte(MSG_ENTITY, self.colormod_y*100);
				WriteByte(MSG_ENTITY, self.colormod_z*100);
			}
		}
	}

	if(sendflags & SFL_ATTACHMENT)
	{
		WriteEntity(MSG_ENTITY, self.tag_entity);
		if(self.tag_entity)
			WriteLong(MSG_ENTITY, self.tag_index);
	}

	if((sendflags & SFL_ISNEW) || (sendflags & SFL_TURN))
	{
		WriteCoord(MSG_ENTITY, self.angles_x);
		WriteCoord(MSG_ENTITY, self.angles_y);		
		WriteCoord(MSG_ENTITY, self.angles_z);	
	
		WriteCoord(MSG_ENTITY, self.avelocity_x);
		WriteCoord(MSG_ENTITY, self.avelocity_y);		
		WriteCoord(MSG_ENTITY, self.avelocity_z);
	}
	
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_MOVE))
	{
		WriteCoord(MSG_ENTITY, self.origin_x);
		WriteCoord(MSG_ENTITY, self.origin_y);
		WriteCoord(MSG_ENTITY, self.origin_z);
	}
	
	if(sendflags & SFL_MOVE)
	{
		ofs = self.origin - self.lastorigin;
		ofs = ofs*frametime;
		WriteCoord(MSG_ENTITY, ofs_x);
		WriteCoord(MSG_ENTITY, ofs_y);
		WriteCoord(MSG_ENTITY, ofs_z);
	}
	
	return TRUE;
}

float SendObject(entity viewer, float sendflags) =
{
	local vector ofs;

	if(sendflags & SFL_ISNEW)
	{
		sendflags = SFL_ISNEW | SFL_ENTFLAGS;
		if(self.tag_entity)
			sendflags = sendflags | SFL_ATTACHMENT;
	}

	if(sendflags & SFL_USE)
	if(viewer != self.user)
		sendflags = sendflags - (sendflags & SFL_USE);
	
	WriteByte(MSG_ENTITY, ENT_OBJ);
	WriteByte(MSG_ENTITY, sendflags);
	
	if(sendflags & SFL_ISNEW)
	{
		WriteByte(MSG_ENTITY, self.class);
		WriteByte(MSG_ENTITY, self.type);
		WriteByte(MSG_ENTITY, self.variant);
	//	WriteShort(MSG_ENTITY, self.modelindex);
		WriteCoord(MSG_ENTITY, self.origin_x);
		WriteCoord(MSG_ENTITY, self.origin_y);
		WriteCoord(MSG_ENTITY, self.origin_z);
		WriteCoord(MSG_ENTITY, self.angles_y);
		
		if(self.class == CLASS_OBJ && (self.type == OBJ_DOOR || self.type == OBJ_CHEST))
			WriteEntity(MSG_ENTITY, self.parent);
	}
	
	if(sendflags & SFL_USE)
	{
		WriteString(MSG_ENTITY, self.inventory_string);
	}

	if(sendflags & SFL_ATTACHMENT)
	{
		WriteEntity(MSG_ENTITY, self.tag_entity);
		if(self.tag_entity)
			WriteLong(MSG_ENTITY, self.tag_index);
	}

	if(sendflags & SFL_ENTFLAGS)
		WriteByte(MSG_ENTITY, self.entflags);
	
	if((self.class == CLASS_OBJ && self.type == OBJ_DOOR) || self.hingeent)
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_ENTFLAGS))
		WriteLong(MSG_ENTITY, self.ent_movetime*10);
		
	if(sendflags & SFL_FRAMEGROUP)
	{
		WriteByte(MSG_ENTITY, self.frame);
		WriteByte(MSG_ENTITY, self.finalframe);
		WriteByte(MSG_ENTITY, self.loopframes);
	}
	//	WriteByte(MSG_ENTITY, self.frame);			
		
	return TRUE;
}

float SendTile(entity viewer, float sendflags) =
{
	local float count, side;
	local vector vec;
	
	if(sendflags & SFL_ISNEW)	
		sendflags = SFL_ISNEW;
	else
		sendflags = sendflags - (sendflags & SFL_ISNEW);
		
	WriteByte(MSG_ENTITY, ENT_TILE);
	WriteShort(MSG_ENTITY, sendflags);
	
	if(sendflags & SFL_ISNEW)
	{
		WriteShort(MSG_ENTITY, self.modelindex);
		WriteLong(MSG_ENTITY, self.tile_areanum);
		WriteShort(MSG_ENTITY, self.tile_area_category);
		WriteShort(MSG_ENTITY, self.tile_room_category);	
		WriteCoord(MSG_ENTITY, self.origin_x);
		WriteCoord(MSG_ENTITY, self.origin_y);
		WriteCoord(MSG_ENTITY, self.origin_z);
		WriteByte(MSG_ENTITY, self.angles_y/90);
	}
	
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_REFRESH))
	{
		WriteByte(MSG_ENTITY, self.tile_room_mapflags);
	
		WriteByte(MSG_ENTITY, self.tile_room_fog);
		WriteByte(MSG_ENTITY, self.tile_room_terrain);
			
		for(count = 0; count < 8; count+=1)
		{
			side = self.(tile_room_side[count]);
			WriteShort(MSG_ENTITY, side);
		}	

		for(count = 0; count < 4; count+=1)
		{
			side = self.(tile_room_side_variant[count]);
			WriteByte(MSG_ENTITY, side);
		}

		for(count = 0; count < 4; count+=1)
		{
			side = self.(tile_room_side_structural_health[count]);
			WriteChar(MSG_ENTITY, side);
		}
		
		if(debug_walls)
		for(count = 0; count < 4; count+=1)
		{
			vec = self.(tile_room_side_debug_cmod[count]);

			WriteCoord(MSG_ENTITY, vec_x);
			WriteCoord(MSG_ENTITY, vec_y);
			WriteCoord(MSG_ENTITY, vec_z);
		}		
		
//		WriteShort(MSG_ENTITY, self.tile_door);
	}
	
/*	if(self.tile_door)
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_DOORMOVE))
	{
		WriteByte(MSG_ENTITY, self.isopened);
		if(sendflags & SFL_ISNEW)
			WriteLong(MSG_ENTITY, self.ent_movetime*10);
	}*/
	
	return TRUE;
}