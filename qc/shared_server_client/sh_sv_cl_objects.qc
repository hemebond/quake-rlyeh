float	OBJ_DOOR							= 1;
float	OBJ_DOOR_WOOD						= 1;
float	OBJ_DOOR_METAL_GRATE			= 2;

float OBJ_CHEST							= 2;
float	OBJ_CHEST_SMALL					= 1;
float	OBJ_CHEST_LARGE					= 2;

float	NUMDOORTYPES		= 2;

float	CHEST_LIDSPEED = 132;

float	door_numdoors;
float	door_fleshtype;
float	door_movedist;
string	door_model_primary;
string	door_model_secondary;

void SetDoorInfoForVariant(float doorvar) =
{
	switch(doorvar)
	{
		case OBJ_DOOR_WOOD:			door_numdoors = 2;	door_fleshtype = FLESHTYPE_WOOD;	door_movedist = 60;	door_model_primary = "";	door_model_secondary = "";	break;
		case OBJ_DOOR_METAL_GRATE:	door_numdoors = 1;	door_fleshtype = FLESHTYPE_METAL;	door_movedist = 130;	door_model_primary = "";		break;
	}
}

void SetDoorPosition(entity door, entity parentdoor) =
{	
	local vector org;
	local float opened, distleft;
	
	SetDoorInfoForVariant(door.variant);
	
	if(parentdoor.entflags & EFL_ISOPENED)
		opened = TRUE;
	
	#ifdef CODE_CLIENT	
	if(time < parentdoor.ent_movetime)
		distleft = (parentdoor.ent_movetime-time)*door_movespeed;		
	#endif
		
	makevectors(parentdoor.parent.angles);
	
	if(opened)
	{
		if(door_numdoors == 1)
			org = parentdoor.parent.origin + v_up*door_movedist;
		else
		if(door_numdoors == 2)
			org = parentdoor.parent.origin + v_right*door_movedist*(-1+2*door.door_num);
	}
	else
		org = parentdoor.parent.origin;

	#ifdef CODE_CLIENT	
	if(distleft)
	{
		if(door_numdoors == 1)
			org = org + v_up*distleft*(-1+2*opened);
		else
		if(door_numdoors == 2)
			org = org + v_right*distleft*(1-2*door.door_num)*(-1+2*opened);
	}
	#endif
	
	setorigin(door, org);

	#ifdef CODE_CLIENT	
	if(door == parentdoor)
	if(distleft)
		Door_Move();
	#endif		
}

void SetHingePosition(entity hinge) =
{
	local vector org, ang;
	local float opened, distleft;
	
	if(self.entflags & EFL_ISOPENED)
		opened = TRUE;
	
	#ifdef CODE_CLIENT
	if(time < self.ent_movetime)
		distleft = (self.ent_movetime-time)*CHEST_LIDSPEED;		
	#endif
	
	if(opened)
		ang_x = 135;

	#ifdef CODE_CLIENT	
	if(distleft)
		ang_x = ang_x + CHEST_LIDSPEED*distleft*(-1+2*opened);
	#endif

	hinge.angles_x = ang_x;

	#ifdef CODE_CLIENT
	if(distleft)
		Hinge_Move();
	#endif
}

void SpawnChestLid(string lidmodel) =
{
	local entity e;
	local float tagindex;
	local vector org;
	
	if(self.hingeent)
		return;
	
	e = spawn();
	e.class = CLASS_HINGE;
	setmodel(e, lidmodel);
	e.solid = SOLID_BSP;
	e.movetype = MOVETYPE_PUSH;

	tagindex = gettagindex(self, "tag_lid");
	org = gettaginfo(self, tagindex);
	
//	#ifdef CODE_SERVER
//	makevectors(self.angles);
//	org += '0 0 20'+v_forward*-10;
//	#endif
	
	setorigin(e, org);
	e.angles_y = self.angles_y;
	ObjChain_Add(self, e);
	self.hingeent = e;
	e.parent = self;
	
//	#ifdef CODE_CLIENT
		SetHingePosition(e);
//	#endif

	#ifdef CODE_SERVER
//	e.inside_tile = self.inside_tile;	
	e.fleshtype = self.fleshtype;
	
	if(!(self.entflags & EFL_ISOPENED))	
	{
		e.touch = Lid_Touch;
		e.blocked = Lid_Blocked;
		e.usefunc = UseParent;
	}
	#endif
}

string	obj_chest_small_model = "mdl/items/bag.mdl";
//string	obj_chest_small_lid_model = "models/objects/chests/chest1_lid.iqm";
void Precache_Assets_Chest_Small() =	{	precache_model(obj_chest_small_model);	/*precache_model(obj_chest_small_lid_model);	*/}

void Obj_Spawn_Chest_Small() =
{
	self.type = OBJ_CHEST;
	self.variant = OBJ_CHEST_SMALL;
	setmodel(self, obj_chest_small_model);
	self.scale = 1.5;
//	self.framegroup_close = 1;
//	self.closetime = frameduration(self.modelindex, self.framegroup_close);
//	self.framegroup_closed = 0;
//	self.framegroup_open = 3;
	self.opentime = 135/CHEST_LIDSPEED;//0.3;//frameduration(self.modelindex, self.framegroup_open);	
//	self.framegroup_opened = 2;	
	

	
	#ifdef CODE_SERVER
	self.fleshtype = FLESHTYPE_WOOD;
	self.iscontainer = TRUE;
	self.liddiffofs = 3;
	self.inventoryspawntime = 0.35;
	if(!(self.entflags & EFL_ISOPENED))	
		self.usefunc = Chest_Use;
	self.savefunc = SaveChest;
	#endif
	
//	SpawnChestLid(obj_chest_small_lid_model);		
}

string	obj_chest_large_model = "mdl/objects/chest1.bsp";
//string	obj_chest_large_lid_model = "models/objects/chests/chest1_big_lid.iqm";
void Precache_Assets_Chest_Large() =	{	precache_model(obj_chest_large_model);	/*precache_model(obj_chest_large_lid_model);*/	}

void Obj_Spawn_Chest_Large() =
{
	self.type = OBJ_CHEST;
	self.variant = OBJ_CHEST_LARGE;
	setmodel(self, obj_chest_large_model);
	self.solid = SOLID_BSP;
	
//	self.framegroup_close = 1;
//	self.closetime = frameduration(self.modelindex, self.framegroup_close);	
//	self.framegroup_closed = 0;
//	self.framegroup_open = 3;
	self.opentime = 135/CHEST_LIDSPEED;//0.3;//frameduration(self.modelindex, self.framegroup_open);	
//	self.framegroup_opened = 2;


	
	#ifdef CODE_SERVER
	self.fleshtype = FLESHTYPE_WOOD;
	self.iscontainer = TRUE;
	self.liddiffofs = 6;
	self.inventoryspawntime = 0.1;
	if(!(self.entflags & EFL_ISOPENED))
		self.usefunc = Chest_Use;
	self.savefunc = SaveChest;	
	#endif
	
//	SpawnChestLid(obj_chest_large_lid_model);
}

void GetObjInfo(float TYPE, float VAR) =
{
	if(TYPE == OBJ_DOOR)
	{
		switch(VAR)
		{
			case OBJ_DOOR_WOOD:										iteminfo_spawnfunc = SUB_Null;												break;
			case OBJ_DOOR_METAL_GRATE:						iteminfo_spawnfunc = SUB_Null;												break;			
		}
	}
	else
	if(TYPE == OBJ_CHEST)
	{
		switch(VAR)
		{
			case OBJ_CHEST_SMALL:									objinfo_spawnfunc = Obj_Spawn_Chest_Small;										break;		
			case OBJ_CHEST_LARGE:									objinfo_spawnfunc = Obj_Spawn_Chest_Large;										break;		
		}
	}	
}

/*void SetupObjectVariant(float VAR, void() precache_func, void() spawn_func) =
{
	precache_func();
	spawnfunc_object[VAR-1] = spawn_func;	
//	#ifdef CODE_SERVER
//		spawnchance_obj[VAR-1] = spawn_chance;
//	#endif
	obj_numvariants+=1;
}*/

void Prepare_Assets_Objects() =
{
/*	SetupObjectVariant(OBJ_CHEST_SMALL, Precache_Assets_Chest_Small, Obj_Spawn_Chest_Small);
	SetupObjectVariant(OBJ_CHEST_LARGE, Precache_Assets_Chest_Large, Obj_Spawn_Chest_Large);*/
	
	Precache_Assets_Chest_Small();
	Precache_Assets_Chest_Large();
}