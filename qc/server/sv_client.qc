float SendPlayer(entity viewer, float sendflags) =
{
	local vector ofs, ang_ofs;
	local float addflag_enterworld, curvellen, nextvellen;

	if(sendflags & SFL_ENTERWORLD)
	if(viewer == self)
	if(self.initialized)
		addflag_enterworld = SFL_ENTERWORLD;
	
	sendflags = sendflags - (sendflags & SFL_ENTERWORLD);
	
	if(viewer != self)
		sendflags = sendflags - (sendflags & SFL_FRAMEGROUP_VWEP);
	
	if(sendflags & SFL_ISNEW)
	{
		sendflags = SFL_ISNEW | SFL_TRANSITION | SFL_FRAMEGROUP;// | SFL_FRAMEGROUP_VWEP;
		if(viewer == self)
			sendflags = sendflags | SFL_RUNESTRING;
	}
	
	sendflags = sendflags | addflag_enterworld;
	
	WriteByte(MSG_ENTITY, ENT_PLAYER);
	WriteShort(MSG_ENTITY, sendflags);
	
	if(sendflags & SFL_ISNEW)
	{
		WriteByte(MSG_ENTITY, viewer == self);
		WriteString(MSG_ENTITY, self.netname);
	}
	
	if((sendflags & SFL_ISNEW) || (sendflags & SFL_REFRESH))
	{
		WriteByte(MSG_ENTITY, self.weapon);
	}
	
	if(sendflags & SFL_STATE)
	{
		WriteByte(MSG_ENTITY, self.buttonchat_old);
	}	
	
	if(sendflags & SFL_TRANSITION)
	{
		WriteCoord(MSG_ENTITY, self.origin_x);
		WriteCoord(MSG_ENTITY, self.origin_y);
		WriteCoord(MSG_ENTITY, self.origin_z);
		WriteCoord(MSG_ENTITY, self.angles_x);
		WriteCoord(MSG_ENTITY, self.angles_y);
	}
	
	if(sendflags & SFL_TURN)
	{
		WriteCoord(MSG_ENTITY, self.angles_x);	
	
		if(viewer != self)
		{
			ang_ofs_x = self.angles_x - self.oldangles_x;
			if(frametime)
				ang_ofs_x = ang_ofs_x/frametime;
			WriteCoord(MSG_ENTITY, ang_ofs_x);	
		}
		
		WriteCoord(MSG_ENTITY, self.angles_y);
		
		if(viewer != self)
		{
			ang_ofs_y = self.angles_y - self.oldangles_y;
			if(frametime)
				ang_ofs_y = ang_ofs_y/frametime;
			WriteCoord(MSG_ENTITY, ang_ofs_y);	
		}
	}
	
	if(sendflags & SFL_MOVE)
	{
	//	ofs = self.lastorigin - self.lastframeorigin;

	//	if(frametime)
	//		ofs = ofs*(1/frametime);
			
	/*	if(viewer != self)
		{
		WriteCoord(MSG_ENTITY, self.origin_x);
		WriteCoord(MSG_ENTITY, self.origin_y);
		WriteCoord(MSG_ENTITY, self.origin_z);
	//	if(viewer != self)
	//	{
			WriteCoord(MSG_ENTITY, ofs_x);
			WriteCoord(MSG_ENTITY, ofs_y);
			WriteCoord(MSG_ENTITY, ofs_z);*/
	//	}
	//	}
	//	if(self == viewer)
	//	{
		//	WriteCoord(MSG_ENTITY, self.velocity_x);
		//	WriteCoord(MSG_ENTITY, self.velocity_y);
		//	WriteCoord(MSG_ENTITY, self.velocity_z);		
	//	print(ftos(frametime));print("\n");
		//	if(!(sendflags & SFL_ISNEW))
		//	WriteLong(MSG_ENTITY, frametime*1000000);
	//			print("sv_currentorg: ");print(vtos(self.lastorigin));print("\n");
	//		if((sendflags & SFL_ISNEW) || (sendflags & SFL_MOVESTART))
	//		{
				WriteCoord(MSG_ENTITY, self.lastorigin_x);
				WriteCoord(MSG_ENTITY, self.lastorigin_y);
				WriteCoord(MSG_ENTITY, self.lastorigin_z);
		//	}
	//		print("sv_prevorg: ");print(vtos(self.lastframeorigin));print("\n");
		//	if(sendflags & SFL_ISNEW)
		//	{
				WriteCoord(MSG_ENTITY, self.lastorigin_x-self.lastframeorigin_x);
				WriteCoord(MSG_ENTITY, self.lastorigin_y-self.lastframeorigin_y);
				WriteCoord(MSG_ENTITY, self.lastorigin_z-self.lastframeorigin_z);
	//		}
			
	//		print("sv_nextofs: ");print(vtos(self.origin-self.lastorigin));print("\n");
			WriteCoord(MSG_ENTITY, self.origin_x-self.lastorigin_x);
			WriteCoord(MSG_ENTITY, self.origin_y-self.lastorigin_y);
			WriteCoord(MSG_ENTITY, self.origin_z-self.lastorigin_z);	

			curvellen = vlen(self.lastorigin-self.lastframeorigin)*(1/lastframetime);
			nextvellen = vlen(self.origin-self.lastorigin)*(1/frametime);
			
			WriteLong(MSG_ENTITY, curvellen*100);
			WriteLong(MSG_ENTITY, nextvellen*100);
	//	}
	}
	
	if(sendflags & SFL_FRAMEGROUP)
	{
		WriteByte(MSG_ENTITY, self.frame);
		WriteByte(MSG_ENTITY, self.finalframe);	
		WriteByte(MSG_ENTITY, self.loopframes);
	}
	
//	if(sendflags & SFL_FRAMEGROUP_UPPER)
//		WriteByte(MSG_ENTITY, self.bonegroup1_frame);
		
	if(sendflags & SFL_FRAMEGROUP_VWEP)
	{
		WriteCoord(MSG_ENTITY, self.v_angle_x);
	//	WriteByte(MSG_ENTITY, self.isfiring);
//		WriteByte(MSG_ENTITY, self.vwepent.beginframe);
//		WriteByte(MSG_ENTITY, self.vwepent.finalframe);
	}

	if(viewer == self)	
	if(sendflags & SFL_RUNESTRING)	
		WriteString(MSG_ENTITY, self.spell_runestring);
		
	return TRUE;
}

void SaveClient() =
{
	local string s;
	local entity e;

//	s = "cl_cmd savecharacter";
	
	s = strcat(" HEALTH ", ftos(self.health), " ", ftos(self.max_health));
	s = strcat(s, " MANA ", ftos(self.mana), " ", ftos(self.max_mana));
	
	s = strcat(s,  " RUNES ", ftos(self.spellrunes_control), " ");
	s = strcat(s, ftos(self.spellrunes_fork), " ", ftos(self.spellrunes_element));
	
	for(e = self.list_inventorychain; e; e = e.inventorychain)
	{
		if(e.type)
		{
			s = strcat(s, " ITEM ", ftos(e.slot_number));
			s = strcat(s, " ", ftos(e.type));
			s = strcat(s, " ", ftos(e.variant));
			s = strcat(s, " ", ftos(e. stack));
		}
	}
	
	for(e = self.list_spellbookchain; e; e = e.spellbookchain)
	{
		if(e.spellbookid)
		{
			s = strcat(s, " SB ", ftos(e.slot_number));
			s = strcat(s, " ", ftos(e.spellbookid));
			s = strcat(s, " \"", e.spell_runestring, "\"");
		}
	}	
	
	for(e = self.list_quickbarchain; e; e = e.quickbarchain)
	{
		if(e.qbclass)
		{
			s = strcat(s, " QB ", ftos(e.slot_number));
			s = strcat(s, " ", ftos(e.qbclass));
			
			if(e.qbclass == CLASS_ITEM)
			{
				s = strcat(s, " ", ftos(e.type));
				s = strcat(s, " ", ftos(e.variant));
			}
			else
			if(e.qbclass == CLASS_SPELL)
				s = strcat(s, " ", ftos(e.spellbookid));
		}
	}	
	
//	s = strcat(s, "\n");
//	localcmd(s);

	if(self.exitgame)
		s = strcat(s, " EXITGAME");
	else
	if(self.leavingworld)
		s = strcat(s, " LEAVEWORLD");

	msg_entity = self;
	WriteByte(MSG_ONE, SVC_TEMPENTITY);
	WriteByte(MSG_ONE, TE_SAVECHARACTER);
	WriteString(MSG_ONE, s);
}

void LeaveWorld() =
{
	self.leavingworld = TRUE;
	SaveClient();
}

void ExitGame() =
{
	self.exitgame = TRUE;
	SaveClient();
}

void GetPlayInfoFromClient(entity e) =
{
//	localcmd("cl_cmd getplayerinfo\n");
	
	msg_entity = self;
	WriteByte(MSG_ONE, SVC_TEMPENTITY);
	WriteByte(MSG_ONE, TE_GETPLAYERINFO);
}

void ClientKill() = {}
	
void ClientConnect() =
{
	local string s;

	PlayerChain_Add(self);
	InitializeInventory();
	
	// temporary spell book
/*	s = strcat(ftos(RUNETYPE_CONTROL), " ", ftos(RUNE_CTRL_THROW), " ");
	s = strcat(s, ftos(RUNETYPE_ELEMENT), " ", ftos(RUNE_ELEMENT_FIRE));
	AddSpellToSpellBook(self, s);

	s = strcat(ftos(RUNETYPE_CONTROL), " ", ftos(RUNE_CTRL_FLY), " ");
	s = strcat(s, ftos(RUNETYPE_ELEMENT), " ", ftos(RUNE_ELEMENT_FIRE));
	AddSpellToSpellBook(self, s);

	s = strcat(ftos(RUNETYPE_CONTROL), " ", ftos(RUNE_CTRL_GUIDE), " ");
	s = strcat(s, ftos(RUNETYPE_ELEMENT), " ", ftos(RUNE_ELEMENT_FIRE));
	AddSpellToSpellBook(self, s);

	s = strcat(ftos(RUNETYPE_CONTROL), " ", ftos(RUNE_CTRL_DIRECT), " ");
	s = strcat(s, ftos(RUNETYPE_ELEMENT), " ", ftos(RUNE_ELEMENT_FIRE));
	AddSpellToSpellBook(self, s);	*/
	
	GetPlayInfoFromClient(self);
}
	
void ClientDisconnect() =
{
	local entity eobj, nexte;

//	SaveClient();
	
	HandleChunks(self.chunkgrouploc, FALSE);
	PlayerChain_Remove(self);		
	VelocityChain_Remove(self);
	
	for(eobj = self.list_objchain; eobj; eobj = nexte)
	{
		nexte = eobj.objchain;
		Remove(eobj);
	}
	
	for(eobj = self.list_inventorychain; eobj; eobj = nexte)
	{
		nexte = eobj.inventorychain;
		Remove(eobj);
	}

	for(eobj = self.list_quickbarchain; eobj; eobj = nexte)
	{
		nexte = eobj.quickbarchain;
		Remove(eobj);
	}	
	
	if(list_playerchain == world)
		SaveWorldInfo();
	
//	self.netname = freezone(self.netname);
}
	
void Interact() =
{
	local vector source;
	
	if(self.caninteracttime)
	if(time >= self.caninteracttime)
	{
		self.caninteract = TRUE;
		self.caninteracttime = 0;
	}
	else
		return;

	if(time >= self.alert_time || self.impulse == 100)
	{
		makevectors(self.v_angle);
		source = self.origin + self.view_ofs;
	//	self.dphitcontentsmask = DPCONTENTS_SOLID;
		traceline(source, source + v_forward*96, SOLID_BSP, self);
	//	self.dphitcontentsmask = FALSE;
		
		self.reticleflags = FALSE;
		self.worlditem_type = 0;
		self.worlditem_variant = 0;
		self.worlditem_stack = 0;	

		if(self.caninteract)
		if(IsAssignedFunction(trace_ent.usefunc))
		if(trace_ent.class == CLASS_ITEM)
		{
			if(self.worlditem != trace_ent)
				self.worlditem_time = time;

			self.worlditem = trace_ent;
			self.reticleflags = self.reticleflags | RETFL_GRAB;
			self.worlditem_type = trace_ent.type;
			self.worlditem_variant = trace_ent.variant;
			self.worlditem_stack = trace_ent.stack;
		}
		else
			self.reticleflags = self.reticleflags | RETFL_USE;
			
		if(time >= self.alert_time)
			self.alert_time = time+0.05;
	}
	
	if(self.caninteract)
	if(self.impulse == 100)
	if(IsAssignedFunction(trace_ent.usefunc))
	{
		item_user = self;
		Func_oself(trace_ent, trace_ent.usefunc);
		item_user = world;
	//	self.caninteract = FALSE;
	}
}	

float InContainer(entity e) =
{
	local float heightdiff;

	if(!e.groundentity)
		return FALSE;
	if(!e.groundentity.iscontainer)
		return FALSE;
	if(!e.groundentity.hingeent)
		return FALSE;
	if(e.groundentity.entflags & EFL_ISOPENED)
		return FALSE;
		
	heightdiff = (e.origin_z+e.maxs_z)-e.groundentity.hingeent.origin_z;
	if(heightdiff >= e.groundentity.liddiffofs)
		return FALSE;
		
	return TRUE;
}

void GrabAll() =
{
	local entity e;
	local vector diff;
	local float rad;
	
	rad = 96;
	for(e = findradius(self.origin+self.view_ofs, rad); e; e = e.chain)
	{
		diff = e.origin - (self.origin+self.view_ofs);
		if(diff*diff <= rad*rad)
		if(e.class == CLASS_ITEM)
		if(e.usefunc)
		if(!InContainer(e))
		{
			item_user = self;
			Func_oself(e, e.usefunc);
			item_user = world;
		}			
	}
}

void SetSpell(string runestring) =
{
	if(self.spell_intensity)
		return;

	self.spell_runestring = zonecpy(self.spell_runestring, runestring);
	self.spell_cost = GetSpellCost(self.spell_runestring);
	self.SendFlags = self.SendFlags | SFL_RUNESTRING;
//	self.spell_control = spellcontrol;
//	self.spell_elements = spellelements;
}
	
void Player_Melee(float attacknum) =
{
	if(attacknum == 2)
		SetDamagePoint(self.weaponent, "tag_blade_tip", "", 20, 0, 15, 16/30, 23/30);
	else
	if(attacknum == 3)
		SetDamagePoint(self.weaponent, "tag_blade_tip", "", 20, 0, 15, 12/30, 20/30);	
		
//	Event(self, EVENT_MELEE_ATTACK);
}	

void UpdatePlayerVWep() =
{
	local float dmgindex, weapontraces, count, disttotracestart, pushback, longestpushback, len, shortestlendown;
	local vector org, ang, dmgpos, dmgpos_base, pos_start, pos_end, pushplane;

//	skel_build(self.vwepent.skeletonindex, self.vwepent, self.vwepent.modelindex, 0, 1, 100000);	
//	skel_build(self.weaponent.skeletonindex, self.weaponent, self.weaponent.modelindex, 0, 1, 100000);	
	
	if(time >= self.weaponframe_time && time >= self.vwepupdatetime)
	{
		shortestlendown = -1;
		
		dmgindex = gettagindex(self.weaponent, "tag_blade_tip");
		dmgpos = gettaginfo(self.weaponent, dmgindex)-self.vwepofs;
		dmgpos_base = gettaginfo(self.weaponent.tag_entity, self.weaponent.tag_index)-self.vwepofs;
	//	dmgpos += normalize(dmgpos - dmgpos_base)*4;
		dmgpos_base += normalize(dmgpos_base-dmgpos)*6;
		weapontraces = floor(vlen(dmgpos-dmgpos_base)/4);
		dmgpos_base = dmgpos + normalize(dmgpos_base-dmgpos)*weapontraces*4;	
		
		for(count = 1; count <= weapontraces; count+=1)
		{
			pos_end = dmgpos_base + (dmgpos - dmgpos_base)*(count/weapontraces);
			pos_start = (self.origin+self.view_ofs);

		//	pos_end += ((self.origin+self.view_ofs) - self.vwepent.origin);
			pos_end += normalize(pos_end-pos_start)*15;

			traceline(pos_start, pos_end, 0, self);
		//	te_spark(trace_endpos, '0 0 100', 10);
			if(trace_ent)
		//	if(trace_ent.health <= 0)
			{
				pushback = (1-trace_fraction)*vlen(pos_end-pos_start);
				if(trace_ent.health > 0)
					pushback = pushback*0.5;
				if(pushback > longestpushback)
				{
					longestpushback = pushback;
					pushplane = pos_start - pos_end;
				}
			}
		//	else
		//		continue;
			
	/*		pos_start = trace_endpos;//+normalize(pos_start-pos_end)*6;
			traceline(pos_start, pos_start+'0 0 -100', 0, self);

			if(trace_fraction < 1)
				len = vlen(trace_endpos-pos_start);
			else
				len = 100;

			if(shortestlendown == -1 || len < shortestlendown)
				shortestlendown = len;*/
		}
		
	//	makevectors(self.v_angle);
	//	traceline(org, org+v_forward*1000, SOLID_BSP, self);
	//	traceline(trace_endpos, trace_endpos+'0 0 -100', SOLID_BSP, self);
	//	te_spark(trace_endpos, '0 0 100', 100);
		if(longestpushback)
		{
			pushplane_z = 0;
			ang = vectoangles(pushplane);
			ang_x = self.v_angle_x*-1;
			makevectors(ang);
			self.vwepofs = v_forward*longestpushback;//+'0 0 -1'*min(26, longestpushback*0.5);//, shortestlendown+2000);
			
			for(count = 1; count <= weapontraces; count+=1)
			{
				pos_start = dmgpos_base + (dmgpos - dmgpos_base)*(count/weapontraces);
				pos_start_x += self.vwepofs_x;
				pos_start_y += self.vwepofs_y;
				traceline(pos_start, pos_start+'0 0 -26', 0, self);

				if(trace_fraction < 1)
					len = vlen(trace_endpos-pos_start);
				else
					len = 26;

				if(shortestlendown == -1 || len < shortestlendown)
					shortestlendown = len;
			}		

			self.vwepofs_z += min(26, longestpushback*0.5, shortestlendown)*-1;

			
		}
		else
			self.vwepofs = '0 0 0';
	}
	else
		self.vwepofs = '0 0 0';
		
	org = self.origin+self.view_ofs+self.vwepofs;	
	setorigin(self.vwepent, org);	
	ang = self.v_angle;
	ang_x = ang_x*-1;
	self.vwepent.angles = ang;
}
	
.float	stepresettime;
.float	nextsteptime;
.float	laststepsoundtime;
.float	stepnum;	
void PlayerFootstepSounds() =
{
	local float floortype, stepspeed, vellen;
	local string soundname;

	if(self.flags & FL_ONGROUND)
	if(self.movement_x || self.movement_y)	
	{	
		vellen = vlen(self.velocity);
//		stepspeed = 0.45*(240/vellen);
		stepspeed = 0.45 + 0.45*((240/vellen)-1)*0.5;

		if(time >= self.laststepsoundtime+stepspeed)	
		{		
			tracebox(self.origin+'0 0 1', self.mins, self.maxs, self.origin+'0 0 -1', FALSE, self);//*self.mins_z+'0 0 -1', FALSE, self);

		//	print(trace_dphittexturename);print("\n");
			
			switch(trace_dphittexturename)
			{
				case "textures/q1/grave01_1":					floortype = 1;	break;
			}
			
			if(random() > 0.1)
				self.stepnum = !self.stepnum;
			
			switch(floortype)
			{
				case 0:	if(self.stepnum == 0) soundname = player_footstep_stone1_sound;	else soundname = player_footstep_stone2_sound;	break;
				case 1:	if(self.stepnum == 0) soundname = player_footstep_dirt1_sound;	else soundname = player_footstep_dirt2_sound;	break;
			}
			
			pointsound(self.origin, soundname, 0.8, ATTN_NORM);
			self.laststepsoundtime = time;
			AlertAI_Sound(self.origin, 500, 0, FALSE);
		}
	}
}	
	
void ButtonChat() =
{
	local float buttonchat_new;

	if(self.buttonchat || self.menus_opened)
		buttonchat_new = TRUE;
	else
		buttonchat_new = FALSE;

	if((buttonchat_new && !self.buttonchat_old)
	|| (!buttonchat_new && self.buttonchat_old))
		self.SendFlags = self.SendFlags | SFL_STATE;	

	self.buttonchat_old = buttonchat_new;
}	
	
void SetSpellForQuickBarSlot(float sbspellbookid) =
{
	local entity e;
	
	for(e = self.list_spellbookchain; e; e = e.spellbookchain)
	{
		if(e.spellbookid == sbspellbookid)
		{
			SetSpell(e.spell_runestring);
			break;
		}
	}
}

void ActivateQuickBarSlot(float slotnum) =
{
	local entity e;
	
	for(e = self.list_quickbarchain; e; e = e.quickbarchain)
	{
		if(e.slot_number == slotnum)
		{
			if(e.qbclass == CLASS_ITEM)
				UseItemFromInventory(e.type, e.variant, 0);
			else
			if(e.qbclass == CLASS_SPELL)
				SetSpellForQuickBarSlot(e.spellbookid);	
			break;
		}
	}
}	
	
void PrintTileInfo() =
{
	local entity e;
	
	for(e = findradius(self.origin, 128); e; e = e.chain)
	{
		if(e.class == CLASS_ROOM)
			eprint(e);
	}
}
	
void PlayerPreThink() =
{
	local float wepframerate, r, attackframe, spell_mana_cost, actual_mana_used, available_intensity, increase_intensity, regenrate_health, regenrate_mana, lastintensityfloor, newintensityfloor, dist, ismeleeattack, resetanim;
	local vector org, ang, externalframe;

	if(!self.initialized)
	if(self.playerinfo_initialized)
	if(world_initialized)
		InitializePlayerChunks();
	
	if(!self.initialized)
	{
		self.impulse = 0;
		return;
	}
	
	if(!self.savetime)
		self.savetime = time+60;
	
	if(time >= self.savetime)
	{
		self.savetime = time+60;
		SaveClient();
	}
	
	ButtonChat();
	
//	UpdatePlayerVWep();
//	ManageDamagePointsForEnt(self);
	
	regenrate_health = 0.5;
	regenrate_mana = 0.5;
		
//	if(self.impulse == 254)	{	print(ftos(self.angles_y));print("\n");	}
		
//print(ftos(self.origin_z+self.view_ofs_z));print(" PLAYER VIEW\n");
		
/*	ang = self.v_angle - self.v_angle_old;

	
	
	ang = self.v_angle_old
	
	self.v_angle = self.v_angle_old = ang;*/
	

	ManageChunksForPlayer();
	
/*	if(self.impulse == 1)
	{
		if(self.lefthand)
			RemoveTorchFromLeftHand();
		else
			SpawnTorchInLeftHand();
	}*/

	
	// WEAPONS

	if(self.respawntime)
	{
		if(self.respawntime > time)
			centerprint(self, strcat("Can respawn in ", ftos(floor(self.respawntime-time)), " seconds."));
		else
		{
			if(self.health <= 0)
				centerprint(self, "Attack to respawn.");
				
			if(self.button0)
			{
				if(self.respawntime != -1)
				{
				//	self.blur_healthblurdecreasetime = 20;
				//	self.blur_healthblurdecreasetime_time = time+20;
					self.blurintensity_start = 4;
					self.blurtime = time+3;
					self.blurtime_start = time;
					SpawnPlayer();
					self.health = self.max_health*0.5;
					self.mana = self.max_mana*0.5;
					self.respawntime = -1;
					self.blur_death_time = time;
				}
			}
			else
			if(self.respawntime == -1)
				self.respawntime = 0;
		}
		
		self.impulse = 0;
		return;
	}
	
	if(self.impulse == 254)
		PrintTileInfo();
	
	if(self.impulse == 255)
		SaveClient();
	
/*	if(self.impulse == 255)
	{
		local string s;
		local float count;
		for(count = 1; count < 90; count+=1)
		{
			print(ftos(count));
			print(": ");
			print(skel_get_bonename(self.skeletonindex, count));
			print("\n");
		}
	
	}*/
	
	if(self.health > 0)
	{
		if(time >= self.blur_death_time+10)
			self.blur_death_time = 0;
	
		PlayerFootstepSounds();
		self.health = min(self.max_health, self.health+regenrate_health*frametime);
	

	/*	if(time >= self.idletime)
		if(self.vwepent.frame > 1)
		{
			self.vwepent.frame -= 2;
			self.vwepframe = self.vwepent.frame;
			self.vwepent.frame1time = time;
			UpdateFrameGroup2(self, -1, self.framegroup_idle_sword, TRUE, TRUE, FALSE, FALSE);
		}		*/

		FireWeapons();

/*		
	//	if(self.weaponframe_time < time)
	//	{
			if(self.impulse == 13)
				ItemUse_Bomb();
			else
			if(self.impulse == 1)
				ItemUse_Potion_Health(self);
			else
			if(self.impulse == 2)
				ItemUse_Potion_Mana(self);
	//	}
		
		if(self.impulse == 3)
			SetSpell(strcat(RUNE_CTRL_THROW, RUNE_ELEMENT_FIRE));
		else
		if(self.impulse == 4)
			SetSpell(strcat(RUNE_CTRL_FLY, RUNE_ELEMENT_FIRE));	
		else
		if(self.impulse == 5)
			SetSpell(strcat(RUNE_CTRL_GUIDE, RUNE_ELEMENT_FIRE));	
		else
		if(self.impulse == 6)
			SetSpell(strcat(RUNE_CTRL_DIRECT, RUNE_ELEMENT_FIRE));	
		else
		if(self.impulse == 7)
			SetSpell(strcat(RUNE_CTRL_THROW, RUNE_ELEMENT_WATER, RUNE_ELEMENT_WIND));
		else
		if(self.impulse == 8)
			SetSpell(strcat(RUNE_CTRL_FLY, RUNE_ELEMENT_WATER, RUNE_ELEMENT_WIND));	
		else
		if(self.impulse == 9)
			SetSpell(strcat(RUNE_CTRL_GUIDE, RUNE_ELEMENT_WATER, RUNE_ELEMENT_WIND));	
		else
		if(self.impulse == 10)
			SetSpell(strcat(RUNE_CTRL_DIRECT, RUNE_ELEMENT_WATER, RUNE_ELEMENT_WIND));			
		*/

		if(self.impulse >= 1)
		if(self.impulse <= 10)
			ActivateQuickBarSlot(self.impulse-1);
		
		if(self.spell_cost)	
		{
			if(self.button3)
			{
				if(self.spell_intensity || self.mana >= self.spell_cost*SPELLCOSTPERSECOND)
				{
					if(!self.playingcastsound)
					{
						self.playingcastsound = TRUE;
						sound(self, 5, spell_charge_sound, 1, ATTN_NORM);
						AlertAI_Sound(self.origin+self.view_ofs, 600, 0, FALSE);
					}
				
					spell_mana_cost = self.spell_cost*SPELLCOSTPERSECOND*frametime;
					available_intensity = 15 - self.spell_intensity;
					available_intensity = min(1, available_intensity/(INTENSITYINCREASEPERSECOND*frametime));
					actual_mana_used = min(self.mana, spell_mana_cost*available_intensity);
					increase_intensity = (actual_mana_used/spell_mana_cost)*INTENSITYINCREASEPERSECOND*frametime;
					self.spell_intensity = min(15, self.spell_intensity+increase_intensity);
					self.mana = max(0, self.mana - actual_mana_used);
				}
			}
			else
			if(self.spell_intensity)
			{
				self.playingcastsound = FALSE;
				sound(self, 5, "sound/null.wav", 0, ATTN_NONE);
			
			//	AlertAI_AttackBegin(5000);
				CastSpellFromRuneString(self, self, world, self.spell_runestring, self.spell_intensity);
	//			CastSpell(self, "", 0,  self.spell_control, self.spell_elements, self.spell_intensity);
				self.spell_intensity = 0;
				AlertAI_Sound(self.origin+self.view_ofs, 600, 0, FALSE);
			}
			
			if(!self.spell_intensity)
				self.mana = min(self.max_mana, self.mana+regenrate_mana*frametime);
		}
		
		// END WEAPONS
		
	//	if(self.flags & FL_ONGROUND)
	//		self.movetype = MOVETYPE_WALK;
		
		if(self.button2)
		{
			if(self.flags & FL_JUMPRELEASED)
			{
				sound(self, CHAN_VOICE, player_jump_sound, 1, ATTN_NORM);
				self.velocity_z += 270;
				self.flags = self.flags - (self.flags & FL_JUMPRELEASED);
			}
		}
		else
		if(self.flags & FL_ONGROUND)
			self.flags = self.flags | FL_JUMPRELEASED;
			
	//	if(self.impulse == 100)
			Interact();
	//	else
		if(self.impulse == 102)
			GrabAll();
	}
	
	self.impulse = 0;
	
	
	if((self.spell_intensity  || self.weaponent.hasdmgpoints) && time >= self.combat_alerttime)
	{
		if(self.spell_intensity)
			dist = 5000;
		else
		{
			dist = 128;
			ismeleeattack = TRUE;
		}
		
		AlertAI_AttackBegin(dist, ismeleeattack);
		self.combat_alerttime = time+0.5;
	}
	
	
	if(time < self.animend_time || self.health <= 0)
		return;

	if(self.movement == '0 0 0' && (time >= self.playerruntime))
	//	UpdateFrameGroup2(self, self.framegroup_idle_sword, -1, TRUE, FALSE, FALSE, FALSE);
		SetAnimation(self, self.framegroup_idle_sword_x, self.framegroup_idle_sword_y, TRUE, FALSE);
	else
	{
		if(self.movement != '0 0 0')
			self.playerruntime = time+0.25;
		
	/*	if(self.button4 && time < self.playerruntime-0.125)
			UpdateFrameGroup2(self, self.framegroup_move_run, -1, TRUE, FALSE, FALSE, FALSE);
		else
			UpdateFrameGroup2(self, self.framegroup_move_default, -1, TRUE, FALSE, FALSE, FALSE);*/
			
		SetAnimation(self, self.framegroup_move_run_x, self.framegroup_move_run_y, TRUE, FALSE);
	}
}
	
void PlayerPostThink() = {}
	
void info_player_start()        = {}
void info_player_start2()       = {}
void info_player_deathmatch()   = {}
void info_player_coop()         = {}
	
void SpawnPlayer() =
{
	local vector ang, r_vec;
	local entity sword;
	local float tagindex;
	
//	if(!self.initialized)
//		return;

	self.health = self.max_health;
	self.mana = self.max_mana;
	
	setmodel(self, player_model);
	setsize(self, VEC_HULL_MIN, VEC_HULL_MAX);//'-12 -12 0', '12 12 70');
	self.roundbboxwidthofs = -2;
	
//	self.skeletonindex = skel_create(self.modelindex);
//	self.skeleton_numbones = skel_get_numbones(self.skeletonindex);
	
	self.movetype = MOVETYPE_WALK;
	r_vec = randomvec();
	r_vec_z = 0;
	r_vec = normalize(r_vec)*150;
	setorigin(self, dungeon_start+r_vec+'0 0 16'+'0 0 1'*VEC_HULL_MIN_z*-1);
	ang = vectoangles(dungeon_start-self.origin);
	self.angles = '0 0 0';
	self.angles_y = ang_y;
	self.fixangle = TRUE;
	self.SendFlags = self.SendFlags | SFL_TRANSITION;
	self.lastframeorigin = self.origin;
	self.lastorigin = self.origin;
	
	self.solid = SOLID_SLIDEBOX;
	
//	self.view_ofs = '0 0 22';
	self.velocity = '0 0 0';
	
	if(!self.vwepent)
	{
		self.vwepupdatetime = time+2;
		self.vwepent = spawn();
		self.vwepent.class = CLASS_WEAPON;
	//	setmodel(self.vwepent, player_vwep_arms_model);
	//	setsize(self.vwepent, '0 0 0', '0 0 0');
	//	self.vwepent.skeletonindex = skel_create(self.vwepent.modelindex);
	//	setattachment(self.vwepent, self, "");
	//	self.vwepent.frame = 0;
	//	self.vwepent.frame1time = time;
	//	skel_build(self.vwepent.skeletonindex, self.vwepent, self.vwepent.modelindex, 0, 1, 100000);	
		ObjChain_Add(self, self.vwepent);
		
/*		self.weaponent = spawn();
		self.weaponent.class = CLASS_WEAPON;
		self.weaponent.weaponclass = WEAPON_SWORD;
		self.weaponent.parent = self;
	//	setmodel(self.weaponent, weapon_vwep_short_sword_model);
	//	self.weaponent.skeletonindex = skel_create(self.weaponent.modelindex);
		
	//	tagindex = gettagindex(self.vwepent, "sword_socket");
	//	setattachment(self.weaponent, self.vwepent, "sword_socket");
		self.weaponent.angles_x = -90;
		self.weaponent.eventfunc = Sword_Event;

		self.vwepent.frame = 0;
		self.vwepent.frame1time = time;
	//	skel_build(self.weaponent.skeletonindex, self.weaponent, self.weaponent.modelindex, 0, 1, 100000);	
		ObjChain_Add(self, self.weaponent);*/
	}
	
//	UpdateFrameGroup2(self, self.framegroup_idle_sword, self.framegroup_idle_sword, TRUE, TRUE, FALSE, FALSE);
	SetAnimation(self, self.framegroup_idle_sword_x, self.framegroup_idle_sword_y, TRUE, TRUE);
	VelocityChain_Add(self);
}	
	
void PutClientInServer() =
{
//	stuffcmd(self, "fog 0.8 0 0 0 1 1300\n");
//	stuffcmd(self, "fog 0.3 0.1 0.11 0.17 1 1000\n");
}

void SetInitialPlayerStats() =
{
	self.fleshtype = FLESHTYPE_BONE;
	self.caninteract = TRUE;
	// temporary inventory	
//	self.inventory_bombs = 5;		
//	self.spell_structural_damage = 9;
//	self.melee_structural_damage = 1;
	// initial spell selection
	
//	SetSpell(strcat(RUNE_CTRL_THROW, RUNE_ELEMENT_FIRE));
	
	SetPlayerInfo();
	
	self.SendEntity = SendPlayer;	
}