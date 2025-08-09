#ifdef CODE_SERVER
.float	atbonenum;
.float	bonemovespeed;
.vector	bonetargofs;
#endif

#ifdef CODE_CLIENT
string	currentspell_runestring;
float	spell_cost;
string	spell_name;
string	spell_runestring_text;
string	spell_hudstring;

float	PEF_BODYPARTICLE_PAIN;
float	PEF_BODYPARTICLE_HEAD_PAIN;
float	PEF_BODYPARTICLE_EXTREMITY_PAIN;

void InitBodyParticleEffects() =
{
	PEF_BODYPARTICLE_PAIN				= particleeffectnum("PEF_BODYPARTICLE_PAIN");
	PEF_BODYPARTICLE_HEAD_PAIN			= particleeffectnum("PEF_BODYPARTICLE_HEAD_PAIN");	
	PEF_BODYPARTICLE_EXTREMITY_PAIN		= particleeffectnum("PEF_BODYPARTICLE_EXTREMITY_PAIN");	
}

void SetBodyParticleEffects(entity p) =
{
	switch(p.variant)
	{
		case BODYPARTICLE_PAIN:
			if(p.bodyparticlelimb == 1)
				p.(particle_effects[0]) = PEF_BODYPARTICLE_HEAD_PAIN;
			else
			if(p.bodyparticlelimb == 2 || p.bodyparticlelimb == 3 || p.bodyparticlelimb == 8 || p.bodyparticlelimb == 9)
				p.(particle_effects[0]) = PEF_BODYPARTICLE_EXTREMITY_PAIN;
			else
				p.(particle_effects[0]) = PEF_BODYPARTICLE_PAIN;
		//	p.light_lev = 60;
		//	p.color = '1 0.77 0.33'*0.3;
		//	p.pflags = PFLAGS_FULLDYNAMIC | PFLAGS_NOSHADOW;	
			EffectChain_Add(p);
			break;
	}
}
#endif

void SetBonePosition(entity p, float setdefaultposition, float defpos) =
{
	local float r, newbone, boneid, escale;
	local vector org, parentorg;

	if(p.parent.entscale)
		escale = p.parent.entscale;
	else
		escale = 1;
	
	if(setdefaultposition)
	{
		if(p.bodyparticlelimb)
			defpos = p.bodyparticlelimb-1;
		else
			defpos = max(1, ceil(random()*13))-1;
		switch(defpos)
		{
			case 0:		newbone = 35;	break;	// head
			case 1:		newbone = 41;	p.parent.left_hand = p;		break;	// left hand
			case 2:		newbone = 42;	p.parent.right_hand = p;	break;	// right hand
			case 3:		newbone = 39;	break;	// left forearm
			case 4:		newbone = 40;	break;	// right forearm
			case 5:		newbone = 32;	break;	// left scapula
			case 6:		newbone = 34;	break;	// right scapula			
			case 7:		newbone = 25;	break;	// left foot
			case 8:		newbone = 26;	break;	// right foot
			case 9:		newbone = 19;	break;	// left lower leg
			case 10:	newbone = 20;	break;	// right lower leg	
			case 11:	newbone = 14;	break;	// left upper leg
			case 12:	newbone = 15;	break;	// right upper leg			
		//	case 5:		newbone = 30;	break;	// neck			
		}

		#ifdef CODE_SERVER
		parentorg = p.parent.origin;
		#endif
		
		#ifdef CODE_CLIENT
		parentorg = p.parent.realorigin;
		#endif
		
		org = gettaginfo(p.parent, newbone);
		parentorg_z += p.parent.mins_z;
		org = parentorg + (org-p.parent.origin)*escale;
		setorigin(p, org);

		
		if(p.bodyparticlelimb)
		{
			p.nextbonenum = newbone;
		//	return;
		}
//		return;
	}

/*	newbone = 0;
	
	switch(p.atbonenum)
	{
		case 35:	newbone = 30;		break;	// head to neck
		case 41:	newbone = 32;		break;	// left hand to left scapula
		case 42:	newbone = 34;		break;	// right hand to right scapula
		case 25:	newbone = 14;		break;	// left foot to left upper leg
		case 26:	newbone = 15;		break;	// right foot to right upper leg
	}
	
	if(!newbone)
	{
		switch(p.atbonenum)
		{
			case 30:	if(random() <= 0.33) newbone = 35;		boneid = 1;		break;	// neck to head;
			case 32:	if(random() <= 0.33) newbone = 41;		boneid = 2;		break;	// left scapula to left hand;
			case 34:	if(random() <= 0.33) newbone = 42;		boneid = 3;		break;	// right scapula to right hand;
			case 14:	if(random() <= 0.33) newbone = 25;		boneid = 4;		break;	// left upper leg to left foot;
			case 15:	if(random() <= 0.33) newbone = 26;		boneid = 5;		break;	// right upper leg to right foot;
		}
		
		if(!newbone)
		{
			if(boneid)
			{
				r = max(1, ceil(random()*4))-1;
				if(r >= boneid-1)
					r+=1;
			}
			else
				r = max(1, ceil(random()*5))-1;
				
			switch(r)
			{
				case 0:		newbone = 30;		break;	// neck
				case 1:		newbone = 32;		break;	// left scapula
				case 2:		newbone = 34;		break;	// right scapula
				case 3:		newbone = 14;		break;	// left upper leg
				case 4:		newbone = 15;		break;	// right upper leg
			}
		}
	}
	
	p.nextbonenum = newbone;*/
}

void BodyParticleThink(entity p) =
{
	local vector veltarg, dist, parentorg, vel, distleft, subpushvel;
	local float escale, count, fast, movespeed, f, movedist;
	
	if(!frametime)
	{
		p.velocity = '0 0 0';
		return;
	}
	
/*	if(!p.positionset)
	{
		SetBonePosition(p, TRUE, p.bodyparticlelimb);
		p.positionset = TRUE;//time+0.8;
		#ifdef CODE_SERVER	
		p.lastframeorigin = p.origin;
		p.lastorigin = p.origin;
		#endif
	}	*/

	veltarg = gettaginfo(p.parent, p.nextbonenum);	
	
	#ifdef CODE_SERVER
	parentorg = p.parent.origin;
	#endif
	
	#ifdef CODE_CLIENT
	parentorg = p.parent.realorigin;
//	parentorg_z = p.parent.normalorigin_z;
//	veltarg = parentorg + (veltarg - p.parent.origin);
//te_spark(parentorg, '0 0 100', 100); 
	#endif
	
	parentorg_z += p.parent.mins_z;
	
	if(p.parent.entscale)
		escale = p.parent.entscale;
	else
		escale = 1;	

	subpushvel = normalize(p.pushvel)*500*frametime;
	if(subpushvel*subpushvel > p.pushvel*p.pushvel)
		subpushvel = p.pushvel;
	p.pushvel = p.pushvel - subpushvel;		
	veltarg = parentorg + (veltarg-p.parent.origin)*escale;
	if(veltarg_z < parentorg_z+3)
	{
		veltarg_z = parentorg_z+3;	
		p.pushvel_z = 0;
	}

	#ifdef CODE_SERVER	
	dist = p.origin - veltarg;	
	
/*	if(p == p.parent.right_hand)
	if(dist*dist > 64*64)
		p.parent.melee_alt = TRUE;
	else
		p.parent.melee_alt = FALSE;*/

	if(p == p.parent.left_hand)
	if(dist*dist > 128*128)
		p.parent.ranged_alt = TRUE;
	else
		p.parent.ranged_alt = FALSE;	
		
/*	if(!p.bodyparticlelimb)
	{
	//	print(ftos(vlen(dist)));print("\n");
		if(dist*dist <= 4*4)
		{
			p.atbonenum = p.nextbonenum;
			SetBonePosition(p, FALSE, 0);
		//	p.bonetargofs = randomvec()*1;
			p.veltargtime = time+0.3+random()*1.2;
			veltarg = gettaginfo(p.parent, p.nextbonenum);
			veltarg = parentorg + (veltarg-parentorg)*escale;
			veltarg = veltarg+p.bonetargofs;		
		}
	}*/
	
	if(dist*dist >= 128*128 && p.pushvel == '0 0 0')
		p.movetype = MOVETYPE_NOCLIP;
	else
		p.movetype = MOVETYPE_FLY;
	#endif
	
	if(p == p.parent.right_hand || p == p.parent.left_hand)
	{
		for(count = 0; count < p.parent.numframegroups_attack_melee_short; count+=1)
		{
			f = p.parent.(framegroup_attack_melee_short[count].x);
			if(f == p.parent.frame)
			{
				fast = TRUE;
				break;
			}
		}
		
		if(!fast)
		for(count = 0; count < p.parent.numframegroups_attack_melee; count+=1)
		{
			f = p.parent.(framegroup_attack_melee[count].x);
			if(f == p.parent.frame)
			{
				fast = TRUE;
				break;
			}
		}
	}
	
	if(fast)
		movespeed = 1000;
	else
		movespeed = 200;

	distleft = veltarg-p.origin;
	movedist = movespeed*frametime;
	
	if(distleft*distleft < movedist*movedist)
		vel = distleft*(1/frametime);
	else
		vel = normalize(distleft)*movespeed;
		
	#ifdef CODE_CLIENT
	if(p.moving)
	#endif	
		p.velocity = vel + p.pushvel;
	
	#ifdef CODE_SERVER	
	
	if(p.origin != p.lastframeorigin && !p.moving)
	{
		p.moving = TRUE;
		p.SendFlags = p.SendFlags | SFL_MOVE;
	}
	else
	if(p.origin == p.lastframeorigin && p.moving)
	{
		p.moving = FALSE;
		p.SendFlags = p.SendFlags | SFL_MOVE;
	}

	p.lastframeorigin = p.lastorigin;
	p.lastorigin = p.origin;
	#endif		
}

#ifdef CODE_SERVER
void SetBodyParticlesAsNonSolid(entity e) =
{
	local entity p;

	for(p = e.list_bodyparticlechain; p; p = p.bodyparticlechain)
	{
	//	p.lastsolid = p.solid;
		p.solid = SOLID_NOT;
	}
}

void SetBodyParticlesAsSolidCorpse(entity e) =
{
	local entity p;
	
	for(p = e.list_bodyparticlechain; p; p = p.bodyparticlechain)
	//	p.solid = p.lastsolid;
		p.solid = SOLID_CORPSE;
}

float SendBodyParticle(entity viewer, float sendflags) =
{
	if(sendflags & SFL_ISNEW)
		sendflags = SFL_ISNEW | SFL_MOVE | SFL_PUSHVEL;		

	WriteByte(MSG_ENTITY, ENT_BODYPARTICLE);
	WriteByte(MSG_ENTITY, sendflags);
	
	if(sendflags & SFL_ISNEW)
	{
		WriteByte(MSG_ENTITY, self.variant);
		WriteByte(MSG_ENTITY, self.bodyparticlelimb);
		WriteEntity(MSG_ENTITY, self.parent);
		WriteCoord(MSG_ENTITY, self.origin_x);
		WriteCoord(MSG_ENTITY, self.origin_y);
		WriteCoord(MSG_ENTITY, self.origin_z);			
	}
	
	if(sendflags & SFL_MOVE)
	{
		WriteByte(MSG_ENTITY, self.moving);
	}	
	
	if(sendflags & SFL_PUSHVEL)
	{
		WriteCoord(MSG_ENTITY, self.pushvel_x);
		WriteCoord(MSG_ENTITY, self.pushvel_y);
		WriteCoord(MSG_ENTITY, self.pushvel_z);
	}
	
	return TRUE;
}
#endif

#ifdef CODE_CLIENT
void Predraw_BodyParticle() =
{
	if(self.parent)
		BodyParticleThink(self);

	if(self.homeentid)
	{
		self.drawmask = false;
		return;
	}
	
	GetAttachments();	
}

void UpdateBodyParticle() =
{
	local float sendflags;

	sendflags = ReadByte();

	if(sendflags & SFL_ISNEW)
	{
		self.drawmask = MASK_NORMAL;
		self.class = CLASS_BODYPARTICLE;
		self.variant = ReadByte();
		self.bodyparticlelimb = ReadByte();
		self.homeentid = ReadShort();	
		self.origin_x = ReadCoord();
		self.origin_y = ReadCoord();
		self.origin_z = ReadCoord();
		
		HomelessBodyParticleChain_Add(self);		
		setmodel(self, "null");
		SetBodyParticleEffects(self);	
		VelocityChain_Add(self);		
		self.predraw = Predraw_BodyParticle;
	}	

	if(sendflags & SFL_MOVE)
	{
		self.moving = ReadByte();
		if(!self.moving)
		{
			self.origin = self.origin - self.velocity*0.02;
			self.velocity = '0 0 0';
		}
	}
	
	if(sendflags & SFL_PUSHVEL)
	{
		self.pushvel_x = ReadCoord();
		self.pushvel_y = ReadCoord();
		self.pushvel_z = ReadCoord();		
	}
}
#endif

#ifdef CODE_SERVER
void SpawnBodyParticles(entity e) =
{
	local float count;
	local entity p;
	
	for(count = 0; count < e.numbodyparticles; count+=1)
	{
		p = spawn();
		p.solid = SOLID_CORPSE;
		p.movetype = MOVETYPE_FLY;
		p.fleshtype = FLESHTYPE_BONE;
		setmodel(p, ammo_grenade_model);
		setsize(p, '-2 -2 -2', '2 2 2');
		p.class = CLASS_BODYPARTICLE;
		p.variant = e.bodyparticletype;
		p.parent = e;

		if(count < 13)
			p.bodyparticlelimb = count+1;
		
		SetBonePosition(p, TRUE, p.bodyparticlelimb);
		p.lastframeorigin = p.origin;
		p.lastorigin = p.origin;
		
		ObjChain_Add(e, p);
		BodyParticleChain_Add(e, p);
		MasterBodyParticleChain_Add(p);
	//	p.clientupdateinterval = 0.05;
		p.SendEntity = SendBodyParticle;//TossedObject;
		p.SendFlags = SFL_ISNEW;

	//	VelocityChain_Add(p);
	}
}
#endif