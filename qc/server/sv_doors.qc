void StopDoor() =
{
	local vector org;

	SetDoorInfoForVariant(self.variant); 
	
	self.velocity = '0 0 0';
	self.think = world.think;
	
	if(self.entflags & EFL_ISOPENED)
	{
		makevectors(self.angles);
		if(door_numdoors == 1)
			org = self.parent.origin + v_up*door_movedist;
		else
		if(door_numdoors == 2)
			org = self.parent.origin + v_right*door_movedist*(-1+2*self.door_num);
	}
	else
		org = self.parent.origin;
		
	setorigin(self, org);
}

void Door_Use() =
{
	local float dist, count, doorcount, movetime, opened;
	local entity e;

	if(item_user.class == CLASS_PLAYER)
	if(self.entflags & EFL_ISLOCKED)
	{
		TE_CenterPrint(item_user, CPM_DOORLOCKED);
		return;
	}
	
	SetDoorInfoForVariant(self.variant); 
	
	if(self.entflags & EFL_ISOPENED)
		self.entflags = self.entflags - (self.entflags & EFL_ISOPENED);
	else
		self.entflags = self.entflags | EFL_ISOPENED;
		
//	self.parent.isopened = !self.parent.isopened;
	
	dist = vlen(self.origin - self.parent.origin);
	
	if(self.entflags & EFL_ISOPENED)
	{
		opened = TRUE;
		dist = door_movedist - dist;
	}
	
	movetime = dist/door_movespeed;
	self.ent_movetime = time+movetime;
	
	if(door_numdoors > 1)
	{
		self.linkedtoent.ent_movetime = self.ent_movetime;
		self.linkedtoent.entflags = self.entflags;
//		doorcount = 2;
	}
//	else
//		doorcount = 1;
			
	makevectors(self.angles);	
			
	for(e = self; count < door_numdoors; e = e.linkedtoent)
	{
		count+=1;
		
		if(door_numdoors == 1)
			e.velocity = v_up*door_movespeed*(-1+2*opened);
		else
		if(door_numdoors == 2)
			e.velocity = v_right*door_movespeed*(-1+2*e.door_num)*(-1+2*opened);
		e.nextthink = self.ltime + movetime;
		e.think = StopDoor;
		if(e.SendEntity)
			e.SendFlags = e.SendFlags | SFL_ENTFLAGS;
	}
	
	AlertAI_Sound(self.owner.origin+'0 0 45', 600, 128, item_user.class == CLASS_AI);
}

void Door_Blocked() =
{
	// do some damage
	Door_Use();
}

void SpawnDoor(entity e, entity tile) =
{
	local entity ldoor, rdoor;
	local float count;
	local entity parentdoor;
	
	parentdoor = e;
	
	SetDoorInfoForVariant(e.variant);
	
	for(count = 0; count < door_numdoors; count+=1)
	{
		if(count == 0)
		{
			e.savefunc = SaveDoor;
			e.SendEntity = SendObject;
			e.SendFlags = e.SendFlags | SFL_ISNEW;
		}
		else
		{
			e = spawn();
			e.entflags = parentdoor.entflags;
			e.variant = parentdoor.variant;
		}
		
		e.parent = tile;
		e.inside_tile = tile;
		e.class = CLASS_OBJ;
		e.type = OBJ_DOOR;
		e.solid = SOLID_BSP;
		e.movetype = MOVETYPE_PUSH;
		e.angles_y = tile.angles_y;	
	//	e.structural_health = 1;
		e.fleshtype = door_fleshtype;
		if(count)
		{
			ldoor = e;
			setmodel(e, door_model_secondary);
		}
		else
		{
			rdoor = e;
			setmodel(e, door_model_primary);
		}
	//	setsize(e, msize_mins, msize_maxs);			
		setorigin(e, tile.origin);
		e.usefunc = Door_Use;
		e.blocked = Door_Blocked;
		e.door_num = count;
		SetDoorPosition(e, parentdoor);
		ObjChain_Add(tile, e);	
	}
	
	if(door_numdoors > 1)
	{
		ldoor.linkedtoent = rdoor;
		rdoor.linkedtoent = ldoor;
	}
}