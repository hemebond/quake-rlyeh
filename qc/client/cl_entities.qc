void Remove(entity e) =
{
	entity eobj, nexte;

	RemoveAreas(e);
	
	VelocityChain_Remove(e);
	AreaChain_Remove(e);
	PlayerChain_Remove(e);
	EffectChain_Remove(e);
	ShakeChain_Remove(e);
	
	HomelessAttachmentChain_Remove(e);
	HomelessRoomObjChain_Remove(e);
	HomelessWoundChain_Remove(e);
	HomelessBodyParticleChain_Remove(e);
	HomelessBeamChain_Remove(e);
	
	if(e.tile_room_terrain)
	if(e.terrain_ent != world)
	{
		Remove(e.terrain_ent);
		e.terrain_ent = world;
	}
	
	if(e.class == CLASS_ROOM)
	if(!e.parent)
	{
		Func_oself(e, DespawnTileObjects);
		TileChain_Remove(e);
	}
	
	if(e.list_beamchain)
	for(eobj = e.list_beamchain; eobj; eobj = nexte)
	{
		nexte = eobj.beamchain;
		BeamChain_Remove(e, eobj);
		Remove(eobj);
	}	
	
	if(e.list_objchain)
	for(eobj = e.list_objchain; eobj; eobj = nexte)
	{
		nexte = eobj.objchain;
		ObjChain_Remove(e, eobj);
		Remove(eobj);
	}	
	
	sound(e, CHAN_BODY, "sound/null.wav", 0, ATTN_NONE);
	e.netname = freezone(e.netname);
	e.spell_runestring = freezone(e.spell_runestring);
	
	if(e.isshared)
	{
		e.predraw = world.predraw;
		e.drawmask = false;
	}
	else
		remove(e);
}

.float	restartanim;
void AnimateModel(entity e) =
{	
	if(time >= e.frame1time)	
	{
		e.frame2time = e.frame1time;
		e.frame2 = e.frame;
		e.frame1time = time+lerpdur;
		
		if(e.frame < e.beginframe || e.frame > e.finalframe || e.restartanim)
			e.frame = e.beginframe;
		else
		if(e.loopframes && e.frame == e.finalframe)
				e.frame = e.beginframe;
		else			
			e.frame = min(e.finalframe, e.frame+1);
			
		e.restartanim = false;
	}
	
	e.lerpfrac = 0;
	if(time < e.frame1time)	
		e.lerpfrac = ((e.frame1time-time) / (lerpdur));
}

void SetAnimation(entity e, float startframe, float endframe, float looping) =
{
	e.restartanim = true;
	e.frame1time = time;
	e.beginframe = startframe;
	e.finalframe = endframe;
	e.loopframes = looping;
}

void GetBeams() =
{
	local entity e, nexte;

	for(e = list_homelessbeamchain; e; e = nexte)
	{
		nexte = e.homelessbeamchain;
		
		if(e.homeentid == self.entnum)
		{	
			e.parent = self;
			e.homeentid = 0;
			e.drawmask = MASK_NORMAL;
			HomelessBeamChain_Remove(e);
		}
	}
}

void GetAttachments() =
{
	local entity e, nexte;

	for(e = list_homelessattachmentchain; e; e = nexte)
	{
		nexte = e.homelessattachmentchain;
		
		if(e.homeentid == self.entnum)
		{
			if(self.bodyflags & BFL_INVISIBLE)
			{
				e.scaled_tag_entity = self;
				e.scaled_tag_index = e.hometagindex;
				VelocityChain_Add(e);
				ObjChain_Add(self, e);
			}
			else
			{
				e.tag_entity = self;
				e.tag_index = e.hometagindex;
			}
			
			e.homeentid = 0;
			e.hometagindex = 0;
			e.drawmask = self.drawmask;
			HomelessAttachmentChain_Remove(e);
		}
	}
}

void GetBodyParticles() =
{
	local entity e, nexte;

	for(e = list_homelessbodyparticlechain; e; e = nexte)
	{
		nexte = e.homelessbodyparticlechain;
		
		if(e.homeentid == self.entnum)
		{
		//	if(e.bodyparticlelimb == 2+1)
		//	{
			//	self.weaponent.ofs_ent = e;
			//	e.weaponent = self.weaponent;
			//	self.right_hand = e;
			/*	if(self.weaponent)
					AttachWeapon(e, "");*/
			//	self.weaponent.tag_entity = world;
			//	self.weaponent.tag_index = 0;
			//	VelocityChain_Add(self.weaponent);
		//	}
			
			e.parent = self;
			SetBonePosition(e, TRUE, e.bodyparticlelimb);
			ObjChain_Add(self, e);
			e.homeentid = 0;
			HomelessBodyParticleChain_Remove(e);
		}
	}
}


void GetRoomObjects() =
{
	local entity e, nexte;
	
	for(e = list_homelessroomobjchain; e; e = nexte)
	{
		nexte = e.homelessroomobjchain;
		
		if(e.homeentid == self.entnum)
		{
			e.parent = self;
			if(e.type == OBJ_DOOR)
			{
				SpawnDoor(e);
				Func_oself(e, Door_Move);
				UpdateMiniMapTileStrings(self);
			}
			else
			{
				GetObjInfo(e.type, e.variant);
				Func_oself(e, objinfo_spawnfunc);
				e.predraw = Predraw_Object;
			}
				
			RoomObjChain_Add(self, e);
			e.alpha = self.alpha;
			e.homeentid = 0;
			e.drawmask = self.drawmask;
			HomelessRoomObjChain_Remove(e);				
		}	
	}
}

void GetWounds() =
{
	local entity e, nexte;

	for(e = list_homelesswoundchain; e; e = nexte)
	{
		nexte = e.homelesswoundchain;
		
		if(e.homeentid == self.entnum)
		{
			e.parent = self;
			SpawnWound(e);
			
			e.homeentid = 0;
			e.drawmask = self.drawmask;
			HomelessWoundChain_Remove(e);	
		}
	}
}

void AnimateBones(float b_frame, float b_frame2, float b_frame1time, float b_frame2time, string b_basetag, string b_ignoregroup1, string b_ignoregroup2) =
{
	local float bonenum;

	self.frame = b_frame;
	self.frame2 = b_frame2;
	self.frame1time = b_frame1time;
	self.frame2time = b_frame2time;
	self.lerpfrac = 0;	

	if(b_frame1time > time)	
		self.lerpfrac = ((b_frame1time-time) / (lerpdur));
		
	for(bonenum = 0; bonenum < self.skeleton_numbones; bonenum+=1)
	{
		if (example_skel_findbonegroup(self.skeletonindex, bonenum, b_basetag, b_ignoregroup1, b_ignoregroup2, "", "", "") == 1)
			skel_build(self.skeletonindex, self, self.modelindex, lerpdur, bonenum, bonenum + 1);
	}
}

.float	lastframe_lower;
.float	lastframe1time_lower;
.float	lastframe_upper;
.float	lastframe1time_upper;
.float	frame3lerptime;
.float	frame4lerptime;
.float	blendtime_lower;
.float	blendtime_upper;
.float	newframe_upper;
.float	newframe_lower;

.float	blendtime3_lower;
.float	bonegroup0_frame3;
.float	bonegroup0_frame3time;

.float	blendtime3_upper;
.float	bonegroup1_frame3;
.float	bonegroup1_frame3time;

.float	lerpdur_lower;
.float	lerpdur_upper;

float GetLerpTimeForFrame(float fnum) =
{
/*	local float lerp;
	
	if(fnum == self.framegroup_idle)
		lerp = 0.4;
	else
	if(fnum == self.framegroup_idle_sword)
		lerp = 0.4;
	else
	if(fnum == self.framegroup_move_default)
		lerp = 0.2;
	else
	if(fnum == self.framegroup_move_run)
		lerp = 0.2;
	else	
		lerp = lerpdur;
	*/		
	return 0.1;
}

void Predraw_Player() =
{
	local entity e;

	if(player_ent == self)
	{
		if(!chase_active)
		{
			if(vwepent)
				vwepent.drawmask = MASK_NORMAL;
			if(cl_weaponent)	
				cl_weaponent.drawmask = MASK_NORMAL;
		//	self.drawmask = MASK_NORMAL;
		//	self.renderflags = RF_EXTERNALMODEL;
		}
		else
		{
			if(vwepent)
				vwepent.drawmask = false;
			if(cl_weaponent)	
				cl_weaponent.drawmask = false;	
		//	self.drawmask = MASK_NORMAL;
		//	self.renderflags = false;
		}
	}	
	else
	{
		local vector playerorg, dist;
		local float playerdist, drawrangedist, blendrangedist;
		local string soundname;
		
		playerorg = pmove_org+player_ent.origin;
		
		dist = playerorg - self.origin;
		playerdist = dist*dist;
		drawrangedist = DRAWRANGE_AI*DRAWRANGE_AI;
		blendrangedist = DRAWRANGE_AI*0.5;
		blendrangedist = blendrangedist*blendrangedist;
		if(self.drawmask)
		{
			if(playerdist > drawrangedist)
				self.drawmask = false;
		}
		else
		{
			if(playerdist <= drawrangedist)
				self.drawmask = MASK_NORMAL;
		}
	
		for(e = self.list_objchain; e; e = e.objchain)
			e.drawmask = self.drawmask;	
	}
	
	if(!self.drawmask)
		return;

	GetBeams();
	GetAttachments();
	GetWounds();		
		
	if(playerdist <= blendrangedist)
	{
		AnimateModel(self);
		if(self != player_ent)
		if(self.shottime)
		if(time >= self.shottime)
			WeaponShotEffects(self, self.weapon);
	//	Event(self, self.frame);
	}
	
/*	self.lerpfrac = 0;
	if(playerdist <= blendrangedist)
	{	
		if(time < self.frame1time)	
			self.lerpfrac = ((self.frame1time-time) / (lerpdur));
		skel_build(self.skeletonindex, self, self.modelindex, lerpdur, 1, 100000);
	}*/
	

	
/*	local float lerp, bonenum, blendtime, blendtime3, splitanim, upperisset, uselowerframe1time, useframe1time, newlowerframe, newupperframe, updateframe_lower, updateframe_upper, bgroup0_frame, bgroup1_frame, idleframe_lower, idleframe_upper;
	
	idleframe_lower = self.framegroup_idle_sword;
	idleframe_upper = self.framegroup_idle_sword;
	updateframe_lower = self.newframe_lower;
	updateframe_upper = self.newframe_upper;
	self.newframe_lower = 0;
	self.newframe_upper = 0;
	
	if(time >= self.blendtime3_lower)
	{
		self.blendtime3_lower = 0;
		self.bonegroup0_frame3 = 0;
		self.bonegroup0_frame3time = 0;
	}
	
	if(time >= self.blendtime3_upper)
	{
		self.blendtime3_upper = 0;
		self.bonegroup1_frame3 = 0;
		self.bonegroup1_frame3time = 0;
	}	
	
	// lower or whole		
		
	if(time < self.blendtime_lower)
		bgroup0_frame = self.lastframe_lower;
	else
		bgroup0_frame = self.bonegroup0_frame;
		
	if(time < self.blendtime_upper)
		bgroup1_frame = self.lastframe_upper;
	else
		bgroup1_frame = self.bonegroup1_frame;
		
	if(bgroup0_frame != idleframe_lower || bgroup1_frame == idleframe_upper)		// applying lower anim to either lower or whole
	{
		self.frame = bgroup0_frame;
		useframe1time = 0;
	}
	else													// applying upper anim to either lower or whole
	{
		self.frame = bgroup1_frame;
		useframe1time = 1;
	}
	
	if(self.frame != self.lastframe_lower || updateframe_lower || (useframe1time == 1 && updateframe_upper))		// lower anim is different from last frame
	if(time >= self.blendtime_lower)
	{
		if(time < self.blendtime_lower)
		{
			self.blendtime3_lower = self.blendtime_lower;
			self.bonegroup0_frame3 = self.bonegroup0_frame2;
			self.bonegroup0_frame3time = self.bonegroup0_frame2time;
		}
	
		newlowerframe = true;
		self.lerpdur_lower = GetLerpTimeForFrame(self.frame);
		self.blendtime_lower = time+self.lerpdur_lower;
		self.bonegroup0_frame2 = self.lastframe_lower;
		self.bonegroup0_frame2time = self.lastframe1time_lower;
		self.lastframe_lower = self.frame;
	}

	if(bgroup0_frame == idleframe_lower || bgroup1_frame == idleframe_upper)					//	appling single anim to whole
	if(self.frame != self.lastframe_upper || updateframe_upper)				//	upper anim is different from last frame
	if(time >= self.blendtime_upper)
	{
		if(time < self.blendtime_upper)
		{
			self.blendtime3_upper = self.blendtime_upper;
			self.bonegroup1_frame3 = self.bonegroup1_frame2;
			self.bonegroup1_frame3time = self.bonegroup1_frame2time;
		}	
	
		newupperframe = true;
		self.lerpdur_upper = GetLerpTimeForFrame(self.frame);
		self.blendtime_upper = time+self.lerpdur_upper;		
		self.bonegroup1_frame2 = self.lastframe_upper;
		self.bonegroup1_frame2time = self.lastframe1time_upper;
		self.lastframe_upper = self.frame;
	}
	
	if(newlowerframe)
	{
		if(useframe1time == 0 || newupperframe)
			self.bonegroup0_frame1time = time;//+lerpdur;
		else
			self.bonegroup0_frame1time = self.bonegroup1_frame1time;
		self.lastframe1time_lower = self.bonegroup0_frame1time;
	}
	
	if(newupperframe)
	{
		if(useframe1time == 0)
			self.bonegroup1_frame1time = self.bonegroup0_frame1time;
		else
			self.bonegroup1_frame1time = time;//+lerpdur;
		self.lastframe1time_upper = self.bonegroup1_frame1time;
	}	
	
	if(bgroup0_frame != idleframe_lower || bgroup1_frame == idleframe_upper)		// applying lower anim to either lower or whole
	{
		blendtime = self.blendtime_lower;
		self.frame1time = self.bonegroup0_frame1time;
		self.frame2 = self.bonegroup0_frame2;	
		self.frame2time = self.bonegroup0_frame2time;
		
		lerp = self.lerpdur_lower;
		blendtime3 = self.blendtime3_lower;
		self.frame3 = self.bonegroup0_frame3;
		self.frame3time = self.bonegroup0_frame3time;
		
		if(time < self.blendtime_upper || time < self.blendtime3_upper || bgroup1_frame != idleframe_upper)		// upper is blending
			splitanim = true;
	}
	else														// applying upper anim to either lower or whole
	{
		if(time < self.blendtime_lower || time < self.blendtime3_lower)							// lower is blending
		{
			splitanim = true;
			blendtime = self.blendtime_lower;
			self.frame1time = self.bonegroup1_frame1time;
			self.frame2 = self.bonegroup0_frame2;
			self.frame2time = self.bonegroup0_frame2time;	
			
			lerp = self.lerpdur_lower;
			blendtime3 = self.blendtime3_lower;
			self.frame3 = self.bonegroup0_frame3;
			self.frame3time = self.bonegroup0_frame3time;
		}
		else
		{
			lerp = self.lerpdur_upper;
			blendtime = self.blendtime_upper;
			self.frame1time = self.bonegroup1_frame1time;
			self.frame2 = self.bonegroup1_frame2;
			self.frame2time = self.bonegroup1_frame2time;
			
			blendtime3 = self.blendtime3_upper;
			self.frame3 = self.bonegroup1_frame3;
			self.frame3time = self.bonegroup1_frame3time;
		}
	}		
	
	self.lerpfrac = 0;
	self.lerpfrac3 = 0;
	
	if(playerdist <= blendrangedist)
	{
		if(time < blendtime)	
			self.lerpfrac = (blendtime-time)/lerp;
			
		if(time < self.frame3lerptime)
			self.lerpfrac3 = (blendtime3-time)/lerp;
	}
	
	if(!splitanim)
	{
		skel_build(self.skeletonindex, self, self.modelindex, lerp, 1, 80);
		return;
	}
		
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 1, 5);	// origin & pelvic_control & floor
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 6, 12);	// pelvic & feet
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 14, 17);	// feet	
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 19, 22);	// feet	
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 25, 26);	// feet
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 28, 29);	// toes
	
	// upper
	
	if(bgroup1_frame == idleframe_upper)								// using lower anim for upper
	{
		self.frame = bgroup0_frame;
		useframe1time = 0;
	}
	else													// using upper anim for upper
	{
		self.frame = bgroup1_frame;
		useframe1time = 1;
	}

	if(!newupperframe)
	if(self.frame != self.lastframe_upper || updateframe_upper)
	if(time >= self.blendtime_upper)
	{
		if(time < self.blendtime_upper)
		{
			self.blendtime3_upper = self.blendtime_upper;
			self.bonegroup1_frame3 = self.bonegroup1_frame2;
			self.bonegroup1_frame3time = self.bonegroup1_frame2time;
		}
		
		newupperframe = 2;
		self.lerpdur_upper = GetLerpTimeForFrame(self.frame);
		self.blendtime_upper = time+self.lerpdur_upper;				
		self.bonegroup1_frame2 = self.lastframe_upper;
		self.bonegroup1_frame2time = self.lastframe1time_upper;
		self.lastframe_upper = self.frame;
	}
	
	if(newupperframe)
	{
		if(useframe1time == 0)
			self.bonegroup1_frame1time = self.bonegroup0_frame1time;
		else
			self.bonegroup1_frame1time = time;//+lerpdur;
		self.lastframe1time_upper = self.bonegroup1_frame1time;	
	}

	if(bgroup1_frame == idleframe_upper)								// using lower anim for upper
		self.frame1time = self.bonegroup0_frame1time;
	else													// using upper anim for upper
		self.frame1time = self.bonegroup1_frame1time;	
		
	lerp = self.lerpdur_upper;
	blendtime = self.blendtime_upper;
	self.frame2 = self.bonegroup1_frame2;
	self.frame2time = self.bonegroup1_frame2time;
	blendtime3 = self.blendtime3_upper;
	self.frame3 = self.bonegroup1_frame3;
	self.frame3time = self.bonegroup1_frame3time;
			
	self.lerpfrac = 0;
	self.lerpfrac3 = 0;
	
	if(playerdist <= blendrangedist)
	{
		if(time < blendtime)	
			self.lerpfrac = (blendtime-time)/lerp;
			
		if(time < self.frame3lerptime)
			self.lerpfrac3 = (blendtime3-time)/lerp;
	}		
		
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 13, 13);	// spine1
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 18, 18);	// spine2
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 23, 24);	// spine3	& sword_handle.R
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 27, 27);	// spine4
	skel_build(self.skeletonindex, self, self.modelindex, lerp, 30, 80);	// upper body
	//30	// neck
	//35	// head
	//38	// jaw
	
	*/
}

.float	lastupdatetime;
.float	moveinit;
void UpdatePlayer() =
{
	local float isnew, sendflags, groupframe, sv_frametime, r_len, f_len, v_len, new_v_len, movetime, movebuffer_time, updatetime, maxupdatetime, maxpredictiontime, predictionratio, cappedlowupdatetime, updateorientation, pid, len, startmove, curvellen, nextvellen;
	local vector e_mins, e_maxs, org, ofs, r_ofs, f_ofs, movebuffer_ofs, realvel;
	local entity e;
	
	sendflags = ReadShort();

	if(sendflags & SFL_ENTERWORLD)
	{
		if(!self.inworld)
		{
			self.inworld = true;
			PostProcesss_Reset();
			SpawnVWep();
			
	/*		if(random() <= 0.5)
				sound(self, CHAN_VOICE, character1_rottenbones1_sound, 1, ATTN_NORM);
			else
				sound(self, CHAN_VOICE, character1_rottenbones2_sound, 1, ATTN_NORM);*/
		}
	}
	
	if(sendflags & SFL_ISNEW)
	{
		if(ReadByte())
		{
			player_ent = self;
			self.drawmask = MASK_NORMAL;
			self.renderflags = RF_EXTERNALMODEL;	
		}
	
		self.netname = zonecpy(self.netname, ReadString());
	
		if(!self.class)
			isnew = true;
	
		PlayerChain_Add(self);
		self.class = CLASS_PLAYER;
		self.predraw = Predraw_Player;
		self.tiltwhenmoving = true;
		SetPlayerInfo();
		setmodel(self, player_model);	
		setsize(self, VEC_HULL_MIN, VEC_HULL_MAX);//'-10 -10 0', '10 10 70');
		self.wound_effect = PEF_BLEED;

/*		if(isnew)
		{
			e = spawn();
			setmodel(e, weapon_sword_model);
			self.skeletonindex = skel_create(self.modelindex);
			self.skeleton_numbones = skel_get_numbones(self.skeletonindex);
			skel_build(self.skeletonindex, self, self.modelindex, 0, 0, 1000);
			setattachment(e, self, "hand_sword.R");
			self.weaponent = e;
			e.drawmask = MASK_NORMAL;
			if(player_ent == self)
			{
				e.renderflags = RF_EXTERNALMODEL;
			}
			ObjChain_Add(self, e);
		}*/
		
	//	self.skeletonindex = skel_create(self.modelindex);
	//	self.skeleton_numbones = skel_get_numbones(self.skeletonindex);
	//	skel_build(self.skeletonindex, self, self.modelindex, 0, 1, 100000);
	}
	
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_REFRESH))
	{
		float wep = ReadByte();
		
		if(wep != self.weapon)
			self.firesoundtime = 0;
		
		self.weapon = wep;
		
		if(self == player_ent)
		{
			setmodel(vwepent, GetVWepModel(self.weapon));
			vwepent.frame = 0;
			vwepent.frame2 = 0;
			weaponframe_time = 0;
			SetAnimation(vwepent, 0, 0, 0);
		}
	}
	
	if(sendflags & SFL_STATE)
	{
		self.buttonchat = ReadByte();
	}	
	
	if(sendflags & SFL_TRANSITION)
	{
		self.origin_x = self.realorigin_x = ReadCoord();
		self.origin_y = self.realorigin_y = ReadCoord();
		self.origin_z = self.realorigin_z = ReadCoord();
		self.angles_x = ReadCoord();
		self.angles_y = ReadCoord();
		self.velocity = '0 0 0';
		self.avelocity = '0 0 0';
		self.vel_stopped = true;
		self.origin_current = self.origin;
		self.origin_next = self.origin;
		self.origin_previous = self.origin;
	}

	if(sendflags & SFL_TURN)
	{
		self.angles_x = ReadCoord();
		if(self != player_ent)
			self.avelocity_x = ReadCoord();	

		self.angles_y = ReadCoord();
		if(self != player_ent)
			self.avelocity_y = ReadCoord();
	}
	
	if(sendflags & SFL_MOVE)
	{
	
		self.updaterate = time-self.lastupdatetime;
		self.lastupdatetime = time;
	//	sv_frametime = 0.013889;//ReadLong()*0.001;
	//	sv_frametime = ReadLong()*0.000001;
		
		local vector ofs_prev, ofs_next, org_previous, org_current, org_next;
		
	//	if((sendflags & SFL_ISNEW) || (sendflags & SFL_MOVESTART))
	//	{
			org_x = ReadCoord();
			org_y = ReadCoord();
			org_z = ReadCoord();
			ofs_prev_x = ReadCoord();
			ofs_prev_y = ReadCoord();
			ofs_prev_z = ReadCoord();
	//	}
	//	else
	//	{
	//		org = self.origin_next;
	//		ofs_prev = self.origin_next - self.origin_current;
	//	}
		
	//	print("cl_currentorg: ");print(vtos(org));print("\n");
		
	//	if(sendflags & SFL_ISNEW)
	//	{
	//		self.origin_previous = org;
		//	ofs_prev_x = ReadCoord();
		//	ofs_prev_y = ReadCoord();
		//	ofs_prev_z = ReadCoord();
	//	}
	//	else
	//		self.origin_previous = self.origin_current;
		
	//	print("cl_ofsprev: ");print(vtos(self.origin_previous));print("\n");
		
		ofs_next_x = ReadCoord();
		ofs_next_y = ReadCoord();
		ofs_next_z = ReadCoord();

		curvellen = ReadLong()*0.01;
		nextvellen = ReadLong()*0.01;
		
	//	print(ftos(curvellen));print(" - ");print(ftos(nextvellen));print("\n");
		
	//	print("cl_ofsnext: ");print(vtos(ofs_next));	print("\n");	
		
	//	if(sv_frametime < frametime)
	//	if(self.updaterate > sv_frametime)
	//		self.origin = org;
		
	//	self.vel_frametime = sv_frametime;
		
		if(self.vel_stopped || !self.moveinit)// || sv_frametime < frametime)
		{
			startmove = true;
			self.velstage = 0;
		}
		else
			self.velstage = max(-1, self.velstage - 1);
			
		self.vel_stopped = false;
		self.moveinit = true;	
		self.velocity_stopping = false;
				
		self.origin_previous = org-ofs_prev;
		self.origin_current = org;
		self.origin_next = org+ofs_next;
		
		self.velocity_previous = normalize(self.origin_previous-self.origin)*vlen(self.velocity_current);
		self.velocity_current = normalize(self.origin_current-self.origin_previous)*curvellen;
			
		self.velocity_next = normalize(self.origin_next-self.origin_current)*nextvellen;
		self.velocity_next_predict = self.velocity_next;
	
		if(self.velstage == 1)
			self.velocity_next = normalize(self.origin_next-self.origin)*nextvellen;
	
		if(self.origin_current == self.origin_next)
			self.velocity_stopping = true;
	}
	
	if(sendflags & SFL_FRAMEGROUP)
	{
		SetAnimation(self, ReadByte(), ReadByte(), ReadByte());
	//	self.bonegroup0_frame = ReadByte();

	//	Event(self, self.bonegroup0_frame);
	}
	
/*	if(sendflags & SFL_FRAMEGROUP_UPPER)
	{
	//	self.bonegroup1_frame2time = self.bonegroup1_frame1time;
	//	self.bonegroup1_frame2 = self.bonegroup1_frame;
		self.bonegroup1_frame = ReadByte();
	//	self.bonegroup1_frame1time = time+lerpdur;
		if(self.bonegroup1_frame == self.lastframe_upper)
			self.newframe_upper = self.bonegroup1_frame;
		Event(self, self.bonegroup1_frame);		
	}	*/
	
	if(sendflags & SFL_FRAMEGROUP_VWEP)
	{
	//	UpdateVWepFrameGroup(vwepent, ReadByte(), ReadByte());
	//	SetAnimation(vwepent, ReadByte(), ReadByte(), 0);
		self.shotpitch = ReadCoord();
		SetVWepFrames();
		
		if(!self.weapon)
			self.shottime = time+0.1;
		else
		if(self.weapon == ITEM_WEAPON_AXE)
			self.shottime = time+0.3;
		else
			self.shottime = time;
	}
	
	if(self == player_ent)
	if(sendflags & SFL_RUNESTRING)
	{
		currentspell_runestring = zonecpy(currentspell_runestring, ReadString());
		SetPlayerSpellInfo();
	}
	
	if((sendflags & SFL_TURN) || (sendflags & SFL_MOVE))
		VelocityChain_Add(self);
}

void StopHinge() =
{
	self.avelocity = '0 0 0';
	
	if(self.parent.entflags & EFL_ISOPENED)
		self.angles_x = 135;
	else
		self.angles_x = 0;
		
	VelocityChain_Remove(self);
}

void Hinge_Move() =
{
	local float dist, movetime, doorcount, count, opened;
	local entity e;
	
	dist = self.hingeent.angles_x;

	if(self.entflags & EFL_ISOPENED)
	{
		opened = TRUE;
		dist = 135 - dist;
	}
		
	if(dist < 0)
		dist = dist*-1;
	
	movetime = dist/CHEST_LIDSPEED;		
	self.hingeent.avelocity_x = -CHEST_LIDSPEED+((CHEST_LIDSPEED*2)*opened);
		
	VelocityChain_Add(self.hingeent);
	self.hingeent.nextthink = time + movetime;
	self.hingeent.think = StopHinge;
}

void StopDoor() =
{
	local vector org;

	SetDoorInfoForVariant(self.variant);
	
	self.velocity = '0 0 0';
//	self.think = world.think;
	
	if(self.entflags & EFL_ISOPENED)
	{
		makevectors(self.parent.angles);
		if(door_numdoors == 1)
			org = self.parent.origin + v_up*door_movedist;
		else
		if(door_numdoors == 2)
			org = self.parent.origin + v_right*door_movedist*(-1+2*self.door_num);
	}
	else
		org = self.parent.origin;
		
	setorigin(self, org);
	
	VelocityChain_Remove(self);
	
	if(self.door_num == 0)
	{
		self.doormovesoundtime = 0;
	//	sound(self, CHAN_BODY, "sound/null.wav", 0, ATTN_NONE);
		sound(self, CHAN_BODY, obj_door_stop_sound, 1, ATTN_NORM);
	}
}

void Door_Move() =
{
	local float dist, movetime, doorcount, count, opened;
	local entity e;
	
	SetDoorInfoForVariant(self.variant);
	
	dist = vlen(self.origin - self.parent.origin);
	
	if(self.entflags & EFL_ISOPENED)
	{
		opened = TRUE;
		dist = door_movedist - dist;
	}
	
	movetime = dist/door_movespeed;		

//	if(self.linkedtoent)
//		doorcount = 2;
//	else
//		doorcount = 1;

	if(movetime)
	{
		makevectors(self.parent.angles);
		for(e = self; count < door_numdoors; e = e.linkedtoent)
		{
			count+=1;
			if(door_numdoors == 1)
				e.velocity = v_up*door_movespeed*(-1+2*opened);
			else
			if(door_numdoors == 2)
				e.velocity = v_right*door_movespeed*(-1+2*e.door_num)*(-1+2*opened);
			VelocityChain_Add(e);
			e.nextthink = time + movetime;
			e.think = StopDoor;
		}
	}
}

void Predraw_Door() =
{
	Predraw_Object();

	if(!self.doormovesoundtime || time < self.doormovesoundtime)
		return;
		
	self.doormovesoundtime = time+1.331;//+0.684;//1.123;//soundlength(obj_door_open_sound);
	sound(self, CHAN_BODY, obj_door_open_sound, 1, ATTN_NORM);
}

void SpawnDoor(entity sourcedoor) =
{
	local entity e, ldoor, rdoor;
	local float count, distleft;
	local vector org;

	SetDoorInfoForVariant(sourcedoor.variant);
	
	sourcedoor.parent.tile_door = sourcedoor;
	
//	if(time < self.ent_movetime)
//		distleft = (self.ent_movetime-time)*door_movespeed;	
	
//	if(self.isopened || distleft)
//		makevectors(self.angles);
	
//	for(count = 0; count < 2; count+=1)
//	{
	if(door_numdoors > 1)
	{
		e = spawn();
		e.parent = sourcedoor.parent;
		e.entflags = sourcedoor.entflags;
		e.door_num = 1;
		e.class = CLASS_OBJ;
		e.type = OBJ_DOOR;
		e.variant = sourcedoor.variant;
		e.solid = SOLID_BSP;	
		e.drawmask = sourcedoor.drawmask;
		e.angles_y = sourcedoor.angles_y;	
	//	if(count)
	//	{
			ldoor = e;
			setmodel(ldoor, door_model_secondary);
	//	}
	//	else
	//	{
	}
	
			rdoor = sourcedoor;
			setmodel(rdoor, door_model_primary);
			sourcedoor.predraw = Predraw_Door;
	//	}
	//	setsize(e, msize_mins, msize_maxs);		

	SetDoorPosition(sourcedoor, sourcedoor);	
		
	if(door_numdoors > 1)
	{
		SetDoorPosition(e, sourcedoor);
		ObjChain_Add(sourcedoor, e);	
	}
//	}	
	
	sourcedoor.parent.doorent = rdoor;
	
	if(door_numdoors > 1)
	{
		ldoor.linkedtoent = rdoor;
		rdoor.linkedtoent = ldoor;	
	}
	
//	if(distleft)
	Func_oself(sourcedoor, Door_Move);
}

/*void SpawnCarvedRoomPiece(float wallnum, float inherit_wallnum) =
{
	local entity e;
	local float side, wall_structural_health;
	
	if(wallnum == inherit_wallnum)
	{
		self.variant = ROOM_CARVED;
		return;
	}
	
	e = spawn();
	e.class = CLASS_ROOM;
	e.variant = ROOM_CARVED;
	e.parent = self;
	e.drawmask = MASK_NORMAL;
	e.angles_y = wallnum*90;
	e.solid = SOLID_BSP;		
	e.origin = self.origin;	
	
	side = self.(tile_room_side[wallnum]);
	wall_structural_health = self.(tile_room_side_structural_health[wallnum]);

	SetWallModel(e, wallnum);	
	
	ObjChain_Add(self, e);
}*/

void SpawnTerrain() =
{
	local entity e;

	e = spawn();
	e.parent = self;
	e.class = CLASS_TERRAIN;
	e.solid = SOLID_BSP;
	e.drawmask = MASK_NORMAL;
	e.alpha = self.alpha;
	
	SetTerrainModel(e, self.tile_room_terrain);

	setorigin(e, self.origin);

	self.terrain_ent = e;
}

void SpawnWall(float wallnum) =
{
	local vector ang, loc, msize_mins, msize_maxs;
	local entity e;
	local float side, side_R, side_L, wall_variant, wall_structural_health;
	
	ang_y = wallnum*90;
	makevectors(ang);
	loc = self.origin + v_forward*grid_roomwidth*0.5;
		
	e = spawn();
	e.parent = self;
	e.class = CLASS_WALL;
	e.solid = SOLID_BSP;
	e.drawmask = MASK_NORMAL;
	e.alpha = self.alpha;
	e.angles_y = ang_y+180;	
	if(e.angles_y >= 360)
		e.angles_y -= 360;
	e.roomwallnum = wallnum;
	
	if(debug_walls)
		e.colormod = self.(tile_room_side_debug_cmod[wallnum]);
	
	SetWallModel(e, wallnum);

	msize_mins_x = grid_roomwidth*-0.5;
	msize_mins_y = grid_roomwidth*-0.5;
	msize_maxs_x = grid_roomwidth*0.5;
	msize_maxs_y = grid_roomwidth*0.5;
	msize_maxs_z = grid_roomheight;	
	
//	setsize(e, msize_mins, msize_maxs);			
	setsize(e, '-8 -8 -8', '8 8 8');		
	
	setorigin(e, loc);
//	e.origin = loc;
	
	WallChain_Add(self, e);
}

void Predraw_Torch() =
{
	if(time < self.idletime)
		return;
		
	sound(self, CHAN_BODY, obj_torch_burn_sound, 0.3, ATTN_IDLE);	
	self.predraw = world.predraw;
		
//	self.idletime = time+2.165+random*0.1;//soundlength(obj_torch_burn_sound);
//	pointsound(self.origin, obj_torch_burn_sound, 0.2, ATTN_NORM);
}

void Predraw_Campfire() =
{
	local string soundname;
	local float r;

	if(time < self.idletime)
		return;
	
	sound(self, CHAN_BODY, obj_campfire_burn1_sound, 0.8, ATTN_IDLE);	
	self.predraw = world.predraw;
	
//	r = max(1, ceil(random()*2));
//	if(r == 1)
//		soundname = obj_campfire_burn1_sound;
//	else
//		soundname = obj_campfire_burn2_sound;
		
//	self.idletime = time+2.165;//soundlength(soundname);
//	pointsound(self.origin, soundname, 1, ATTN_NORM);
}

void SpawnTorch(vector loc, vector ang, float lightlev, float uselighthack) =
{
	local string mdl;
	local float r;
	local entity e;
	
	e = spawn();
	e.class = CLASS_TORCH;
	e.drawmask = MASK_NORMAL;
//	e.hack_lighthack = uselighthack;
	e.light_delay = time + DRAW_ROOM_FADE_TIME;
	
	e.light_lev = lightlev;
	e.light_shake = '0.45 0.45 2';
	e.particle_effects_ofs = '0 0 2';//'16 0 24';	

	e.(particle_effects[0]) = PEF_TORCH_SMALL_FLAME;
	e.(particle_effects[1]) = PEF_TORCH_SMALL_FLAME_SPARK;
	e.(particle_effects[2]) = PEF_TORCH_SMALL_FLAME_ASH;	

	e.angles_y = ang_y;
	mdl = room_torch_wall_model;
	e.predraw = Predraw_Torch;		
	e.idletime = time+random()*2.165;//soundlength(obj_torch_burn_sound);

	makevectors(e.angles);
	e.light_absofs = v_forward*2+'0 0 24';
	
	e.light_shake_interval = 0.28;
	e.color = '1 1 1';//'1 0.77 0.33'*0.8;
//	e.pflags = PFLAGS_FULLDYNAMIC;	
	
	r = max(1, ceil(random()*3));
	if(r == 1)
		e.style = 1;
	else
	if(r == 2)
		e.style = 12;
	else
		e.style = 13;
	
	setmodel(e, mdl);
	e.origin = loc;

	ObjChain_Add(self, e);
	EffectChain_Add(e);
}

void SpawnCampfire(vector loc, vector ang) =
{
	local string mdl;
	local float r;
	local entity e;
	
	e = spawn();
	e.class = CLASS_TORCH;
	e.drawmask = MASK_NORMAL;
	
/*	if((loc-dungeon_start)*(loc-dungeon_start) <= 0.1)
		r = 1;
	else
		r = max(1, ceil(random()*3));
	
	if(r <= 2)
	{
		if(r == 2)
		{
			e.light_lev = 260;
			e.effectspeed = 0.4;
		}
		else*/
			e.light_lev = 350;			
			
		e.particle_effects_ofs = '0 0 4';	
		e.effectspeed = 0.4;
		e.(particle_effects[0]) = PEF_CAMPFIRE_LARGE_FLAME;
		e.(particle_effects[1]) = PEF_CAMPFIRE_LARGE_FLAME_SPARK;
		e.(particle_effects[2]) = PEF_CAMPFIRE_LARGE_FLAME_ASH;
		e.(particle_effects[3]) = PEF_CAMPFIRE_LARGE_FLAME_SMOKE;				
/*	}
	else
	if(r == 3)
	{
		e.effectspeed = 0.4;
		e.(particle_effects[0]) = PEF_CAMPFIRE_LARGE_FLAME_ASH;
		e.(particle_effects[1]) = PEF_CAMPFIRE_LARGE_FLAME_SMOKE;		
	}*/

	e.light_shake = '3.5 3.5 4';
	mdl = "";//room_campfire_wallbrick_model;
	e.predraw = Predraw_Campfire;		
	e.idletime = time+random()*2.165;//soundlength(obj_torch_burn_sound);

//	sound(e, CHAN_BODY, obj_campfire_burn1_sound, 0.7, ATTN_NORM);

	e.light_absofs = '0 0 48';	
	e.light_shake_interval = 0.28;
	e.color = '1 1 1';//'1 0.77 0.33'*0.2;
	e.pflags = PFLAGS_FULLDYNAMIC;	
	
	r = max(1, ceil(random()*3));
	if(r == 1)
		e.style = 1;
	else
	if(r == 2)
		e.style = 12;
	else
		e.style = 13;
	
//	setmodel(e, mdl);
	e.origin = loc;

	ObjChain_Add(self, e);
	EffectChain_Add(e);
}

void SpawnTorchForWall(float wallnum) =
{
	local vector ang, loc;
	local float side, cat;
	
	ang_y = wallnum*90;
	loc = self.origin;
	
	if(wallnum < 4)
	{
		ang_y = ang_y+180;	
		if(ang_y >= 360)
			ang_y -= 360;
	
		side = self.(tile_room_side[wallnum]);

		if((side &  ROOMSIDE_ARCH))
		{
			makevectors(ang);
			loc = loc + v_forward*(grid_roomwidth*0.5 - 48)*-1;
			loc_z += 136;	
			
			loc = loc + v_right*80;		
			SpawnTorch(loc, ang, 250, true);
			loc = loc + v_right*-160;
			SpawnTorch(loc, ang, 300, true);			
		}
		else
		{
			makevectors(ang);
			loc = loc + v_forward*(grid_roomwidth*0.5 - 64)*-1;
	//		loc = loc + v_right*(grid_roomwidth*0.5);
			loc_z +=  96;//grid_roomheight*0.4;	
		
			SpawnTorch(loc, ang, 350, true);
		}
	}
	else
	{
		cat = self.(tile_room_category);
	//	if(cat & ROOM_CATEGORY_CORNER)
	//	{
	//		ang = self.angles
	//		ang_y = ang_y-90;	
	//		if(ang_y < 0)
	//			ang_y += 360;
	
			makevectors(self.angles);
			loc += v_forward*64;
			loc += v_right*-64;
			loc_z += 90;
	//	}
	
		SpawnCampfire(loc, ang);
	}
}

void SpawnPillarTorchForSides(vector pillarloc, float side, vector dir_forward, vector dir_right) =
{
	local vector loc, ang;
	local float count;
	
	for(count = PILLARSIDE_TORCH_0; count <= PILLARSIDE_TORCH_3; count = count*2)
	{
		if(side & count)
		{
			if(count == PILLARSIDE_TORCH_0)
			{
				ang_y = 270;
				loc = pillarloc + dir_forward*29;
			}
			else
			if(count == PILLARSIDE_TORCH_1)
			{
				ang_y = 0;
				loc = pillarloc + dir_right*-26;
			}
			else
			if(count == PILLARSIDE_TORCH_2)
			{
				ang_y = 90;
				loc = pillarloc + dir_forward*-29;
			}
			else
			if(count == PILLARSIDE_TORCH_3)
			{
				ang_y = 180;
				loc = pillarloc + dir_right*26;	
			}
		
			ang_y += self.angles_y;
			if(ang_y >= 360)
				ang_y -= 360;
			SpawnTorch(loc, ang, 256, false);
		}
	}
}

void SpawnPillarTorches(float wallnum, float side, float numwalls) =
{
	local vector loc, pillarloc, ang, dir_forward, dir_right;
	local float pillar1side, pillar2side;
	
	loc = self.origin;
	loc_z += grid_roomheight*0.45;
	ang = self.angles;
	ang_y -= 90;
	makevectors(ang);
	dir_forward = v_forward;
	dir_right = v_right;
	
	pillar1side =  self.(tile_room_side[6]);
	pillar2side =  self.(tile_room_side[7]);
	
	if(self.tile_room_category & ROOM_CATEGORY_HALL)
	{
		if(wallnum == 6)
			pillarloc = loc + v_forward*128;
		else
		if(wallnum == 7)
			pillarloc = loc + v_forward*-128;
	}	
	else
	if(pillar1side && !pillar2side)
	{
		pillarloc = loc + v_forward*84.992;
	
		if(numwalls == 2)
			pillarloc += v_right*84.992;
	}
	else
	if(pillar1side && pillar2side)
	{
		if(wallnum == 6)
			pillarloc = loc + v_forward*128+v_right*128;
		else
		if(wallnum == 7)
			pillarloc = loc + v_forward*128+v_right*-128;
	}	
	
	SpawnPillarTorchForSides(pillarloc, side, dir_forward, dir_right);	
}

/*void SpawnImp() =
{
	local entity e;
	local vector imp_ofs, ang;
	
	imp_ofs = randomvec();
	imp_ofs_z = 0;
	imp_ofs = normalize(imp_ofs)*random()*200;
	
	e = spawn();
	setmodel(e, imp_model);		
	e.drawmask = MASK_NORMAL;
	e.origin = self.origin+imp_ofs;	
	ang = vectoangles(imp_ofs*-1);
	e.angles_y = ang_y;
	
	ObjChain_Add(self, e);
}*/

.float arctime;
void PredrawBeam() =
{
	local vector start, end, ang, pos, targetang, sparkpos, shotang;
	local float shotlength, dist, mdllen, distpercent;
	local entity e, nexte;
	
	if(!self.drawmask || !frametime)
		return;
	
	start = GetMuzzlePosition(self.parent, self.parent.weapon);
	
	if(self.parent == player_ent)	// smooth updating for the client
	{
		shotang = input_angles;
		makevectors(input_angles);
	 	dist = vlen(self.origin - start);
		sparkpos = start + v_forward*dist;
	}
	else
	{
		ang = vectoangles(self.origin - start);
		ang_x *= -1;
		shotang = ang;
		makevectors(ang);
		sparkpos = self.origin;
	}
	
	if(time >= self.arctime)
	{
		self.arctime = time + 0.025;	
		mdllen = 32;
		shotlength = vlen(start - self.origin)+mdllen;
		end = self.parent.origin+self.parent.view_ofs + v_forward*shotlength;
		
		for(e = self.list_beamchain; e; e = nexte)
		{
			nexte = e.beamchain;
			Remove(e);
		}

		self.list_beamchain = world;
		
		pos = start;
		
		for(dist = 0; dist < shotlength - mdllen; )
		{
			e = spawn();
			setorigin(e, pos);
			setmodel(e, weapon_effect_beam_model);
			e.drawmask = MASK_NORMAL;
			
			BeamChain_Add(self, e);
			
			distpercent = 1 - dist/shotlength;
			
			targetang = vectoangles(end - pos);
			e.angles_x = targetang_x + (random()*60 - 30)*distpercent;
			e.angles_y = targetang_y + (random()*60 - 30)*distpercent;		
			
			ang = e.angles;
			ang_x *= -1;
			makevectors(ang);
			pos = pos + v_forward*min(shotlength-dist, mdllen);
			
			e.angles_z = random()*180;				
			e.avelocity_z = random()*2000-1000;
			VelocityChain_Add(e);
			
			dist = vlen(pos-start);
		}
	}
	
	if(self.ishitting)
	{
		makevectors(shotang);
		traceline(start, start+v_forward*10000, SOLID_BSP, e);
		vector vel = v_forward;
		vel = -2*(vel*trace_plane_normal)*trace_plane_normal + vel;	
		pointparticles(PEF_LIGHTNING_HIT, trace_endpos, vel, 1);	
		adddynamiclight2(trace_endpos + v_forward*-24, 300, '0.5 0.5 1', 1, "", PFLAGS_FULLDYNAMIC);
	}
}

void UpdateBeam() =
{
	local float parententnum;
	local vector org;
	
	parententnum = ReadShort();
	if(!self.spawntime)
	{
		self.homeentid = parententnum;
		HomelessBeamChain_Add(self);
		self.predraw = PredrawBeam;
	}
	
	self.spawntime = time;
	
	org_x = ReadCoord();
	org_y = ReadCoord();
	org_z = ReadCoord();
	setorigin(self, org);
	
	self.ishitting = ReadByte();
}

void UpdateProjectile() =
{
	local float sendflags, isclientprojectile;
	
	sendflags = ReadByte();
	
	self.origin_x = ReadCoord();
	self.origin_y = ReadCoord();
	self.origin_z = ReadCoord();

	if(sendflags & SFL_ISNEW)
	{
		isclientprojectile = ReadByte();
		self.variant = ReadByte();
	
		self.drawmask = MASK_NORMAL;
	
		if(isclientprojectile)
			self.origin = GetMuzzlePosition(player_ent, player_ent.weapon);

		setorigin(self, self.origin);
	
/*		if(self.variant == PROJ_BOMB)
		{
			setmodel(self, ammo_grenade_fired_model);
			self.(particle_effects[0]) = PEF_BOMB_FUSE_SPARK;
			self.(particle_effects[1]) = PEF_BOMB_FUSE_SMOKE;
			self.fusetime = 5;
			self.light_lev = 60;
			self.light_shake = '0.5 0.5 0.5';
			self.light_shake_interval = 0.05;
			self.color = '1 0.77 0.33'*0.3;
			self.pflags = PFLAGS_FULLDYNAMIC;	
		//	sound(self, CHAN_BODY, grenade_fuse_sound, 1, ATTN_NORM);
			EffectChain_Add(self);
		}
		else*/
		if(self.variant == PROJ_ROCKET)
		{
			self.angles_x = ReadCoord();
			self.angles_y = ReadCoord();
		
			setmodel(self, ammo_rocket_fired_model);
			self.(particle_effects[0]) = PEF_ROCKET_TRAIL_FLAME;
			self.(particle_effects[1]) = PEF_ROCKET_TRAIL_SMOKE;
			self.particle_effects_ofs = '-12 0 0';
			self.light_lev = 120;
			self.color = '1 0.77 0.33'*0.3;
			self.pflags = PFLAGS_FULLDYNAMIC;	
		//	sound(self, CHAN_BODY, grenade_fuse_sound, 1, ATTN_NORM);
			EffectChain_Add(self);				
		}
		else
		if(self.variant == PROJ_CELL_ELECTRICITY)
		{
		//	self.drawonvelocity = true;
			self.(particle_effects[0]) = PEF_CELL_ELECTRICITY;
			self.(effectdrawtime[0]) = time+0.01;
			self.(particle_effects[1]) = PEF_CELL_ELECTRICITY2;
			self.(effectdrawtime[1]) = time+0.05;
			self.light_lev = 120;
			self.light_ofs = '0 0 16';
			self.color = '0.2 0.2 1';
			self.pflags = PFLAGS_FULLDYNAMIC;	
		//	sound(self, CHAN_BODY, grenade_fuse_sound, 1, ATTN_NORM);
			EffectChain_Add(self);							
		}
		
		VelocityChain_Add(self);	
	}
	
	if(sendflags & SFL_GIB)
	{
		self.velocity = '0 0 0';
		VelocityChain_Remove(self);
	
		if(self.variant == PROJ_ROCKET)
		{
			self.spawntime = time;
			self.(particle_effects[0]) = PEF_BOMB_EXPLODE; 
			self.(effectdrawtime[0]) = self.spawntime + self.fusetime;
			self.(particle_effects[1]) = 0; 
			self.(effectdrawtime[1]) = 0;
			
			self.color = self.color*3;
			self.predraw = world.predraw;
			setmodel(self, "null");
		}
		else
		if(self.variant == PROJ_CELL_ELECTRICITY)
		{
			self.(particle_effects[0]) = 0; 
			self.(effectdrawtime[0]) = 0;
			self.(particle_effects[1]) = 0; 
			self.(effectdrawtime[1]) = 0;
			self.color = '0.2 0.2 1';
			self.light_lev = 400;
			self.light_falloff = 400/0.3;
			pointparticles(PEF_CELL_ELECTRICITY_HIT, self.origin, normalize(self.velocity)*-1, 1);	
		}
	}
	else
	{
		self.velocity_x = ReadCoord();
		self.velocity_y = ReadCoord();
		self.velocity_z = ReadCoord();
	}
}

void Predraw_Object() =
{
	local vector playerorg, dist;
	local float objdist, drawrangedist;
	local entity e;
	
	if(self.homeentid)
	{
		self.drawmask = false;
		return;
	}
	
	playerorg = pmove_org+player_ent.origin;
	
	dist = playerorg - self.origin;
	objdist = dist*dist;
	drawrangedist = DRAWRANGE_OBJECT*DRAWRANGE_OBJECT;

	if(self.drawmask && objdist > drawrangedist)
			self.drawmask = false;
	else
	if(!self.drawmask && objdist <= drawrangedist)
	{
		if(self.parent)
			self.drawmask = self.parent.drawmask;
		else
			self.drawmask = MASK_NORMAL;
	}

	if(self.parent)
	if(self.drawmask)
		self.alpha = self.parent.alpha;
	
//	if(self.hingeent)
//		self.hingeent.drawmask = self.drawmask;
	
	for(e = self.list_objchain; e; e = e.objchain)
		e.drawmask = self.drawmask;
	
	if(!self.drawmask)
		return;
	
	if(self.class == CLASS_BODYPARTICLE)
		GetAttachments();
	
	if(self.transitiontime)
	if(self.alpha < 1)
		self.alpha = bound(0.01, (time-self.transitiontime)/0.5, 1);

	if(!self.animating)
		return;

	if(self.framegroup_open_x && self.beginframe == self.framegroup_open_x)
	if(time >= self.frame1time + self.opentime)
	{
		self.frame = self.framegroup_opened_x;
		self.beginframe = self.finalframe = self.frame;
		self.animating = false;
	}
	
	if(self.framegroup_close_x && self.beginframe == self.framegroup_close_x)
	if(time >= self.frame1time + self.closetime)
	{
		self.frame = self.framegroup_closed_x;
		self.beginframe = self.finalframe = self.frame;
		self.animating = false;
	}	

	self.lerpfrac = 0;
	if(time < self.frame1time)	
		self.lerpfrac = ((self.frame1time-time) / (lerpdur));	
	
	skel_build(self.skeletonindex, self, self.modelindex, lerpdur, 1, 100000);	
	
	if(self.linkedtoent)
	{
		self.linkedtoent.drawmask = self.drawmask;
		self.linkedtoent.lerpfrac = self.lerpfrac;
		skel_build(self.linkedtoent.skeletonindex, self.linkedtoent, self.linkedtoent.modelindex, lerpdur, 1, 100000);
	}
}


void UpdateTossedObject() =
{
	local float sendflags, parentnum, r, velocityparticles;
	local void() spawn_func;
	
	sendflags = ReadByte();
	
	if(sendflags & SFL_ISNEW)
	{
		self.drawmask = MASK_NORMAL;
		self.class = ReadShort();
		self.predraw = Predraw_Object;
	
		if(self.class == CLASS_BODYPARTICLE)
		{
			self.variant = ReadByte();
			self.bodyparticlelimb = ReadByte();
			if(self.bodyparticlelimb == 2+1)
			{
				self.homeentid = ReadShort();
				HomelessBodyParticleChain_Add(self);		
			}

			setmodel(self, "null");
			SetBodyParticleEffects(self);
		}
		else
		if(self.class == CLASS_ITEM)
		{
			self.type = ReadByte();
			self.variant = ReadByte();
			GetItemInfo(self.type, self.variant);
			iteminfo_spawnfunc();
		}
		else
		if(self.class == CLASS_PROJECTILE || self.class == CLASS_DEBRIS || self.class == CLASS_SPELL)// || self.class == CLASS_ITEM)
		{
			self.spawntime = ReadLong()/10;
			self.variant = ReadShort();
		
			if(self.class == CLASS_SPELL)
			{
				self.spell_intensity = ReadByte();
				self.spell_control = ReadByte();
			//	SetSpellInfo(self.variant, false, !(sendflags & SFL_GIB));
			
				SetSpellEffects(self.variant, self.spell_control, TRUE);
				self.drawonvelocity = true;
			}
			else
			if(self.class == CLASS_PROJECTILE)
			{
				if(self.variant == PROJ_GRENADE)
				{
					setmodel(self, ammo_grenade_fired_model);
					self.(particle_effects[0]) = PEF_GRENADE_TRAIL;
				//	self.(particle_effects[1]) = PEF_BOMB_FUSE_SMOKE;
				//	self.fusetime = 5;
					self.light_lev = 60;
					self.light_shake = '0.5 0.5 0.5';
					self.light_shake_interval = 0.05;
					self.color = '1 0.77 0.33'*0.3;
					self.pflags = PFLAGS_FULLDYNAMIC;	
				//	sound(self, CHAN_BODY, grenade_fuse_sound, 1, ATTN_NORM);
					EffectChain_Add(self);
				}
			/*	else
				if(self.variant == PROJ_ROCKET)
				{
					setmodel(self, ammo_rocket_fired_model);
				//	self.(particle_effects[0]) = PEF_BOMB_FUSE_SPARK;
				//	self.(particle_effects[1]) = PEF_BOMB_FUSE_SMOKE;
					self.light_lev = 60;
					self.color = '1 0.77 0.33'*0.3;
					self.pflags = PFLAGS_FULLDYNAMIC;	
				//	sound(self, CHAN_BODY, grenade_fuse_sound, 1, ATTN_NORM);
					EffectChain_Add(self);				
				}
				else
				if(self.variant == PROJ_CELL_ELECTRICITY)
				{
					self.drawonvelocity = true;
					self.(particle_effects[0]) = PEF_CELL_ELECTRICITY;
					self.(effectdrawtime[0]) = time+0.01;
					self.(particle_effects[1]) = PEF_CELL_ELECTRICITY2;
					self.(effectdrawtime[1]) = time+0.05;
					self.light_lev = 60;
					self.light_ofs = '0 0 16';
					self.color = '0 0 0.33';
					self.pflags = PFLAGS_FULLDYNAMIC;	
				//	sound(self, CHAN_BODY, grenade_fuse_sound, 1, ATTN_NORM);
					EffectChain_Add(self);							
				}*/
			}
			else
			if(self.class == CLASS_DEBRIS)
			{
				if(self.variant == TOSS_DEBRIS_BRICK)
				{
					r = max(1, ceil(random()*1));
					
					if(r == 1)
						setmodel(self, obj_debris_brick1_model);
				/*	else
					if(r == 2)
						setmodel(self, obj_debris_brick2_model);
					else
					if(r == 3)
						setmodel(self, obj_debris_brick3_model);
					else
					if(r == 4)
						setmodel(self, obj_debris_brick4_model);	*/
						
				//	self.scale = (5 + max(1, ceil(random()*(5+1)))-1)*0.1;	
					self.(particle_effects[0]) = PEF_STONE_DUST_TRAIL;	
					velocityparticles = true;
					EffectChain_Add(self);
				}
				else
				if(self.variant == TOSS_DEBRIS_SOIL)
				{
					setmodel(self, obj_debris_soil_model);
					self.(particle_effects[0]) = PEF_SOIL_TRAIL;
					velocityparticles = true;
					EffectChain_Add(self);
				}
			}
		}
		else
		{
			setmodelindex(self, ReadShort());
			if(self.class == CLASS_GIB)
			{
				self.scale = ReadByte()*0.01;
				self.colormod_x = ReadByte()*0.01;
				self.colormod_y = ReadByte()*0.01;
				self.colormod_z = ReadByte()*0.01;
			}
		}
	}
	
	if(sendflags & SFL_ATTACHMENT)
	{
		parentnum = ReadShort();
		if(parentnum)
		{
			self.homeentid = parentnum;
			self.hometagindex = ReadLong();
			HomelessAttachmentChain_Add(self);
		//	self.tag_entity = findfloat(world, entnum, parentnum);
		//	self.tag_index = ReadLong();
		}
		else
		{
			if(self.scaled_tag_entity)
			{
				ObjChain_Remove(self.scaled_tag_entity, self);
				self.scaled_tag_entity = world;
				self.scaled_tag_index = 0;
			}
			
			self.tag_entity = world;
			self.tag_index = 0;
			HomelessAttachmentChain_Remove(self);
		}
	}

	if((sendflags & SFL_ISNEW) || (sendflags & SFL_TURN))
	{
		self.angles_x = ReadCoord();
		self.angles_y = ReadCoord();		
		self.angles_z = ReadCoord();	
	
		self.avelocity_x = ReadCoord();
		self.avelocity_y = ReadCoord();		
		self.avelocity_z = ReadCoord();
	}	
	
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_MOVE))
	{
		self.origin_x = ReadCoord();
		self.origin_y = ReadCoord();
		self.origin_z = ReadCoord();
	}
	
	if(sendflags & SFL_MOVE)
	{
		self.velocity_x = ReadCoord();
		self.velocity_y = ReadCoord();
		self.velocity_z = ReadCoord();
	
		VelocityChain_Add(self);	
	}
	
	if(velocityparticles)
		self.lastparticletrailorg = self.origin;
		
	if(sendflags & SFL_GIB)
	{
		if(self.class == CLASS_SPELL)
		{
			SetSpellEffects(self.variant, self.spell_control, !(sendflags & SFL_GIB));
			
			self.drawonvelocity = false;
			self.nextthink = time+0.1;
			self.think = Remove_self;
		}
		else
		if(self.class == CLASS_PROJECTILE)
		{
			
		
			if(self.variant == PROJ_GRENADE)
			{
				self.spawntime = time;
				self.(particle_effects[0]) = PEF_BOMB_EXPLODE; 
				self.(effectdrawtime[0]) = self.spawntime + self.fusetime;
				
				self.color = self.color*3;
				self.predraw = world.predraw;
				setmodel(self, "null");
			}
/*			else
			if(self.variant == PROJ_CELL_ELECTRICITY)
			{
				self.(particle_effects[0]) = 0; 
				self.(effectdrawtime[0]) = 0;
				self.(particle_effects[1]) = 0; 
				self.(effectdrawtime[1]) = 0;
				self.color = '0.2 0.2 1';
				self.light_lev = 400;
				self.light_falloff = 400/0.3;
				pointparticles(PEF_CELL_ELECTRICITY_HIT, self.origin, normalize(self.velocity)*-1, 1);	
			}*/
		}
		
	}
	
	if(sendflags & SFL_TRANSITION)
	if(time > self.transitiontime+1)
	{
		self.alpha = 0.01;
		self.transitiontime = time;
		if(self.class == CLASS_ITEM)
			pointparticles(PEF_ITEM_SPAWN, EntCenter(self), '0 0 1', 1);
	}	
}

void UpdateObject() =
{
	local float isnew, sendflags, parentnum, obj_wasopened, obj_isopened;
	local vector org, ang;
	local void() spawn_func;
	string inv_string;
	
	sendflags = ReadByte();

	if(sendflags & SFL_ISNEW)
	{
	//	self.drawmask = MASK_NORMAL;
		self.class = ReadByte();
		self.type = ReadByte();
		self.variant = ReadByte();
	//	setmodelindex(self, ReadShort());
		org_x = ReadCoord();
		org_y = ReadCoord();
		org_z = ReadCoord();
		ang_y = ReadCoord();
		setorigin(self, org);
		self.angles = ang;

		if(self.class == CLASS_OBJ && (self.type == OBJ_DOOR || self.type == OBJ_CHEST))
		{
			parentnum = ReadShort();
			if(!self.spawntime)
			{
				self.homeentid = parentnum;
				HomelessRoomObjChain_Add(self);
			//	self.parent = findfloat(world, entnum, parentnum);
			//	SpawnDoor();
			}
		}
		else
		{
			self.predraw = Predraw_Object;
			if(self.class == CLASS_OBJ && !self.spawntime)
			{
				GetObjInfo(self.type, self.variant);
				objinfo_spawnfunc();
			//	self.skeletonindex = skel_create(self.modelindex);
			//	skel_build(self.skeletonindex, self, self.modelindex, 0, 1, 100000);
			}			
		}
			
		if(!self.spawntime)
		{
			isnew = true;
			self.spawntime = time;
		}
		
	}
	
	if(sendflags & SFL_USE)
	{
		inv_string = ReadString();
		CallContainerMenu(inv_string);
	}
	
	if(sendflags & SFL_ATTACHMENT)
	{
		parentnum = ReadShort();
		if(parentnum)
		{
			self.homeentid = parentnum;
			self.hometagindex = ReadLong();
			HomelessAttachmentChain_Add(self);
		//	self.tag_entity = findfloat(world, entnum, parentnum);
		//	self.tag_index = ReadLong();
			
		//	if(!self.tag_entity)
		//		print("missing obj tag_entity\n");
		}
		else
		{
			self.tag_entity = world;
			self.tag_index = 0;
		}
	}
	
	if(self.entflags & EFL_ISOPENED)
		obj_wasopened = true;	
	
	if(sendflags & SFL_ENTFLAGS)
	{
		self.entflags = ReadByte();
		if(self.linkedtoent)
			self.linkedtoent.entflags = self.entflags;
	}
		
	if(self.entflags & EFL_ISOPENED)
		obj_isopened = true;			
			
	if((self.class == CLASS_OBJ && self.type == OBJ_DOOR) || self.hingeent)
	{
		if((sendflags & SFL_ISNEW) || (sendflags & SFL_ENTFLAGS))
		{
			self.ent_movetime = ReadLong()*0.1;
			
			if(isnew)
			{
				if(self.hingeent)
					SetHingePosition(self.hingeent);
			}
			else
			if(sendflags & SFL_ENTFLAGS)
			if(self.ent_movetime)
			{			
				if(self.class == CLASS_OBJ && self.type == OBJ_DOOR)
					Door_Move();
				else
				{
					sound(self, CHAN_BODY, obj_chest_toggle_sound, 1, ATTN_NORM);
					Hinge_Move();
				}
			}
		}
	
		if(self.class == CLASS_OBJ && self.type == OBJ_DOOR)
		if(!(sendflags & SFL_ISNEW) && (obj_isopened != obj_wasopened))
		{
			self.doormovesoundtime = time;//+0.658;//soundlength(obj_door_toggle_sound);
			sound(self, CHAN_VOICE, obj_door_toggle_sound, 1, ATTN_NORM);
			UpdateMiniMapTileStrings(self.parent);	
		}
	}
	
	if(sendflags & SFL_FRAMEGROUP)
	{
		self.animating = true;
		
		SetAnimation(self, ReadByte(), ReadByte(), ReadByte());
		
/*		self.frame2time = self.frame1time;
		self.frame2 = self.frame;
		self.frame = ReadByte();
		self.frame1time = time+lerpdur;*/
		Event(self, self.frame);
	}	
}

void SpawnTileObjects() =
{
	local float count, side, sidevar, inherit_wallnum, numwalls;

	inherit_wallnum = self.angles_y/90;
	
	if(self.tile_room_terrain)
		SpawnTerrain();
	
	for(count = 0; count < 6; count+=1)
	{
	//	if(self.tile_room_category & ROOM_CATEGORY_CARVED)
	//	{
	//		if(count < 4)
	//			SpawnCarvedRoomPiece(count, inherit_wallnum);
	//	}
	//	else
	//	{
			side = self.(tile_room_side[count]);
			sidevar = self.tile_room_side_variant[count];
			
			if((side & ROOMSIDE_WALL) || (side & ROOMSIDE_ARCH))
			if(!((sidevar & WALL_SURFACE_ROCK) && ((side & ROOMSIDE_WALL_LEFT) || (side & ROOMSIDE_WALL_RIGHT))))
			{
				numwalls+=1;
				SpawnWall(count);
			}
			
			if(side & ROOMSIDE_TORCH)
				SpawnTorchForWall(count);
//		}
	}	
	
	for(count = 6; count < 8; count+=1)	
	{
		side = self.(tile_room_side[count]);
		if((side & PILLARSIDE_TORCH_0) || (side & PILLARSIDE_TORCH_1) || (side & PILLARSIDE_TORCH_2) || (side & PILLARSIDE_TORCH_3))
			SpawnPillarTorches(count, side, numwalls);
	}
	
//	if(self.tile_door)
//		SpawnDoor();
	
//	if(!(self.tile_room_category & ROOM_CATEGORY_CORNER))
//	{
//		SpawnImp();
//		SpawnImp();
//	}
}

void DespawnTileObjects() =
{
	local entity e, nexte;

	if(self.tile_room_terrain)
	if(self.terrain_ent != world)
	{
		Remove(self.terrain_ent);
		self.terrain_ent = world;
	}
	
	e = self.list_objchain;
	while(e)
	{
		nexte = e.objchain;
		Remove(e);
		e = nexte;
	}
	
	self.list_objchain = world;
	
	e = self.list_wallchain;
	while(e)
	{
		nexte = e.wallchain;
		Remove(e);
		e = nexte;
	}
	
	self.list_wallchain = world;
}

void MaskChildren() =
{
	local entity e;
	
	for(e = self.list_roomobjchain; e; e = e.roomobjchain)
	{
		e.drawmask = self.drawmask;
		e.alpha = self.alpha;
	}
}

.float	drawtile;
float	ambient_sound_rat_time;
.float	draw_fadetime;
.float	draw_fadeintime;
.float	skipfadein;
void Predraw_Tile() =
{
	local vector playerorg, dist, offset;
	local float r, tiledist, drawrangedist, faderangedist, oldalpha, hidewall, structural_health, ratrangedist, ratvol, fadedur, surfaced, DRANGE, outsideareaandelevation;
	local entity e;
	local string soundname;
	
	GetRoomObjects();
	
	playerorg = pmove_org+player_ent.origin;
	
	if(self.tile_room_category & ROOM_CATEGORY_SURFACE)
		DRANGE = DRAWRANGE_TERRAIN;
	else
		DRANGE = DRAWRANGE_TILE;
	
	dist = playerorg - self.origin;
	tiledist = dist*dist;
	drawrangedist = DRANGE*DRANGE;
	faderangedist = DRANGE - DRAWRANGE_TILE_FADESPACE;
	faderangedist = faderangedist*faderangedist;
	ratrangedist = AMBIENT_SOUND_RANGE_RAT*AMBIENT_SOUND_RANGE_RAT;
	fadedur = DRAW_ROOM_FADE_TIME;	//0.2;

	float drawelevation = player_ent.origin_z + 72;
	drawelevation = floor(drawelevation/grid_roomheight)*grid_roomheight;
	
	if(drawelevation >= 0 && (self.tile_room_category & ROOM_CATEGORY_SURFACE))
		surfaced = true;
	else
	if(self.tile_areanum != visibletiles_inside_areanum)
	if(self.origin_z != drawelevation)
		outsideareaandelevation = TRUE;	
	
	if(self.drawmask)
	{
/*		float cnum, careanum, connectedtoplayerarea;
		for(cnum = 0; cnum < self.tile_area.numconnections; cnum += 1)
		{
			careanum = self.tile_area.(connection[cnum]);
			if(careanum == visibletiles_inside_areanum)
			{
				connectedtoplayerarea = true;
				break;
			}
		}*/
		
	//	 (self.tile_areanum != visibletiles_inside_areanum && !self.drawarea && self.origin_z != drawelevation && !surfaced) 
		
		if(tiledist > drawrangedist || (self.draw_fadetime && self.draw_fadetime <= time))
		{
			self.draw_fadetime = 0;
			self.drawmask = false;
		//	MaskChildren();
			DespawnTileObjects();
		}
		else
		{
			oldalpha = self.alpha;
			
			if((!self.tile_area.drawarea && !surfaced) || outsideareaandelevation)
			if(!self.draw_fadetime)
			{
				if(self.draw_fadeintime)
				{
					self.draw_fadetime = time+(fadedur-(self.draw_fadeintime-time));
					self.draw_fadeintime = 0;
				}
				else
					self.draw_fadetime = time+fadedur*2;
					
				for(e = self.list_objchain; e; e = e.objchain)
				{
					if(e.light_lev)
						e.draw_fadetime = time+fadedur;
				}
			}
			
			if(self.draw_fadeintime)
			{
				self.alpha = 1-((self.draw_fadeintime-time)/fadedur);
				if(self.alpha >= 1)
					self.draw_fadeintime = 0;
			}
			else
			if(self.draw_fadetime)
				self.alpha = (self.draw_fadetime-time)/fadedur;
			else
			if(tiledist >= faderangedist)
				self.alpha = (DRANGE - vlen(dist))/DRAWRANGE_TILE_FADESPACE;
			else
				self.alpha = 1;
				
			self.alpha = bound(0.01, self.alpha, 1);	

			if(self.alpha != oldalpha)
			{		
			
		//		MaskChildren();	
			
				if(self.tile_room_terrain)
				{
					self.terrain_ent.drawmask = MASK_NORMAL;
					self.terrain_ent.alpha = self.alpha;
				}
				
				for(e = self.list_wallchain; e; e = e.wallchain)
				{
					hidewall = false;
				/*	structural_health = self.(tile_room_side_structural_health[e.roomwallnum]);
					
					if(structural_health)
					if(e.roomwallnum == 0)
						hidewall = (playerorg_x > e.origin_x + 96);
					else
					if(e.roomwallnum == 1)
						hidewall = (playerorg_y > e.origin_y + 96);	
					else
					if(e.roomwallnum == 2)
						hidewall = (playerorg_x < e.origin_x - 96);
					else
					if(e.roomwallnum == 3)
						hidewall = (playerorg_y < e.origin_y - 96);*/

					if(hidewall)
						e.drawmask = false;
					else
					{
						e.drawmask = MASK_NORMAL;
						e.alpha = self.alpha;
						
	/*					if(time >= ambient_sound_rat_time)
						if(tiledist <= ratrangedist)
						if(random() < 0.018*frametime)
						{
							offset = randomvec()*grid_roomwidth*0.5;
							offset_z = 0;
							if(e.roomwallnum == 0)
								offset_x = min(offset_x, 0);
							else
							if(e.roomwallnum == 1)
								offset_y = min(offset_y, 0);	
							else
							if(e.roomwallnum == 2)
								offset_x = max(0, offset_x);
							else
							if(e.roomwallnum == 3)
								offset_y = max(0, offset_y);		
								
							r = max(1, ceil(random()*3));
							if(r == 1)
								soundname = ambient_rat1_sound;
							else
							if(r == 2)
								soundname = ambient_rat2_sound;		
							else
							if(r == 3)
								soundname = ambient_rat3_sound;	

							pointsound(e.origin+offset, soundname, 0.42, ATTN_NORM);
							ambient_sound_rat_time = time+0.5;
						}*/
					}
				}
			}
		}
	}
	else
	{
		if(tiledist <= drawrangedist && ((self.tile_area.drawarea && !outsideareaandelevation) || surfaced))
		{
			if(self.skipfadein)
			{
				self.skipfadein = false;
				self.alpha = 1;
			}
			else
			{
				self.alpha = 0.01;
				self.draw_fadeintime = time+fadedur;
			}
			
			self.drawmask = MASK_NORMAL;
	//		MaskChildren();
			SpawnTileObjects();
		}
	}

	if(self.tile_room_category & ROOM_CATEGORY_SURFACE)
	if(self.drawmask)
		drawingsurfacetile = true;
	
//	if(!self.drawmask)
//		return;
		
//	GetAttachments();

}

void RemoveAreas(entity tile) =
{
	local entity atile;

	if(tile.class != CLASS_ROOM)
		return;

	for(atile = list_tilechain; atile; atile = atile.tilechain)
	{
		if(atile != tile)
		if(atile.tile_area == tile.tile_area)
			return;
	}
		
	Remove(tile.tile_area);
}

entity CreateArea(float areanum) =
{
	local entity area;
	
	area = spawn();
	area.area_areanum = areanum;
	area.inchain = 1;
			
	AreaChain_Add(area);
	
	return area;
}

void ConnectAdjacentAreas() =
{
	local vector ang, org, dist;
	local float count, cnum, careanum, side, sthealth;
	local entity area, tarea, tile;
	
	if(!self.tile_area)
	{
		for(area = list_areachain; area; area = area.areachain)
		{
			if(area.area_areanum == self.tile_areanum)
			{
				self.tile_area = area;
				break;
			}
		}
		
		if(!area)
			self.tile_area = CreateArea(self.tile_areanum);

		self.tile_area.numtilesforarea = self.tile_area.numtilesforarea + 1;	
	}
	
	for(count = 0; count < 4; count+=1)
	{
		side = self.(tile_room_side[count]);
		sthealth = self.tile_room_side_structural_health[count];
	
		if(!(side & ROOMSIDE_ARCH))
		if(!((side & ROOMSIDE_WALL) && sthealth == 0))
		if(!(side & ROOMSIDE_OPEN))
			continue;
			
		ang_y = count*90;
		makevectors(ang);
		org = self.origin + v_forward*grid_roomwidth;
		for(tile = findradius(org, 1); tile; tile = tile.chain)
		{
			if(tile.class != CLASS_ROOM)
				continue;
		
			dist = tile.origin - org;
			if(dist*dist <= 1)
			{
				if(tile.tile_areanum != self.tile_areanum)
				{
					area = self.tile_area;
					tarea = tile.tile_area;

					for(cnum = 0; cnum < self.tile_area.numconnections; cnum += 1)
					{
						careanum = area.(connection[area.numconnections]);
						if(careanum == tile.tile_areanum)
							continue;
					}

					area.(connection[area.numconnections]) = tarea.area_areanum;
					tarea.(connection[tarea.numconnections]) = area.area_areanum;
				
//					self.tile_area.(connection[self.tile_area.numconnections]) = tile.tile_area.area_areanum;
					self.tile_area.numconnections = self.tile_area.numconnections + 1;
					
//					tile.tile_area.(connection[tile.tile_area.numconnections]) = self.tile_area.area_areanum;
					tile.tile_area.numconnections = tile.tile_area.numconnections + 1;
				}
				
				break;
			}
		}
	}
}

void UpdateTile() =
{
	local float sendflags, count, ang, wallhealth, oldwallhealth, door_wasopened;
	local vector msize_mins, msize_maxs, org, vec;
	
	sendflags = ReadShort();
	
	if(sendflags & SFL_ISNEW)
	{	
		self.class = CLASS_ROOM;
		setmodelindex(self, ReadShort());	
		
		if(self.model != "null")
		{
			self.solid = SOLID_BSP;
			msize_mins_x = grid_roomwidth*-0.5;
			msize_mins_y = grid_roomwidth*-0.5;
			msize_maxs_x = grid_roomwidth*0.5;
			msize_maxs_y = grid_roomwidth*0.5;
			msize_maxs_z = grid_roomheight;
			setsize(self, msize_mins, msize_maxs);	
		}
		
		self.tile_areanum = ReadLong();
		
		if(self.tile_areanum == 0)
			print("tile has no areanum\n");
		
		self.tile_area_category = ReadShort();
		self.tile_room_category = ReadShort();
	
		org_x = ReadCoord();
		org_y = ReadCoord();
		org_z = ReadCoord();
		setorigin(self, org);
		
		ang = ReadByte();
		self.angles_y = ang*90;
			
		self.predraw = Predraw_Tile;
		
	}

	if((sendflags & SFL_ISNEW) || (sendflags & SFL_REFRESH))
	{
		self.tile_room_mapflags = ReadByte();
		self.tile_room_fog = ReadByte();
		self.tile_room_terrain = ReadByte();
	
		for(count = 0; count < 8; count+=1)
			self.(tile_room_side[count]) = ReadShort();	
		for(count = 0; count < 4; count+=1)
			self.(tile_room_side_variant[count]) = ReadByte();		
		for(count = 0; count < 4; count+=1)
		{
			if(!(sendflags & SFL_ISNEW))
				oldwallhealth = self.(tile_room_side_structural_health[count]);
			self.(tile_room_side_structural_health[count]) = ReadChar();
			if(sendflags & SFL_ISNEW)
				continue;
			
			wallhealth = self.(tile_room_side_structural_health[count]);

			if(wallhealth < oldwallhealth)
				DrawWallDamageEffects(self, count, wallhealth, oldwallhealth);
		}			
		
		if(debug_walls)
		for(count = 0; count < 4; count +=1)
		{
			vec_x = ReadCoord();
			vec_y = ReadCoord();
			vec_z = ReadCoord();
			

			
			self.(tile_room_side_debug_cmod[count]) = vec;
		}
		
	//	self.tile_door = ReadShort();	
		if((sendflags & SFL_REFRESH))
			self.skipfadein = true;
		self.drawmask = false;
		DespawnTileObjects();
		TileChain_Add(self);
	}
	
/*	door_wasopened = self.isopened;
	
	if(self.tile_door)
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_DOORMOVE))
	{
		self.isopened = ReadByte();
		if(sendflags & SFL_ISNEW)
			self.ent_movetime = ReadLong()*0.1;
			
		if(self.doorent)
			Door_Move();
	}*/
	
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_REFRESH))// || self.isopened != door_wasopened)
	{
		ConnectAdjacentAreas();
		UpdateMiniMapTileStrings(self);
	}
	
	//	self.drawmask = MASK_NORMAL;
}