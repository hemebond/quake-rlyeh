//float CreateNewArea(float connectingfrom_area_category, float nextconnector_area_category, vector newconnectingroomloc, vector newconnectionloc, float spawn_roomconnections);

vector RotateRoomVector(vector vec) =
{
	local vector newvec;
	
	if(area_angle == 0)
		return vec;

	if(area_angle == 1)
	{
		newvec_x = vec_y*-1;
		newvec_y = vec_x;
	}
	else	
	if(area_angle == 2)
	{
		newvec_x = vec_x*-1;
		newvec_y = vec_y*-1;
	}
	else
	if(area_angle == 3)
	{
		newvec_x = vec_y;
		newvec_y = vec_x*-1;
	}
	
	newvec_z = vec_z;
	
	return newvec;
}

void GetStatsForAreaType(float areatype, float roomnum, float doornum) =
{
	local float count, roomsidefield, basearea;
	local vector ang;

	area_category = 0;
	area_numrooms = 0;
	area_rarity = 0;
	area_maxtorches = 0;
	area_torchends_chancebonus = 0;
	area_pillarchance = 0;
	room_loc = '0 0 0';
	room_loc_short = '0 0 0';
	room_terrain = 0;
	room_fog = 0;
	
	for(count = 0; count < 8; count+=1)
	{
		room_side[count] = 0;
		room_side_variant[count] = 0;
	}
	
	door_loc = '0 0 0';
	room_category = 0;
	room_mapflags = 0;
	room_angle = 0;
	room_minconnections = 0;
	room_pillarchance = 0;
	
	if(areatype == AREATYPE_STARTROOM)
	{
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.6;		
		area_numrooms = 9;
		area_maxconnections = 4;
		area_maxtorches = 3;
		area_numtorches = 4;
		area_torchends_chancebonus = 0.5;
		area_pillarchance = 0;//0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-1 1 0';		room_side[1] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_CONNECTOR;	break;	
			case 2:		room_loc = '-1 0 0';		room_side[2] = ROOMSIDE_CONNECTOR;	break;				
			case 3:		room_loc = '-1 -1 0';		room_side[2] = ROOMSIDE_CONNECTOR;	room_side[3] = ROOMSIDE_CONNECTOR;	break;
			case 8:		room_loc = '0 1 0';		room_side[1] = ROOMSIDE_CONNECTOR;	break;	
			case 9:		room_loc = '0 0 0';		break;	
			case 4:		room_loc = '0 -1 0';		room_side[3] = ROOMSIDE_CONNECTOR;	break;				
			case 7:		room_loc = '1 1 0';		room_side[0] = ROOMSIDE_CONNECTOR;	room_side[1] = ROOMSIDE_CONNECTOR;	break;	
			case 6:		room_loc = '1 0 0';		room_side[0] = ROOMSIDE_CONNECTOR;	break;	
			case 5:		room_loc = '1 -1 0';		room_side[0] = ROOMSIDE_CONNECTOR;	room_side[3] = ROOMSIDE_CONNECTOR;	break;	
		}			
	}
	else	
	if(areatype == AREATYPE_STAIRS_DOWN)
	{
		area_category = AREA_CATEGORY_ROOM | AREA_CATEGORY_STAIRS;
		area_rarity = 1;		
		area_numrooms = 4;
		area_maxconnections = 4;
		area_maxtorches = 2;
		area_numtorches = 2;
		area_torchends_chancebonus = 0.6;
		area_pillarchance = 0;//0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '0 0 0';		room_side[1] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_CONNECTOR;	room_side[3] = ROOMSIDE_CONNECTOR;	break;	
			case 2:		room_loc = '1 0 0';		room_side[5] = ROOMSIDE_OPEN;	room_side[0] = ROOMSIDE_WALL;	room_side[1] = ROOMSIDE_WALL;	room_side[3] = ROOMSIDE_WALL;
							room_mapflags = MF_RAMP_L | MF_DOWN;		room_angle = 2;	break;	
		
			case 3:		room_loc = '1 0 -1';		room_side[5] = ROOMSIDE_STAIRS;		room_side[0] = ROOMSIDE_WALL;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_NOTORCH;	room_side[2] = ROOMSIDE_WALL;
							room_mapflags = MF_RAMP_L | MF_UP;		room_angle = 2;	break;	
			case 4:		room_loc = '1 -1 -1';		room_side[0] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_CONNECTOR;	room_side[3] = ROOMSIDE_CONNECTOR;	room_minconnections = 1;	break;			
		}			
	}
	else	
	if(areatype == AREATYPE_SURFACE_ENTRANCETODUNGEON)
	{
		area_category = AREA_CATEGORY_SURFACE | AREA_CATEGORY_ENTRANCE_DUNGEON;
		area_rarity = 1;		
		area_numrooms = 12;
		area_maxconnections = 5;
		area_maxtorches = 2;
		area_numtorches = 2;
		area_torchends_chancebonus = 1;
		
		switch(roomnum)
		{
			case 1:		room_loc = '0 1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_OPEN;	room_side_variant[1] = WALL_SURFACE_ROCK;	room_side[3] = ROOMSIDE_WALL;					break;
			case 2:		room_loc = '-1 0 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_OPEN;	room_side_variant[2] = WALL_SURFACE_ROCK;	room_side[0] = ROOMSIDE_WALL;	break;
			case 3:		room_loc = '0 -1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_OPEN;	room_side_variant[3] = WALL_SURFACE_ROCK;	room_side[1] = ROOMSIDE_WALL;	break;
			case 4:		room_loc = '1 0 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_OPEN;	room_side_variant[0] = WALL_SURFACE_ROCK;	room_side[2] = ROOMSIDE_ARCH;	break;
			case 5:		area_category = area_category | (AREA_CATEGORY_ROOM | AREA_CATEGORY_STAIRS);
							room_fog = FOG_DUNGEON_ENTRANCE_CLOSE;
							room_loc = '0 0 0';		room_minconnections = 0;	room_terrain = TERRAIN_FLAT_OPEN;	room_side[5] = ROOMSIDE_OPEN;	room_side_variant[5] = OPENFLOOR_TOBIGRAMP;	room_side[0] = ROOMSIDE_ARCH;	room_side[1] = ROOMSIDE_WALL;	room_side[2] = ROOMSIDE_WALL;	room_side[3] = ROOMSIDE_WALL;
							room_mapflags = MF_DOWN;	break;
			case 6:		room_loc = '1 1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[0] = ROOMSIDE_OPEN | ROOMSIDE_WALL_LEFT;	room_side[1] = ROOMSIDE_OPEN | ROOMSIDE_WALL_RIGHT;
							room_side_variant[0] = WALL_SURFACE_ROCK;	room_side_variant[1] = WALL_SURFACE_ROCK;	break;
			case 7:		room_loc = '-1 1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[1] = ROOMSIDE_OPEN | ROOMSIDE_WALL_LEFT;	room_side[2] = ROOMSIDE_OPEN | ROOMSIDE_WALL_RIGHT;
							room_side_variant[1] = WALL_SURFACE_ROCK;	room_side_variant[2] = WALL_SURFACE_ROCK;	break;
			case 8:		room_loc = '-1 -1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[2] = ROOMSIDE_OPEN | ROOMSIDE_WALL_LEFT;	room_side[3] = ROOMSIDE_OPEN | ROOMSIDE_WALL_RIGHT;
							room_side_variant[2] = WALL_SURFACE_ROCK;	room_side_variant[3] = WALL_SURFACE_ROCK;	break;
			case 9:		room_loc = '1 -1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[3] = ROOMSIDE_OPEN | ROOMSIDE_WALL_LEFT;	room_side[0] = ROOMSIDE_OPEN | ROOMSIDE_WALL_RIGHT;
							room_side_variant[3] = WALL_SURFACE_ROCK;	room_side_variant[0] = WALL_SURFACE_ROCK;	break;	
			case 10:	area_category = AREA_CATEGORY_ROOM | AREA_CATEGORY_STAIRS;
							room_fog = FOG_DUNGEON_ENTRANCE_CLOSE;
							room_loc = '0 0 -1';		room_minconnections = 0;	room_side[5] = ROOMSIDE_STAIRS;	room_side_variant[5] = RAMP_BIG;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_NOTORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_NOTORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_NOTORCH;
							room_mapflags = MF_UP;		break;
			case 11:	area_category = AREA_CATEGORY_ROOM | AREA_CATEGORY_STAIRS;
							room_fog = FOG_DUNGEON_ENTRANCE_FAR;
							room_loc = '-1 0 -1';		room_minconnections = 1;	room_side[1] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_WALL;	room_side[3] = ROOMSIDE_CONNECTOR;		break;	
			case 12:	room_loc = '0 0 1';		room_side[5] = ROOMSIDE_ROOF;		break;
		}			
	}			
	else	
	if(areatype == AREATYPE_CARVED)
	{
		area_category = AREA_CATEGORY_CARVED;
		room_category = ROOM_CATEGORY_CARVED;
	}
	else
/*	if(areatype == 0)
	{
		area_category = AREA_CATEGORY_ENTRANCE;
		area_rarity = 1;
		area_numrooms = 1;
		area_maxconnections = 2;
		room_minconnections = 2;
		area_maxtorches = 1;
		
		switch(roomnum)
		{
			case 1:
				room_loc = '0 0 0';
				room_side[0] = ROOMSIDE_CONNECTOR;
				room_side[1] = ROOMSIDE_TORCH;
				room_side[2] = ROOMSIDE_CONNECTOR;
				room_side[3] = ROOMSIDE_TORCH;				
				break;
		}
	}
	else*/
/*	if(areatype == 0)
	{
		area_category = AREA_CATEGORY_HALL;// | AREA_CATEGORY_CORNER;
		area_rarity = 0.35;
		area_numrooms = 1;
		area_maxconnections = 4;
		room_minconnections = 2;
		area_maxtorches = 1;
		area_numtorches = 4;
		area_pillarchance = 0;// 0.3;
		
		switch(roomnum)
		{
			case 1:
				room_loc = '0 0 0';
				room_side[0] = ROOMSIDE_CONNECTOR;
				room_side[1] = ROOMSIDE_CONNECTOR;
				room_side[2] = ROOMSIDE_CONNECTOR;
				room_side[3] = ROOMSIDE_CONNECTOR;				
				break;
		}	
	}	
	else*/
	if(areatype == 0)
	{
		area_category = AREA_CATEGORY_HALL;
		area_rarity = 0.3;//0.3;
		area_numrooms = 5;
		area_maxconnections = 8;
		area_pillarchance = 0;// 0.3;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-1 0 0';		room_minconnections = 1;	room_side[1] = ROOMSIDE_CONNECTOR;		room_side[2] = ROOMSIDE_CONNECTOR;	room_side[3] = ROOMSIDE_CONNECTOR;		break;
			case 2:		room_loc = '0 -1 0';		room_minconnections = 1;	room_side[0] = ROOMSIDE_CONNECTOR;		room_side[2] = ROOMSIDE_CONNECTOR;		room_side[3] = ROOMSIDE_CONNECTOR;	break;
			case 3:		room_loc = '1 0 0';		room_minconnections = 1;	room_side[0] = ROOMSIDE_CONNECTOR;	room_side[1] = ROOMSIDE_CONNECTOR;		room_side[3] = ROOMSIDE_CONNECTOR;		break;
			case 4:		room_loc = '0 1 0';		room_minconnections = 1;	room_side[0] = ROOMSIDE_CONNECTOR;		room_side[1] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_CONNECTOR;		break;
			case 5:		room_loc = '0 0 0';		break;			
		}	
	}		
	else
	if(areatype == 1)
	{
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 1;		
		area_numrooms = 4;
		area_maxconnections = 4;
		area_maxtorches = 2;
		area_numtorches = 8;
		area_pillarchance = 0;//0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '0 0 0';		room_side[1] = ROOMSIDE_CONNECTOR;			room_side[2] = ROOMSIDE_CONNECTOR;			break;
			case 4:		room_loc = '1 0 0';		room_side[0] = ROOMSIDE_CONNECTOR;			room_side[1] = ROOMSIDE_CONNECTOR;			break;
			case 2:		room_loc = '0 -1 0';		room_side[2] = ROOMSIDE_CONNECTOR;			room_side[3] = ROOMSIDE_CONNECTOR;			break;
			case 3:		room_loc = '1 -1 0';		room_side[0] = ROOMSIDE_CONNECTOR;			room_side[3] = ROOMSIDE_CONNECTOR;			break;
		}
	}
	else
	if(areatype == 2)
	{
		area_category = AREA_CATEGORY_HALL;
		area_rarity = 0.5;//0.3;
		area_numrooms = 3;
		area_maxconnections = 8;
		area_pillarchance = 0;// 0.3;
		
		switch(roomnum)
		{
			case 1:		room_loc = '0 1 0';		room_minconnections = 1;	room_side[0] = ROOMSIDE_CONNECTOR;		room_side[1] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_CONNECTOR;		break;
			case 2:		room_loc = '0 0 0';		room_minconnections = 0;	room_side[0] = ROOMSIDE_CONNECTOR;		room_side[2] = ROOMSIDE_CONNECTOR;	break;
			case 3:		room_loc = '0 -1 0';		room_minconnections = 1;	room_side[0] = ROOMSIDE_CONNECTOR;		room_side[2] = ROOMSIDE_CONNECTOR;		room_side[3] = ROOMSIDE_CONNECTOR;		break;
		}	
	}				
	else
	if(areatype == 3)
	{
		area_category = AREA_CATEGORY_SURFACE;
		area_rarity = 1;
		area_numrooms = 9;
		area_maxconnections = 4;
		
		switch(roomnum)
		{
			case 1:		room_loc = '0 1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_OPEN;	room_side_variant[1] = WALL_SURFACE_ROCK;	break;
			case 2:		room_loc = '-1 0 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_OPEN;	room_side_variant[2] = WALL_SURFACE_ROCK;	break;
			case 3:		room_loc = '0 -1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_OPEN;	room_side_variant[3] = WALL_SURFACE_ROCK;	break;
			case 4:		room_loc = '1 0 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_OPEN;	room_side_variant[0] = WALL_SURFACE_ROCK;	break;
			case 5:		room_loc = '0 0 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_terrain = TERRAIN_FLAT;	break;
			case 6:		room_loc = '1 1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[0] = ROOMSIDE_OPEN | ROOMSIDE_WALL_LEFT;	room_side[1] = ROOMSIDE_OPEN | ROOMSIDE_WALL_RIGHT;
							room_side_variant[0] = WALL_SURFACE_ROCK;	room_side_variant[1] = WALL_SURFACE_ROCK;	break;
			case 7:		room_loc = '-1 1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[1] = ROOMSIDE_OPEN | ROOMSIDE_WALL_LEFT;	room_side[2] = ROOMSIDE_OPEN | ROOMSIDE_WALL_RIGHT;
							room_side_variant[1] = WALL_SURFACE_ROCK;	room_side_variant[2] = WALL_SURFACE_ROCK;	break;
			case 8:		room_loc = '-1 -1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[2] = ROOMSIDE_OPEN | ROOMSIDE_WALL_LEFT;	room_side[3] = ROOMSIDE_OPEN | ROOMSIDE_WALL_RIGHT;
							room_side_variant[2] = WALL_SURFACE_ROCK;	room_side_variant[3] = WALL_SURFACE_ROCK;	break;
			case 9:		room_loc = '1 -1 0';		room_category = ROOM_CATEGORY_NOMODEL;	room_minconnections = 0;	room_side[3] = ROOMSIDE_OPEN | ROOMSIDE_WALL_LEFT;	room_side[0] = ROOMSIDE_OPEN | ROOMSIDE_WALL_RIGHT;
							room_side_variant[3] = WALL_SURFACE_ROCK;	room_side_variant[0] = WALL_SURFACE_ROCK;	break;			
		}	
	}	
	else
	if(areatype == 3 || areatype == 4)
	{
		basearea = 4;
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.6;		
		area_numrooms = 9;
		area_maxconnections = 12;
		area_maxtorches = 3;
		area_numtorches = 4;
		area_torchends_chancebonus = 0.5;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-1 1 0';		room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;	
			case 2:		room_loc = '-1 0 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;				
			case 3:		room_loc = '-1 -1 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;
			case 8:		room_loc = '0 1 0';			room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;	
			case 9:		room_loc = '0 0 0';			room_category = ROOM_CATEGORY_POOL1;	break;	
			case 4:		room_loc = '0 -1 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;				
			case 7:		room_loc = '1 1 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;	
			case 6:		room_loc = '1 0 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	break;	
			case 5:		room_loc = '1 -1 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;	
		}		

		if(areatype == basearea)
		{
			area_pillarchance = 0;//0.75;
			switch(roomnum)
			{
				case 1:		room_loc = '-1 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 2:		room_loc = '-1 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;				
				case 3:		room_loc = '-1 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 8:		room_loc = '0 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 4:		room_loc = '0 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;				
				case 7:		room_loc = '1 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 6:		room_loc = '1 0 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 5:		room_loc = '1 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
			}		
		}
		else
		if(areatype == basearea+1)
		{
			area_pillarchance = 0;//0.75;
			switch(roomnum)
			{
				case 2:		room_loc = '-1 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;				
				case 8:		room_loc = '0 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 4:		room_loc = '0 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;				
				case 6:		room_loc = '1 0 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
			}			
		}
	}
	else
	if(areatype == 6 || areatype == 7)
	{
		basearea = 6;
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.4;		
		area_numrooms = 20;
		area_maxconnections = 6;
		area_torchends_chancebonus = 0.65;
		area_pillarchance = 0;//0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-2 0 0';		room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR;	room_side[3] = ROOMSIDE_TORCH;	break;	
			case 2:		room_loc = '-2 -1 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;	
			case 15:	room_loc = '-1 1 0';		room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;	
			case 16:	room_loc = '-1 0 0';		room_side[2] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 2;	break;	
			case 3:		room_loc = '-1 -1 0';		room_side[3] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 3;	break;	
			case 4:		room_loc = '-1 -2 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR;	break;	
			case 14:	room_loc = '0 1 0';			room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;	
			case 17:	room_loc = '0 0 0';			break;	
			case 18:	room_loc = '0 -1 0';		break;	
			case 5:		room_loc = '0 -2 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;	
			case 13:	room_loc = '1 1 0';			room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;	
			case 19:	room_loc = '1 0 0';			break;	
			case 20:	room_loc = '1 -1 0';		break;	
			case 6:		room_loc = '1 -2 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;	
			case 12:	room_loc = '2 1 0';			room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_TORCH;	break;	
			case 11:	room_loc = '2 0 0';			room_side[1] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 1;	break;
			case 8:		room_loc = '2 -1 0';		room_side[0] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 0;	break;	
			case 7:		room_loc = '2 -2 0';		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;		
			case 10:	room_loc = '3 0 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;		
			case 9:		room_loc = '3 -1 0';		room_side[0] = ROOMSIDE_CONNECTOR;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;					
		}			
		
		if(areatype == basearea)
		{
			area_pillarchance = 0;// 0.75;
			switch(roomnum)
			{
				case 1:		room_loc = '-2 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 2:		room_loc = '-2 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 15:	room_loc = '-1 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 4:		room_loc = '-1 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 14:	room_loc = '0 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 5:		room_loc = '0 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 13:	room_loc = '1 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 6:		room_loc = '1 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 12:	room_loc = '2 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 7:		room_loc = '2 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;		
				case 10:	room_loc = '3 0 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;		
				case 9:		room_loc = '3 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;					
			}			
		}
		else
		if(areatype == basearea+1)
		{
			area_pillarchance = 0;//0.75;
			switch(roomnum)
			{
				case 1:		room_loc = '-2 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 2:		room_loc = '-2 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 14:	room_loc = '0 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 5:		room_loc = '0 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 13:	room_loc = '1 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 6:		room_loc = '1 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 10:	room_loc = '3 0 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;		
				case 9:		room_loc = '3 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;					
			}			
		}		
	}
/*	else
	if(areatype == 5)
	{
		area_category = AREA_CATEGORY_HALL;
		if(corners_enabled)
			area_rarity = 0.35;
		else
			area_rarity = 0;
		area_numrooms = 7;
		area_maxconnections = 4;
		room_minconnections = 1;
				
		switch(roomnum)
		{
			case 1:		room_loc = '-1 0 0';		room_category = ROOM_CATEGORY_CORNER;			room_angle = 3;								break;	
			case 2:		room_loc = '-1 -1 0';		room_category = ROOM_CATEGORY_CORNERCONNECTOR;	room_side[2] = ROOMSIDE_CONNECTOR;			room_side[3] = ROOMSIDE_CONNECTOR;			break;	
			case 3:		room_loc = '0 1 0';			room_category = ROOM_CATEGORY_CORNER;			room_angle = 3;								break;
			case 4:		room_loc = '0 0 0';			room_category = ROOM_CATEGORY_CORNERCONNECTOR;						break;	
			case 5:		room_loc = '0 -1 0';		room_category = ROOM_CATEGORY_CORNER;			room_angle = 1;								break;
			case 6:		room_loc = '1 1 0';			room_category = ROOM_CATEGORY_CORNERCONNECTOR;	room_side[0] = ROOMSIDE_CONNECTOR;			room_side[1] = ROOMSIDE_CONNECTOR;			break;	
			case 7:		room_loc = '1 0 0';			room_category = ROOM_CATEGORY_CORNER;			room_angle = 1;								break;
		}			
	}	*/
	else
	if(areatype == 8 || areatype == 9)
	{
		basearea = 8;
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.25;		
		if(corners_enabled)
			area_numrooms = 25;
		else
			area_numrooms = 21;
		area_maxconnections = 8;
		area_maxtorches = 4;
		area_numtorches = 5;
		area_torchends_chancebonus = 0.8;
		
		if(corners_enabled)
		{
			switch(roomnum)
			{
				case 1:		room_loc = '-2 2 0';		room_category = ROOM_CATEGORY_CORNER;		room_angle = 3;								break;	
				case 2:		room_loc = '-2 1 0';		room_side[2] = ROOMSIDE_CONNECTOR;			break;	
				case 3:		room_loc = '-2 0 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;			break;	
				case 4:		room_loc = '-2 -1 0';		room_side[2] = ROOMSIDE_CONNECTOR;		break;
				case 5:		room_loc = '-2 -2 0';		room_category = ROOM_CATEGORY_CORNER;		room_angle = 0;								break;	
				case 6:		room_loc = '-1 2 0';		room_side[1] = ROOMSIDE_CONNECTOR;		break;	
				case 7:		room_loc = '-1 1 0';		break;	
				case 8:		room_loc = '-1 0 0';		break;	
				case 9:		room_loc = '-1 -1 0';		break;	
				case 10:	room_loc = '-1 -2 0';		room_side[3] = ROOMSIDE_CONNECTOR;			break;	
				case 11:	room_loc = '0 2 0';			room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;			break;	
				case 12:	room_loc = '0 1 0';			break;	
				case 13:	room_loc = '0 0 0';			room_side[5] = ROOMSIDE_TORCH;	break;	
				case 14:	room_loc = '0 -1 0';		break;	
				case 15:	room_loc = '0 -2 0';		room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;			break;	
				case 16:	room_loc = '1 2 0';			room_side[1] = ROOMSIDE_CONNECTOR;			break;	
				case 17:	room_loc = '1 1 0';			break;	
				case 18:	room_loc = '1 0 0';			break;	
				case 19:	room_loc = '1 -1 0';		break;	
				case 20:	room_loc = '1 -2 0';		room_side[3] = ROOMSIDE_CONNECTOR;			break;	
				case 21:	room_loc = '2 2 0';			room_category = ROOM_CATEGORY_CORNER;		room_angle = 2;								break;	
				case 22:	room_loc = '2 1 0';			room_side[0] = ROOMSIDE_CONNECTOR;			break;	
				case 23:	room_loc = '2 0 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;			break;	
				case 24:	room_loc = '2 -1 0';		room_side[0] = ROOMSIDE_CONNECTOR;			break;	
				case 25:	room_loc = '2 -2 0';		room_category = ROOM_CATEGORY_CORNER;		room_angle = 1;								break;		
			}	
		}
		else
		{
			switch(roomnum)
			{
			//	case 1:		room_loc = '-2 2 0';		break;//room_category = ROOM_CATEGORY_CORNER;		room_angle = 3;								break;	
				case 1:		room_loc = '-2 1 0';		room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR;	room_side[3] = ROOMSIDE_TORCH;	break;	
				case 2:		room_loc = '-2 0 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;	
				case 3:		room_loc = '-2 -1 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			//	case 5:		room_loc = '-2 -2 0';		break;//room_category = ROOM_CATEGORY_CORNER;		room_angle = 0;								break;	
				case 15:	room_loc = '-1 2 0';		room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;	
				case 16:	room_loc = '-1 1 0';		room_side[2] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 2;	break;	
				case 17:	room_loc = '-1 0 0';		break;	
				case 4:		room_loc = '-1 -1 0';		room_side[3] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 3;	break;	
				case 5:		room_loc = '-1 -2 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR;	break;	
				case 14:	room_loc = '0 2 0';			room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;	
				case 18:	room_loc = '0 1 0';			break;	
				case 19:	room_loc = '0 0 0';			room_side[5] = ROOMSIDE_TORCH;	break;	
				case 20:	room_loc = '0 -1 0';		break;	
				case 6:		room_loc = '0 -2 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;			break;	
				case 13:	room_loc = '1 2 0';			room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_TORCH;	break;	
				case 12:	room_loc = '1 1 0';			room_side[1] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 1;	break;	
				case 21:	room_loc = '1 0 0';			break;	
				case 8:		room_loc = '1 -1 0';		room_side[0] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 0;	break;		
				case 7:		room_loc = '1 -2 0';		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;	
			//	case 21:	room_loc = '2 2 0';			break;//room_category = ROOM_CATEGORY_CORNER;		room_angle = 2;								break;	
				case 11:	room_loc = '2 1 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;	
				case 10:	room_loc = '2 0 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	break;	
				case 9:		room_loc = '2 -1 0';		room_side[0] = ROOMSIDE_CONNECTOR;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;	
			//	case 25:	room_loc = '2 -2 0';		break;//room_category = ROOM_CATEGORY_CORNER;		room_angle = 1;								break;		
			}			
		}
		
		if(areatype == basearea)
		{
			area_pillarchance = 0;//0.75;
			switch(roomnum)
			{
				case 1:		room_loc = '-2 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 2:		room_loc = '-2 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 3:		room_loc = '-2 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 15:	room_loc = '-1 2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 5:		room_loc = '-1 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 14:	room_loc = '0 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 6:		room_loc = '0 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 13:	room_loc = '1 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 7:		room_loc = '1 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 11:	room_loc = '2 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 10:	room_loc = '2 0 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 9:		room_loc = '2 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
			}	
		}			
		else
		if(areatype == basearea+1)
		{
			area_pillarchance = 0;//0.95;
			switch(roomnum)
			{
				case 2:		room_loc = '-2 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 14:	room_loc = '0 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 6:		room_loc = '0 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
				case 10:	room_loc = '2 0 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;	
			}			
		}
	}
/*	else
	if(areatype == 10)
	{
//    -3-2-1 0 1 2 3	
//  1     [][][]
//  0   [][][][][]
// -1   {}  {}  {}
// -2 [][]  []  [][]
// -3 [][]  []  [][]
// -4       {}
// -5     [][][]
// -6     [][][]

		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.32;		
		area_numrooms = 28;
		area_maxconnections = 8;
		area_torchends_chancebonus = 0.3;
		area_pillarchance = 0;//0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-2 0 0';		room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;	
			case 2:		room_loc = '-1 0 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;				
			case 3:		room_loc = '0 0 0';			room_side[0] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	break;
			case 4:		room_loc = '1 0 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 5:		room_loc = '2 0 0';			room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 6:		room_loc = '1 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = 0.95;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL;	break;
			case 7:		room_loc = '0 1 0';			room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;		room_side[2] = ROOMSIDE_TORCH;	break;
			case 8:		room_loc = '-1 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = 0.95;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;
			case 9:		room_loc = '0 -1 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;		break;
			case 10:	room_loc = '0 -2 0';		room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 11:	room_loc = '0 -3 0';		room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			
			case 12:	room_loc = '-2 -1 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;		break;
			case 13:	room_loc = '-2 -2 0';		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 14:	room_loc = '-3 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;
			case 15:	room_loc = '-3 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	break;
			case 16:	room_loc = '-2 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			
			case 17:	room_loc = '2 -1 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;		break;
			case 18:	room_loc = '2 -2 0';		room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 19:	room_loc = '3 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL;	break;
			case 20:	room_loc = '2 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL;	break;
			case 21:	room_loc = '3 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;

			case 22:	room_loc = '0 -4 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;		break;
			case 23:	room_loc = '0 -5 0';		room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 24:	room_loc = '-1 -5 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 25:	room_loc = '-1 -6 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 26:	room_loc = '0 -6 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_minconnections = 1;	room_side[0] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 27:	room_loc = '1 -6 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 28:	room_loc = '1 -5 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
		}	
	}
	else
	if(areatype == 11)
	{
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.25;		
		area_numrooms = 27;
		area_maxconnections = 20;
		area_torchends_chancebonus = 0.2;
		area_pillarchance = 0;//0.3;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-3 3 0';		room_category = ROOM_CATEGORY_HALL;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 2:		room_loc = '-3 2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_category = ROOM_CATEGORY_HALL;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;		break;
		//	case 3:		room_loc = '-2 2 0';		room_side[0] = ROOMSIDE_WALL;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;		break;
			case 3:		room_loc = '-2 3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_category = ROOM_CATEGORY_HALL;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;		room_side[2] = ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 4:		room_loc = '-3 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_category = ROOM_CATEGORY_HALL;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;		break;
			case 5:		room_loc = '-3 0 0';		room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;
			case 6:		room_loc = '-2 0 0';		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ARCH;		break;
			case 7:		room_loc = '-1 0 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_TORCH;	break;
			case 8:		room_loc = '-1 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = 0.9;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL;	break;
			case 9:		room_loc = '0 -1 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	break;
			case 10:	room_loc = '1 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = 0.9;	room_side[0] = ROOMSIDE_WALL;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 11:	room_loc = '0 0 0';			room_category = ROOM_CATEGORY_POOL1;	break;
			case 12:	room_loc = '1 0 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;		break;
			case 13:	room_loc = '1 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = 0.9;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL;	break;
			case 14:	room_loc = '0 1 0';			room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;	
			case 15:	room_loc = '-1 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = 0.9;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;
			case 16:	room_loc = '0 2 0';			room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;		break;
			case 17:	room_loc = '0 3 0';			room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	break;
			case 18:	room_loc = '-1 3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_category = ROOM_CATEGORY_HALL;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;		room_side[2] = ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 19:	room_loc = '0 -2 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;		break;
			case 20:	room_loc = '0 -3 0';		room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;
			case 21:	room_loc = '1 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;		room_side[2] = ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 22:	room_loc = '2 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;		break;
			case 23:	room_loc = '3 -3 0';		room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;	
			case 24:	room_loc = '3 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;		room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
		//	case 24:	room_loc = '2 -2 0';		room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;
			case 25:	room_loc = '3 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_category = ROOM_CATEGORY_HALL;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;		break;
			case 26:	room_loc = '3 0 0';			room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;		break;
			case 27:	room_loc = '2 0 0';			room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	room_category = ROOM_CATEGORY_ARCH;		break;
		}	
	}	
	else
	if(areatype == 12 || areatype == 13)
	{
		basearea = 12;
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.5;		
		area_numrooms = 45;
		area_maxconnections = 22;
		area_torchends_chancebonus = 0.2;
		area_pillarchance = 0;//0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-4 2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_TORCH;	break;
			case 2:		room_loc = '-4 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 3:		room_loc = '-3 1 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;		break;
			case 4:		room_loc = '-3 2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 5:		room_loc = '-4 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;		room_side[3] = ROOMSIDE_TORCH;	break;
			case 6:		room_loc = '-4 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 7:		room_loc = '-3 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 8:		room_loc = '-3 -1 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 9:		room_loc = '-2 1 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 10:	room_loc = '-2 -1 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 11:	room_loc = '-1 3 0';		room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;
			case 12:	room_loc = '-1 2 0';		room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 13:	room_loc = '-1 1 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;	
			case 14:	room_loc = '-1 0 0';		room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 15:	room_loc = '-1 -1 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 16:	room_loc = '-1 -2 0';		room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 17:	room_loc = '-1 -3 0';		room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL;	break;
			
			case 18:	room_loc = '0 5 0';			room_category = ROOM_CATEGORY_HALL;		room_minconnections = 1;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	break;
			case 19:	room_loc = '0 4 0';			room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 20:	room_loc = '0 3 0';			room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;		break;
			case 21:	room_loc = '0 2 0';			room_category = ROOM_CATEGORY_POOL1;	room_angle = 1;	break;
			case 22:	room_loc = '0 1 0';			break;
			case 23:	room_loc = '0 0 0';			room_category = ROOM_CATEGORY_POOL1;	room_angle = 1;	break;
			case 24:	room_loc = '0 -1 0';		break;
			case 25:	room_loc = '0 -2 0';		room_category = ROOM_CATEGORY_POOL1;	room_angle = 3;	break;
			case 26:	room_loc = '0 -3 0';		room_side[0] = ROOMSIDE_TORCH;	 room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;		break;
			case 27:	room_loc = '0 -4 0';		room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;			
			case 28:	room_loc = '0 -5 0';		room_category = ROOM_CATEGORY_HALL;		room_minconnections = 1;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;			break;	
			
			case 29:	room_loc = '1 3 0';			room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL;	break;
			case 30:	room_loc = '1 2 0';			room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 31:	room_loc = '1 1 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;		break;
			case 32:	room_loc = '1 0 0';			room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 33:	room_loc = '1 -1 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	break;
			case 34:	room_loc = '1 -2 0';		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 35:	room_loc = '1 -3 0';		room_side[0] = ROOMSIDE_WALL;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 36:	room_loc = '2 1 0';			room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 37:	room_loc = '2 -1 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 38:	room_loc = '3 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 39:	room_loc = '3 1 0';			room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;break;
			case 40:	room_loc = '4 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 41:	room_loc = '4 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;	
			case 42:	room_loc = '3 -1 0';		room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 43:	room_loc = '3 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	break;
			case 44:	room_loc = '4 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 45:	room_loc = '4 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;			
		}	

		if(areatype == basearea)
		{		
			area_pillarchance = 0;//0.85;
			switch(roomnum)
			{
				case 11:	room_loc = '-1 3 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 12:	room_loc = '-1 2 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 14:	room_loc = '-1 0 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 16:	room_loc = '-1 -2 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 17:	room_loc = '-1 -3 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 29:	room_loc = '1 3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 30:	room_loc = '1 2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 32:	room_loc = '1 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 34:	room_loc = '1 -2 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 35:	room_loc = '1 -3 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;				
			}	
		}	
		else
		if(areatype == basearea+1)
		{		
			area_pillarchance = 0;//0.785;
			switch(roomnum)
			{
				case 12:	room_loc = '-1 2 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 14:	room_loc = '-1 0 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 16:	room_loc = '-1 -2 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 30:	room_loc = '1 2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 32:	room_loc = '1 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;
				case 34:	room_loc = '1 -2 0';	room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	break;				
			}	
		}	
	}		
	else
	if(areatype == 14)
	{
//    -4-3-2-1 0 1 2 3 4	
//  1 [][]  [][][]  [][]
//  0 [][]{}[][][]{}[][]
// -1         {}
// -2       [][][]
// -3       [][][]
	
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.3;		
		area_numrooms = 23;
		area_maxconnections = 18;
		area_torchends_chancebonus = 0.2;
		area_pillarchance = 0;// 0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-4 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_TORCH;	break;
			case 2:		room_loc = '-4 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;		break;
			case 3:		room_loc = '-3 0 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 4:		room_loc = '-3 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 5:		room_loc = '-2 0 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 6:		room_loc = '-1 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = 0.95;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;
			case 7:		room_loc = '-1 0 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 8:		room_loc = '0 0 0';			room_side[0] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	break;
			case 9:		room_loc = '1 0 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 10:	room_loc = '1 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = 0.95;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL;	break;
			case 11:	room_loc = '0 1 0';			room_minconnections = 1;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 12:	room_loc = '2 0 0';			room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 13:	room_loc = '3 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 14:	room_loc = '3 0 0';			room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 15:	room_loc = '4 0 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 16:	room_loc = '4 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 17:	room_loc = '0 -1 0';		room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 18:	room_loc = '-1 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 19:	room_loc = '-1 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;		break;
			case 20:	room_loc = '0 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_minconnections = 1;	room_side[0] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 21:	room_loc = '1 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 22:	room_loc = '1 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 23:	room_loc = '0 -2 0';		room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;
		}
	}
	else
	if(areatype == 15)
	{
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.4;		
		area_numrooms = 27;
		area_maxconnections = 18;
		area_torchends_chancebonus = 0.2;
		area_pillarchance = 0;//0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-3 2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_TORCH;	break;
			case 2:		room_loc = '-3 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 3:		room_loc = '-2 1 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;		break;
			case 4:		room_loc = '-2 2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 5:		room_loc = '-3 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;		room_side[3] = ROOMSIDE_TORCH;	break;
			case 6:		room_loc = '-3 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 7:		room_loc = '-2 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 8:		room_loc = '-2 -1 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 9:		room_loc = '-1 1 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 10:	room_loc = '-1 -1 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;

			case 11:	room_loc = '0 3 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL; room_pillarchance = 0.2;	room_minconnections = 1;	room_category = ROOM_CATEGORY_HALL;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;		break;
			case 12:	room_loc = '0 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL; room_pillarchance = 0.2;	room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 13:	room_loc = '0 1 0';			room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	break;
			case 14:	room_loc = '0 0 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL; room_pillarchance = 0.2;	room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 15:	room_loc = '0 -1 0';		room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	break;
			case 16:	room_loc = '0 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL; room_pillarchance = 0.2;	room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 17:	room_loc = '0 -3 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_side[7] = PILLARSIDE_PILLAR_SMALL; room_pillarchance = 0.2;	room_minconnections = 1;	room_category = ROOM_CATEGORY_HALL;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_CONNECTOR;	break;

			case 18:	room_loc = '1 1 0';			room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 19:	room_loc = '1 -1 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 20:	room_loc = '2 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;		break;
			case 21:	room_loc = '2 1 0';			room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;break;
			case 22:	room_loc = '3 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 23:	room_loc = '3 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;	
			case 24:	room_loc = '2 -1 0';		room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 25:	room_loc = '2 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 26:	room_loc = '3 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	break;
			case 27:	room_loc = '3 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_EXITONLY | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;			
		}	
	}	*/
/*	else
	if(areatype == 9)
	{
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.3;		
		area_numrooms = 22;
		area_maxconnections = 4;
		area_torchends_chancebonus = 0.2;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-2 2 0';		room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;		room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;
			case 2:		room_loc = '-2 1 0';		room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 3:		room_loc = '-2 0 0';		room_category = ROOM_CATEGORY_HALL;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[1] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL;	break;
			case 4:		room_loc = '-1 2 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 5:		room_loc = '-1 0 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 6:		room_loc = '0 3 0';			room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;
			case 7:		room_loc = '0 2 0';			room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 8:		room_loc = '1 2 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 9:		room_loc = '1 3 0';			room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL;	break;
			case 10:		room_loc = '2 2 0';			room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 11:		room_loc = '2 0 0';			room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 12:		room_loc = '3 2 0';			room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 13:		room_loc = '3 1 0';			room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;		room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 14:		room_loc = '3 0 0';			room_category = ROOM_CATEGORY_HALL;		room_side[0] = ROOMSIDE_WALL;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 15:		room_loc = '0 0 0';			room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 16:		room_loc = '0 -1 0';		room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 17:		room_loc = '0 -2 0';		room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 18:		room_loc = '0 -3 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 19:		room_loc = '1 0 0';			room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 20:		room_loc = '1 -1 0';		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 21:		room_loc = '1 -2 0';		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 22:		room_loc = '1 -3 0';		room_side[0] = ROOMSIDE_CONNECTOR;	room_side[1] = ROOMSIDE_TORCH;		room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
		}	
	}	*/	
/*	else
	if(areatype == 16)
	{
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.35;		
		area_numrooms = 20;
		area_maxconnections = 8;
		area_torchends_chancebonus = 0.1;
		area_pillarchance = 0;//0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-2 2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 2:		room_loc = '-2 1 0';		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	break;
			case 3:		room_loc = '-1 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 4:		room_loc = '-1 2 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 5:		room_loc = '-2 -1 0';		room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 6:		room_loc = '-2 -2 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;
			case 7:		room_loc = '-1 -2 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 8:		room_loc = '-1 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL;	break;
			case 9:		room_loc = '1 2 0';			room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 10:	room_loc = '1 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL;	break;
			case 11:	room_loc = '2 1 0';			room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	break;
			case 12:	room_loc = '2 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;		
			case 13:	room_loc = '1 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL;	break;		
			case 14:	room_loc = '1 -2 0';		room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;		
			case 15:	room_loc = '2 -2 0';		room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;		
			case 16:	room_loc = '2 -1 0';		room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_PRECONNECTED;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 17:	room_loc = '-2 0 0';		room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;	
			case 18:	room_loc = '0 2 0';			room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;	
			case 19:	room_loc = '0 -2 0';		room_category = ROOM_CATEGORY_ARCH;		room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_TORCH;	break;		
			case 20:	room_loc = '2 0 0';			room_category = ROOM_CATEGORY_ARCH;		room_angle = 1;		room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_TORCH;	break;					
		}	
	}	
	else
	if(areatype == 17)
	{
		area_category = AREA_CATEGORY_ROOM;
		area_rarity = 0.6;		
		area_numrooms = 12;
		area_maxconnections = 8;
		area_torchends_chancebonus = 0.3;
		area_pillarchance = 0;//0.75;
		
		switch(roomnum)
		{
			case 1:		room_loc = '-1 1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_CONNECTOR;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 2:		room_loc = '-1 0 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[2] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 3:		room_loc = '0 0 0';			room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 3;	room_side[3] = ROOMSIDE_TORCH;	break;
			case 4:		room_loc = '0 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR;		break;
			case 5:		room_loc = '1 -1 0';		room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	break;
			case 6:		room_loc = '1 0 0';			room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_side[0] = ROOMSIDE_TORCH;	break;
			case 7:		room_loc = '2 0 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR;	room_side[1] = ROOMSIDE_TORCH;	room_side[3] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 8:		room_loc = '2 1 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 9:		room_loc = '1 1 0';			room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 1;	room_side[1] = ROOMSIDE_TORCH;	break;
			case 10:	room_loc = '1 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance;	room_side[0] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	room_side[1] = ROOMSIDE_CONNECTOR;	room_side[2] = ROOMSIDE_TORCH;	break;
			case 11:	room_loc = '0 2 0';			room_side[6] = PILLARSIDE_PILLAR_SMALL;	room_pillarchance = area_pillarchance; room_side[1] = ROOMSIDE_CONNECTOR | ROOMSIDE_TORCH;	room_side[2] = ROOMSIDE_WALL | ROOMSIDE_TORCH;	break;
			case 12:	room_loc = '0 1 0';			room_category = ROOM_CATEGORY_ROOMCORNERINVERSION;	room_angle = 2;	room_side[2] = ROOMSIDE_TORCH;	break;
		}	
	}	*/
	
	roomsidefield = room_side[doornum];
	if(roomsidefield & ROOMSIDE_CONNECTOR)
	{
		ang_y = doornum*90;
		makevectors(ang);
		door_loc = v_forward;
		door_loc = RotateRoomVector(door_loc)*grid_roomwidth*0.5;
	}
	else
		door_loc = '0 0 0';

	room_loc_short = room_loc;
	room_loc = RotateRoomVector(room_loc);
	room_loc_x = room_loc_x*grid_roomwidth;
	room_loc_y = room_loc_y*grid_roomwidth;
	room_loc_z = room_loc_z*grid_roomheight;
}

/*void CreateImps(vector loc) =
{
	local entity e;
	local vector imp_ofs, ang;
	
	imp_ofs = randomvec();
	imp_ofs_z = 0;
	imp_ofs = normalize(imp_ofs)*random()*200;
	
	e = spawn();
	setmodel(e, imp_model);		
	setorigin(e, loc+imp_ofs);	
	ang = vectoangles(imp_ofs*-1);
	e.angles_y = ang_y;
}*/

vector ConvertChunkOriginToSingleUnit(vector org) =
{
	org_x = org_x/grid_chunkwidth;
	org_y = org_y/grid_chunkwidth;
	org_z = org_z/grid_chunkheight;
	
//	org = stov(vtos(org));	
	
	return org;
}

vector ConvertRoomOriginToSingleUnit(vector org) =
{
	org_x = org_x/grid_roomwidth;
	org_y = org_y/grid_roomwidth;
	org_z = org_z/grid_roomheight;
	
//	org = stov(vtos(org));

	return org;
}

string GetFilenameForChunk(vector loc) =
{
	local vector chunk_loc;
	local string filename;

	chunk_loc = GetChunkOriginForLoc(loc);
	chunk_loc = ConvertChunkOriginToSingleUnit(chunk_loc);
	
	filename = strcat("worlds/_", uri_escape(world_name));
	filename = strcat(filename, "/tiles/");
	filename = strcat(filename, vtos(chunk_loc));
	filename = strcat(filename, ".chu");
	
	return filename;
}

void ClearCurrentTile() =
{
	local float count;

	current_tile_exists = FALSE;
	current_tile_areanum = 0;
	current_tile_origin = '0 0 0';
	current_tile_areatype = 0;
	current_tile_roomnum = 0;
	current_tile_roomcategory = 0;
	current_tile_mapflags = 0;
	current_tile_angle = 0;

	current_tile_room_fog = 0;
	current_tile_room_terrain = 0;
	
	for(count = 0; count < 8; count+=1)
		current_tile_side[count] = 0;

	for(count = 0; count < 6; count+=1)
		current_tile_side_variant[count] = 0;	
	
	for(count = 0; count < 6; count+=1)
		current_tile_side_structural_health[count] = 0;
	
	if(debug_walls)
	for(count = 0; count < 6; count+=1)
		current_tile_side_debug_cmod[count] = '0 0 0';
	
	current_tile_objects = freezone(current_tile_objects);
}

float TileExistsAtLocation(vector loc) =
{
	local string filename, line, t;//, s_loc;
	local float file, numtokens, count, gotorg;
	local vector loc_units, org;
	
	filename = GetFilenameForChunk(loc);
	file = FileOpen(filename, FILE_READ);
	
	if(file == -1)
		return FALSE;

	loc_units = ConvertRoomOriginToSingleUnit(loc);
	
	for(line = fgets(file); line; line = fgets(file))
	{
		gotorg = FALSE;
		numtokens = tokenize(line);
		for(count = 0; count < numtokens && !gotorg; count+=2)
		{
			t = argv(count);
			switch(t)
			{
				case DT_ORIGIN:					org = stov(argv(count+1));			gotorg = TRUE;			break;
			}
		}
		
		if(vlen(org - loc_units) < 0.1)
		{
			fclose(file);
			return TRUE;
		}		
	}
	
	fclose(file);
	return FALSE;	
}

void GetTempTileStats(vector loc) =
{
	local string filename, line, t;
	local float file, count, numtokens, tt_areatype, tt_roomcategory;
	local vector loc_units, org;
	
	temp_tile_exists = FALSE;
	temp_tile_areatype = 0;
	temp_tile_roomcategory = 0;
	
	filename = GetFilenameForChunk(loc);
	file = FileOpen(filename, FILE_READ);
	
	if(file == -1)
		return;
	
	loc_units = ConvertRoomOriginToSingleUnit(loc);

	for(line = fgets(file); line; line = fgets(file))
	{
		numtokens = tokenize(line);
		for(count = 0; count < numtokens; count+=2)
		{
			t = argv(count);
			switch(t)
			{
				case DT_ORIGIN:					org = stov(argv(count+1));					break;
				case DT_AREATYPE:				tt_areatype = stof(argv(count+1));			break;
				case DT_TILECATEGORY:			tt_roomcategory = stof(argv(count+1));		break;
			}
		}
		
		if(vlen(org - loc_units) < 0.1)
		{
			temp_tile_exists = TRUE;
			temp_tile_areatype = tt_areatype;
			temp_tile_roomcategory = tt_roomcategory;
			break;
		}
	}
	
	fclose(file);	
}

void LoadTile(float numtokens, string line) =
{
	local float count, subcount, side, readingobjects;
	local string t, s;
	local vector vec;

	current_tile_exists = TRUE;
	for(count = 0; count < numtokens && !readingobjects; count=count+2+max(0, subcount-1))
	{
		subcount = 0;
		t = argv(count);
		
		switch(t)
		{
			case DT_ROOMNUM:			current_tile_areanum = stof(argv(count+1));		break;
			case DT_ORIGIN:					current_tile_origin = stov(argv(count+1));			break;
			case DT_AREATYPE:				current_tile_areatype = stof(argv(count+1));		break;
			case DT_TILENUM:				current_tile_roomnum = stof(argv(count+1));			break;
			case DT_TILECATEGORY:			current_tile_roomcategory = stof(argv(count+1));	break;
			case DT_TILEMAPFLAGS:			current_tile_mapflags = stof(argv(count+1));	break;
			case DT_TILEANGLE:				current_tile_angle = stof(argv(count+1));			break;
			case DT_TILETERRAIN:			current_tile_room_terrain = stof(argv(count+1));	break;
			case DT_TILEFOG:					current_tile_room_fog = stof(argv(count+1));	break;
			case DT_TILESIDES:				for(subcount = 0; subcount < 8; subcount+=1)	{	side = stof(argv(count+1+subcount));	current_tile_side[subcount] = side;	}	break;
			case DT_TILESIDES_VARIANT:		for(subcount = 0; subcount < 6; subcount+=1)	{	side = stof(argv(count+1+subcount));	current_tile_side_variant[subcount] = side;	}	break;
			case DT_TILESIDES_STRUCTHEALTH:	for(subcount = 0; subcount < 6; subcount+=1)	{	side = stof(argv(count+1+subcount));	current_tile_side_structural_health[subcount] = side;	}	break;
			
			// for wall debugging (shouldn't generate in a normal dungeon)
			case DT_TILESIDES_DEBUG_CMOD:		for(subcount = 0; subcount < 6; subcount+=1)	{	vec = stov(argv(count+1+subcount));	current_tile_side_debug_cmod[subcount] = vec;	
			
			//	print(vtos(vec));print(" : C\n");
			}	break;
				
				
				
			case DT_TILEOBJECTS:			readingobjects = TRUE;		break;
			

			

		}
	}
	
//	if(!current_tile_areanum)
//		print("loaded room w/o roomnum\n");
	
	if(tokenizebyseparator(line, DT_TILEOBJECTS) > 1)
	{
		s = argv(1);
		s = substring(s, 1, strlen(s)-1);
		current_tile_objects = zonecpy(current_tile_objects, s);
	}
	
	current_tile_origin_x = current_tile_origin_x*grid_roomwidth;
	current_tile_origin_y = current_tile_origin_y*grid_roomwidth;
	current_tile_origin_z = current_tile_origin_z*grid_roomheight;
}

string GetCurrentTileString() =
{
	local float count, side;
	local vector org, vec;
	local string s;
	
	org = ConvertRoomOriginToSingleUnit(current_tile_origin);
	
	//	if(!current_tile_areanum)
	//		print("saved room w/o roomnum\n");
	
	s = strcat(DT_ROOMNUM, " ", ftos(current_tile_areanum));
	s = strcat(s, " ", DT_ORIGIN, " ", vtos(org));
	s = strcat(s, " ", DT_AREATYPE, " ", ftos(current_tile_areatype));
	s = strcat(s, " ", DT_TILENUM, " ", ftos(current_tile_roomnum));
	s = strcat(s, " ", DT_TILECATEGORY, " ", ftos(current_tile_roomcategory));
	s = strcat(s, " ", DT_TILEMAPFLAGS, " ", ftos(current_tile_mapflags));
	s = strcat(s, " ", DT_TILEANGLE, " ", ftos(current_tile_angle));
	
	s = strcat(s, " ", DT_TILEFOG, " ", ftos(current_tile_room_fog));
	s = strcat(s, " ", DT_TILETERRAIN, " ", ftos(current_tile_room_terrain));
	
	s = strcat(s, " ", DT_TILESIDES);
	for(count = 0; count < 8; count+=1)
	{
		side = current_tile_side[count];
		s = strcat(s, " ", ftos(side));
	}

	s = strcat(s, " ", DT_TILESIDES_VARIANT);	
	for(count = 0; count < 6; count+=1)
	{
		side = current_tile_side_variant[count];
		s = strcat(s, " ", ftos(side));
	}	

	s = strcat(s, " ", DT_TILESIDES_STRUCTHEALTH);	
	for(count = 0; count < 6; count+=1)
	{
		side = current_tile_side_structural_health[count];
		s = strcat(s, " ", ftos(side));
	}		
	
	if(debug_walls)
	{
		s = strcat(s, " ", DT_TILESIDES_DEBUG_CMOD);
		for(count = 0; count < 6; count+=1)
		{
			vec = current_tile_side_debug_cmod[count];
			s = strcat(s, " ", vtos(vec));
		}
	}

	s = strcat(s, " ", DT_TILEOBJECTS);
	if(strlen(current_tile_objects) > 0)
		s = strcat(s, " ", current_tile_objects);
	

	
	return s;
}

void WriteTile(vector loc, float deletetile) =
{
	local float count, file, buf, buffersize, foundtile, numtokens, del, gotorg;
	local string filename, line, t;
	local vector org;
	
	buf = CreateBuffer();	
	
	filename = GetFilenameForChunk(loc);
	file = FileOpen(filename, FILE_READ);	
	if(file != -1)
	{
		loc = ConvertRoomOriginToSingleUnit(loc);
	
		for(line = fgets(file); line; line = fgets(file))
		{
			del = FALSE;
			gotorg = FALSE;
			numtokens = tokenize(line);
			for(count = 0; count < numtokens && !gotorg; count+=2)
			{
				t = argv(count);
				switch(t)
				{
					case DT_ORIGIN:					org = stov(argv(count+1));		gotorg = TRUE;			break;
				}
			}

			if(vlen(org - loc) < 0.1)
			{
				foundtile = TRUE;
				
				if(deletetile)
					continue;
				else
					line = GetCurrentTileString();
			}
			
			AddBufferString(buf, line, 0);
		}
		
		if(deletetile)
		if(!foundtile)
			print("DELETETILE ERROR: TILE NOT MATCHED IN CHUNK FILE\n");
		
		fclose(file);
	}
	else
	if(deletetile)
	{
		print("DELETETILE ERROR: LOOKING IN CHUNK THAT DOESN'T EXIST\n");
		return;
	}

	if(!deletetile)
	if(!foundtile)
		AddBufferString(buf, GetCurrentTileString(), 0);	
	
	file = FileOpen(filename, FILE_WRITE);
	buffersize = GetBufferSize(buf);
	for(count = 0; count < buffersize; count+=1)
	{
		line = GetBufferString(buf, count);
		line = strcat(line, "\n");
		fputs(file, line);		
	}
	
	DeleteBuffer(buf);
	buf = 0;
	fclose(file);	
}

void SetCurrentTile(vector loc) =
{
	local string filename, line, t;//, s_loc;
	local float file, count, side, numtokens, gotorg;
	local vector loc_units, org;

	ClearCurrentTile();
		
	filename = GetFilenameForChunk(loc);
	file = FileOpen(filename, FILE_READ);

	if(file == -1)
		return;
	
	loc_units = ConvertRoomOriginToSingleUnit(loc);

	for(line = fgets(file); line; line = fgets(file))
	{
		gotorg = FALSE;
		numtokens = tokenize(line);
		for(count = 0; count < numtokens && !gotorg; count+=2)
		{
			t = argv(count);
			switch(t)
			{
				case DT_ORIGIN:					org = stov(argv(count+1));		gotorg = TRUE;				break;
			}
		}
		
		if(vlen(org - loc_units) < 0.1)
		{
			LoadTile(numtokens, line);
			break;
		}		
	}	
	
	fclose(file);
}

void SetCurrentTileAsTile(entity tile) =
{
	local float side, count;
	local vector vec;
	
	current_tile_areanum = tile.tile_areanum;
	current_tile_origin = tile.origin;
	current_tile_areatype = tile.tile_areatype;
	current_tile_roomnum = tile.tile_roomnum;
	current_tile_roomcategory = tile.tile_room_category;
	current_tile_mapflags = tile.tile_room_mapflags;
	current_tile_angle = tile.tile_angle;
	
	current_tile_room_fog = tile.tile_room_fog;
	current_tile_room_terrain = tile.tile_room_terrain;
	
	for(count = 0; count < 8; count+=1)
	{
		side = tile.(tile_room_side[count]);
		current_tile_side[count] = side;
	}
	
	for(count = 0; count < 6; count+=1)
	{
		side = tile.(tile_room_side_variant[count]);
		current_tile_side_variant[count] = side;
	}
	
	for(count = 0; count < 6; count+=1)
	{
		side = tile.(tile_room_side_structural_health[count]);
		current_tile_side_structural_health[count] = side;
	}
	
	if(debug_walls)
	for(count = 0; count < 8; count+=1)
	{
		vec = tile.(tile_room_side_debug_cmod[count]);
		current_tile_side_debug_cmod[count] = vec;
	}
}

/*void SetCurrentArea(vector loc) =
{
	local string filename, line;//, s_loc;
	local float file, count, side;
	local vector loc_units;

	area_angle = 0;

	filename = GetFilenameForChunk(loc);
	file = fopen(filename, FILE_READ);

	if(file == -1)
	{
		print("ERROR FINDING AREA TILE\n");
		return;
	}
	
	loc_units = ConvertRoomOriginToSingleUnit(loc);

	for(line = fgets(file); line; line = fgets(file))
	{
		tokenize(line);
		if(vlen(stov(argv(0)) - loc_units) < 0.1)
		{
			area_angle = stof(argv(12));
			break;
		}
	}
	
	fclose(file);
}*/

void RemoveWall(float wallnum) =
{
	local float ctside;
	local vector ang, loc;
	local entity wall;
	
	ctside = current_tile_side[wallnum];
	ctside = ctside - (ctside & ROOMSIDE_WALL);
	ctside = ctside - (ctside & ROOMSIDE_TORCH);
	current_tile_side[wallnum] = ctside;	
}

void CreateTorch(float wallnum, float pillarside) =
{
	local float side;

	side = current_tile_side[wallnum];
	
	if(wallnum <= 5)
		side = side | ROOMSIDE_TORCH;
	else
		side = side | pillarside;
	
	current_tile_side[wallnum] = side;
}

float ShouldCreateTorch(float category, float wallnum, float roomnum) =
{
	local float rightwall, wallside, rightwallside, spawnchancebonus;

//	wallside = current_tile_side[wallnum];
	
//	if(wallside & ROOMSIDE_ARCH)
//		return FALSE;
	
/*	if(wallnum == 5)
	if((current_tile_origin-dungeon_start)*(current_tile_origin-dungeon_start) <= 0.1)
		return TRUE;*/

	wallside = room_side[wallnum];	

	if(wallside & ROOMSIDE_NOTORCH)
		return FALSE;	
	
	if(room_category & ROOM_CATEGORY_CORNER)
		return TRUE;
		
	if(!(((wallside & ROOMSIDE_CONNECTOR) && !(category & AREA_CATEGORY_SURFACE)) || (wallside & ROOMSIDE_WALL) || (wallside & ROOMSIDE_ARCH)))
		return FALSE;
		
/*	if(wallnum < 4)
	{
		rightwall = wallnum-1;
		if(rightwall < 0)
			rightwall += 4;

		rightwallside = room_side[rightwall];
			
		if(!(wallside & ROOMSIDE_WALL) && !(wallside & ROOMSIDE_CONNECTOR) && !(rightwallside & ROOMSIDE_CONNECTOR))
			return FALSE;
		
		if(rightwallside & ROOMSIDE_WALL)
			return FALSE;
	}
	else
	{*/
//		if(!(wallnum == 6 || wallnum == 7))
//		if(!(wallside & ROOMSIDE_TORCH))
//			return FALSE;
//	}
	
/*	if(wallnum < 4)
	{
		wallnum = wallnum-1;
		if(wallnum < 0)
			wallnum = 3;
		rightwallside = room_side[wallnum];

		if((category & AREA_CATEGORY_ROOM) && (rightwallside & ROOMSIDE_CONNECTOR) && !(wallside & ROOMSIDE_CONNECTOR))
			spawnchancebonus = -0.5;
		else
		if(roomnum == 1 || roomnum == area_numrooms)
			spawnchancebonus = area_torchends_chancebonus;
	}*/
	
	if(random() <= newarea_chance_torch+spawnchancebonus)
	{
		newarea_chance_torch = CHANCE_TORCH_MIN;
		return TRUE;
	}
		
	newarea_chance_torch = min(CHANCE_TORCH_MAX, newarea_chance_torch+CHANCE_TORCH_INCREMENT);
		
	return FALSE;
}

float ShouldCreatePillar() =
{
	if(!room_pillarchance)
		return FALSE;

	if(random() <= room_pillarchance)
		return TRUE;
		
	return FALSE;
}

void RemovePillars() =
{
	local float side0, side1, side2, side3;

	if((area_category & AREA_CATEGORY_HALL) || (room_category & ROOM_CATEGORY_HALL))
	{
		side0 = current_tile_side[0];
		side1 = current_tile_side[1];
		side2 = current_tile_side[2];
		side3 = current_tile_side[3];

		if((side0 & ROOMSIDE_WALL) && (side2 & ROOMSIDE_WALL) && !(side1 & ROOMSIDE_WALL) && !(side3 & ROOMSIDE_WALL))
			return;
			
		if((side1 & ROOMSIDE_WALL) && (side3 & ROOMSIDE_WALL) && !(side0 & ROOMSIDE_WALL) && !(side2 & ROOMSIDE_WALL))
			return;	
	}
		
	current_tile_side[6] = 0;
	current_tile_side[7] = 0;
}

void CreateWall(float wallnum, vector cmod) =
{
	local entity e;
	local vector loc, ang, oldloc;
	local float side, leftwallnum, rightwallnum, walldecorated, numwalldecovariants, maxattempts, count, r, chance, decoration, wallvar;
	
	while(wallnum > 3)
		wallnum -= 4;

	side = current_tile_side[wallnum];
	side = side - (side & ROOMSIDE_CONNECTOR);
	side = side - (side & ROOMSIDE_ARCH);
	side = side | ROOMSIDE_WALL;
	current_tile_side[wallnum] = side;
	current_tile_side_structural_health[wallnum] = 1;
	
	if(debug_walls)
		current_tile_side_debug_cmod[wallnum] = cmod;

/*	if(random() <= newarea_walldecochance)
	{
		numwalldecovariants = 0;//2;
		maxattempts = min(numwalldecovariants, 10);
		
		for(count = 0; count < maxattempts; count+=1)
		{
			r = max(1, ceil(random()*numwalldecovariants));
			switch(r)
			{
		//		case 1:		decoration = FALSE;		if(random() <= 0.15) {	current_tile_side_structural_health[wallnum] = 2;	chance = 1;		}	break;
		//		case 2:		decoration = FALSE;		if(random() <= 0.05) {	current_tile_side_structural_health[wallnum] = 1;	chance = 1;		}	break;
			}

			if(random() <= chance)
			{
				walldecorated = TRUE;
				current_tile_side_variant[wallnum] = decoration;
				newarea_walldecochance = CHANCE_WALLDECO_MIN;
				break;
			}
		}
	}
	
	if(!walldecorated)
		newarea_walldecochance = min(CHANCE_WALLDECO_MAX, newarea_walldecochance+CHANCE_WALLDECO_INCREMENT);
	*/
	
	leftwallnum = wallnum+1;
	if(leftwallnum > 3)
		leftwallnum-=4;
	rightwallnum = wallnum-1;
	if(rightwallnum < 0)
		rightwallnum = 3;
			
/*	side = current_tile_side[leftwallnum];
	if(side & ROOMSIDE_TORCH)
	{
		side -= side & ROOMSIDE_TORCH;
		current_tile_side[leftwallnum] = side;

		side = current_tile_side[rightwallnum];
		if(!(side & ROOMSIDE_WALL))
		{
			side = current_tile_side[wallnum];
			side = side | ROOMSIDE_TORCH;
			current_tile_side[wallnum] = side;
		}
	}*/

	generatingobjectsforwall = wallnum+1;
	GenerateRandomObjects();
	generatingobjectsforwall = FALSE;
	
	
	side = current_tile_side_variant[wallnum];
	if(side & WALL_SURFACE_ROCK)
	{
		oldloc = current_tile_origin;
		
		WriteTile(current_tile_origin, FALSE);
		
		ang_y = (wallnum-1)*90;
		makevectors(ang);
		
		loc = oldloc + v_forward*grid_roomwidth;
		
		SetCurrentTile(loc);
		side = current_tile_side[wallnum];
		side = side | ROOMSIDE_WALL;
		current_tile_side[wallnum] = side;
		current_tile_side_structural_health[wallnum] = 1;
		
		WriteTile(loc, FALSE);
		
		makevectors(ang);
		loc = oldloc + v_forward*grid_roomwidth*-1;
		SetCurrentTile(loc);
		side = current_tile_side[wallnum];
		side = side | ROOMSIDE_WALL;
		current_tile_side[wallnum] = side;
		current_tile_side_structural_health[wallnum] = 1;
		
		WriteTile(loc, FALSE);		
		
		SetCurrentTile(oldloc);
	}
}

float ShouldCreateWall(float wallnum, vector newconnectingroomloc, float connectingfrom_area_category) =
{
	local vector ang, loc, oldloc;
	
	if(connectingfrom_area_category & AREA_CATEGORY_SURFACE) 
	{
	//	if(!current_areagroup.sealfloor)
	//		return FALSE;

		GetTempTileStats(newconnectingroomloc);
		if(temp_tile_roomcategory & ROOM_CATEGORY_SURFACE)
			return FALSE;
	}
		
	return TRUE;
}

void CreateArch(float wallnum) =
{
	local entity e;
	local float side, leftwallnum, rightwallnum, walldecorated, numwalldecovariants, maxattempts, count, r, chance, decoration;
	local vector loc, ang;
	
	while(wallnum > 3)
		wallnum -= 4;

	side = current_tile_side[wallnum];
//	side = side - (side & ROOMSIDE_CONNECTOR);
//	side = side - (side & ROOMSIDE_TORCH);


	side = side | ROOMSIDE_ARCH;
	current_tile_side[wallnum] = side;

	if(debug_walls)
		current_tile_side_debug_cmod[wallnum] = '1 1 0';
	
}

void CreateLight(vector loc, float rad, vector light_ofs) =
{
	local entity e;

	e = spawn();
	setorigin(e, loc + light_ofs);
	e.light_lev = rad;
	e.color = '1 0.77 0.33';
	e.pflags = PFLAGS_FULLDYNAMIC;
}

void RemoveTile(vector loc) =
{
	local entity tile;
	
	current_areagroup.tiles_onfloor -= 1;
	tiles_total -= 1;
	WriteTile(loc, TRUE);
}

void ChangeEntranceToHall(vector roomloc, float sidenum) =
{
	local float count, side, sideL, sideR, wallnum;
	local vector org, ang;
	
	ang_y = sidenum*90;
	makevectors(ang);
	org = roomloc+v_forward*grid_roomwidth;
	GetTempTileStats(org);
	GetStatsForAreaType(temp_tile_areatype, 0, 0);
	
	if(area_category & AREA_CATEGORY_ROOM)
		return;
	
	area_angle = sidenum;
	current_tile_areatype = 1;
	GetStatsForAreaType(current_tile_areatype, 1, 0);
	current_tile_roomcategory = 0;
	
	sideL = sidenum+1;
	if(sideL > 3)
		sideL = 0;

	sideR = sidenum-1;
	if(sideR < 0)
		sideR = 3;
		
	for(count = 0; count < 4; count+=1)
	{
		if(count == sideL || count == sideR)
		{
			side = current_tile_side[count];	
			side = side | ROOMSIDE_WALL;
			current_tile_side[count] = side;
			current_tile_side_structural_health[count] = 3;
		}
	}

	current_tile_objects = freezone(current_tile_objects);
	
	for(count = 0; count < 6; count+=1)
	{
		if(count == 4)
			continue;
			
		if(count > 3)
		if(current_tile_roomcategory & ROOM_CATEGORY_CORNER)
			continue;
			
		wallnum = count;
		if(wallnum < 4)
		{
			wallnum += area_angle;
			if(wallnum > 3)
				wallnum -= 4;
		}		
			
	//	if(ShouldCreateTorch(area_category, count, 1))
	//	{
	//		CreateTorch(wallnum);
	//		newarea_numtorches+=1;
	//	}
	}
	
	GenerateRandomObjects();
	WriteTile(roomloc, FALSE);
}

//float numlights;

void GeneratePillars() =
{
	local float side, count;
	
	side = room_side[6];
	if(side)
	if(ShouldCreatePillar())
	for(count = 6; count < 8; count+=1)
	{
		side = room_side[count];
		current_tile_side[count] = side;	
	}		
}

void CreateNewRoomForArea(entity areagroup, float areatype, vector newarealoc, float roomnum, vector newconnectingroomloc, vector newconnectionloc) =
{	
	local float count, roomsidefield, roomconnections, wallnum, side, newside, sidevar, pillar1_side, pillar2_side, unbreakableleftwall, unbreakablerightwall;
	local vector spawn_newconnectingroomloc, spawn_newconnectionloc, light_ofs;
	local entity e;
	local string s;

	local float w;
	
	
	tiles_total += 1;
	areagroup.tiles_onfloor += 1;

	if(areagroup.areagroup_num == 1)
		worldstat_numsurfacetiles += 1;
	
//	GetStatsForAreaType(areatype, 1, 0);
	
	GetStatsForAreaType(areatype, roomnum, 0);
	current_tile_exists = TRUE;
	current_tile_origin = newarealoc + room_loc;
	current_tile_areanum = newareanum;
	if(!current_tile_areanum)
		print("creating w/o areanum?\n");
	current_tile_areatype = areatype;
	current_tile_roomnum = roomnum;
	current_tile_roomcategory = room_category;
	current_tile_mapflags = room_mapflags;
	
	if(area_category & AREA_CATEGORY_HALL)
		current_tile_roomcategory = current_tile_roomcategory | ROOM_CATEGORY_HALL;
	
	if(area_category & AREA_CATEGORY_SURFACE)
		current_tile_roomcategory = current_tile_roomcategory | ROOM_CATEGORY_SURFACE;
	
//	if((room_category & ROOM_CATEGORY_CORNER) || (area_category & AREA_CATEGORY_ENTRANCE))
//	{
		current_tile_angle = room_angle+area_angle;
		
		if(current_tile_angle > 3)
			current_tile_angle -= 4;
//	}
//	else
//		current_tile_angle = 0;
		
	current_tile_room_fog = room_fog;	
	current_tile_room_terrain = room_terrain;	
		float leftwall;
	for(count = 0; count < 8; count+=1)
	{
		if(count < 4)
		{
			wallnum = count+current_tile_angle;
			if(wallnum > 3)
				wallnum -= 4;
		}
		else
			wallnum = count;

		current_tile_side[wallnum] = 0;			
		side = room_side[count];
		sidevar = room_side_variant[count];
		newside = 0;

		if(sidevar & WALL_SURFACE_ROCK)
		{
			if(side & ROOMSIDE_WALL_LEFT)
			{
		//		print("set left?\n");
				newside = newside | ROOMSIDE_WALL_LEFT;
				
				}
			if(side & ROOMSIDE_WALL_RIGHT)
			{
		//		print("set right?\n");
				newside = newside | ROOMSIDE_WALL_RIGHT;		
			//	leftwall = wallnum+1;
				}
		}
		
		if(wallnum == 4 || wallnum == 5)
		{
			if(side & ROOMSIDE_OPEN)
				newside = newside | ROOMSIDE_OPEN;	
			if(side & ROOMSIDE_STAIRS)
				newside = newside | ROOMSIDE_STAIRS;
			if(side & ROOMSIDE_ROOF)
				newside = newside | ROOMSIDE_ROOF;
		}
	
		current_tile_side[wallnum] = newside;		
	}
	
/*	if(leftwall)
	{
		side = current_tile_side[leftwall-1];
		print("side B: ");print(ftos(side));print("\n");
	}*/
	
/*	side = room_side[4];
	newside = 0;
	if(side & ROOMSIDE_OPEN)
		newside = newside | ROOMSIDE_OPEN;
	current_tile_side[4] = newside;
		
	side = room_side[5];
	newside = 0;
	if(side & ROOMSIDE_OPEN)
		newside = newside | ROOMSIDE_OPEN;
	if(side & ROOMSIDE_STAIRS)
		newside = newside | ROOMSIDE_STAIRS;
	current_tile_side[5] = newside;*/
	
/*	roomsidefield = room_side[6];
	if(roomsidefield)
	if(ShouldCreatePillar())
	for(count = 6; count < 8; count+=1)
	{
		roomsidefield = room_side[count];
		current_tile_side[count] = roomsidefield;	
	}		*/
		
	for(count = 0; count < 6; count+=1)
	{
		wallnum = count;

		if(count < 4)
		{
			wallnum += current_tile_angle;
			if(wallnum > 3)
				wallnum -= 4;
		}
		
		side = room_side_variant[count];
		current_tile_side_variant[wallnum] = side;
		
		if(debug_walls)
			current_tile_side_debug_cmod[count] = '0 0 0';
	}
		
	for(count = 0; count < 6; count+=1)
	{
		unbreakableleftwall = unbreakablerightwall = 0;
		
		if((area_category & AREA_CATEGORY_ENTRANCE) || (room_category & ROOM_CATEGORY_ARCH))
		{
			unbreakableleftwall = current_tile_angle+1;
			if(unbreakableleftwall > 3)
				unbreakableleftwall = 0;
			unbreakablerightwall = current_tile_angle-1;
			if(unbreakablerightwall < 0)
				unbreakablerightwall = 3;
			unbreakableleftwall+=1;
			unbreakablerightwall+=1;
		}
		
		roomsidefield = room_side[count];
		if((unbreakableleftwall && count == unbreakableleftwall-1) || (unbreakablerightwall && count == unbreakablerightwall-1))
			current_tile_side_structural_health[count] = -1;
		else
			current_tile_side_structural_health[count] = 0;		
	}
		
	current_tile_objects = freezone(current_tile_objects);	

	for(count = 0; count < 4; count+=1)
	{
		if(!(room_category & ROOM_CATEGORY_CORNER))
		{
			roomsidefield = room_side[count];

			if((roomsidefield & ROOMSIDE_WALL) && !(roomsidefield & ROOMSIDE_ARCH))
				CreateWall(count+area_angle, '0 0 1');
			else
			if(((roomsidefield & ROOMSIDE_CONNECTOR) && !(area_category & AREA_CATEGORY_SURFACE)) || (roomsidefield & ROOMSIDE_ARCH))
		//	if(!(area_category & AREA_CATEGORY_SURFACE))	
				CreateArch(count+area_angle);
		}
	}
	
/*		GetStatsForAreaType(areatype, roomnum, 0);
		if(areatype == -2)
		if(room_loc_short == '-1 0 -1')
		{
			w = 3+area_angle;
			if(w > 3)
				w -= 4;
			side = current_tile_side[w];
			print(vtos(newarealoc+room_loc));print(" - sideA: ");print(ftos(side));print("\n");
		}*/
	
	for(count = 0; count < 6; count+=1)
	{
		if(count == 4)
			continue;
	
		if(count <= 5)
		if(room_category & ROOM_CATEGORY_CORNER)
			continue;

		wallnum = count;
		if(wallnum < 4)
		{
			wallnum += area_angle;
			if(wallnum > 3)
				wallnum -= 4;
		}		
		
		if(ShouldCreateTorch(area_category, count, roomnum))
		{
			CreateTorch(wallnum, 0);
			newarea_numtorches+=1;
		}
	}	
	
	pillar1_side = current_tile_side[6];
	pillar2_side = current_tile_side[7];
	
	if(pillar1_side)
	{
		for(count = PILLARSIDE_TORCH_0; count <= PILLARSIDE_TORCH_3; count = count*2)
		{
			if(ShouldCreateTorch(area_category, 6, roomnum))
			{
				CreateTorch(6, count);
				newarea_numtorches+=1;
			}			
		}
	}

	if(pillar2_side)
	{
		for(count = PILLARSIDE_TORCH_0; count <= PILLARSIDE_TORCH_3; count = count*2)
		{
			if(ShouldCreateTorch(area_category, 7, roomnum))
			{
				CreateTorch(7, count);
				newarea_numtorches+=1;
			}			
		}
	}	
	
	GenerateRandomObjects();

//	if(!(room_category & ROOM_CATEGORY_CORNER))
	for(count = 0; count < 6; count+=1)
	{
		roomsidefield = room_side[count];
		GetStatsForAreaType(areatype, roomnum, count);
		spawn_newconnectingroomloc = newarealoc + room_loc + door_loc*2;
		spawn_newconnectionloc = newarealoc + room_loc + door_loc;

	/*	if(areatype == -2)
		if(roomnum == 4)
		if(count == 2)
		{
			print("placing arch\n");
			print("spawn_newconnectingroomloc: ");print(vtos(spawn_newconnectingroomloc));print("\n");
			print("spawn_newconnectionloc: ");print(vtos(spawn_newconnectionloc));print("\n");
		}*/
	
		if(!(roomsidefield & ROOMSIDE_CONNECTOR))
			continue;
		
		if(roomsidefield & ROOMSIDE_PRECONNECTED)
			continue;
		
		if(vlen(spawn_newconnectionloc - newconnectionloc) <= 1)
		{
			RemovePillars();
			continue;
		}
		
	/*	if(areatype == -2)
		if(roomnum == 4)
	//	if(room_loc_short == '1 0 0')
		{
			print("creating connection at arch?\n");
			print("wallnum: ");print(ftos(count));print("\n");
			print("roomside: ");print(ftos(roomsidefield));print("\n");
			print("spawn_newconnectingroomloc: ");print(vtos(spawn_newconnectingroomloc));print("\n");
			print("spawn_newconnectionloc: ");print(vtos(spawn_newconnectionloc));print("\n");
		}*/
		
/*		if(w <4)
		{
			w = count-area_angle;
			if(w < 0)
				w += 4;
			
			if(w == 3)
			{
				GetStatsForAreaType(areatype, roomnum, 0);
				if(areatype == -2)
				if(room_loc_short == '-1 0 -1')
				{
					w = 3+area_angle;
					if(w > 3)
						w -= 4;
					side = current_tile_side[w];
					print(vtos(newarealoc+room_loc));print(" - side(CREATE): ");print(ftos(side));print("\n");
				}
			}
		}*/
		
		s = ftos(roomnum);
		s = strcat(s, " ", vtos(spawn_newconnectingroomloc));
		s = strcat(s, " ", vtos(spawn_newconnectionloc));
		
		if(newconnectingroomloc == newarealoc + room_loc)
			roomconnections = 1;
		else
			roomconnections = 0;
		s = strcat(s, " ", ftos(roomconnections));
		
		AddBufferString(buf_roomgenerationchain, s, 0);

		areagroup.areagroup_pendingconnections += 1;
		
	//	print("area connection + ");print(ftos(areagroup.areagroup_num));print(" : ");print(ftos(areagroup.areagroup_pendingconnections));print("\n");
		
	}
	
/*	GetStatsForAreaType(areatype, roomnum, 0);
	if(areatype == -2)
	if(room_loc_short == '-1 0 -1')
	{
		w = 3+area_angle;
		if(w > 3)
			w -= 4;
		side = current_tile_side[w];
		print(vtos(newarealoc+room_loc));print(" - sideB: ");print(ftos(side));print("\n");
	}*/
	
/*		if(leftwall)
	{
		side = current_tile_side[leftwall-1];
		print("side C: ");print(ftos(side));print("\n");
	}*/
	
	WriteTile(current_tile_origin, FALSE);

	vector ang, oldloc, loc;	
	oldloc = current_tile_origin;

	GetStatsForAreaType(areatype, roomnum, 0);

	if(area_category & AREA_CATEGORY_SURFACE)
	{
		for(count = 0; count < 4; count+=1)
		{
			side = current_tile_side_variant[count];
			if(side & WALL_SURFACE_ROCK)
			{
				ang_y = count*90;
				makevectors(ang);	
				loc = oldloc + v_forward*grid_roomwidth;

				wallnum = count+2;
				if(wallnum > 3)
					wallnum -=4;
				
				SetCurrentTile(loc);
				if(current_tile_exists)
				{
					RemoveWall(wallnum);
					
					WriteTile(loc, FALSE);
				}
				SetCurrentTile(oldloc);	
			}
		}
	}
	

			
/*			if(leftwall)
	{
	SetCurrentTile(current_tile_origin);
		side = current_tile_side[leftwall-1];
		print("side D: ");print(ftos(side));print("\n");
	}	*/
	
}

/*float CanConnectAreaCategories(float area_category_from, float area_category_to) =
{
	if(area_category_from & AREA_CATEGORY_ROOM)
	if(!(area_category_to & AREA_CATEGORY_ENTRANCE))
		return FALSE;
		
	if(area_category_to & AREA_CATEGORY_ROOM)
	if(!(area_category_from & AREA_CATEGORY_ENTRANCE))
		return FALSE;
		
	if(area_category_from & AREA_CATEGORY_CORNER)
	if(area_category_to & AREA_CATEGORY_CORNER)
		return FALSE;

	return TRUE;
}*/

entity GetAreaGroupForNum(float num) =
{
	local entity e;
	
	for(e = list_areagroupchain; e; e = e.areagroupchain)
	{
		if(e.areagroup_num == num)
			break;
	}

	return e;
}

entity SpawnNewAreaGroup() =
{
	local entity areagroup;

	worldstat_numareagroups += 1;
	areagroup = spawn();
	areagroup.areagroup_num = worldstat_numareagroups;
	areagroup.areagroup_maxramps_down = max(1, ceil(random()*MAXGENERATEDRAMPSDOWNPERFLOOR*0.2 + MAXGENERATEDRAMPSDOWNPERFLOOR*0.8));
	areagroup.areagroup_maxtilesperfloor = max(1, ceil(random()*MAXGENERATEDTILESPERFLOOR*0.2 + MAXGENERATEDTILESPERFLOOR*0.8));
	areagroup.areagroup_maxfloorsperdungeon = max(1, ceil(random()*MAXGENERATEDFLOORS*0.2 + MAXGENERATEDFLOORS*0.8));
	
	AreaGroupChain_Add(areagroup);
	
	return areagroup;
}

void AddNewAreaToBuffer(float areatype, float floornum, vector newconnectingroomloc, vector newconnectionloc, vector newarealoc) =
{
	local float roomnum, maxconnections, sidenum, side;
	local string s;
	local entity areagroup;
	
	for(roomnum = 1; roomnum <= area_numrooms; roomnum+=1)
	{
		GetStatsForAreaType(areatype, roomnum, 0);
		if(room_loc_short_z == floornum)
		{
			for(sidenum = 0; sidenum < 6; sidenum+=1)
			{
				side = room_side[sidenum];
				if(side & ROOMSIDE_CONNECTOR)
					maxconnections +=1;
			}
		}
	}
	
	if((area_category & AREA_CATEGORY_ENTRANCE_DUNGEON) && floornum == -1)
	{
		areagroup = SpawnNewAreaGroup();
		worldstat_numdungeons += 1;
		areagroup.areagroup_root_num = worldstat_numdungeons;
		areagroup.areagroup_floornum = -1;
	}
	else
	if(areatype == AREATYPE_STAIRS_DOWN && floornum == -1)
	{
		areagroup = SpawnNewAreaGroup();
		current_areagroup.areagroup_numramps_down += 1;
		areagroup.areagroup_root_num = current_areagroup.areagroup_root_num;
		areagroup.areagroup_floornum = current_areagroup.areagroup_floornum - 1;
	}		
	else
	{
		maxconnections-=1;
		areagroup = current_areagroup;
	}
	
	if(areagroup.areagroup_floornum < worldstat_lowestfloor)
		worldstat_lowestfloor = areagroup.areagroup_floornum;	
	
	if(maxconnections > 0)
	{
		s = AREASTATS_TOKEN;
		
		s = strcat(s, " ", AREASTAT_AREATYPE);
		s = strcat(s, " ", ftos(areatype));
		
		s = strcat(s, " ", AREASTAT_ANGLE);
		s = strcat(s, " ", ftos(area_angle));
		
		s = strcat(s, " ", AREASTAT_MAXCONNECTIONS);
		s = strcat(s, " ", ftos(maxconnections));

		s = strcat(s, " ", AREASTAT_AREAGROUPNUM);
		s = strcat(s, " ", ftos(areagroup.areagroup_num));
		
		AddBufferString(buf_roomgenerationchain, s, 0);
	}
	
	for(roomnum = 1; roomnum <= area_numrooms; roomnum+=1)
	{
		GetStatsForAreaType(areatype, roomnum, 0);
		if(room_loc_short_z == floornum)
			CreateNewRoomForArea(areagroup, areatype, newarealoc, roomnum, newconnectingroomloc, newconnectionloc);	
	}
}

float FitNewArea(float areatype, float connectingdoorangle, vector newconnectingroomloc, vector connectedfromroomloc, vector newconnectionloc) =
{
	local float newarea_numrooms, rand_room, roomcount, rand_door, doorcount, roomsidefield, spaceoccupied, roomnum, oldareaangle, buflinenum, floornum, emptyfloor, foundroomforfloor;
	local vector newarealoc, newroomloc, loc, diff;
	local string s;
	
	newarea_numrooms = area_numrooms;

	rand_room = max(1, ceil(random()*area_numrooms));
	for(roomcount = 0; roomcount < newarea_numrooms; roomcount += 1)
	{
		rand_room += 1;
		if(rand_room > newarea_numrooms)
			rand_room = 1;		
	
		rand_door = min(3, floor(random()*4));
		for(doorcount = 0; doorcount < 4; doorcount+=1)
		{
			rand_door += 1;
			if(rand_door >= 4)
				rand_door = 0;
		
			GetStatsForAreaType(areatype, rand_room, rand_door);
			
			if(room_loc_short_z != 0)
				continue;
			
			roomsidefield = room_side[rand_door];
			if(!(roomsidefield & ROOMSIDE_CONNECTOR))
				continue;
				
			if(roomsidefield & ROOMSIDE_EXITONLY)
				continue;
		
			spaceoccupied = FALSE;
			
			area_angle = connectingdoorangle - rand_door;
			if(area_angle < 0)
				area_angle = area_angle + 4;

			GetStatsForAreaType(areatype, rand_room, rand_door);
			newarealoc = newconnectingroomloc - room_loc;
				
			for(roomnum = 0; roomnum < area_numrooms; roomnum+=1)
			{
				GetStatsForAreaType(areatype, roomnum+1, 0);
				
				newroomloc = newarealoc + room_loc;

			//	for(count = 0; count < 9; count+=1)
			//	{
			//		diff = newroomloc - newconnectingroomloc;
			//		if(diff*diff <= 1)
			//		if(count >= 6)
			//			continue;
				
				/*	switch(count)
					{
						case 0:		loc = '-1 1 0';		break;
						case 1:		loc = '-1 0 0';		break;
						case 2:		loc = '-1 -1 0';	break;
						case 3:		loc = '0 1 0';		break;
						case 4:	*/	loc = '0 0 0';	/*	break;
						case 5:		loc = '0 -1 0';		break;
						case 6:		loc = '1 1 0';		break;
						case 7:		loc = '1 0 0';		break;
						case 8:		loc = '1 -1 0';		break;
					}*/
					
					oldareaangle = area_angle;
					area_angle = connectingdoorangle;
					loc = RotateRoomVector(loc);
					area_angle = oldareaangle;
					
					loc = newroomloc + loc*grid_roomwidth;
					
					diff = loc - connectedfromroomloc;
					if(diff*diff <= 1)
						continue;
					
					if(TileExistsAtLocation(loc))
						spaceoccupied = TRUE;
						
			//		if(spaceoccupied)
			//			break;
			//	}
				
				if(spaceoccupied)
					break;
			}

			if(!spaceoccupied)
			{
				newareanum += 1;
				GetStatsForAreaType(areatype, 0, 0);
					
				for(floornum = 0; emptyfloor < 2; floornum = floornum*-1)
				{
					foundroomforfloor = FALSE;
				
					for(roomnum = 1; roomnum <= area_numrooms; roomnum+=1)
					{
						GetStatsForAreaType(areatype, roomnum, 0);
						if(room_loc_short_z == floornum)
						{
							foundroomforfloor = TRUE;
							AddNewAreaToBuffer(areatype, floornum, newconnectingroomloc, newconnectionloc, newarealoc);
							break;
						}
					}
					
					if(!foundroomforfloor)
						emptyfloor += 1;
					
					if(floornum >= 0)
						floornum+=1;
				}
			
				SetCurrentTile(connectedfromroomloc);
				GetStatsForAreaType(current_tile_areatype, current_tile_roomnum, 0);

				return TRUE;
			}
		}
	}
	
	return FALSE;
}

float CreateNewArea(float connectingfrom_area_category, float nextconnector_area_category, vector newconnectingroomloc, vector newconnectionloc, float spawn_roomconnections) =
{
	local float r, typesearchcount, roomsidefield, rand_room, rand_door, newareaattemptcount, areatype, doorcount, roomnum, spaceoccupied, count, oldareaangle, connectingdoorangle, roomcount,  rand_areacategory, num_areatypesforcategory, rand_areatypeforcategory, skipcount, buflinenum, createdungeon;
	local vector diff, newarealoc, newroomloc, ang, connectedfromroomloc, connection_ofs, loc;
	local string s;

	ang = vectoangles(newconnectionloc - newconnectingroomloc);
	connectingdoorangle = ang_y/90;
	
	connection_ofs = newconnectionloc - newconnectingroomloc;
	connectedfromroomloc = newconnectingroomloc + connection_ofs*2;

	if(current_areagroup.areagroup_num == 1)
	if(worldstat_numdungeons < MAXGENERATEDDUNGEONS)
	{
		if(random() <= newarea_chance_dungeon)
		{
			newarea_chance_dungeon = CHANCE_DUNGEON_MIN;
			createdungeon = TRUE;
		}
		else
			newarea_chance_dungeon = min(CHANCE_DUNGEON_MAX, newarea_chance_dungeon+CHANCE_DUNGEON_INCREMENT);
	}
	
	if(current_areagroup.sealfloor)
	{
		if(!(connectingfrom_area_category & AREA_CATEGORY_SURFACE))
		if(current_areagroup.areagroup_numramps_down < current_areagroup.areagroup_maxramps_down)
		{
			areatype = AREATYPE_STAIRS_DOWN;
			if(FitNewArea(areatype, connectingdoorangle, newconnectingroomloc, connectedfromroomloc, newconnectionloc))
				return TRUE;
		}
	}
	else	
	if(createdungeon)
	{
		areatype = AREATYPE_SURFACE_ENTRANCETODUNGEON;
		if(FitNewArea(areatype, connectingdoorangle, newconnectingroomloc, connectedfromroomloc, newconnectionloc))
			return TRUE;
	}
	else
	{
		if(nextconnector_area_category != -1)
			rand_areacategory = nextconnector_area_category;
		else
		{
			r = random();
		/*	if(connectingfrom_area_category & AREA_CATEGORY_STAIRS)
			{
				rand_areacategory = AREA_CATEGORY_HALL;
			}
			else*/
			if(connectingfrom_area_category & AREA_CATEGORY_ROOM)
			{
				if(r <= CHANCE_CREATEROOMFROMROOM)
					rand_areacategory = AREA_CATEGORY_ROOM;
				else
					rand_areacategory = AREA_CATEGORY_HALL;
			}
			else
			if(connectingfrom_area_category & AREA_CATEGORY_HALL)
			{
				if(r < CHANCE_CREATEROOMFROMHALL)
					rand_areacategory = AREA_CATEGORY_ROOM;
				else
					rand_areacategory = AREA_CATEGORY_HALL;
			}
			else
			if(connectingfrom_area_category & AREA_CATEGORY_SURFACE)
			{
				rand_areacategory = AREA_CATEGORY_SURFACE;
			}
		}
//	}
	
//	if(!sealfloor)
//	{
		for(count = 0; count < NUMAREATYPES; count+=1)
		{
			GetStatsForAreaType(count, 0, 0);
			if(area_category & rand_areacategory)
				num_areatypesforcategory += 1;
		}
		
		rand_areatypeforcategory = min(num_areatypesforcategory-1, floor(random()*num_areatypesforcategory));

		for(typesearchcount = 0; typesearchcount < NUMAREATYPES+rand_areatypeforcategory && newareaattemptcount < num_areatypesforcategory; typesearchcount+=1)
		{
			areatype = typesearchcount;
			if(areatype >= NUMAREATYPES)
				areatype = areatype - NUMAREATYPES;

			GetStatsForAreaType(areatype, 0, 0);
			if(!(area_category & rand_areacategory))
				continue;
				
			if(skipcount < rand_areatypeforcategory)
			{
				skipcount += 1;
				continue;
			}

			GetStatsForAreaType(areatype, 0, 0);
			
			if(!(connectingfrom_area_category & AREA_CATEGORY_STAIRS))
			if(random() > area_rarity)
			{
				newareaattemptcount+=1;
				typesearchcount = 0;
				skipcount = 0;
				rand_areatypeforcategory = min(num_areatypesforcategory-1, floor(random()*num_areatypesforcategory));
				GetStatsForAreaType(areatype, 0, 0);
				continue;
			}		
			
			if(FitNewArea(areatype, connectingdoorangle, newconnectingroomloc, connectedfromroomloc, newconnectionloc))
				return TRUE;
		}	
	}

	if(!ShouldCreateWall(connectingdoorangle+2, newconnectingroomloc, connectingfrom_area_category))
			return FALSE;

	CreateWall(connectingdoorangle+2, '1 0 0');
	
	return FALSE;
}

float	totalwallsforroom;
float totalarchesforroom;
float	lastopenedwall;
float	totalopenedwalls;
void GetPhysicalRoomStats(vector org) =
{
	local vector ang, loc;
	local float count, slot, side, sidenum, connectionnum, hasconnection, cornerside1, cornerside2;
	
	totalwallsforroom = 0;
	totalarchesforroom = 0;
	room_numconnections = 0;
	lastopenedwall = -1;
	totalopenedwalls = 0;

	for(count = 0; count < 10; count+=1)
		room_connection[count] = 0;
	
	if(current_tile_roomcategory & ROOM_CATEGORY_CORNER)
	{
		cornerside1 = current_tile_angle+2;
		if(cornerside1 > 3)
			cornerside1 -= 4;
		cornerside2 = current_tile_angle+3;
		if(cornerside2 > 3)
			cornerside2 -= 4;
	}
	
	for(count = 0; count < 4; count+=1)
	{
		side = current_tile_side[count];
		if(side & ROOMSIDE_WALL)
			totalwallsforroom += 1;
		else
		if(side & ROOMSIDE_ARCH)
			totalarchesforroom += 1;
		else
		if(!side)
		{
			if( ((current_tile_roomcategory & ROOM_CATEGORY_CORNER) && count != cornerside1 && count != cornerside2)
			|| !(current_tile_roomcategory & ROOM_CATEGORY_CORNER) )
			{
				lastopenedwall = count;
				totalopenedwalls+=1;
			}
		}
	}

/*	for(count = 0; count < 4; count+=1)
	{
		side = current_tile_side[count];
		if(side & ROOMSIDE_WALL)
			continue;
	
		slot = (count*2);
	
		ang_y = count*90;
		makevectors(ang);	
		loc = org + v_forward*grid_roomwidth;			

		GetTempTileStats(loc);
	
		if(temp_tile_exists)
		{
			if(!(temp_tile_roomcategory & ROOM_CATEGORY_CORNER))
				room_numconnections += 1;
			room_connection[slot] = temp_tile_roomcategory+1;
		}
	}
	
	for(count = 0; count < 4; count+=1)
	{
		side = current_tile_side[count];
		if(side & ROOMSIDE_WALL)
			continue;
		sidenum = count+1;
		if(sidenum > 3)
			sidenum-=4;
		side = current_tile_side[sidenum];
		if(side & ROOMSIDE_WALL)
			continue;	
	
		slot = count*2+1;
		
		ang_y = count*90;
		makevectors(ang);
		loc = org + v_forward*grid_roomwidth + v_right*grid_roomwidth*-1;
	
		GetTempTileStats(loc);

		if(temp_tile_exists)
		{
			connectionnum = slot-1;
			if(connectionnum < 0)
				connectionnum = 7;
			hasconnection = room_connection[connectionnum];
			if(!hasconnection)
				break;
				
			connectionnum = slot+1;
			if(connectionnum > 7)
				connectionnum = 0;
			hasconnection = room_connection[connectionnum];
			if(!hasconnection)
				break;
		
			if(!(temp_tile_roomcategory & ROOM_CATEGORY_CORNER))
				room_numconnections += 1;
			room_connection[slot] = temp_tile_roomcategory+1;	
		}
	}*/
}

void SetConnectionsForRoomBuffer(float buf, float areastartcount, float roomnum, float roomconnections) =
{
	local float count, buffersize, bufroomnum, len;
	local string s;
	
	buffersize = GetBufferSize(buf);
	for(count = areastartcount+1; count < buffersize; count+=1)
	{
		s = GetBufferString(buf, count);
		tokenize(s);
		
		if(argv(0) == AREASTATS_TOKEN)
			return;
		
		bufroomnum = stof(argv(0));
		
		if(bufroomnum == roomnum)
		{
			len = strlen(s)-strlen(argv(3));
		
			s = strcat(substring(s, 0, len), ftos(roomconnections));
			SetBufferString(buf, count, s);
		}
	}
}

float stuck;
void CreateDungeonAreas() =
{
	local float oldlastopenedwall, buf, buf_b, bufcount, count, areabufcheckcount, tokencount, numtokens, buffersize, spawn_roomconnections, areaconnections, maxareaconnections, nextconnector_area_category, rand_areaconnection, areastartcount, wallcount, connectioncount, lastconnectioncount, lastsidehaswall, wallnum, haswall, hasconnection, areatype, roomnum, lastroomnum, cornercount, slot, side, sidefield, connectionside, loopcount, finalbuffercheck, numtorches, writetoareatile, removeareagroup, areastat_angle;
	local vector spawn_newconnectingroomloc, spawn_newconnectionloc, ang, loc, pos, dist;
	local string s, t;
	local entity roomtile, diagroomtile, e, areagroup, nextareagroup;

	prev_tiles_total = tiles_total;
	
	buf = CreateBuffer();

	buffersize = GetBufferSize(buf_roomgenerationchain);
	for(count = 0; count < buffersize; count+=1)
	{
		s = GetBufferString(buf_roomgenerationchain, count);
		AddBufferString(buf, s, 0);
	}
	
	DeleteBuffer(buf_roomgenerationchain);
	buf_roomgenerationchain = CreateBuffer();
	
	rand_areaconnection = -1;

	buffersize = GetBufferSize(buf);
	for(count = 0; count < buffersize; count+=1)
	{
		writetoareatile = FALSE;
	
		if(rand_areaconnection != -1)
		{
			areabufcheckcount += 1;
			bufcount = count + rand_areaconnection;
			if(bufcount > areastartcount + maxareaconnections)
				bufcount = bufcount - maxareaconnections;
				
			if(areabufcheckcount >= maxareaconnections)
				rand_areaconnection = -1;
		}
		else
			bufcount = count;
		
		s = GetBufferString(buf, bufcount);
		numtokens = tokenize(s);
		
		if(argv(0) == AREASTATS_TOKEN)
		{
			areastartcount = count;
			areabufcheckcount = 0;
			nextconnector_area_category = -1;
			lastroomnum = 0;
		
			if(count >= MAXGENERATEDTILESPERTICK)
				break;

			for(tokencount = 1; tokencount < numtokens; tokencount+=2)
			{
				t = argv(tokencount);
			
				switch(t)
				{
					case AREASTAT_AREATYPE:
						areatype = stof(argv(tokencount+1));
						break;
						
					case AREASTAT_ANGLE:
						areastat_angle = stof(argv(tokencount+1));
						break;
						
					case AREASTAT_MAXCONNECTIONS:
						areaconnections = maxareaconnections = stof(argv(tokencount+1));
						rand_areaconnection = max(1, ceil(random()*maxareaconnections));
						break;
				
					case AREASTAT_NEXTCONNECTOR:
						nextconnector_area_category = stof(argv(tokencount+1));
						break;
						
					case AREASTAT_AREAGROUPNUM:
					
					/*	if(current_areagroup)
						if(current_areagroup.areagroup_pendingconnections <= 0)
						{
							print("REMOVING AREAGROUP: ");print(ftos(current_areagroup.areagroup_num));print("\n");
						
							AreaGroupChain_Remove(current_areagroup);
							Remove(current_areagroup);
							current_areagroup = world;	
						}*/
							
						current_areagroup = GetAreaGroupForNum(stof(argv(tokencount+1)));
						areagroup = current_areagroup;
						if(!current_areagroup)
						{
							print("^1AREAGROUP NOT FOUND! : ");
							print(" ");print(argv(tokencount+1));print("\n");
						}
						break;
				}
			}				
				
			if(current_areagroup.areagroup_num == 1)	// is surface
			{
				if(current_areagroup.tiles_onfloor+1 >= MAXGENERATEDTILESFORSURFACE)
				if(worldstat_numdungeons >= MAXGENERATEDDUNGEONS)
				{
					current_areagroup.sealfloor = TRUE;
					current_areagroup.sealdungeon = TRUE;
				}
			}
			else
			if(current_areagroup.tiles_onfloor+1 >= current_areagroup.areagroup_maxtilesperfloor)//MAXGENERATEDTILESPERFLOOR)
			{
				if(current_areagroup.areagroup_floornum <= current_areagroup.areagroup_maxfloorsperdungeon*-1)
					current_areagroup.sealdungeon = TRUE;
				else
					current_areagroup.sealfloor = TRUE;
			}
			
//			if(!sealdungeon)
//			if(tiles_total+1 >= MAXGENERATEDTILES)
//				sealdungeon = TRUE;



			continue;
		}
		
		roomnum = stof(argv(0));
		spawn_newconnectingroomloc = stov(argv(1));
		spawn_newconnectionloc = stov(argv(2));	
		spawn_roomconnections = stof(argv(3));

		loc = spawn_newconnectionloc + (spawn_newconnectionloc - spawn_newconnectingroomloc);
		SetCurrentTile(loc);
		
	local float w;
	
		if(roomnum)
		if(current_tile_exists)
		{
		/*				GetStatsForAreaType(areatype, roomnum, 0);
						sidefield = room_side[wallnum];

						if(areatype == -2)
						if(room_loc_short == '-1 0 -1')
						{
						//	if(wallnum == 3)
						//	{
								w = 3+areastat_angle;
								if(w > 3)
									w -= 4;
								sidefield = current_tile_side[w];
								print(vtos(loc));print(" - side(wallcheck): ");print(ftos(sidefield));print("\n");
						//	}
						}*/
		
			GetStatsForAreaType(areatype, roomnum, 0);
			
			ang = vectoangles(spawn_newconnectingroomloc - spawn_newconnectionloc);			
			wallnum = ang_y/90-areastat_angle;
			if(wallnum < 0)
				wallnum+=4;
			sidefield = room_side[wallnum];

			if(!current_areagroup.sealdungeon
		//	&& loc_z <= current_areagroup.areagroup_floornum*grid_roomheight 
			&&	areaconnections
			&&	( (spawn_roomconnections < room_minconnections)
				|| ((area_category & AREA_CATEGORY_ROOM) && random() <= CHANCE_ROOMSPLIT)
				|| ((area_category & AREA_CATEGORY_HALL) && random() <= CHANCE_HALLSPLIT)
				|| ((area_category & AREA_CATEGORY_SURFACE) && random() <= CHANCE_SURFACESPLIT)
				|| ((area_category & AREA_CATEGORY_SURFACE) && current_areagroup.areagroup_pendingconnections < 5)))
			{	
				if(CreateNewArea(area_category, nextconnector_area_category, spawn_newconnectingroomloc, spawn_newconnectionloc, spawn_roomconnections))
				{
					areaconnections -= 1;
					spawn_roomconnections += 1;
					SetConnectionsForRoomBuffer(buf, areastartcount, roomnum, spawn_roomconnections);
				}
			}
			else
		//	if(!(area_category & AREA_CATEGORY_SURFACE))
			if(ShouldCreateWall(ang_y/90, spawn_newconnectingroomloc, area_category))
			{
				if((area_category & AREA_CATEGORY_SURFACE) && areagroup.sealfloor)
					CreateWall(wallnum+areastat_angle, '1 0.3 0');
				else
					CreateWall(wallnum+areastat_angle, '0 1 0');
			}

			GetStatsForAreaType(areatype, roomnum, 0);
			GetPhysicalRoomStats(loc);
			
	/*		if(room_numconnections <= 1 &&
			((area_category & AREA_CATEGORY_ENTRANCE)
			||	( ((area_category & AREA_CATEGORY_HALL) || (room_category & ROOM_CATEGORY_HALL))
				&& (((room_category & ROOM_CATEGORY_CORNERCONNECTOR) && totalwallsforroom > 1)
					|| (!(room_category & ROOM_CATEGORY_CORNERCONNECTOR) && totalwallsforroom > 2))
				&& !totalarchesforroom)) )*/

		//	if((area_category & AREA_CATEGORY_HALL)
		//	&& !totalarchesforroom
		//	&& totalwallsforroom == 3)// || ((room_category & ROOM_CATEGORY_CORNER) && totalwallsforroom > 0))
		//	{
			//	while(area_category & AREA_CATEGORY_HALL)
			//	&& !totalarchesforroom
			//	&& totalwallsforroom == 3)
			//	{
			
				while( (area_category & AREA_CATEGORY_HALL)
				&& ( (!totalarchesforroom
				&& totalwallsforroom == 3)
				|| ((current_tile_roomcategory & ROOM_CATEGORY_CORNER)
				&& !totalarchesforroom
				&& totalwallsforroom == 1) ) )
				{
	/*			lastconnectioncount = 0;
			
				while(room_numconnections <= 1 && current_tile_exists)
				{
					for(connectioncount = 0; connectioncount < 8; connectioncount+=1)
					{
						if(connectioncount < 4)
						{
							side = current_tile_side[connectioncount];
							if(side & ROOMSIDE_WALL)
								RemoveWall(connectioncount);
						}
						
						side = room_connection[connectioncount];
						sidefield = side-1;
						if(side)// && !(sidefield & ROOM_CATEGORY_CORNER))
							hasconnection = TRUE;
						else
							hasconnection = FALSE;
						
						if(hasconnection)
						if(connectioncount != lastconnectioncount-1)
						{
							lastconnectioncount = connectioncount+4;
							if(lastconnectioncount > 7)
								lastconnectioncount = lastconnectioncount-8;
							lastconnectioncount = lastconnectioncount+1;*/
							
					/*		for(cornercount = 0; cornercount < 4; cornercount+=1)
							{
								slot = cornercount*2;
								side = room_connection[slot];
								sidefield = side-1;
								room_connection[slot] = FALSE;
								if(side)
								if(sidefield & ROOM_CATEGORY_CORNER)
								{
									ang_y = cornercount*90;
									makevectors(ang);
									RemoveTile(loc + v_forward*grid_roomwidth);
								}
							}*/
							
							RemoveTile(loc);
							
						//	ang_y = floor(connectioncount/2)*90;
							ang_y = lastopenedwall*90;
							makevectors(ang);
							loc = loc + v_forward*grid_roomwidth;
							
	/*						if(connectioncount*45 != ang_y)
								loc -= v_right*grid_roomwidth;		
						}	
					}*/
					
					oldlastopenedwall = lastopenedwall;
					SetCurrentTile(loc);
				
					wallcount = oldlastopenedwall-2;
					if(wallcount < 0)
						wallcount +=4;

					CreateWall(wallcount, '0 1 1');
				
					
					GetStatsForAreaType(current_tile_areatype, current_tile_roomnum, 0);
					GetPhysicalRoomStats(loc);

					
			//		if((area_category & AREA_CATEGORY_ROOM) && !(current_tile_roomcategory & ROOM_CATEGORY_HALL) && !totalarchesforroom)//!(current_tile_roomcategory & ROOM_CATEGORY_ARCH))
			//			break;					
				}
				
				GetStatsForAreaType(current_tile_areatype, current_tile_roomnum, 0);
				
		/*		for(wallcount = 0; wallcount < 4; wallcount+=1)
				{
					connectionside = room_connection[wallcount*2];
					side = current_tile_side[wallcount];
				
					if(!connectionside)
					if(!(side & ROOMSIDE_WALL))
						CreateWall(wallcount, '0 1 1');
				}
				
				GeneratePillars();*/
		//	}
		//	else
			if(corners_enabled)
		//	if(!(area_category & AREA_CATEGORY_HALL))
			if(!(current_tile_roomcategory & ROOM_CATEGORY_CORNER))
			if(!(area_category & AREA_CATEGORY_SURFACE))
			if((totalwallsforroom == 2)//&& totalopenedwalls == 2)// && (area_category & AREA_CATEGORY_ROOM))
		//	|| (totalwallsforroom == 2 && (totalarchesforroom > 0))
			|| (totalwallsforroom ==3 && totalarchesforroom == 1))
			if(random() < 0.4)// || (area_category & AREA_CATEGORY_HALL)))
			{
				lastsidehaswall = FALSE;
				
				for(wallcount = 0; wallcount < 5; wallcount+=1)
				{
					wallnum = wallcount;
					if(wallnum == 4)
						wallnum = 0;
				
					haswall = FALSE;
					side = current_tile_side[wallnum];
					if(side & ROOMSIDE_WALL)
						haswall = TRUE;
					
					if(haswall)
					if(lastsidehaswall)
					{
						wallnum = wallnum+1;
						if(wallnum == 4)
							wallnum = 0;
					
							current_tile_roomcategory = current_tile_roomcategory | ROOM_CATEGORY_CORNER;
							current_tile_angle = wallnum;
							
							for(wallcount = 0; wallcount < 2; wallcount+=1)
							{
								wallnum -= 1;
								if(wallnum < 0)
									wallnum += 4;
								side = current_tile_side[wallnum];

								if(wallcount == 0)
									side = side | ROOMSIDE_WALL_LEFT;
								else
									side = side | ROOMSIDE_WALL_RIGHT;
									
								side = side - (side & ROOMSIDE_TORCH);
								
								current_tile_side[wallnum] = side;
							//	if(side & ROOMSIDE_WALL)
							//		RemoveWall(wallnum);								
							}							
							
							if(!((area_category & AREA_CATEGORY_HALL) || (current_tile_areatype == AREATYPE_STAIRS_DOWN) || (current_tile_areatype == AREATYPE_SURFACE_ENTRANCETODUNGEON)) )
							{
								side = current_tile_side[5];
								side = side | ROOMSIDE_TORCH;//- (side & ROOMSIDE_TORCH);
								current_tile_side[5] = side;
							}
		//				}
						
						break;
					}
						
					lastsidehaswall = haswall;
				}
			}
			
			WriteTile(loc, FALSE);
		}
		
		areagroup.areagroup_pendingconnections -= 1;
	//	print("area connection - ");print(ftos(current_areagroup.areagroup_num));print(" : ");print(ftos(current_areagroup.areagroup_pendingconnections));print("\n");
		

	}	
	
	
	for(areagroup = list_areagroupchain; areagroup; areagroup = nextareagroup)
	{
		nextareagroup = areagroup.areagroupchain;
		if(areagroup.areagroup_pendingconnections == 0)
			areagroup.areagroup_pendingremove += 1;
		else
			areagroup.areagroup_pendingremove = FALSE;
	
		if(areagroup.areagroup_pendingremove > 10)
	//	if(areagroup.areagroup_pendingconnections <= 0)
		{
		//	print("REMOVING AREAGROUP: ");print(ftos(areagroup.areagroup_num));print("\n");
		//	print(ftos(areagroup.areagroup_pendingremove));print("\n");
			if(areagroup == current_areagroup)
				current_areagroup = world;
			AreaGroupChain_Remove(areagroup);
			Remove(areagroup);
		}
	}
	
/*		if(prev_tiles_total == tiles_total)
		{
			stuck += 1;
			if(stuck > 500)
				sealdungeon = TRUE;
		}	
	
	if(sealdungeon)
	if(count >= buffersize)
	{
		buffersize = GetBufferSize(buf_roomgenerationchain);
		if(!buffersize)
		{
			buffersize = GetBufferSize(buf);
			if(!buffersize)
			{
				DeleteBuffer(buf_roomgenerationchain);
				buf_roomgenerationchain = 0;
				DeleteBuffer(buf);
				buf = 0;
				finalbuffercheck = TRUE;
			}
		}
	}*/

	finalbuffercheck = GetBufferSize(buf);
	
	for(e = list_playerchain; e; e = e.playerchain)
	{
		s = "[ Generating World ]\n\n";
		if(!finalbuffercheck)
			s = strcat(s, "Complete.");
		else
			s = strcat(s, "Processing ", ftos(finalbuffercheck), " tiles.");

		s = strcat(s, "\n\nSurface Tiles: ", ftos(worldstat_numsurfacetiles), " / ", ftos(MAXGENERATEDTILESFORSURFACE));	
		s = strcat(s, "\nDungeons: ", ftos(worldstat_numdungeons), " / ", ftos(MAXGENERATEDDUNGEONS));	
		s = strcat(s, "\nDungeon Floors: ", ftos(worldstat_lowestfloor*-1), " / ", ftos(MAXGENERATEDFLOORS));
		s = strcat(s, "\nTotal Tiles: ", ftos(tiles_total));
		centerprint(e, s);	
	}
	
	if(!finalbuffercheck)
	{
	//	print("Generation Complete [");
	//	print(ftos(tiles_total));
	//	print(" tiles]\n");
		local float file, worldid;
		local string filename, str_worldid;
	
		filename = strcat("worlds/_", uri_escape(world_name), "/worldinfo.dat");

		worldid = ceil(random()*699);
		worldid = worldid*ceil(random()*699);
		worldid = worldid+ceil(random()*99999);
		str_worldid = strcat(world_name, ftos(worldid));
		
		worldid = ceil(random()*699);
		worldid = worldid*ceil(random()*699);
		worldid = worldid+ceil(random()*99999);		
		str_worldid = strcat(str_worldid, ftos(worldid));

		worldid = ceil(random()*699);
		worldid = worldid*ceil(random()*699);
		worldid = worldid+ceil(random()*99999);		
		str_worldid = strcat(str_worldid, ftos(worldid));		
		
		file = FileOpen(filename, FILE_WRITE);
		fputs(file, strcat("WORLD_ID \"", str_worldid, "\"\n"));
		fputs(file, strcat("WORLD_VERSION ", game_version, "\n"));
		fputs(file, "WORLD_TIME 0\n");
		fclose(file);	
	
		DeleteBuffer(buf_roomgenerationchain);
		buf_roomgenerationchain = 0;
		DeleteBuffer(buf);
		buf = 0;
	
		for(areagroup = list_areagroupchain; areagroup; areagroup = nextareagroup)
		{
			nextareagroup = areagroup.areagroupchain;
			AreaGroupChain_Remove(areagroup);
			Remove(areagroup);
		}
	
		world_version = game_version;
		world_initialized = TRUE;
		
		return;
	}

/*	if(sealdungeon && con_dungeongenmsgstate == 1)
	{
		con_dungeongenmsgstate = 2;
		print("Sealing Dungeon ...\n");
	}
	else
	if(time >= con_dungeongenmsgtime)
	{
		con_dungeongenmsgtime = time+frametime*5;
	
		if(!con_dungeongenmsgstate)
		{
			con_dungeongenmsgstate = 1;
			bprint("Generating Dungeon [");
			bprint(ftos(MAXGENERATEDTILES));
			print(" tiles] ...\n");
		}
		else
		{
			print(ftos(tiles_total));
			print("/");
			print(ftos(MAXGENERATEDTILES));
			print("\n");
		}
	}*/
	
	buf_b = CreateBuffer();
	for(; count < buffersize; count+=1)	
	{	
		s = GetBufferString(buf, count);
		AddBufferString(buf_b, s, 0);
	}

	DeleteBuffer(buf);
	buf = 0;
	
	buffersize = GetBufferSize(buf_roomgenerationchain);
	for(count = 0; count < buffersize; count+=1)
	{
		s = GetBufferString(buf_roomgenerationchain, count);
		AddBufferString(buf_b, s, 0);
	}
	
	DeleteBuffer(buf_roomgenerationchain);
	buf_roomgenerationchain = 0;	
	buf_roomgenerationchain = CreateBuffer();
	
	buffersize = GetBufferSize(buf_b);
	for(count = 0; count < buffersize; count+=1)
	{
		s = GetBufferString(buf_b, count);
		AddBufferString(buf_roomgenerationchain, s, 0);
	}
	
	DeleteBuffer(buf_b);
	buf_b = 0;
	
/*	buffersize = GetBufferSize(buf_roomgenerationchain);
	if(!buffersize)
	{
		DeleteBuffer(buf_roomgenerationchain);
		buf_roomgenerationchain = 0;		
	}*/	
}

void ClearDungeonFiles(string wname) =
{
	local float numfiles, count, file, searchhandle, prefixlen;
	local string path, filename;

	prefixlen = strlen("data/");
	
	path = strcat("data/worlds/", wname, "/tiles/*.chu");	
	searchhandle = search_begin(path, FALSE, TRUE);
	if(searchhandle == -1)
		return;
		
	numfiles = search_getsize(searchhandle);	
	
	for(count = 0; count < numfiles; count++)
	{
		filename = search_getfilename(searchhandle, count);
		filename = substring(filename, prefixlen, strlen(filename)-prefixlen);
		file = FileOpen(filename, FILE_WRITE);
		fclose(file);
	}
}

void SpawnTorch(entity room, float wallnum) =
{
	local vector ang, loc;
	local entity e;
	local string mdl;
	
	ang_y = wallnum*90;
		
	e = spawn();
	e.class = CLASS_TORCH;
	e.light_lev = 800;
	e.color = '1 0.77 0.33'*0.3;
	e.pflags = PFLAGS_FULLDYNAMIC;	
	e.style = 1;
	
	loc = current_tile_origin;
	
	if(wallnum < 4)
	{
		makevectors(ang);
		loc = loc + v_forward*(grid_roomwidth*0.5 - 40);
		loc = loc + v_right*(grid_roomwidth*0.5);
		loc_z += grid_roomheight*0.45;	
	
		e.angles_y = ang_y+180;	
		if(e.angles_y >= 360)
			e.angles_y -= 360;
		mdl = room_torch_wall_model;
	}
	else
	{
		loc_z += 32;
	//	mdl = room_campfire_wallbrick_model;
	}
	
	setmodel(e, mdl);
	setsize(e, '0 0 0', '0 0 0');
	setorigin(e, loc);
	
	ObjChain_Add(room, e);
}

entity GetWallForCurrentTile(entity tile, vector dir_forward, float wallnum) =
{
	local entity wall;
	local vector org, diff, ang;
	
	org = tile.origin;
	
/*	if(tile.tile_room_category & ROOM_CATEGORY_CARVED)
	{
		for(wall = findradius(org, 16); wall; wall = wall.chain)
		{
			diff = wall.origin - org;
			if(diff*diff <= 1)
			if(wall.class == CLASS_ROOM)
			if(wall.variant == ROOM_CARVED)
			if(wall.angles_y/90 == wallnum)
				break;
		}
	}
	else
	{*/
		org = org+dir_forward*grid_roomwidth*0.5;
		
		for(wall = findradius(org, 1); wall; wall = wall.chain)
		{
			if(wall.class == CLASS_WALL)
			{
				diff = wall.origin - org;
				if(diff*diff <= 1)
				{
					ang_y = wall.angles_y;
					ang_y += 180;
					if(ang_y >= 360)
						ang_y -= 360;
						
					if(ang_y/90 == wallnum)
						break;
				}
			}
		}			
//	}
	
	return wall;
}

vector GetChunkLocationForWall(vector loc, float wallnum, float ang, float rad) =
{
	local vector org;
	local float n;
	
	n = 180/PI;	
	
	if(wallnum == 1 || wallnum == 3)
		org_x = loc_x + sin(ang*n) * rad;
	else
		org_x = loc_x;
		
	if(wallnum == 0 || wallnum == 2)
		org_y = loc_y + sin(ang*n) * rad;
	else
		org_y = loc_y;
	
	org_z = loc_z + cos(ang*n) * rad;
	
	return org;
}

void Debris_Brick_Event(entity e, float eventid) =
{
	switch(eventid)
	{
		case EVENT_BOUNCE:		event_sound_name = obj_debris_brick_bounce_sound;		event_sound_ofs = '0 0 0';		event_sound_radius = 600;	break;	
	}
}

void Debris_Soil_Event(entity e, float eventid) =
{
	switch(eventid)
	{
		case EVENT_BOUNCE:		event_sound_name = obj_debris_soil_bounce_sound;		event_sound_ofs = '0 0 0';		event_sound_radius = 200;	break;	
	}
}

void RemoveOldDebris() =
{
	local entity e, oldeste;
	
	for(e = list_debrischain; e; e = e.debrischain)
	{
		if(!oldeste || e.spawntime < oldeste.spawntime)
			oldeste = e;
	}

	Remove(oldeste);
}

void SpawnWallChunk(float chunkvar, vector spawnorg, vector vel) =
{
	local entity e;
	
	e = spawn();
	e.class = CLASS_DEBRIS;
	e.variant = chunkvar;
	setmodel(e, "null");
	e.movetype = MOVETYPE_BOUNCE;
	
	if(chunkvar == TOSS_DEBRIS_BRICK)
	{
		e.eventfunc = Debris_Brick_Event;
		e.solid = SOLID_BBOX;
	}
	else
	if(chunkvar == TOSS_DEBRIS_SOIL)
		e.eventfunc = Debris_Soil_Event;
	
	setorigin(e, spawnorg);
	e.angles_y = max(1, ceil(random()*360))-1;
	setsize(e, '-8 -8 0', '8 8 16');
	e.velocity = vel;
	e.avelocity = ('0 200 0' + '0 1 0'*random()*600)*(1-min(1, floor(random()*2))*2);
	e.spawntime = time;
	
	e.SendEntity = SendTossedObject;
	e.SendFlags = SFL_ISNEW;
	
	VelocityChain_Add(e);
	e.velent_remove = TRUE;

	e.nextthink = time + 7;
	e.think = Remove_self;	
	
	DebrisChain_Add(e);
	totaldebris+=1;
	if(totaldebris > 25)
		RemoveOldDebris();
}

void ThrowWallChunks(entity wall, float chunkvar, float minrad, float maxrad, float numchunks, float numextrachunks, float vel) =
{
	local entity e;
	local vector loc, spawnorg, velorg, ang, wall_forward, forwardang;
	local float rad, count, dirang, wallnum, disttoeffect;
	
	loc = wall.origin;
	loc_z += grid_roomheight*0.35;
	
	if(numextrachunks)
		numchunks = numchunks + max(1, ceil(random()*numextrachunks));
		
	ang_y = wall.angles_y;
	
	if(wall.class == CLASS_ROOM && wall.variant == ROOM_CARVED)
	{
		forwardang_y = wall.angles_y+180;
		if(wall.structural_health > 0)
			disttoeffect = -112;
		else
			disttoeffect = -232;
	}
	else
	{
		forwardang_y = wall.angles_y;
	
		ang_y += 180;
		if(ang_y >= 360)
			ang_y -= 360;
			
		disttoeffect = 16;	
	}
	
	wallnum = ang_y/90;

	makevectors(forwardang);
	wall_forward = v_forward;
	loc = loc+wall_forward*disttoeffect;
	
	for(count = 0; count < numchunks; count+=1)
	{
		dirang = count/numchunks*360;
		rad = minrad+max(1, ceil(random()*(maxrad-minrad+1)))-1;
		spawnorg = GetChunkLocationForWall(loc, wallnum, dirang, rad);
		velorg = GetChunkLocationForWall(loc+wall_forward, wallnum, dirang, rad+1);
		velorg = normalize(velorg-spawnorg)*(vel*0.75+random()*vel*0.25);
		SpawnWallChunk(chunkvar, spawnorg, velorg);
	}
	
//	pointsound(loc, obj_debris_pebbles_sound, 1, ATTN_NORM);
}

void SpawnExplodingWallChunks(entity wall, float wallnum) =
{
	local float wall_variant;

	wall_variant = wall.parent.(tile_room_side_variant[wallnum]);
	
	if(wall_variant == ROOM_CARVED)
	{
		ThrowWallChunks(wall, TOSS_DEBRIS_SOIL, 16, 64, 16, 4, 400);
	}
	else
	{
		ThrowWallChunks(wall, TOSS_DEBRIS_BRICK, 24, 64, 7, 3, 200);
		ThrowWallChunks(wall, TOSS_DEBRIS_SOIL, 24, 64, 7, 3, 400);
	}
}

void Kill_Wall() =
{
	local entity tile, e, chunk, nexte, opposing_wall;
	local vector org, org_ofs, ang, wallorg, dist, dir_forward;
	local float count, wallnum, side, wall_structural_health, inheritwallnum;
	
	inheritwallnum = (self.angles_y/90);
	
	if(self.class == CLASS_ROOM && self.variant == ROOM_CARVED)
	{
		inheritwallnum+=2;
		if(inheritwallnum > 3)
			inheritwallnum -= 4;
			
		ang_y = self.angles_y;			
		makevectors(ang);
		org = self.origin+v_forward*grid_roomwidth;
	}	
	else
		org = self.parent.origin + (self.origin - self.parent.origin)*2;
	
	for(tile = findradius(org, 8); tile; tile = tile.chain)
	{
		dist = tile.origin - org;
		if(dist*dist <= 1)
		if(tile.class == CLASS_ROOM && !tile.parent)
			break;
	}
	
	if(tile)
	{
	//	SetCurrentTile(org);
		
		if(self.class == CLASS_WALL)
			dir_forward = normalize(self.origin - org);
		else
		{
			ang_y = self.angles_y;			
			makevectors(ang);
			dir_forward = v_forward*-1;
		}
		
		opposing_wall = GetWallForCurrentTile(tile, dir_forward, inheritwallnum);
	
	//	current_tile_side_structural_health[inheritwallnum] = 0;
	
		if(opposing_wall)
		{
		//	opposing_wall.colormod = '1 0 0';
		
			side = opposing_wall.parent.(tile_room_side[inheritwallnum]);
			side = side - (side & ROOMSIDE_TORCH);
			opposing_wall.parent.(tile_room_side[inheritwallnum]) = side;
			opposing_wall.structural_health = 0;
			opposing_wall.parent.(tile_room_side_structural_health[inheritwallnum]) = 0;
			opposing_wall.parent.SendFlags = opposing_wall.parent.SendFlags | SFL_REFRESH;		

			SetWallModel(opposing_wall, inheritwallnum);
			
			SpawnExplodingWallChunks(opposing_wall, inheritwallnum);
			
		//	if(opposing_wall.class == CLASS_WALL)
		//		ThrowWallChunks(opposing_wall, TOSS_DEBRIS_SOIL, 16, 64, 16, 4, 400);
		//	else
		//		ThrowWallChunks(opposing_wall, TOSS_DEBRIS_SOIL, 16, 64, 16, 4, 400);
		}
	
	//	WriteTile(org, FALSE);
	
		return;
	}
	
	for(count = 0; count < 10; count+=1)
	{
		t_array[count] = 0;
		t_array2[count] = 0;
	}
	
	for(count = 0; count < 4; count+=1)
	{
		ang = '0 0 0';
		ang_y = count*90;
		makevectors(ang);
		org_ofs = v_forward*grid_roomwidth;

		for(tile = findradius(org+org_ofs, 8); tile; tile = tile.chain)
		{
			dist = tile.origin - (org+org_ofs);

			if(dist*dist <= 1)
			if(tile.class == CLASS_ROOM && !tile.parent)
				break;
		}
	
	//	SetCurrentTile(org+org_ofs);
	
	//	GetTempTileStats(org+org_ofs);
	
		if(tile)
		{
			wallnum = count+2;
			if(wallnum > 3)
				wallnum = wallnum-4;
			side = tile.(tile_room_side[wallnum]);
			wall_structural_health = tile.(tile_room_side_structural_health[wallnum]);

			if(side & ROOMSIDE_WALL)
				t_array[count] = ROOMSIDE_WALL;
	
			if(wall_structural_health > 0)
			{
		//		if(tile.variant == ROOM_CARVED)
		//			t_array2[count] = 2;
		//		else
				if(side & ROOMSIDE_WALL)
					t_array2[count] = 1;
			}
			else
			if(!(side & ROOMSIDE_WALL))
			if(tile.variant != ROOM_CARVED)
				t_array2[count] = -1;			
			
			
/*			if(side & ROOMSIDE_WALL)
			{		
				wallorg = org+org_ofs*0.5;
				for(e = findradius(wallorg, 1); e; e = nexte)
				{
					nexte = e.chain;
					
					dist = e.origin - wallorg;
					if(dist*dist <= 1)
					if(e.class == CLASS_WALL)
					{
						setmodel(e, "");
						e.health = 0;
						break;
					}
				}
				
				side = side | ROOMSIDE_WALL_BROKEN;
				current_tile_side[wallnum] = side;				
				WriteTile(current_tile_origin, FALSE);
				
				for(tile = findradius(current_tile_origin, 1); tile; tile = tile.chain)
				if(tile.class == CLASS_ROOM)
				{
					tile.(tile_room_side[wallnum]) = side;
					tile.SendFlags = tile.SendFlags | SFL_REFRESH;
					break;
				}
			}
			else
				t_array2[count] = 2;*/
			
		}
		else
		{
			t_array[count] = ROOMSIDE_WALL;
			t_array2[count] = 1;
		}
	}
	
	ClearCurrentTile();
	
	newareanum += 1;
	current_tile_areanum = newareanum;
	
	current_tile_origin = org;
	current_tile_areatype = AREATYPE_CARVED;
	current_tile_roomnum = 1;
	current_tile_roomcategory = ROOM_CATEGORY_CARVED;
	current_tile_angle = inheritwallnum;
	
	for(count = 0; count < 4; count+=1)
	{
		side = t_array[count];
		current_tile_side[count] = side;
		
		current_tile_side_variant[count] = WALL_CARVED;
		
		side = t_array2[count];
		current_tile_side_structural_health[count] = side;
	}	
	
	WriteTile(current_tile_origin, FALSE);
	
	org = GetChunkOriginForLoc(current_tile_origin);
	for(chunk = findradius(org, 1); chunk; chunk = chunk.chain)
	{
		dist = chunk.origin - org;
		if(dist*dist <= 1)
		if(chunk.class == CLASS_CHUNK)
			break;
	}
	
	if(chunk)
		SpawnCurrentTile(chunk);
/*	else
	for(e = list_playerchain; e; e = e.playerchain) // COULD MEASURE DISTANCE HERE TOO!!!!!!!!
	{
		e.chunkspawned = TRUE;
		Func_oself(e, ManageChunksForPlayer);
	}*/
}

float UnspawnedChunksConnectToTileLoc(vector org) =
{
	local float count;
	local vector ang, chunkorg, dist;
	local entity chunk;
	
	for(count = 0; count < 4; count+=1)
	{
		ang = '0 0 0';
		ang_y = count*90;
		makevectors(ang);
		chunkorg = org+v_forward*grid_roomwidth;
		chunkorg = GetChunkOriginForLoc(chunkorg);
	
		for(chunk = findradius(chunkorg, 1); chunk; chunk = chunk.chain)
		{
			dist = chunk.origin - chunkorg;
			if(dist*dist <= 1)
			if(chunk.class == CLASS_CHUNK)
				break;
		}
		
		if(!chunk)
			return TRUE;
	}

	return FALSE;
}

void TakeStructuralDamage_Wall() =
{
	local float sidefield, side, wallnum, wall_variant;
	local vector ang, org, chunkorg, dist;
	local entity chunk, tile;
	
	org = self.parent.origin + (self.origin - self.parent.origin)*2;
	
	chunkorg = GetChunkOriginForLoc(org);
	for(chunk = findradius(chunkorg, 1); chunk; chunk = chunk.chain)
	{
		dist = chunk.origin - chunkorg;
		if(dist*dist <= 1)
		if(chunk.class == CLASS_CHUNK)
			break;
	}	
	
	if(!chunk)
	{
		self.structural_health = obj_structural_health_prev;
		return;
	}
	
	if(UnspawnedChunksConnectToTileLoc(org))
	{
		self.structural_health = obj_structural_health_prev;
		return;
	}
	
	ang_y = self.angles_y+180;
	if(ang_y >= 360)
		ang_y-=360;
	wallnum = ang_y/90;	
	
	SpawnExplodingWallChunks(self, wallnum);	

	side = self.parent.(tile_room_side[wallnum]);
	side = side - (side & ROOMSIDE_TORCH);
	self.parent.(tile_room_side[wallnum]) = side;
	self.parent.(tile_room_side_structural_health[wallnum]) = self.structural_health;

	SetWallModel(self, wallnum);
	
	self.parent.SendFlags = self.parent.SendFlags | SFL_REFRESH;
}

void SpawnWall(entity room, float wallnum) =
{
	local vector ang, loc, msize_mins, msize_maxs;
	local entity e;
	local float side, side_R, side_L, wall_variant, wall_structural_health;
	
	ang_y = wallnum*90;
	makevectors(ang);
	loc = current_tile_origin + v_forward*grid_roomwidth*0.5;
	
	e = spawn();
	e.effects = EF_NODRAW;
	//e.isworldent = TRUE;
	e.parent = room;
	e.inside_tile = room;
	e.class = CLASS_WALL;
	e.fleshtype = FLESHTYPE_STONE;
	e.solid = SOLID_BSP;	
	e.angles_y = ang_y+180;	
	if(e.angles_y >= 360)
		e.angles_y -= 360;
//	e.combatwidth = 0;
	e.structural_health = current_tile_side_structural_health[wallnum];
	e.structdmgfunc = TakeStructuralDamage_Wall;
	
	SetWallModel(e, wallnum);
		
	msize_mins_x = grid_roomwidth*-0.5;
	msize_mins_y = grid_roomwidth*-0.5;
	msize_maxs_x = grid_roomwidth*0.5;
	msize_maxs_y = grid_roomwidth*0.5;
	msize_maxs_z = grid_roomheight;
	
	setsize(e, msize_mins, msize_maxs);			
	setorigin(e, loc);
	
	WallChain_Add(room, e);
}

void TakeStructuralDamage_Carved() =
{
	local float sidefield, side, wallnum, opposingwallnum, opposingwall_structural_health, destroyopposingwall;
	local vector ang, org, chunkorg, dist;
	local entity sourcetile, tile, opposing_wall, chunk;
	 
	ang_y = self.angles_y;			
	makevectors(ang);
	org = self.origin+v_forward*grid_roomwidth;

	chunkorg = GetChunkOriginForLoc(org);
	for(chunk = findradius(chunkorg, 1); chunk; chunk = chunk.chain)
	{
		dist = chunk.origin - chunkorg;
		if(dist*dist <= 1)
		if(chunk.class == CLASS_CHUNK)
			break;
	}	
	
	if(!chunk)
	{
		self.structural_health = obj_structural_health_prev;
		return;
	} 
	 
	if(UnspawnedChunksConnectToTileLoc(org))
	{
		self.structural_health = obj_structural_health_prev;
		return;
	} 
	 
	if(self.parent)
		sourcetile = self.parent;
	else
		sourcetile = self;
	
	wallnum = self.angles_y/90;
	side = sourcetile.(tile_room_side[wallnum]);
	
	ang_y = self.angles_y;
	makevectors(ang);
	org = self.origin+v_forward*grid_roomwidth;
	opposingwallnum = wallnum+2;
	if(opposingwallnum > 3)
		opposingwallnum -= 4;
	
	for(tile = findradius(org, 8); tile; tile = tile.chain)
	{
		dist = tile.origin - org;
		if(dist*dist <= 1)
		if(tile.class == CLASS_ROOM && !tile.parent)
			break;
	}
	
//	SetCurrentTile(org);
	
	if(tile)
	{
		opposingwall_structural_health = tile.(tile_room_side_structural_health[opposingwallnum]);
	//	opposing_wall = GetWallForCurrentTile(v_forward*-1, opposingwallnum);
	}
	
	if(tile)
	if(tile.variant == ROOM_CARVED)//tile_roomcategory & ROOM_CATEGORY_CARVED)
	if(self.structural_health == 1)
	if(opposingwall_structural_health <= 1)
		self.structural_health = 0;
	
	ThrowWallChunks(self, TOSS_DEBRIS_SOIL, 16, 64, 16, 4, 400);
	
//	SetCurrentTile(sourcetile.origin);	
	
//	current_tile_side_structural_health[wallnum] = self.structural_health;
	sourcetile.(tile_room_side_structural_health[wallnum]) = self.structural_health;
//	WriteTile(current_tile_origin, FALSE);
	sourcetile.SendFlags = sourcetile.SendFlags | SFL_REFRESH;
	
	SetWallModel(self, wallnum);
}

/*void SpawnCarvedRoomPiece(entity room, float wallnum, float inherit_wallnum) =
{
	local entity e;
	local float wall_structural_health;
	local vector msize_mins, msize_maxs;
	
	if(wallnum == inherit_wallnum)
		e = room;
	else
	{
		e = spawn();
		e.class = CLASS_ROOM;
		e.solid = SOLID_BSP;		
		e.parent = room;
		e.inside_tile = room;
		e.angles_y = wallnum*90;
	}
	
	e.variant = ROOM_CARVED;
	e.structdmgfunc = TakeStructuralDamage_Carved;
	e.fleshtype = FLESHTYPE_DIRT;
	
//	e.combatwidth = 8;
	wall_structural_health = room.(tile_room_side_structural_health[wallnum]);
	e.structural_health = wall_structural_health;
	
	SetWallModel(e, wallnum);	
		
	if(wallnum != inherit_wallnum)
	{
		msize_mins_x = grid_roomwidth*-0.5;
		msize_mins_y = grid_roomwidth*-0.5;
		msize_maxs_x = grid_roomwidth*0.5;
		msize_maxs_y = grid_roomwidth*0.5;
		msize_maxs_z = grid_roomheight;
		
		setsize(e, msize_mins, msize_maxs);		
		setorigin(e, room.origin);	
		WallChain_Add(room, e);
	}
}*/

void SpawnTerrainForTile(entity tile) =
{
	local entity e;

	e = spawn();
	e.class = CLASS_TERRAIN;
	e.fleshtype = FLESHTYPE_DIRT;
	e.solid = SOLID_BSP;
	e.effects = EF_NODRAW;
		
	SetTerrainModel(e, tile.tile_room_terrain);	
		
	e.parent = tile;
	tile.terrain_ent = e;
	
	setorigin(e, tile.origin);
}

void SpawnCurrentTile(entity chunk) =
{
	local entity e;
	local float count, side, sidenum, abssidenum, wallnum, numconnectors, numwalls, numforcedwalls, lastsidehaswall, lastwallside, lastsidehasconnector, lastconnectorside, dualwallhallconfigured, inherit_wallnum, maxaispawndist, pillar1_side, pillar2_side, sidevar, floorside;
	local vector msize_mins, msize_maxs, dist, ofs, vec;
	
	GetStatsForAreaType(current_tile_areatype, current_tile_roomnum, 0);
	
	e = spawn();
	//e.isworldent = TRUE;
	e.class = CLASS_ROOM;
	e.fleshtype = FLESHTYPE_STONE;
	e.solid = SOLID_BSP;
	e.SendEntity = SendTile;
	e.SendFlags = SFL_ISNEW;
	
//	if(current_tile_roomcategory & ROOM_CATEGORY_OFFSETFROMCENTER)
//		ofs = room_loc*-1;
		
	setorigin(e, current_tile_origin+ofs);
	e.tile_angle = current_tile_angle;
	e.angles_y = current_tile_angle*90;
	if(e.angles_y >= 360)
		e.angles_y -= 360;
	
	e.tile_areanum = current_tile_areanum;
	e.tile_areatype = current_tile_areatype;
	e.tile_roomnum = current_tile_roomnum;
	
	e.tile_area_category = area_category;
	e.tile_room_category = current_tile_roomcategory;
	
	e.tile_room_fog = current_tile_room_fog;
	e.tile_room_terrain = current_tile_room_terrain;
	
	for(count = 0; count < 8; count+=1)
	{
		side = current_tile_side[count];
		e.(tile_room_side[count]) = side;
	}

	e.tile_room_mapflags = current_tile_mapflags;
	
	floorside = current_tile_side[5];
	float	floorvar = current_tile_side_variant[5];
	
	for(count = 0; count < 6; count+=1)
	{
		side = current_tile_side_variant[count];
		e.(tile_room_side_variant[count]) = side;
	}

	for(count = 0; count < 6; count+=1)
	{
		side = current_tile_side_structural_health[count];
		e.(tile_room_side_structural_health[count]) = side;
	}

	if(debug_walls)
	for(count = 0; count < 6; count+=1)
	{
		vec = current_tile_side_debug_cmod[count];
		e.(tile_room_side_debug_cmod[count]) = vec;
	}
	
	pillar1_side = current_tile_side[6];
	pillar2_side = current_tile_side[7];

	if(e.tile_room_terrain)
		SpawnTerrainForTile(e);
	
	if(room_category & ROOM_CATEGORY_NOMODEL)
	{
		setmodel(e, "null");
		e.solid = SOLID_NOT;
	}
	else
	if(floorside & ROOMSIDE_ROOF)
		setmodel(e, room_roof_model);
	else
	if(floorside & ROOMSIDE_STAIRS)
	{
		if(floorvar == RAMP_RIGHT)
			setmodel(e, room_tile_type1_stairs1_model);
		else
		if(floorvar == RAMP_BIG)
			setmodel(e, room_tile_type1_stairs2_model);
	}
	else
	if(floorside & ROOMSIDE_OPEN)
	{
		if(floorvar == OPENFLOOR_BASE)
			setmodel(e, room_tile_type1_openfloor_model);
		else
		if(floorvar == OPENFLOOR_TOBIGRAMP)
			setmodel(e, room_tile_type1_openfloor_tobigramp_model);
	}
	else
	if(current_tile_roomcategory & ROOM_CATEGORY_CORNER)
	{
		if((current_tile_roomcategory & ROOM_CATEGORY_HALL) || current_tile_areatype == AREATYPE_STAIRS_DOWN || current_tile_areatype == AREATYPE_SURFACE_ENTRANCETODUNGEON)
			setmodel(e, room_floor_corner_model);
		else
			setmodel(e, room_floor_corner_pillar_model);
	}
	else
	if(current_tile_roomcategory & ROOM_CATEGORY_ROOMCORNERINVERSION)
		setmodel(e, room_tile_type1_model);//room_floor_cornerinversion_model);
//	else
//	if(current_tile_roomcategory & ROOM_CATEGORY_ARCH)
//		setmodel(e, room_tile_type1_model);
/*	else
	if((area_category & AREA_CATEGORY_ROOM) && !(current_tile_roomcategory & ROOM_CATEGORY_HALL))
	{
		for(count = 0; count < 5; count+=1)
		{
			if(count > 3)
			if(!lastsidehasconnector)
				break;
				
			lastsidehasconnector = FALSE;	
				
			abssidenum = count;
			if(abssidenum > 3)
				abssidenum = 0;
			sidenum = abssidenum-current_tile_angle;
			if(sidenum < 0)
				sidenum+=4;
			side = room_side[sidenum];
			if((side & ROOMSIDE_CONNECTOR) || (side & ROOMSIDE_WALL))
			{
				lastconnectorside = abssidenum;
				lastsidehasconnector = TRUE;
				
				if(side & ROOMSIDE_WALL)
					lastwallside = abssidenum;
					
				if(count < 4)
				{
					if(side & ROOMSIDE_CONNECTOR)
						numconnectors+=1;
					if(side & ROOMSIDE_WALL)
						numforcedwalls+=1;
				}
			}
			
			side = current_tile_side[abssidenum];
			if(side & ROOMSIDE_WALL)
			{
				lastconnectorside = abssidenum;
				lastwallside = abssidenum;
				lastsidehasconnector = TRUE;
				if(count < 4)
					numwalls+=1;	
			}
		}
		
		lastconnectorside = lastconnectorside - 1;
		if(lastconnectorside < 0)
			lastconnectorside = 3;
		
		lastwallside = lastwallside - 1;
		if(lastwallside < 0)
			lastwallside = 3;
		
		if(!numconnectors && !numforcedwalls)
		{
			if(current_tile_roomcategory & ROOM_CATEGORY_POOL1)
				setmodel(e, room_tile_type1_model);
			else
				setmodel(e, room_tile_type1_model);//room_floor_center_model);
		}
		else	
		if(numconnectors + numforcedwalls == 1)
		{
			e.angles_y = lastconnectorside*90;
			if(!numwalls)
				setmodel(e, room_tile_type1_model);//room_floor_opening_model);
			else
			{
				if(pillar1_side && !pillar2_side)
					setmodel(e, room_tile_type1_model);//room_floor_perimeter_1pillar_model);
				else
				if(pillar1_side && pillar2_side)
					setmodel(e, room_tile_type1_model);//room_floor_perimeter_2pillars_model);
				else
					setmodel(e, room_tile_type1_model);//room_floor_perimeter_model);
			}
		}
		else
		if(numconnectors + numforcedwalls == 2)
		{
			e.angles_y = lastconnectorside*90;
			
			if(numwalls == 0)
				setmodel(e, room_tile_type1_model);//room_floor_opening_corner_D_model);
			else
			if(numwalls == 1)
			{
				if(lastwallside == lastconnectorside)
					setmodel(e, room_tile_type1_model);//room_floor_opening_corner_R_model);
				else	
					setmodel(e, room_tile_type1_model);//room_floor_opening_corner_L_model);
			}
			else
			{
				if(pillar1_side)
					setmodel(e, room_tile_type1_model);//room_floor_corner_1pillar_model);
				else
					setmodel(e, room_tile_type1_model);//room_floor_corner_model);
			}
		}
	//	else
	//		setmodel(e, room_floor_model);
	}
	else
	if(area_category & AREA_CATEGORY_ENTRANCE)
		setmodel(e, room_tile_type1_model);
	else
	if((area_category & AREA_CATEGORY_HALL) || (current_tile_roomcategory & ROOM_CATEGORY_HALL))
	{
		for(count = 0; count < 4; count+=1)
		{
			side = current_tile_side[count];
			if(side & ROOMSIDE_WALL)
				numwalls+=1;
		}

		if(!numwalls)
			setmodel(e, room_tile_type1_model);//room_floor_hall_X_model);
		else
		if(numwalls == 1)
		{
			setmodel(e, room_tile_type1_model);//room_floor_hall_T_model);
			
			for(count = 0; count < 4; count+=1)
			{
				side = current_tile_side[count];
				if(side & ROOMSIDE_WALL)
				{
					e.angles_y = count*90;
					break;
				}
			}
		}
		else
		{
			for(count = 0; count < 5; count+=1)
			{
				wallnum = count;
				if(wallnum > 3)
					wallnum = 0;
			
				side = current_tile_side[wallnum];
				if(side & ROOMSIDE_WALL)
				{
					if(lastsidehaswall)
					{
						dualwallhallconfigured = TRUE;
						setmodel(e, room_tile_type1_model);//room_floor_hall_L_model);
						e.angles_y = (wallnum-1)*90;
						if(e.angles_y < 0)
							e.angles_y+=360;
						break;
					}
				
					lastsidehaswall = TRUE;
				}
				else
					lastsidehaswall = FALSE;
			}
			
			if(!dualwallhallconfigured)
			{
				for(count = 0; count < 4; count+=1)
				{
					side = current_tile_side[count];
					if(side & ROOMSIDE_WALL)
					{
						if(pillar1_side && pillar2_side)
							setmodel(e, room_tile_type1_model);//room_floor_hall_2pillars_model);
						else
							setmodel(e, room_tile_type1_model);//room_floor_hall_model);
						e.angles_y = count*90;
						break;
					}
				}
			}
		}
	}*/
	else
	if(e.tile_room_category & ROOM_CATEGORY_CARVED)
	{
		setmodel(e, carved_floor_model);
	/*	inherit_wallnum = e.angles_y/90;
		for(count = 0; count < 4; count+=1)
			SpawnCarvedRoomPiece(e, count, inherit_wallnum);*/
	}
	else
		setmodel(e, room_tile_type1_model);
		
	msize_mins_x = grid_roomwidth*-0.5;
	msize_mins_y = grid_roomwidth*-0.5;
	msize_maxs_x = grid_roomwidth*0.5;
	msize_maxs_y = grid_roomwidth*0.5;
	msize_maxs_z = grid_roomheight;
	
	setsize(e, msize_mins, msize_maxs);	
	
//	if(!(e.tile_room_category & ROOM_CATEGORY_CARVED))
//	{
		for(count = 0; count < 6; count+=1)
		{
			side = current_tile_side[count];
			sidevar = current_tile_side_variant[count];
			
			if((side & ROOMSIDE_WALL) || (side & ROOMSIDE_ARCH))
			if(!((sidevar & WALL_SURFACE_ROCK) && ((side & ROOMSIDE_WALL_LEFT) || (side & ROOMSIDE_WALL_RIGHT))))
				SpawnWall(e, count);
		}	
//	}
	
	SpawnTileObjects(e);

	if(!aispawned)
	if(!(e.tile_room_category & ROOM_CATEGORY_CARVED))
	{
		dist = dungeon_start - e.origin;
		maxaispawndist = grid_roomwidth*1.5;
		if(dist*dist > maxaispawndist*maxaispawndist || e.origin_z != dungeon_start_z)
	//	if(!(area_category & AREA_CATEGORY_ENTRANCE))
		if(!(current_tile_roomcategory & ROOM_CATEGORY_ARCH))
		{
			side = current_tile_side[5];
			if(!(side & ROOMSIDE_TORCH))
				SpawnRandomAI(chunk, e.origin);
		}
	}
	
	RoomChain_Add(chunk, e);
}

void LoadChunk(vector loc) =
{
	local entity chunk;
	local float file, count, side;
	local string filename, line;

	chunk = spawn();
	chunk.occupation = 1;
	chunk.class = CLASS_CHUNK;
	setorigin(chunk, loc);

	filename = GetFilenameForChunk(loc);
	file = FileOpen(filename, FILE_READ);

	if(file == -1)
		return;
	
	for(line = fgets(file); line; line = fgets(file))
	{
		ClearCurrentTile();
		LoadTile(tokenize(line), line);
		SpawnCurrentTile(chunk);
	}
	
	fclose(file);	
}

void DespawnChunk(entity chunk) =
{
	local entity room, nextroom, e, nexte;
	local string filename, s;
	local float file;
	
	if(chunk.list_roomchain)
	{
		filename = GetFilenameForChunk(chunk.origin);
		file = FileOpen(filename, FILE_WRITE);
			
		for(room = chunk.list_roomchain; room; room = nextroom)
		{
			nextroom = room.roomchain;	
			
			ClearCurrentTile();
			SetCurrentTileAsTile(room);
			
			e = room.list_objchain;
			while(e)
			{
				nexte = e.objchain;
				if(e.savefunc)
					AddTileObjectToTileObjectString(e, room);
				Remove(e);
				e = nexte;
			}

			s = GetCurrentTileString();
			s = strcat(s, "\n");
			fputs(file, s);
			
			e = room.list_wallchain;
			while(e)
			{
				nexte = e.wallchain;
				Remove(e);
				e = nexte;
			}

			if(room.tile_room_terrain)
			{
				Remove(room.terrain_ent);
				room.terrain_ent = world;
			}
			
			Remove(room);
		}

		fclose(file);
	}
	
	Remove(chunk);
}

void HandleChunks(vector cgloc, float mark) =
{
	local float chunkblocksperlevel, chunksperblock, count, level, row, col, countforlevel;
	local vector loc, dist;
	local entity e;
	
	chunkblocksperlevel = chunkblockwidth*chunkblockwidth;
	chunksperblock = chunkblocksperlevel*chunkblockheight;
	
	for(count = 0; count < chunksperblock; count+=1)
	{
		level = floor(count/chunkblocksperlevel);
		countforlevel = count - (level*chunkblocksperlevel);
		row = floor(countforlevel/chunkblockwidth);
		col = count - level*chunkblocksperlevel - row*chunkblockwidth;
	
		loc = cgloc;
		loc_x -= (chunkblockwidth*grid_chunkwidth*0.5)-grid_chunkwidth*0.5;
		loc_y -= (chunkblockwidth*grid_chunkwidth*0.5)-grid_chunkwidth*0.5;
		loc_z -= (chunkblockheight*grid_chunkheight*0.5) - grid_chunkheight*0.5;
		loc_x += col*grid_chunkwidth;
		loc_y += row*grid_chunkwidth;
		loc_z += level*grid_chunkheight;
		
		for(e = findradius(loc, 1); e; e = e.chain)
		if(e.class == CLASS_CHUNK)
		{
			dist = e.origin - loc;
			if(dist*dist <= 1)
			{	
				if(mark)
					e.occupation+=1;
				else
				{
					e.occupation-=1;
					if(!e.occupation)
						DespawnChunk(e);
				}
				
				break;
			}
		}
		
		if(mark)
		if(!e)
			LoadChunk(loc);
	}	
}

void SetEntChunkGroupLoc(entity e) =
{
	local vector loc;

	loc = GetChunkOriginForLoc(e.origin);
	
	if(floor(chunkblockwidth/2) == chunkblockwidth/2)
	{
		loc_x += grid_chunkwidth*0.5;
		loc_y += grid_chunkwidth*0.5;
	}
	
	if(floor(chunkblockheight/2) == chunkblockheight/2)
		loc_z += grid_chunkheight*0.5;
		
	if(floor(CHUNK_NUMTILESFORWIDTH/2) == CHUNK_NUMTILESFORWIDTH/2)
	{
		e.chunkposofs_x = grid_roomwidth*0.5;
		e.chunkposofs_y = grid_roomwidth*0.5;
	}
	
	if(floor(CHUNK_NUMTILESFORHEIGHT/2) == CHUNK_NUMTILESFORHEIGHT/2)
		e.chunkposofs_z = grid_roomheight*0.5;
		
	e.chunkgrouploc = loc;	
}

void SetMiniMapPos() =	{	self.chunk_topleft = self.chunkgrouploc;	}// + '-1 1 0'*(grid_chunkwidth*chunkblockwidth*0.5-grid_roomwidth*0.5);	}

void ManageChunksForPlayer() =
{
	local vector oldchunkgrouploc, org;
	local float disttochunkchange_width, disttochunkchange_height;

	oldchunkgrouploc = self.chunkgrouploc;
//	disttochunkchange_width = grid_chunkwidth*chunkblockwidth*0.28;
	
	disttochunkchange_width = grid_chunkwidth*0.6;//*chunkblockwidth*0.5;//28;
	
	if(CHUNK_NUMTILESFORHEIGHT == 1)
		disttochunkchange_height = grid_roomheight*0.5;
	else
		disttochunkchange_height = grid_chunkheight*chunkblockheight*0.28;
		
	org = self.origin + self.chunkposofs;
	
	if(org_x > self.chunkgrouploc_x + disttochunkchange_width)
		self.chunkgrouploc_x += grid_chunkwidth;
	else
	if(org_x < self.chunkgrouploc_x - disttochunkchange_width)
		self.chunkgrouploc_x -= grid_chunkwidth;
		
	if(org_y > self.chunkgrouploc_y + disttochunkchange_width)
		self.chunkgrouploc_y += grid_chunkwidth;
	else
	if(org_y < self.chunkgrouploc_y - disttochunkchange_width)
		self.chunkgrouploc_y -= grid_chunkwidth;
	
	if(org_z > self.chunkgrouploc_z + grid_roomheight*0.5 + disttochunkchange_height)
		self.chunkgrouploc_z += grid_chunkheight;
	else
	if(org_z < self.chunkgrouploc_z + grid_roomheight*0.5 - disttochunkchange_height)
		self.chunkgrouploc_z -= grid_chunkheight;
	
	if(self.chunkgrouploc != oldchunkgrouploc)// || self.chunkspawned)
	{
	//	self.chunkspawned = FALSE;
		HandleChunks(self.chunkgrouploc, TRUE);
		HandleChunks(oldchunkgrouploc, FALSE);

		if(self.class == CLASS_PLAYER)
			SetMiniMapPos();
	}
}

void InitializePlayerChunks() =
{
	SetEntChunkGroupLoc(self);
	HandleChunks(self.chunkgrouploc, TRUE);
	SetInitialPlayerStats();
	self.initialized = TRUE;
	self.SendFlags = self.SendFlags | SFL_ENTERWORLD;
	SpawnPlayer();
	SetMiniMapPos();
}

void InitializeDungeonGeneration() =
{
	local float areatype, count, roomnum, r;
	local vector newconnectingroomloc, newconnectionloc, light_ofs;
	local string s;
	local entity e;

	con_dungeongenmsgtime = time+0.2;
	
	ClearDungeonFiles(world_name);
	
	buf_roomgenerationchain = CreateBuffer();
	
//	r = max(1, ceil(random()*3));
//	if(r == 1)
		areatype = 3;//AREATYPE_STARTROOM;
//	else
//	if(r == 2)
//		areatype = 4;
//	else
//		areatype = 6;
		
	float increments = (MAXGENERATEDTILESFORSURFACE/MAXGENERATEDDUNGEONS)/9;
	CHANCE_DUNGEON_INCREMENT = 1/(0.2*increments);
	CHANCE_DUNGEON_MIN = 0.8*increments*CHANCE_DUNGEON_INCREMENT*-1;
	newarea_chance_dungeon = CHANCE_DUNGEON_MIN;	
	
//	print("increments: ");print(ftos(increments));print("\n");
//	print("CHANCE_DUNGEON_INCREMENT: ");print(ftos(CHANCE_DUNGEON_INCREMENT));print("\n");
//	print("CHANCE_DUNGEON_MIN: ");print(ftos(CHANCE_DUNGEON_MIN));print("\n");
	
	newarea_chance_torch = CHANCE_TORCH_MIN + random()*(CHANCE_TORCH_MAX-CHANCE_TORCH_MIN);
	newarea_chance_door = CHANCE_DOOR_MIN + random()*(CHANCE_DOOR_MAX-CHANCE_DOOR_MIN);
	newarea_walldecochance = CHANCE_WALLDECO_MIN + random()*(CHANCE_WALLDECO_MAX-CHANCE_WALLDECO_MIN);
	newarea_chance_chest = CHANCE_CHEST_MIN + random()*(CHANCE_CHEST_MAX-CHANCE_CHEST_MIN);
	newarea_chance_door_locked = CHANCE_DOOR_LOCKED_MIN;

	area_angle = 0;
	GetStatsForAreaType(areatype, 0, 0);
	
	respawntime_ai_miniboss = time+300+random()*240;
	
	current_areagroup = SpawnNewAreaGroup();	
	
	s = AREASTATS_TOKEN;
	
	s = strcat(s, " ", AREASTAT_AREATYPE);
	s = strcat(s, " ", ftos(areatype));
	
	s = strcat(s, " ", AREASTAT_MAXCONNECTIONS);
	s = strcat(s, " ", ftos(area_maxconnections-1));
	
	s = strcat(s, " ", AREASTAT_AREAGROUPNUM);
	s = strcat(s, " ", ftos(current_areagroup.areagroup_num));	
	
	AddBufferString(buf_roomgenerationchain, s, 0);
	
	newareanum = 1;
	for(roomnum = 0; roomnum < area_numrooms; roomnum+=1)
		CreateNewRoomForArea(current_areagroup, areatype, dungeon_start, roomnum+1, '0 0 512', '0 0 512');
}