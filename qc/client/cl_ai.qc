.float interpolatetime;

.float	stepresettime;
.float	nextsteptime;
.float	laststepsoundtime;
.float	stepnum;
.vector nextbodyorigin;

void Predraw_AI() =
{
	local vector playerorg, dist, ang, ofs, org, ofsang, eorg;
	local float aidist, drawrangedist, blendrangedist, draw;
	local string soundname;
	local entity e;

	
		if(self.bodyparticletype)
		if(self.weaponent)
			self.origin = self.nextbodyorigin;
	
	playerorg = pmove_org+player_ent.origin;
	
	if(self.bodyflags & BFL_INVISIBLE)
		eorg = self.normalorigin;
	else
		eorg = self.origin;
		
	dist = playerorg - eorg;
	aidist = dist*dist;
	drawrangedist = DRAWRANGE_AI*DRAWRANGE_AI;
	blendrangedist = DRAWRANGE_AI*0.5;
	blendrangedist = blendrangedist*blendrangedist;
	if(self.drawmask || self.predrawinvisible)
	{
		if(aidist > drawrangedist)
			self.drawmask = draw = false;
		else
			draw = MASK_NORMAL;
	}
	else
	{
		if(aidist <= drawrangedist)
			self.drawmask = draw = MASK_NORMAL;
		else
			draw = false;
	}

	if(self.bodyflags & BFL_INVISIBLE)
	{
		self.predrawinvisible = draw;
		self.drawmask = false;
	}

	GetAttachments();
	GetWounds();
	GetBodyParticles();		
	
	for(e = self.list_objchain; e; e = e.objchain)
		e.drawmask = draw;//self.drawmask;// + self.predrawinvisible;		

	if(self.drawmask || self.predrawinvisible)
	{
		self.lerpfrac = 0;
		if(!(self.bodyflags & BFL_INVISIBLE))
		if(aidist <= blendrangedist)
		if(time < self.frame1time+lerpdur)	
			self.lerpfrac = (((self.frame1time+lerpdur)-time) / (lerpdur));
//		skel_build(self.skeletonindex, self, self.modelindex, lerpdur, 1, 100000);
		
//		if(/*self.beginframe == self.framegroup_move_start_x
//		|| */self.beginframe == self.framegroup_move_default_x
//		|| self.beginframe == self.framegroup_move_combat_x)
/*		{
			if(time >= self.stepresettime)
			{
				self.nextsteptime = 0;
				self.stepresettime = time + frameduration(self.modelindex, self.frame);
			}
		
			if(time >= self.nextsteptime)
			{
				if(time >= self.laststepsoundtime+0.1)
				{
					if(random() > 0.1)
						self.stepnum = !self.stepnum;
					
					if(self.stepnum == 0)
						soundname = ai_skeleton_footstep1_sound;
					else
						soundname = ai_skeleton_footstep2_sound;
						
					pointsound(self.origin, soundname, 0.3, ATTN_NORM);
				}
				
				self.laststepsoundtime = time;
				self.nextsteptime = time+0.65;
			}
		}*/
	}

	if(self.bodyparticletype)
	if(self.weaponent)
	{
		org = gettaginfo(self, self.weaponent.tag_index);
		ofs = self.origin-org;
		self.nextbodyorigin = self.right_hand.origin+ofs;
	}	
	
/*	local float bonenum;
	
	if(self.bonegroup0_frame == self.bonegroup1_frame && self.bonegroup0_frame1time == self.bonegroup1_frame1time)
		AnimateBones(self.bonegroup0_frame, self.bonegroup0_frame2, self.bonegroup0_frame1time, self.bonegroup0_frame2time, "origin", "");
	else
	{
		AnimateBones(self.bonegroup0_frame, self.bonegroup0_frame2, self.bonegroup0_frame1time, self.bonegroup0_frame2time, "Waist", "");
		AnimateBones(self.bonegroup1_frame, self.bonegroup1_frame2, self.bonegroup1_frame1time, self.bonegroup1_frame2time, "origin", "Waist");	
	}*/
}


void UpdateAI() =
{
	local float sendflags, groupframe, walkmovevellen, timepassed, starttime, movedist, hide;
	local vector e_mins, e_maxs, vel, org, eorg, neworg;
	
	hide = ReadByte();
	
	if(hide)
	{
		self.predraw = world.predraw;
		self.drawmask = 0;
	}
	else
	if(!self.hidden)
		self.predraw = Predraw_AI;
		
	sendflags = ReadByte();

	if(sendflags & SFL_ISNEW)
	{
		self.class = CLASS_AI;
		self.predraw = Predraw_AI;
		self.type = ReadByte();
		self.variant = ReadByte();

		if(!self.spawntime)
		{
			GetAIInfo(self.type, self.variant);
			aiinfo_spawnfunc();
			
		//	self.skeletonindex = skel_create(self.modelindex);
		//	self.skeleton_numbones = skel_get_numbones(self.skeletonindex);
		//	skel_build(self.skeletonindex, self, self.modelindex, 0, 1, 100000);	
			
			self.spawntime = time;
		}
	}

	if(sendflags & SFL_TURN)
	{
		self.angles_y = ReadCoord();
		self.avelocity_y = ReadCoord();
	}
	
	if(sendflags & SFL_MOVE)
	{
		starttime = ReadLong()*0.01;
		if(starttime)
			movedist = ReadLong()*0.01;
		org_x = ReadCoord();
		org_y = ReadCoord();
		org_z = ReadCoord();	
		if(!starttime)
		{
			vel_x = ReadCoord();
			vel_y = ReadCoord();
			vel_z = ReadCoord();
		}
		
	//	self.velocity_stop = false;
		if(sendflags & SFL_ISNEW)
		{
			if(self.bodyparticletype)
				self.normalorigin = org;
			else
				self.origin = org;
			self.velocity = '0 0 0';
		}
		else
		if(starttime)	// WALKMOVING	(stops automatically, already in correct position)
		{
			if(self.bodyparticletype)
				eorg = self.normalorigin;
			else
				eorg = self.origin;
				
			timepassed = time-starttime;
			neworg = org + (eorg-org)*(1-(timepassed/(0.2*movedist)));
			
			if(self.bodyparticletype)
				self.normalorigin = eorg = neworg;
			else
				self.origin = eorg = neworg;
				
			self.velocity = (org-eorg)*(1/0.2*movedist);
		}
		else	// TOSSED OR PUSHED
		{
		/*	if(vel == '0 0 0' && self.velocity != '0 0 0')//*vel < 0.1)	// STOPPED
			{
				self.velocity_stop = true;
				self.realorigin = org;
				self.velocity = normalize(org-self.origin)*vlen(self.velocity)*0.1;
			}
			else		*/		// MOVING
		//	{
			if(self.bodyparticletype)
				self.normalorigin = org;
			else
				self.origin = org;// - vel*frametime;
			self.velocity = vel;
		//	}
		}
		
		self.realorigin = org;
		self.vel_movetime = time+0.4;
	}
	
	if(sendflags & SFL_FRAMEGROUP)
	{
		SetAnimation(self, ReadByte(), ReadByte(), ReadByte());
	
/*		self.frame2time = self.bonegroup0_frame2time = self.frame1time;
		self.frame2 = self.bonegroup0_frame2 = self.frame;
		self.frame = self.bonegroup0_frame = ReadByte();
		self.frame1time = self.bonegroup0_frame1time = time;//+lerpdur;*/
		Event(self, self.frame);
	}
	
/*	if(sendflags & SFL_FRAMEGROUP_BONEGROUP1)
	{
		self.bonegroup1_frame2time = self.bonegroup1_frame1time;
		self.bonegroup1_frame2 = self.bonegroup1_frame;
		self.bonegroup1_frame = ReadByte();
		self.bonegroup1_frame1time = time+lerpdur;
	//	Event(self, self.lower_frame);		
	}*/
	
	if(sendflags & SFL_GIB)
	{
		self.hidden = true;
		self.drawmask = FALSE;
		self.predraw = world.predraw;
		pointparticles(self.gib_effect, EntCenter(self), '0 0 1', 1);
		
		if(self.gibfunc)
			self.gibfunc(self);
		
		VelocityChain_Remove(self);
	}
	else
	if((sendflags & SFL_TURN) || (sendflags & SFL_MOVE))
		VelocityChain_Add(self);
}