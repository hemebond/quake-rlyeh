float	wall[4];
.float	maptilenumber;
.float	maptileforwardside;

void UpdateMiniMapTileStrings(entity tile) =
{
	float slotnum, forwardside, getrightwall, side, sidevar, sideR, sideL, sidevarR, sidevarL, rightwall, leftwall, hasrightwall, hasleftwall, numwalls, count;

	if(tile.tile_room_category & ROOM_CATEGORY_CARVED)
	{
		slotnum = 2;
	}
	else
	if(tile.tile_room_category & ROOM_CATEGORY_CORNER)
	{
		slotnum = 1;
		forwardside = tile.angles_y/90;
	}
	else
	if(tile.tile_area_category & AREA_CATEGORY_SURFACE)
	{
		getrightwall = TRUE;
		for(count = 0; count < 4; count+=1)
		{
			side = tile.tile_room_side[count];
			sidevar = tile.tile_room_side_variant[count];
			
			if((side & ROOMSIDE_WALL) && (sidevar & WALL_SURFACE_ROCK))
			{
				if(getrightwall)
				{
					hasrightwall = TRUE;
					rightwall = count;
					getrightwall = FALSE;
				}
				numwalls+=1;
			}
			else
				getrightwall = TRUE;
		}
	
		if(hasrightwall)
		{
			leftwall = rightwall+1;
			if(leftwall > 3)
				leftwall -= 4;
				
			sideR = tile.tile_room_side[rightwall];
			sidevarR = tile.tile_room_side_variant[rightwall];				
			sideL = tile.tile_room_side[leftwall];
			sidevarL = tile.tile_room_side_variant[leftwall];
			
			if(sideL & ROOMSIDE_WALL)
			if(sidevarL & WALL_SURFACE_ROCK)
				hasleftwall = TRUE;

			forwardside = rightwall+2;
			if(forwardside > 3)
				forwardside -= 4;

			if(numwalls == 1)
			{
				if(sideR & ROOMSIDE_WALL_RIGHT)
					slotnum = 9;
				else
				if(sideR & ROOMSIDE_WALL_LEFT)
					slotnum = 10;
				else
					slotnum = 11;					
			}
			else
				slotnum = 12;
		}
		else
			slotnum = 0;

		//	forwardside = tile.angles_y/90;		
	}
	else
	{
		slotnum = 0;
	}
	
	tile.maptilenumber = slotnum;
	tile.maptileforwardside = forwardside;
}

void UpdateMiniMapTileStrings_OLD(entity tile) =
{
	local float count, side, sthealth, wall_0, wall_1, wall_2, wall_3, walltype, lastside, lastarch, lastwall, numsides, numarches, numwalls, lastemptyside, slotnum, forwardside, rightside, leftside, backside, wall_f, wall_l, wall_r, wall_b, tileside;
	wall_0 = wall_1 = wall_2 = wall_3 = false;
	
	wall[0] = 0;
	wall[1] = 0;
	wall[2] = 0;
	wall[3] = 0;
	
	tileside = tile.angles_y/90;
	
	for(count = 0; count < 4; count+=1)
	{
		side = tile.(tile_room_side[count]);
		sthealth = tile.tile_room_side_structural_health[count];
		if((side & ROOMSIDE_WALL) || (side & ROOMSIDE_ARCH))
		{
			lastside = count;
			numsides += 1;
			
			if((side & ROOMSIDE_ARCH) || ((side & ROOMSIDE_WALL) && !sthealth))
			{
				lastarch = count;
				numarches += 1;
				walltype = ROOMSIDE_ARCH;
			}
			else
			{
				lastwall = count;
				numwalls += 1;
				walltype = ROOMSIDE_WALL;
			}
			
			wall[count] = walltype;
		}
		else
			lastemptyside = count;
	}
	
	if(!numsides)
		
		if(tile.tile_room_category & ROOM_CATEGORY_CORNER)
		{
			forwardside = tile.angles_y/90  + 1;
			slotnum = 22;
		}
		else
			slotnum = (16*3)-1;
	else
	if(numsides == 1)
	{
		forwardside = lastside;
		
		if(tile.tile_room_category & ROOM_CATEGORY_CORNER)
		{
			if(tileside != forwardside)
			{
				if(numwalls == 1)
					slotnum = 23;
				else
				if(numarches == 1)
					slotnum = 25;
			}
			else
			if(tileside == forwardside)
			{
				if(numwalls == 1)
					slotnum = 24;
				else
					slotnum = 26;
			}	
		}
		else
		if(numwalls == 1)
			slotnum = 0;
		else
		if(numarches == 1)
			slotnum = 1;
	}
	else
	if(numsides == 2)
	{
		forwardside = lastside;
		leftside = lastside+1;	if(leftside>3) leftside-=4;
		rightside = lastside-1;	if(rightside<0) rightside+=4;
		backside = lastside-2;	if(backside<0) backside+=4;
		wall_l = wall[leftside];
		wall_r = wall[rightside];
		wall_b = wall[backside];
		
		if(wall_l || wall_r)
		{
			if(wall_r)
				forwardside = rightside;
				
			leftside = forwardside+1;	if(leftside>3) leftside-=4;
			wall_l = wall[leftside];
			wall_f = wall[forwardside];	
			
			if(numwalls == 2)
				slotnum = 2;
			else
			if(wall_f == ROOMSIDE_ARCH && wall_l == ROOMSIDE_WALL)
			{
				if(tile.tile_room_category & ROOM_CATEGORY_CORNER)
					slotnum = 27;
				else
					slotnum = 3;
			}
			else
			if(wall_f == ROOMSIDE_WALL && wall_l == ROOMSIDE_ARCH)
			{
				if(tile.tile_room_category & ROOM_CATEGORY_CORNER)
					slotnum = 28;
				else
					slotnum = 4;
			}
			else
			if(numarches == 2)
			{
				if(tile.tile_room_category & ROOM_CATEGORY_CORNER)
					slotnum = 29;
				else
					slotnum = 5;
			}
		}
		else
		if(wall_b)
		{
			if(wall_b == ROOMSIDE_ARCH && wall_f != ROOMSIDE_ARCH)
			{
				forwardside = backside;
				backside = forwardside-2;	if(backside<0) backside+=4;
			}
			
			wall_f = wall[forwardside];
			wall_b = wall[backside];
				
			if(numwalls == 2)
				slotnum = 6;
			else
			if(wall_f == ROOMSIDE_ARCH && wall_b == ROOMSIDE_WALL)
				slotnum = 7;
			else
			if(numarches == 2)
				slotnum = 8;
		}
	}
	else
	if(numsides == 3)
	{
		forwardside = lastemptyside;
		leftside = forwardside+1;	if(leftside>3) leftside-=4;
		rightside = forwardside-1;	if(rightside<0) rightside+=4;
		backside = forwardside-2;	if(backside<0) backside+=4;
		wall_l = wall[leftside];
		wall_r = wall[rightside];
		wall_b = wall[backside];	
		
		if(numarches == 0)
			slotnum = 9;
		else
		if(numarches == 1)
		{
			if(wall_l == ROOMSIDE_ARCH)
				slotnum = 10;
			else
			if(wall_b == ROOMSIDE_ARCH)
				slotnum = 11;
			else
			if(wall_r == ROOMSIDE_ARCH)
				slotnum = 12;
		}
		else
		if(numarches == 2)
		{
			if(wall_r == ROOMSIDE_WALL)
				slotnum = 13;
			else
			if(wall_l == ROOMSIDE_WALL)
				slotnum = 14;
			else
			if(wall_b == ROOMSIDE_WALL)
				slotnum = 15;
		}
		else
		if(numarches == 3)
			slotnum = 16;
	}
	else
	if(numsides == 4)
	{
		forwardside = lastarch;
		rightside = forwardside-1; 	if(rightside<0) rightside+=4;
		leftside = forwardside+1; 	if(leftside>3) leftside-=4;
		backside = forwardside-2;	if(backside<0) backside+=4;
		wall_r = wall[rightside];	
		wall_l = wall[leftside];
		wall_b = wall[backside];
	
		if(numarches == 1)
			slotnum = 17;
		else
		if(numarches == 2)
		{
			if(wall_r == ROOMSIDE_ARCH)
			{
				forwardside = rightside;
				rightside = forwardside-1; 	if(rightside<0) rightside+=4;
				backside = forwardside-2;	if(backside<0) backside+=4;
			}

			if(wall_b  == ROOMSIDE_ARCH)
				slotnum = 18;
			else
				slotnum = 19;
		}
		else
		if(numarches == 3)
		{
			if(wall_b == ROOMSIDE_WALL)
				forwardside = rightside;
			else	
			if(wall_l == ROOMSIDE_WALL)
				forwardside = backside;
				
			slotnum = 20;
		}
		else
		if(numarches == 4)
			slotnum = 21;
	}
	
	tile.maptilenumber = slotnum;
	tile.maptileforwardside = forwardside;
}

void ShiftMapTileCharacterStrings(vector old_minimap_topleft) =
{
	local float moving_right, moving_left, moving_up, moving_down, count, n, shiftfromrow, shifttorow;
	local string s, rowstring, CHARS_SPACES_1, CHARS_SPACES_4;
	
	CHARS_SPACES_1 = "         ";
	CHARS_SPACES_4 = "                                    ";
	
	if(minimap_topleft_x > old_minimap_topleft_x)
		moving_right = true;
	else
	if(minimap_topleft_x < old_minimap_topleft_x)
		moving_left = true;
		
	if(minimap_topleft_y > old_minimap_topleft_y)
		moving_up = true;		
	else
	if(minimap_topleft_y < old_minimap_topleft_y)
		moving_down = true;
		
	for(count = 0; count < 36; count+=1)
	{
		if(moving_up)
		{
			shiftfromrow = 35-count;
			shifttorow = shiftfromrow+9;
		}
		else
		{
			shiftfromrow = count;
			shifttorow = count-9*moving_down;			
		}

		if(shifttorow >= 0 && shifttorow < 36)
		{
			s = minimap_tile_row_slide[shiftfromrow];
			s = substring(s, 9*moving_right, 36-9*(moving_left || moving_right));		
			
			if(moving_left)
				s = strcat(CHARS_SPACES_1, s);
			else
			if(moving_right)
				s = strcat(s, CHARS_SPACES_1);

			rowstring = minimap_tile_row_slide[shifttorow];
			rowstring = zonecpy(rowstring, s);
			minimap_tile_row_slide[shifttorow] = rowstring;
		}
	}

	for(count = 0; count < 9*(moving_up || moving_down); count+=1)
	{
		n = count+27*moving_down;
		rowstring = minimap_tile_row_slide[n];
		rowstring = zonecpy(rowstring, CHARS_SPACES_4);
		minimap_tile_row_slide[n] = rowstring;
	}	
}

void StampMiniMapTilesToSlideLayer() =
{
	local float count, n;
	local string s, rowstring, prefix, suffix;

	for(count = 9; count < 27; count+=1)
	{
		n = count-9;
		s = minimap_tile_row[n];
	
		rowstring = minimap_tile_row_slide[count];
		prefix = substring(rowstring, 0, 9);
		suffix = substring(rowstring, 27, 9);
		s = strcat(prefix, s, suffix);
		rowstring = zonecpy(rowstring, s);
		minimap_tile_row_slide[count] = rowstring;		
	}
}

void UpdateMiniMapForChunkLoc() =
{
	local entity tile;
	local vector old_minimap_topleft, diff;
	
	old_minimap_topleft = minimap_topleft;

	minimap_topleft_x = getstati(STAT_CHUNK_LEFT);
	minimap_topleft_y = getstati(STAT_CHUNK_TOP);
	
	if(minimap_topleft == old_minimap_topleft)
		return;

//	InitialzeMapTileCharacterStrings();
	
	for(tile = list_tilechain; tile; tile = tile.tilechain)
		UpdateMiniMapTileStrings(tile);

	if(!minimap_initialized)
	{
		minimap_initialized = true;
		return;
	}
		
	ShiftMapTileCharacterStrings(old_minimap_topleft);	
	StampMiniMapTilesToSlideLayer();
	
	diff = minimap_topleft-old_minimap_topleft;
	if(diff_x > 0)
		minimap_slide_x = 1;
	else
	if(diff_x < 0)
		minimap_slide_x = -1;
		
	if(diff_y > 0)
		minimap_slide_y = 1;
	else
	if(diff_y < 0)
		minimap_slide_y = -1;

	if(minimap_slide_x)
	if(!minimap_slide_time_x)
		minimap_slide_time_x = time+minimap_slide_speed;
		
	if(minimap_slide_y)
	if(!minimap_slide_time_y)
		minimap_slide_time_y = time+minimap_slide_speed;	
}

void DrawMapIcon(vector pos, entity e, vector rgb, float alpha_ratio, float icon_scale) =
{
	local string icon, icon_blink, text;
	local vector iconimgsize, e_blipsize, ang, topleftvert, toprightvert, bottomrightvert, bottomleftvert, fontsize;
	local float imgalpha, maximgalpha, minimgalpha, imgscale, blink_animate, pulse, drawang;
	
//	e_blipsize_x = e_blipsize_y = e.blipsize;
	imgalpha = maximgalpha = 0.6*alpha_ratio;
	minimgalpha = 0.3*alpha_ratio;
	imgscale = 1;
	
//	rgb = '1 1 1';
	
	if(e.class == CLASS_PLAYER)
	{
	/*	if(showmissionmap)
			text = e.netname;
		else*/
			imgscale = 1;
	
		drawang = true;
		ang_y = e.angles_y;
		icon = "gfx/ico_player.tga";
	}
	
	if(blink_animate)
	if(floor(time+0.5)*0.5 != floor(floor(time+0.5)*0.5))
		icon = icon_blink;
	
	if(pulse)
	if(floor(time)*0.5 == floor(floor(time)*0.5))
		imgalpha = minimgalpha + (time - floor(time))*(maximgalpha-minimgalpha);
	else
		imgalpha = maximgalpha - (time - floor(time))*(maximgalpha-minimgalpha);
	
	if(icon)
	{
		iconimgsize = drawgetimagesize(icon);
		iconimgsize = iconimgsize*imgscale*icon_scale;
		
		if(drawang)
		{
			ang_y = ang_y*-1 + 180;
		//	print(ftos(ang_y));print("\n");
		
			makevectors(ang);
			topleftvert		= pos + ((v_forward*-1)*iconimgsize_y + (v_right*-1)*iconimgsize_x)*0.5;
			toprightvert 	= pos + ((v_forward*-1)*iconimgsize_y + (v_right)*iconimgsize_x)*0.5;
			bottomrightvert = pos + ((v_forward)*iconimgsize_y + (v_right)*iconimgsize_x)*0.5;
			bottomleftvert 	= pos + ((v_forward)*iconimgsize_y + (v_right*-1)*iconimgsize_x)*0.5;

			R_BeginPolygon(icon, DRAWFLAG_NORMAL);
			R_PolygonVertex(topleftvert, '0 0 0', rgb, imgalpha);	
			R_PolygonVertex(toprightvert, '1 0 0', rgb, imgalpha);
			R_PolygonVertex(bottomrightvert, '1 1 0', rgb, imgalpha);
			R_PolygonVertex(bottomleftvert, '0 1 0', rgb, imgalpha);	
			R_EndPolygon();				
		}
		else
			drawpic(pos - iconimgsize*0.5, icon, iconimgsize, rgb, imgalpha, 0);
	}
	else
		drawfill(pos-e_blipsize*0.5, e_blipsize, rgb, imgalpha, 0);	
		
/*	if(text)
	{
		drawfont = FONT_USER2;
		text = substring(text, 0, 12);
		fontsize = '10 10 0'*languagefontscale;
		pos_x -= stringwidth(text, 0, fontsize)*0.5;
		pos_y -= fontsize_y*0.5;
		pos_y -= 10;
		pos_z = 0;
		drawstring(pos, text, fontsize, '1 1 1', 1, 0);	
	}*/
}

.float	inchain;
vector	maptexsize = '1008 216 0';
float		maptexbordersize_tile = 5;
float		maptexbordersize_wall = 4;

void DrawMapTile(entity tile, vector pos, float maptilesize, vector rgb, float alpha_ratio, float overlay, float usetileangle, float nodim) =//(vector pos, entity e, vector blipcolor, float alpha_ratio, float icon_scale) =
{
	local float icon, col, row, cols, rows, imgalpha;
	local vector ang, topleftvert, toprightvert, bottomrightvert, bottomleftvert, toplefttext, toprighttext, bottomrighttext, bottomlefttext;

	col = (tile.origin_x - minimap_topleft_x) / grid_roomwidth;
	row = (tile.origin_y - minimap_topleft_y) / -grid_roomwidth;
	pos_x += col*maptilesize;
	pos_y += row*maptilesize;
	
	pos += '1 1 0'*maptilesize*0.5;
	

	if(overlay >= 0)
	{
		if(usetileangle)
			ang_y = tile.angles_y;
		icon = overlay;
	}
	else
	{
		icon = tile.maptilenumber;//GetTileIconNumber(tile);
		ang_y = tile.maptileforwardside*90;
	}
	
	ang_y = ang_y*-1+90;
	makevectors(ang);
	topleftvert		= pos + ((v_forward*-1)*maptilesize + (v_right*-1)*maptilesize)*0.5;
	toprightvert 	= pos + ((v_forward*-1)*maptilesize + (v_right)*maptilesize)*0.5;
	bottomrightvert = pos + ((v_forward)*maptilesize + (v_right)*maptilesize)*0.5;
	bottomleftvert 	= pos + ((v_forward)*maptilesize + (v_right*-1)*maptilesize)*0.5;

	cols = maptexsize_x/72;
	rows = maptexsize_y/72;
	
	row = floor(icon/cols);
	col = icon - row*cols;
	
	toplefttext_x = col/cols;
	toplefttext_y = row/rows;
	
	toprighttext_x = toplefttext_x + 1/cols;	
	toprighttext_y = toplefttext_y;

	bottomrighttext_x = toprighttext_x;
	bottomrighttext_y = toplefttext_y + 1/rows;
	
	bottomlefttext_x = toplefttext_x;
	bottomlefttext_y = bottomrighttext_y;
	
	local vector halfpixelsize;
	
	halfpixelsize_x = (1/maptexsize_x)*maptexbordersize_tile;//0.5;
	halfpixelsize_y = (1/maptexsize_y)*maptexbordersize_tile;//0.5;
	
	toplefttext += halfpixelsize;
	toprighttext_x -= halfpixelsize_x;
	toprighttext_y += halfpixelsize_y;
	bottomrighttext -= halfpixelsize;
	bottomlefttext_x += halfpixelsize_x;
	bottomlefttext_y -= halfpixelsize_y;
	
	if(tile.tile_areanum == visibletiles_inside_areanum || nodim)
		rgb = rgb*1;//'1 1 1';
	else
	if(!tile.tile_area.inchain)
		rgb = '1 0 0';
	else
	if(tile.drawmask)
		rgb = rgb*0.7;//'0.7 0.7 0.7';
	else
		rgb = rgb*0.4;//'0.4 0.4 0.4';
		
	R_BeginPolygon("gfx/maptiles_1008_216.tga", DRAWFLAG_NORMAL);
	R_PolygonVertex(topleftvert, toplefttext, rgb, alpha_ratio);	
	R_PolygonVertex(toprightvert, toprighttext, rgb, alpha_ratio);
	R_PolygonVertex(bottomrightvert, bottomrighttext, rgb, alpha_ratio);
	R_PolygonVertex(bottomleftvert, bottomlefttext, rgb, alpha_ratio);	
	R_EndPolygon();			

//	if((overlay == 30))
//	{print("drawfill - ");print(vtos(topleftvert));print("\n");
//		drawfill(topleftvert, '5 5 0', '1 0 0', 1, 0);	
//		}
}	

void DrawMapWallTile(entity tile, float wallnum, vector pos, float maptilesize, vector rgb, float alpha_ratio, float icon, float nodim) =
{
	local float col, row, cols, rows, imgalpha, maptilesize_height, maptilesize_width;
	local vector ang, topleftvert, toprightvert, bottomrightvert, bottomleftvert, toplefttext, toprighttext, bottomrighttext, bottomlefttext;

	col = (tile.origin_x - minimap_topleft_x) / grid_roomwidth;
	row = (tile.origin_y - minimap_topleft_y) / -grid_roomwidth;
	pos_x += col*maptilesize;
	pos_y += row*maptilesize;
	
	pos += '1 1 0'*maptilesize*0.5;
	
	ang_y = wallnum*90;

	ang_y = ang_y*-1-90;
	makevectors(ang);
	maptilesize_height = maptilesize;
	maptilesize_width = maptilesize*0.3125;
	pos = pos + v_right*(maptilesize*0.5-maptilesize_width*0.5)*-1;
	topleftvert		= pos + ((v_forward*-1)*maptilesize_height + (v_right*-1)*maptilesize_width)*0.5;
	toprightvert 	= pos + ((v_forward*-1)*maptilesize_height + (v_right)*maptilesize_width)*0.5;
	bottomrightvert = pos + ((v_forward)*maptilesize_height + (v_right)*maptilesize_width)*0.5;
	bottomleftvert 	= pos + ((v_forward)*maptilesize_height + (v_right*-1)*maptilesize_width)*0.5;

	cols = maptexsize_x/28;
	rows = maptexsize_y/72;
	
	row = floor(icon/cols);
	col = icon - row*cols;
	
	row = row+1;	// start on 2nd row
	
	toplefttext_x = col/cols;
	toplefttext_y = row/rows;
	
	toprighttext_x = toplefttext_x + 1/cols;	
	toprighttext_y = toplefttext_y;

	bottomrighttext_x = toprighttext_x;
	bottomrighttext_y = toplefttext_y + 1/rows;
	
	bottomlefttext_x = toplefttext_x;
	bottomlefttext_y = bottomrighttext_y;
	
	local vector halfpixelsize;
	
	halfpixelsize_x = (1/maptexsize_x)*maptexbordersize_wall;//0.5;
	halfpixelsize_y = (1/maptexsize_y)*maptexbordersize_wall;//0.5;
	
	toplefttext += halfpixelsize;
	toprighttext_x -= halfpixelsize_x;
	toprighttext_y += halfpixelsize_y;
	bottomrighttext -= halfpixelsize;
	bottomlefttext_x += halfpixelsize_x;
	bottomlefttext_y -= halfpixelsize_y;
	
	if(tile.tile_areanum == visibletiles_inside_areanum || nodim)
		rgb = rgb*1;//'1 1 1';
	else
	if(!tile.tile_area.inchain)
		rgb = '1 0 0';
	else
	if(tile.drawmask)
		rgb = rgb*0.7;//'0.7 0.7 0.7';
	else
		rgb = rgb*0.4;//'0.4 0.4 0.4';
		
	R_BeginPolygon("gfx/maptiles_1008_216.tga", DRAWFLAG_NORMAL);
	R_PolygonVertex(topleftvert, toplefttext, rgb, alpha_ratio);	
	R_PolygonVertex(toprightvert, toprighttext, rgb, alpha_ratio);
	R_PolygonVertex(bottomrightvert, bottomrighttext, rgb, alpha_ratio);
	R_PolygonVertex(bottomleftvert, bottomlefttext, rgb, alpha_ratio);	
	R_EndPolygon();			

//	if((overlay == 30))
//	{print("drawfill - ");print(vtos(topleftvert));print("\n");
//		drawfill(topleftvert, '5 5 0', '1 0 0', 1, 0);	
//		}
}	
	
void DrawMiniMap() =
{
	local vector pos, mappos, mapcenterpos, ofs, fontsize, slide_ofs, add_slide_ofs, slidingpos, mapbgsize, playerofs;
	local string s;
	local float nodim, count, alpha_ratio, minimapsize, maptilesize, side, wallvar, drawelevation, walltile, floortile, sthealth, mapwidth, mapbordersize, mapsize;
	local entity tile;
	
	if(!minimap_initialized)
		return;
	
	mapwidth = CHUNK_NUMTILESFORWIDTH*chunkblockwidth;
	mapbordersize = 0.035;
	
	if(GameControl(CTRL_TOGGLEMAP, 0))
	{
		if(map_toggled)
			map_toggled = false;
		else
			map_toggled = true;
	}

	float drawwidth = grid_roomwidth*CHUNK_NUMTILESFORWIDTH*chunkblockwidth*0.5;
	vector centerorg;// = GetChunkOriginForLoc(player_ent.origin);

	drawelevation = player_ent.origin_z;
	drawelevation = floor(drawelevation/grid_roomheight)*grid_roomheight;
	centerorg_x = getstati(STAT_CHUNK_LEFT);
	centerorg_y = getstati(STAT_CHUNK_TOP);
	
	if(map_toggled)
	{
		maptilesize = 16;//fontsize = '24 24 0';
		alpha_ratio = 0.4;
		mapsize = mapwidth*maptilesize;
	//	orig_mappos_x = (vid_size_x-mapsize)*0.5;
	//	orig_mappos_y = (vid_size_y-mapsize)*0.5 - 50;
	//	orig_mappos = orig_mappos + '-1 -1 0'*mapsize*mapbordersize;		
	//	mapbgsize = '1 1 0'*mapsize*(1+mapbordersize*2);		
		
		playerofs_x = (player_ent.origin_x - minimap_topleft_x + grid_roomwidth*0.5)/grid_roomwidth*maptilesize;
		playerofs_y = (player_ent.origin_y - minimap_topleft_y - grid_roomwidth*0.5)/grid_roomwidth*maptilesize*-1;
	}
	else
	if(hide_minimap)
		return;
	else
	{
	//	if(player_ent.origin_z < 0)
			drawwidth = grid_roomwidth*CHUNK_NUMTILESFORWIDTH*chunkblockwidth*0.25;
		minimapsize = cvar("cl_minimapsize");
		maptilesize = 18 + minimapsize;//fontsize = '8 8 0'+'2 2 0'*minimapsize;
		alpha_ratio = 0.8;
		mapsize = 8*mapwidth;
	//	orig_mappos_x = vid_size_x - mapsize;//fontsize_x;
	//	orig_mappos_y = vid_size_y - mapsize;//fontsize_y;
	//	orig_mappos = orig_mappos + '-10 -10 0';// + '-1 -1 0'*mapsize*mapbordersize;	
	//	mapbgsize = '1 1 0'*mapsize*(1+mapbordersize*2);

		centerorg = player_ent.origin;
		ofs_x = (player_ent.origin_x - minimap_topleft_x + grid_roomwidth*0.5)/grid_roomwidth*maptilesize;
		ofs_y = (player_ent.origin_y - minimap_topleft_y - grid_roomwidth*0.5)/grid_roomwidth*maptilesize*-1;
	}

//	orig_mappos_x = vid_size_x - mapsize;//fontsize_x;
//	orig_mappos_y = vid_size_y - mapsize;//fontsize_y;

	mapbgsize = '1 1 0'*mapsize*(1+mapbordersize*2);
	vector mapbgpos = vid_size - mapbgsize - '10 10 0';//orig_mappos - '1 1 0'*mapsize*mapbordersize;// + '-1 -1 0'*mapsize*mapbordersize;		
	mappos = mapbgpos+'1 1 0'*mapsize*mapbordersize;
	mapcenterpos = mapbgpos+mapbgsize*0.5 - ofs;

	if(map_toggled)
		mapcenterpos += '0 -1 0'*maptilesize;

	
	if(minimap_slide_x)
	if(time >= minimap_slide_time_x)
	{
		minimap_slide_time_x = 0;
		minimap_slide_x = 0;
	}

	if(minimap_slide_y)
	if(time >= minimap_slide_time_y)
	{
		minimap_slide_time_y = 0;
		minimap_slide_y = 0;
	}
	
	if(minimap_slide_x > 0)
		slide_ofs_x = 1;
	else
	if(minimap_slide_x < 0)
		slide_ofs_x = -1;

	if(minimap_slide_y > 0)
		slide_ofs_y = -1;
	else
	if(minimap_slide_y < 0)
		slide_ofs_y = 1;
	
	if(minimap_slide != '0 0 0')
	{
		if(minimap_slide_time_x)
			add_slide_ofs_x = slide_ofs_x*fontsize_x*9*((minimap_slide_time_x-time)/minimap_slide_speed);
			
		if(minimap_slide_time_y)
			add_slide_ofs_y = slide_ofs_y*fontsize_y*9*((minimap_slide_time_y-time)/minimap_slide_speed);
	}

//	mappos = orig_mappos - ofs + '1 1 0'*(mapsize*0.5);

//	pos = mappos;
	
//	drawfill(orig_mappos, '1 1 0'*maptilesize*mapwidth, '0 0 0', alpha_ratio, 0);
//	drawfill(orig_mappos-'1 1 0'*maptilesize*mapwidth*0.025, '1 1 0'*maptilesize*mapwidth*1.05, '0.2 0 0', 0.6*alpha_ratio, 0);
	drawpic(mapbgpos, "gfx/hud/minimapbg.tga", mapbgsize, '1 1 1', 0.6*alpha_ratio, 0);
	
//	drawfill(mapcenterpos, '1 1 0'*mapsize*0.5, '1 0 0', 1, 0);
	
	if(!map_toggled)
		drawsetcliparea(mappos_x, mappos_y, mapsize, mapsize);
	
//	if(minimap_slide == '0 0 0')
//	{
		for(tile = list_tilechain; tile; tile = tile.tilechain)
		{
			if(!map_toggled)
			if(!tile.drawmask)
				continue;
		
			if(tile.origin_x > centerorg_x + drawwidth)
				continue;
			if(tile.origin_x < centerorg_x - drawwidth)
				continue;
			if(tile.origin_y > centerorg_y + drawwidth)
				continue;
			if(tile.origin_y < centerorg_y - drawwidth)
				continue;
			
			if(tile.origin_z != drawelevation)
				continue;
		
			nodim = false;
			if(tile.tile_room_category & ROOM_CATEGORY_SURFACE)
				nodim = true;
		
			DrawMapTile(tile, mapcenterpos, maptilesize, '0 0.5 0.8', alpha_ratio, -1, false, nodim);
			
			for(count = 0; count < 4; count+=1)
			{
				walltile = -1;
				floortile = false;
				side = tile.tile_room_side[count];
				wallvar = tile.tile_room_side_variant[count];
				sthealth = tile.tile_room_side_structural_health[count];
				
				if(side & ROOMSIDE_WALL)
				{
					if(tile.tile_room_category & ROOM_CATEGORY_CARVED)
					{
						if(sthealth)
							walltile = 4;
						else
						{
							walltile = 5;
							floortile = true;
						}
					}
					else
					if(wallvar & WALL_SURFACE_ROCK)
					{
						if(side & ROOMSIDE_WALL_RIGHT)
							walltile = 12;
						else
						if(side & ROOMSIDE_WALL_LEFT)
							walltile = 13;
						else
							walltile = 14;
					}
					else
					{
						if(side & ROOMSIDE_WALL_RIGHT)
						{
							if(sthealth)
								walltile = 2;
							else
							{
								walltile = 8;
								floortile = true;
							}
						}
						else
						if(side & ROOMSIDE_WALL_LEFT)
						{
							if(sthealth)
								walltile = 3;
							else
							{
								walltile = 10;
								floortile = true;
							}
						}					
						else
						{
							if(sthealth)
								walltile = 0;
							else
								walltile = 7;
						}
					}
				}
				else
				if(side & ROOMSIDE_ARCH)
					walltile = 1;

				if(walltile != -1)
				{
					if(floortile)
						DrawMapWallTile(tile, count, mapcenterpos, maptilesize, '0 0.5 0.8', alpha_ratio, walltile+1, nodim);
						
					DrawMapWallTile(tile, count, mapcenterpos, maptilesize, '1 1 1', alpha_ratio, walltile, nodim);
				}
			}
			
			if(tile.tile_room_mapflags & MF_RAMP_L)
				DrawMapTile(tile, mapcenterpos, maptilesize, '1 1 1', alpha_ratio, 3, true, nodim);
			else
			if(tile.tile_room_mapflags & MF_RAMP_R)
				DrawMapTile(tile, mapcenterpos, maptilesize, '1 1 1', alpha_ratio, 4, true, nodim);
				
			if(tile.tile_room_mapflags & MF_UP)
				DrawMapTile(tile, mapcenterpos, maptilesize, '1 1 1', 1, 7, false, true);
			else
			if(tile.tile_room_mapflags & MF_DOWN)
				DrawMapTile(tile, mapcenterpos, maptilesize, '1 1 1', 1, 8, false, true);
				
	//		else
	//		DrawMapTile(tile, mappos, maptilesize, alpha_ratio, -1);
		}
//		for(count = 0; count < 18*18; count+=1)
//		{
		//	pos_y = mappos_y+count*maptilesize;
		//	s = minimap_tile_row[count];
		//	drawstring(pos, s, fontsize, '1 1 1', 0.5*alpha_ratio, 0);
//		}	
//	}
/*	else
	{
		drawsetcliparea(orig_mappos_x, orig_mappos_y, maptilesize*18, maptilesize*18);
	
		slidingpos = mappos + '-1 -1 0'*9*fontsize_x;

		for(tile = list_tilechain; tile; tile = tile.tilechain)
			DrawMapTile(tile, slidingpos, maptilesize, alpha_ratio, 0);
		
	//	for(count = 0; count < 36*36; count+=1)
	//	{
		//	pos = slidingpos;
		//	pos_y = slidingpos_y+count*maptilesize;
		//	s = minimap_tile_row_slide[count];
		//	drawstring(pos, s, fontsize, '1 1 1', 0.5*alpha_ratio, 0);
	//	}
		
		drawresetcliparea();
	}*/
	
	if(player_ent)
	{

		pos = mapcenterpos+playerofs+ofs;
		DrawMapIcon(pos, player_ent, '0 1 0', 1, max(0.7, maptilesize/24));
	}
	
	if(!map_toggled)
		drawresetcliparea();
}