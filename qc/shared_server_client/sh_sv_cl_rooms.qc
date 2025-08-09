void InitGridValues() =
{
	grid_chunkwidth = grid_roomwidth*CHUNK_NUMTILESFORWIDTH;	
	grid_chunkheight = grid_roomheight*CHUNK_NUMTILESFORHEIGHT;
}

vector GetChunkOriginForLoc(vector loc) =
{
	local vector chunk_loc;
	
	chunk_loc_x = loc_x + grid_chunkwidth*0.5;
	chunk_loc_y = loc_y + grid_chunkwidth*0.5;
	chunk_loc_z = loc_z + grid_chunkheight*0.5;
	chunk_loc_x = floor(chunk_loc_x/grid_chunkwidth)*grid_chunkwidth;
	chunk_loc_y = floor(chunk_loc_y/grid_chunkwidth)*grid_chunkwidth;
	chunk_loc_z = floor(chunk_loc_z/grid_chunkheight)*grid_chunkheight;
	
	return chunk_loc;
}

void SetWallModel(entity e, float wallnum) =
{
	local float side, side_R, side_L, wall_variant, wall_structural_health;
	local entity tile;
	
	if(e.parent)
		tile = e.parent;
	else
		tile = e;
		
	side = tile.(tile_room_side[wallnum]);
	wall_variant = tile.(tile_room_side_variant[wallnum]);
	wall_structural_health = tile.(tile_room_side_structural_health[wallnum]);
	
	wallnum = wallnum-1;
	if(wallnum < 0)
		wallnum = wallnum+4;
	side_R = tile.(tile_room_side[wallnum]);

	wallnum = wallnum+2;
	if(wallnum > 3)
		wallnum = wallnum-4;
	side_L = tile.(tile_room_side[wallnum]);	
	
	if(wall_variant == WALL_CARVED)
	{
		if(wall_structural_health == 0)
			setmodel(e, carved_wall_health_0_model);
		else
			setmodel(e, carved_wall_model);
	}
	else
	if(wall_variant == WALL_SURFACE_ROCK)
	{
		setmodel(e, surface_wall_model);
	}
	else
	{
		if(side & ROOMSIDE_WALL_RIGHT)
		{
			if(wall_structural_health == 0)
				setmodel(e, room_wall_corner_right_health_0_model);
			else
				setmodel(e, room_wall_corner_right_model);	
		}
		else
		if(side & ROOMSIDE_WALL_LEFT)
		{
			if(wall_structural_health == 0)
				setmodel(e, room_wall_corner_left_health_0_model);
			else
				setmodel(e, room_wall_corner_left_model);		
		}
		else
		if(side & ROOMSIDE_ARCH)
			setmodel(e, room_wall_doorway_model);
		else
		{
			if(wall_structural_health == 0)
				setmodel(e, room_wall_health_0_model);
			else
				setmodel(e, room_wall_model);	
		}
	}
}

void SetTerrainModel(entity e, float terrain) =
{
	if(terrain == TERRAIN_FLAT)
		setmodel(e, surface_tile_dirt_flat);
	else
	if(terrain == TERRAIN_FLAT_OPEN)
		setmodel(e, surface_tile_dirt_open);
}

vector GetRoomOriginForLoc(vector loc) =
{
	loc_x = loc_x + grid_roomwidth*0.5;
	loc_y = loc_y + grid_roomwidth*0.5;
	loc_z = loc_z + grid_roomheight*0.5;
	loc_x = floor(loc_x/grid_roomwidth)*grid_roomwidth;
	loc_y = floor(loc_y/grid_roomwidth)*grid_roomwidth;
	loc_z = floor(loc_z/grid_roomheight)*grid_roomheight;	

	return loc;
}