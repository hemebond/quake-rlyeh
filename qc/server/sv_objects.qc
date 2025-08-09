float	CHANCE_DUNGEON_MAX = 1;
float CHANCE_DUNGEON_INCREMENT;
float CHANCE_DUNGEON_MIN;

float	CHANCE_TORCH_MAX		= 1;
float	CHANCE_TORCH_INCREMENT	= 0.5;
float	CHANCE_TORCH_MIN		= 0;//-1;
float	CHANCE_DOOR_MAX			= 1;
float	CHANCE_DOOR_INCREMENT	= 0.4;
float	CHANCE_DOOR_MIN			= -0.2;
float	CHANCE_DOOR_LOCKED_MAX	= 1;
float	CHANCE_DOOR_LOCKED_INCREMENT = 1;
float	CHANCE_DOOR_LOCKED_MIN	= -1.001;
float	CHANCE_CHEST_MAX		= 1;
float	CHANCE_CHEST_INCREMENT	= 0.2;
float	CHANCE_CHEST_MIN		= -0.4;

float	newarea_chance_dungeon;
float	newarea_chance_torch;
float	newarea_chance_door;
float	newarea_chance_chest;
float	newarea_chance_door_locked;

string GetObjString_class(entity e) =		{	return strcat(" ", DT_OBJ_CLASS, " ", ftos(e.class));		}
string GetObjString_type(entity e) =		{	return strcat(" ", DT_OBJ_TYPE, " ", ftos(e.type));	}
string GetObjString_variant(entity e) =	{	return strcat(" ", DT_OBJ_VARIANT, " ", ftos(e.variant));	}
string GetObjString_stack(entity e) =		{	return strcat(" ", DT_OBJ_STACK, " ", ftos(e.stack));	}
string GetObjString_offset(entity e) =		{	return strcat(" ", DT_OBJ_OFFSET, " ", vtos(e.origin-current_tile_origin));		}
string GetObjString_angles(entity e) =		{	return strcat(" ", DT_OBJ_ANGLES, " ", vtos(e.angles));		}	
string GetObjString_resettime(entity e) =	{	return strcat(" ", DT_OBJ_RESETTIME, " ", ftos(e.worldtime_reset));		}
string GetObjString_entflags(entity e) =	{	return strcat(" ", DT_OBJ_FLAGS, " ", ftos(e.entflags));	}

string GetObjString_inventory_string(entity e) =
{
	local string s;

	if(strlen(e.inventory_string) <= 0)
		return "";
		
	s = strcat(" ", DT_OBJ_INVENTORY_START);
	s = strcat(s, " ", e.inventory_string);
	s = strcat(s, " ", DT_OBJ_INVENTORY_END);
	return s;
}

string SaveDoor(entity e) =
{
	local string s;
	s = GetObjString_class(e);
	s = strcat(s, GetObjString_type(e));
	s = strcat(s, GetObjString_variant(e));
	s = strcat(s, GetObjString_entflags(e));
	return s;
}

void GenerateDoor() =
{
	local string s;
	local float eflags, r;
	
	if(random() <= newarea_chance_door_locked)
	{
		newarea_chance_door_locked = CHANCE_DOOR_LOCKED_MIN;
		eflags = EFL_ISLOCKED;
	}
		
	newarea_chance_door_locked = min(CHANCE_DOOR_LOCKED_MAX, newarea_chance_door_locked+CHANCE_DOOR_LOCKED_INCREMENT);
	
	r = max(1, ceil(random()*NUMDOORTYPES));
	
	s = DT_OBJ_START;
	s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_OBJ));
	s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(OBJ_DOOR));
	s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(r));
	s = strcat(s, " ", DT_OBJ_FLAGS, " ", ftos(eflags));
	s = strcat(s, " ", DT_OBJ_END);
	
	if(strlen(current_tile_objects) > 0)
		s = strcat(current_tile_objects, " ", s);
	current_tile_objects = zonecpy(current_tile_objects, s);	
}

float SpawnChestItem(float item_type, float item_var, float itemslotnum) =
{
	local entity e;
	local vector org, ofs, cellsize;
	local float row, col;
	local void() spawn_func;
	
	GetItemInfo(item_type, item_var);
	
	e = spawn();
	e.type = item_type;
	e.variant = item_var;
	e.stack = iteminfo_stack;
	SpawnItem(e);
	
	makevectors(self.angles);
	
	if(self.variant == OBJ_CHEST_SMALL)
	{
		org = self.origin + '0 0 8' + ('0 0 1'*e.mins_z*-1) + v_right*(1-2*itemslotnum)*(MAXS_ITEM_SMALL_y+2);
		itemslotnum+=1;
	}
	else
	if(self.variant == OBJ_CHEST_LARGE)
	{
		cellsize = (MAXS_ITEM_SMALL+'1.5 2 0')*2;
		col = floor(itemslotnum/2);	
		row = ceil(itemslotnum/2 - col);

		if(e.maxs_x == MAXS_ITEM_MED_x)
		{
			itemslotnum+=4;
			ofs = cellsize*0.5;
		}
		else
		{
			itemslotnum+=1;
			ofs = '0 0 0';
		}
			
		org = self.origin + '0 0 8' + ('0 0 1'*e.mins_z*-1) + v_right*((col*cellsize_y)-(cellsize_y*1.5)+ofs_y) + v_forward*((row*cellsize_x)-(cellsize_x*0.5)+ofs_x);
	}
	
	tracebox(org, e.mins, e.maxs, org+'0 0 -100', SOLID_BSP, world);
	org = trace_endpos+'0 0 0';
//	org_z = self.origin_z+8;

	setorigin(e, org+'0 0 0');
	e.angles = self.angles;
	e.transitiontime = time;
	
	e.movetype = MOVETYPE_NONE;
	e.solid = SOLID_CORPSE;
	e.nextthink = time+1;
	e.think = PostChestItemSpawn_SetSolid;
	
	return itemslotnum;
}

void Lid_Blocked() =
{
	local vector ang;

	if(other.class != CLASS_PLAYER)
	{
		if(other.class == CLASS_AI)
		{
			ang = self.parent.angles;
			makevectors(ang);
			other.velocity = normalize(v_forward*50);
		}
		
		if(time < self.touchtime)
			return;
			
		self.touchtime = time+0.5;
	}

	Func_oself(self.parent, Chest_Use);
}

void Lid_Touch() =
{
	if(!self.avelocity_x)
		return;
	if(other.class == CLASS_PLAYER)
		return;
	Lid_Blocked();
}

void ChestOpened() =
{
	self.touch = world.touch;
	self.blocked = world.blocked;
	self.avelocity = '0 0 0';
}

string SaveItem(entity e) =
{
	local string s;
	s = GetObjString_class(e);
	s = strcat(s, GetObjString_type(e));
	s = strcat(s, GetObjString_variant(e));
	s = strcat(s, GetObjString_stack(e));
	s = strcat(s, GetObjString_offset(e));
	s = strcat(s, GetObjString_angles(e));	

	return s;
}

void SpawnChestItemsForInventoryString() =
{
	local float numtokens, count, obj_type, obj_variant, itemslotnum;
	local string t;
	
	numtokens = tokenize(self.inventory_string);
	for(count = 0; count <= numtokens; count+=2)
	{
		t = argv(count);
		switch(t)
		{
			case DT_OBJ_START:			count -=1 ;											break;
		//	case DT_OBJ_CLASS: 			obj_class = stof(argv(count+1);						break;
			case DT_OBJ_TYPE:			obj_type = stof(argv(count+1));						break;
			case DT_OBJ_VARIANT:		obj_variant = stof(argv(count+1));					break;
			case DT_OBJ_END:			itemslotnum = SpawnChestItem(obj_type, obj_variant, itemslotnum);		count-=1;	break;
		}
	}
	
	self.inventory_string = freezone(self.inventory_string);
	TE_Sound(world, item_spawn_sound, 0, self.origin);
}

void CreateChestItems() =
{
	local float count, numitemspaces, nummeditems, createdsmallitems, createdmeditems, itemsize, itemslotnum;
	local string s;
	
	if(self.variant == OBJ_CHEST_SMALL)
		numitemspaces = 3;
	else
	if(self.variant == OBJ_CHEST_LARGE)
	{
		numitemspaces = 3;
	//	nummeditems = 1;
	}	
	
	for(count = 0; count < numitemspaces;)
	{
	//	for(attemptcount = 0; attemptcount < bound(5, item_numvariants, 10); attemptcount+=1)
	//	{
		//	if(!itemsize)
		//	if(nummeditems && count/2 - floor(count/2) == 0 && numitemspaces - count >= 4 && random() <= 0.5+(createdsmallitems*0.05-createdmeditems*0.2))
		//		itemsize = 4;
		//	else
		//		itemsize = 1;

	//		iteminfo_size = 0;				
	//		while(iteminfo_size != itemsize)
				GetItemInfoForRandomItem();
			
			if(random() > iteminfo_spawnchance)// && attemptcount+1 != bound(5, item_numvariants, 10))
				continue;
				
			//itemsize;
				
		//	if(itemsize == 1)
		//		createdsmallitems+=1;
		//	else
		//	if(itemsize == 4)
		//		createdmeditems+=1;
		//	itemsize = 0;
			
			
		//	itemslotnum = SpawnChestItem(iteminfo_type, iteminfo_var, itemslotnum);
		//	spawnfunc();
		
			s = strcat(s, DT_OBJ_START);
			s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
			s = strcat(s, " ", DT_OBJ_SLOT, " ", ftos(count));
			s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(iteminfo_type));
			s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(iteminfo_var));
			s = strcat(s, " ", DT_OBJ_STACK, " ",  ftos(iteminfo_stack));
			s = strcat(s, " ", DT_OBJ_END, " ");
			
			count+=1;
			
//			break;
//		}
	}
	
	self.inventory_string = zonecpy(self.inventory_string, s);
	
//	TE_Sound(world, item_spawn_sound, 0, self.origin);
//	self.inventory_string = freezone(self.inventory_string);
}

void Chest_Use_Old() =
{
	local float distleft, open, movedur;

	self.usefunc = world.usefunc;
	if(self.hingeent)
		self.hingeent.usefunc = world.usefunc;
		
	if(time <= self.hingeent.touchtime && time != self.hingeent.touchtime-0.5)
		return;
		
	if(time <= self.touchtime)
		return;
	
	self.touchtime = 0;
	distleft = self.hingeent.angles_x;

	if(distleft > 180)
		distleft -= 360;
	else
	if(distleft < -180)
		distleft+=360;
	
	if(self.entflags & EFL_ISOPENED)
		self.entflags = self.entflags - (self.entflags & EFL_ISOPENED);
	else
	{
		distleft = 135-distleft;
		open = TRUE;
		self.entflags = self.entflags | EFL_ISOPENED;
	}

//	self.hingeent.colormod = '1 0 0';
	self.hingeent.avelocity_x = CHEST_LIDSPEED*(-1+2*open);
	self.hingeent.touch = Lid_Touch;
	self.hingeent.blocked = Lid_Blocked;

	movedur = (distleft/135)*self.opentime;
	
	self.hingeent.nextthink = self.hingeent.ltime+movedur;//+(130*0.01)*frametime*3;
	self.ent_movetime = time + movedur;
	self.hingeent.think = ChestOpened;	
//	self.frame = self.framegroup_open;
//	self.entflags = self.entflags | EFL_ISOPENED;
	self.SendFlags = self.SendFlags | SFL_ENTFLAGS;// | SFL_FRAMEGROUP;
	
/*	if(self.inventory_string)
	{
		self.touchtime = time+1;
		self.nextthink = time+self.inventoryspawntime;
		self.think = SpawnChestItemsForInventoryString;
	}*/
	
	CreateChestItems();
	
	AlertAI_Sound(self.origin+'0 0 16', 800, 128, FALSE);
}

void Chest_Use() =
{
	if(!self.inventory_string)
	if(worldtime >= self.worldtime_reset)
		CreateChestItems();

	item_user.containerobj = self;
	self.user = item_user;
	self.SendFlags = self.SendFlags | SFL_USE;
}

void UseParent() =
{
	Func_oself(self.parent, self.parent.usefunc);
}

string SaveChest(entity e) =
{
	local string s;
	s = GetObjString_class(e);
	s = strcat(s, GetObjString_type(e));
	s = strcat(s, GetObjString_variant(e));
	s = strcat(s, GetObjString_offset(e));
	s = strcat(s, GetObjString_angles(e));	
	s = strcat(s, GetObjString_entflags(e));
	s = strcat(s, GetObjString_resettime(e));
	s = strcat(s, GetObjString_inventory_string(e));
	
	return s;
}

void GenerateChest() =
{
	local float spawnspace, r, count, attemptcount, spawnchance, e_var, numitems, itemvar, itemsize, numitemspaces, maxitems, numsmallitems, nummeditems, createdsmallitems, createdmeditems, side, numwalls, wallnum;
	local vector ofs, ang;
	local string s;
	local void() spawnfunc;

	if(!generatingobjectsforwall)
	if((area_category & AREA_CATEGORY_HALL) || (room_category & ROOM_CATEGORY_HALL))
		return;	
	
	for(count = 0; count < 6; count+=1)
	{
		side = room_side[count];
		
		if(!generatingobjectsforwall)	
		{
			if(side & ROOMSIDE_CONNECTOR)
				return;
				
			if(side & ROOMSIDE_WALL)
				return;			
		}
		
		if(count == 5)
		if(side & ROOMSIDE_OPEN)
			return;
			
		if(side & ROOMSIDE_STAIRS)
			return;
	}	
	
	r = random();

	if(r <= 0.5)
	{
		e_var = OBJ_CHEST_SMALL;
		spawnspace = 400;
	//	numitemspaces = 4;
	}
	else
	{
		e_var = OBJ_CHEST_LARGE;
		spawnspace = 350;
//		numitemspaces = 8;
//		nummeditems = 1;
	}
	
	if(generatingobjectsforwall)
	{
		ang_y = (generatingobjectsforwall-1)*90+180;// + (10 - random()*20);
		if(ang_y >= 360)
			ang_y -= 360;
		if(ang_y < 0)
			ang_y+=360;
		
		makevectors(ang);
		ofs = v_forward*-1*(spawnspace*0.25+random()*spawnspace*0.25) + v_right*(spawnspace*0.25-random()*spawnspace*0.5);
	}
	else
	{
		ofs_x = spawnspace*0.5-random()*spawnspace;
		ofs_y = spawnspace*0.5-random()*spawnspace;
		ang_y = (max(1, ceil(random()*4))-1)*90;// + (10 - random()*20);
	}	
	
//	ang_y += 18 - random()*36;
	
	s = DT_OBJ_START;
	s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_OBJ));	
	s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(OBJ_CHEST));
	s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(e_var));
	s = strcat(s, " ", DT_OBJ_OFFSET, " ", vtos(ofs));
	s = strcat(s, " ", DT_OBJ_ANGLES, " ", vtos(ang));
	s = strcat(s, " ", DT_OBJ_FLAGS, " ", ftos(0));	
	s = strcat(s, " ", DT_OBJ_INVENTORY_START);

/*	for(count = 0; count < numitemspaces;)
	{
	//	for(attemptcount = 0; attemptcount < bound(5, item_numvariants, 10); attemptcount+=1)
	//	{
			if(!itemsize)
			if(nummeditems && count/2 - floor(count/2) == 0 && numitemspaces - count >= 4 && random() <= 0.5+(createdsmallitems*0.05-createdmeditems*0.2))
				itemsize = 4;
			else
				itemsize = 1;

			iteminfo_size = 0;				
			while(iteminfo_size != itemsize)
				GetItemInfoForRandomItem();
			
			if(random() > iteminfo_spawnchance)// && attemptcount+1 != bound(5, item_numvariants, 10))
				continue;
				
			count+=itemsize;
				
			if(itemsize == 1)
				createdsmallitems+=1;
			else
			if(itemsize == 4)
				createdmeditems+=1;
			itemsize = 0;
		//	spawnfunc();
			s = strcat(s, " ", DT_OBJ_START);
			s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
			s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(iteminfo_type));
			s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(iteminfo_var));
			s = strcat(s, " ", DT_OBJ_END);
//			break;
//		}
	}*/

	s = strcat(s, " ", DT_OBJ_INVENTORY_END);
	s = strcat(s, " ", DT_OBJ_END);
	
	if(strlen(current_tile_objects) > 0)
		s = strcat(current_tile_objects, " ", s);
	current_tile_objects = zonecpy(current_tile_objects, s);
}

float GenerateObject(float newarea_chance, float CHANCE_MIN, float CHANCE_MAX, float CHANCE_INCREMENT, void() generatefunc) =
{
	if(random() <= newarea_chance)
	{
		if(generatefunc != SUB_Null)
			generatefunc();
		return CHANCE_MIN;
	}
	
	return min(CHANCE_MAX, newarea_chance+CHANCE_INCREMENT);
}

void GenerateRandomObjects() =
{
	local float floor_side;
	
	floor_side = current_tile_side[5];

	if((area_category & AREA_CATEGORY_ENTRANCE) || (room_category & ROOM_CATEGORY_ARCH))
	{
		if(!generatingobjectsforwall)
			newarea_chance_door = GenerateObject(newarea_chance_door, CHANCE_DOOR_MIN, CHANCE_DOOR_MAX, CHANCE_DOOR_INCREMENT, GenerateDoor);
	}
	else
	if(!(floor_side & ROOMSIDE_TORCH))
	if(!(room_category & ROOM_CATEGORY_POOL1))
	{
		newarea_chance_chest = GenerateObject(newarea_chance_chest, CHANCE_CHEST_MIN, CHANCE_CHEST_MAX, CHANCE_CHEST_INCREMENT, GenerateChest);
	}
}

float SetContainerInventoryString(entity e, float count) =
{
	local float endinventory;
	local string s, t;

	for(;argv(count) && !endinventory; count+=1)
	{
		t = argv(count);
		switch(t)
		{
			case DT_OBJ_INVENTORY_END:		endinventory = TRUE;	break;
			default:	if(s) s = strcat(s, " ");	s = strcat(s, t);	break;
		}
	}

	e.inventory_string = zonecpy(e.inventory_string, s);
	return count-2;
}

void SpawnObject(entity e, entity tile) =
{
	e.parent = tile;
	e.inside_tile = tile;
	e.class = CLASS_OBJ;
	
	GetObjInfo(e.type, e.variant);
	Func_oself(e, objinfo_spawnfunc);	
	
	e.solid = SOLID_BSP;
	e.movetype = MOVETYPE_NONE;
	e.SendEntity = SendObject;
	e.SendFlags = e.SendFlags | SFL_ISNEW;
	ObjChain_Add(tile, e);	
}

void AddTileObjectToTileObjectString(entity e, entity tile) =
{
	local string s;

	if(strlen(current_tile_objects))
		s = " ";
	else
		s = "";
		
	s = strcat(s, DT_OBJ_START);
	s = strcat(s, e.savefunc(e));
	s = strcat(s, " ", DT_OBJ_END);
	s = strcat(current_tile_objects, s);
	current_tile_objects = zonecpy(current_tile_objects, s);
}

float CreateTileObjectFromTokens(entity tile, vector org, float count) =
{
	local float enditem;
	local entity e;
	local string t;
	local void() spawn_func;
	
	e = spawn();
	
	for(;argv(count) && !enditem; count+=2)
	{
		t = argv(count);
		switch(t)
		{
			case DT_OBJ_CLASS:				e.class = stof(argv(count+1));						break;
			case DT_OBJ_TYPE:				e.type = stof(argv(count+1));						break;
			case DT_OBJ_VARIANT:			e.variant = stof(argv(count+1));					break;
			case DT_OBJ_STACK:				e.stack = stof(argv(count+1));						break;
			case DT_OBJ_OFFSET:				setorigin(e,org+stov(argv(count+1)));				break;
			case DT_OBJ_ANGLES:				e.angles = stov(argv(count+1));						break;
			case DT_OBJ_FLAGS:				e.entflags = stof(argv(count+1));					break;
			case DT_OBJ_RESETTIME:		e.worldtime_reset = stof(argv(count+1));		break;
			case DT_OBJ_INVENTORY_START:	count = SetContainerInventoryString(e, count+1);	break;
			case DT_OBJ_END:				enditem = TRUE;		count-=1;						break;
		}
	}
	
	if(e.class == CLASS_OBJ)
	{
		if(e.type == OBJ_DOOR)
			SpawnDoor(e, tile);
		else
			SpawnObject(e, tile);
	}
	else
	if(e.class == CLASS_ITEM)
		SpawnItem(e);
	
	return count;
}

void SpawnTileObjects(entity tile) =
{
	local float count, numtokens;
	local string t;
	
	numtokens = tokenize(current_tile_objects);	
	for(count = 0; count < numtokens;)
	{
		t = argv(count);
		switch(t)
		{
			case DT_OBJ_START:		count = CreateTileObjectFromTokens(tile, tile.origin, count+1);	break;
			default:	count+=1;
		}
	}
}