// sets 1 - 2
float	CHAR_TILE_W					= 160;
float	CHAR_TILE_Wd				= 162;	

float	CHAR_TILE_E					= 161;		
float	CHAR_TILE_Ed				= 163;		

float	CHAR_TILE_N					= 177;		
float	CHAR_TILE_Nd				= 179;	

float	CHAR_TILE_S					= 176;		
float	CHAR_TILE_Sd				= 178;		
	
// sets 3 - 6
float	CHAR_TILE_NW				= 164;
float	CHAR_TILE_NdW				= 166;
float	CHAR_TILE_NWd				= 168;
float	CHAR_TILE_NdWd			= 170;

float	CHAR_TILE_NE				= 165;
float	CHAR_TILE_NdE				= 167;
float	CHAR_TILE_NEd				= 169;
float	CHAR_TILE_NdEd			= 171;
	
float	CHAR_TILE_ES				= 181;
float	CHAR_TILE_EdS				= 183;
float	CHAR_TILE_ESd				= 185;
float	CHAR_TILE_EdSd			= 187;

float	CHAR_TILE_SW				= 180;
float	CHAR_TILE_SdW				= 182;
float	CHAR_TILE_SWd				= 184;
float	CHAR_TILE_SdWd			= 186;

// sets 7 - 8
float	CHAR_TILE_EW				= 172;
float	CHAR_TILE_EdWd			= 188;
float	CHAR_TILE_EWd				= 174;
float	CHAR_TILE_EdW				= 190;

float	CHAR_TILE_NS				= 173;
float	CHAR_TILE_NdSd			= 189;
float	CHAR_TILE_NdS				= 175;
float	CHAR_TILE_NSd				= 191;			

// sets 9 - 16
float	CHAR_TILE_NSW				= 192;
float	CHAR_TILE_NdSW			= 194;
float	CHAR_TILE_NSWd			= 196;
float	CHAR_TILE_NSdW			= 198;
float	CHAR_TILE_NdSWd			= 200;
float	CHAR_TILE_NSdWd			= 202;
float	CHAR_TILE_NdSdW			= 204;
float	CHAR_TILE_NdSdWd		= 206;

float	CHAR_TILE_NEW				= 193;
float	CHAR_TILE_NdEW			= 195;
float	CHAR_TILE_NEWd			= 197;
float	CHAR_TILE_NEdW			= 199;
float	CHAR_TILE_NdEWd			= 201;
float	CHAR_TILE_NEdWd			= 203;
float	CHAR_TILE_NdEdW			= 205;
float	CHAR_TILE_NdEdWd		= 207;

float	CHAR_TILE_NES				= 209;
float	CHAR_TILE_NdES			= 211;
float	CHAR_TILE_NESd			= 213;
float	CHAR_TILE_NEdS			= 215;
float	CHAR_TILE_NdESd			= 217;
float	CHAR_TILE_NEdSd			= 219;
float	CHAR_TILE_NdEdS			= 221;
float	CHAR_TILE_NdEdSd		= 223;
		
float	CHAR_TILE_ESW				= 208;
float	CHAR_TILE_EdSW			= 210;
float	CHAR_TILE_ESWd			= 212;
float	CHAR_TILE_ESdW			= 214;
float	CHAR_TILE_EdSWd			= 216;
float	CHAR_TILE_ESdWd			= 218;
float	CHAR_TILE_EdSdW			= 220;
float	CHAR_TILE_EdSdWd		= 222;
	
// sets 17- 21
float	CHAR_TILE_NESWd			= 224;
float	CHAR_TILE_NdESWd		= 226;
float	CHAR_TILE_NdESdWd		= 228;

float	CHAR_TILE_NdESW			= 225;
float	CHAR_TILE_NdEdSW		= 227;
float	CHAR_TILE_NdEdSWd		= 229;

float	CHAR_TILE_NEdSW			= 241;
float	CHAR_TILE_NEdSdW		= 243;
float	CHAR_TILE_NdEdSdW		= 245;

float	CHAR_TILE_NESdW			= 240;
float	CHAR_TILE_NESdWd		= 242;
float	CHAR_TILE_NEdSdWd		= 244;
		
float	CHAR_TILE_NdESdW		= 230;
float	CHAR_TILE_NEdSWd		= 231;
		
float	CHAR_TILE_NdEdSdWd	= 246;

float	CHAR_TILE_ROOM;
float	CHAR_TILE_CAVE;
float	CHAR_TILE_CAVE_ENTRANCE;
float	CHAR_TILE_DOOR_OPENED;
float	CHAR_TILE_DOOR_CLOSED;

void InitialzeMapTileCharacterStrings() =
{
	local string s;
	local float count;

	for(count = 0; count < 18; count+=1)
	{
		s = minimap_tile_row[count];
		s = zonecpy(s, "                  ");
		minimap_tile_row[count] = s;
	}
}

void InitialzeMapTileCharacterStrings_Slide() =
{
	local string s;
	local float count;

	for(count = 0; count < 36; count+=1)
	{
		s = minimap_tile_row_slide[count];
		s = zonecpy(s, "                                    ");
		minimap_tile_row_slide[count] = s;
	}
}


void BuildMapTileCharacters() =
{
//	CHAR_TILE_ROOM			= "ÿ";//strzone(chr2str(255));
//	CHAR_TILE_CAVE			= "û";//strzone(chr2str(251));
//	CHAR_TILE_CAVE_ENTRANCE	= "ü";//strzone(chr2str(252));
//	CHAR_TILE_DOOR_OPENED	= "ý";//strzone(chr2str(253));
//	CHAR_TILE_DOOR_CLOSED	= "þ";//strzone(chr2str(254));
	
	InitialzeMapTileCharacterStrings();
	InitialzeMapTileCharacterStrings_Slide();
}

void UpdateMiniMapTileStrings(entity tile) =
{
	local float count, row, col, side, wall_structural_health, tilechar, wall_n, wall_e, wall_s, wall_w, door_n, door_e, door_s, door_w;
	local string s, rowstring, prefix, suffix;
	
	if(tile.origin_z != minimap_topleft_z)
	{
		print("room wrong elevation for map\n");
		return;
	}
	
	for(count = 0; count < 4; count+=1)
	{
		side = tile.(tile_room_side[count]);
		
		if(side & ROOMSIDE_WALL)
		if(count == 0)
			wall_e = true;
		else
		if(count == 1)
			wall_n = true;
		else
		if(count == 2)
			wall_w = true;
		else
		if(count == 3)
			wall_s = true;
			
		if(side & ROOMSIDE_ARCH)
		if(count == 0)
			wall_e = door_e = true;
		else
		if(count == 1)
			wall_n = door_n = true;
		else
		if(count == 2)
			wall_w = door_w = true;
		else
		if(count == 3)
			wall_s = door_s = true;
	}	
	
	if(tile.tile_room_category & ROOM_CATEGORY_CARVED)
	{
		for(count = 0; count < 4; count+=1)
		{
			side = tile.(tile_room_side[count]);
			wall_structural_health = tile.(tile_room_side_structural_health[count]);
			
			if(side & ROOMSIDE_WALL)
			if(wall_structural_health == 0)
			{
				tilechar = CHAR_TILE_CAVE_ENTRANCE;
				break;
			}
		}
		
		if(!tilechar)
			tilechar = CHAR_TILE_CAVE;
	}
	else
	if(tile.tile_door)
	{
		if(tile.tile_door.entflags & EFL_ISOPENED)
			tilechar = CHAR_TILE_DOOR_OPENED;
		else
			tilechar = CHAR_TILE_DOOR_CLOSED;
	}
	else
	{
//		tilechar = CHAR_TILE_ROOM;
	
		if(!wall_n && !wall_e && !wall_s && !wall_w)
			tilechar = 32;
	
		// sets 1 - 2
		else
		if(wall_w && !wall_n && !wall_e && !wall_s)
		{
			if(!door_w) tilechar = CHAR_TILE_W;
			else if(door_w) tilechar = CHAR_TILE_Wd;	
		}
		else
		if(wall_e && !wall_n && !wall_s && !wall_w)	
		{
			if(!door_e) tilechar = CHAR_TILE_E;	
			else if(door_e) tilechar = CHAR_TILE_Ed;	
		}
		else
		if(wall_n && !wall_e && !wall_s && !wall_w)	
		{
			if(!door_n) tilechar = CHAR_TILE_N;	
			else if(door_n) tilechar = CHAR_TILE_Nd;	
		}
		else
		if(wall_s && !wall_n && !wall_e && !wall_w)	
		{	
			if(!door_s) tilechar = CHAR_TILE_S;	 
			else if(door_s) tilechar = CHAR_TILE_Sd;		
		}
		
		// sets 3 - 6
		else
		if(wall_n && wall_w && !wall_e && !wall_s)
		{
			if(!door_n && !door_w) tilechar = CHAR_TILE_NW;
			else if (door_n && !door_w) tilechar = CHAR_TILE_NdW;
			else if (!door_n && door_w) tilechar = CHAR_TILE_NWd;
			else if (door_n && door_w) tilechar = CHAR_TILE_NdWd;
		}
		else
		if(wall_n && wall_e && !wall_w && !wall_s)
		{
			if(!door_n && !door_e) tilechar = CHAR_TILE_NE;
			else if (door_n && !door_e) tilechar = CHAR_TILE_NdE;
			else if (!door_n && door_e) tilechar = CHAR_TILE_NEd;
			else if (door_n && door_e) tilechar = CHAR_TILE_NdEd;
		}		
		else
		if(wall_e && wall_s && !wall_n && !wall_w)
		{
			if(!door_e && !door_s) tilechar = CHAR_TILE_ES;
			else if (door_e && !door_s) tilechar = CHAR_TILE_EdS;
			else if (!door_e && door_s) tilechar = CHAR_TILE_ESd;
			else if (door_e && door_s) tilechar = CHAR_TILE_EdSd;
		}				
		else
		if(wall_s && wall_w && !wall_n && !wall_e)
		{
			if(!door_s && !door_w) tilechar = CHAR_TILE_SW;
			else if (door_s && !door_w) tilechar = CHAR_TILE_SdW;
			else if (!door_s && door_w) tilechar = CHAR_TILE_SWd;
			else if (door_s && door_w) tilechar = CHAR_TILE_SdWd;
		}				
		
		// sets 7 - 8
		else
		if(wall_e && wall_w && !wall_n && !wall_s)
		{
			if(!door_e && !door_w) tilechar = CHAR_TILE_EW;
			else if (door_e && door_w) tilechar = CHAR_TILE_EdWd;
			else if (door_w && !door_e) tilechar = CHAR_TILE_EWd;
			else if (door_e && !door_w) tilechar = CHAR_TILE_EdW;
		}
		else
		if(wall_n && wall_s && !wall_e && !wall_w)
		{
			if(!door_n && !door_s) tilechar = CHAR_TILE_NS;
			else if (door_n && door_s) tilechar = CHAR_TILE_NdSd;
			else if (door_n && !door_s) tilechar = CHAR_TILE_NdS;
			else if (door_s && !door_n) tilechar = CHAR_TILE_NSd;			
		}		
		
		// sets 9 - 16
		else
		if(wall_n && wall_s && wall_w && !wall_e)
		{
			if(!door_n && !door_s && !door_w) tilechar = CHAR_TILE_NSW;
			else if(door_n && !door_s && !door_w) tilechar = CHAR_TILE_NdSW;
			else if(door_w && !door_n && !door_s) tilechar = CHAR_TILE_NSWd;
			else if(door_s && !door_n && !door_w) tilechar = CHAR_TILE_NSdW;
			else if(door_n && door_w && !door_s) tilechar = CHAR_TILE_NdSWd;
			else if(door_s && door_w && !door_n) tilechar = CHAR_TILE_NSdWd;
			else if(door_n && door_s && !door_w) tilechar = CHAR_TILE_NdSdW;
			else if(door_n && door_s && door_w) tilechar = CHAR_TILE_NdSdWd;
		}
		else
		if(wall_n && wall_e && wall_w && !wall_s)
		{
			if(!door_n && !door_e && !door_w) tilechar = CHAR_TILE_NEW;
			else if(door_n && !door_e && !door_w) tilechar = CHAR_TILE_NdEW;
			else if(door_w && !door_n && !door_e) tilechar = CHAR_TILE_NEWd;
			else if(door_e && !door_n && !door_w) tilechar = CHAR_TILE_NEdW;
			else if(door_n && door_w && !door_e) tilechar = CHAR_TILE_NdEWd;
			else if(door_e && door_w && !door_n) tilechar = CHAR_TILE_NEdWd;
			else if(door_n && door_e && !door_w) tilechar = CHAR_TILE_NdEdW;
			else if(door_n && door_e && door_w) tilechar = CHAR_TILE_NdEdWd;
		}		
		else
		if(wall_n && wall_e && wall_s && !wall_w)
		{
			if(!door_n && !door_e && !door_s) tilechar = CHAR_TILE_NES;
			else if(door_n && !door_e && !door_s) tilechar = CHAR_TILE_NdES;
			else if(door_s && !door_n && !door_e) tilechar = CHAR_TILE_NESd;
			else if(door_e && !door_n && !door_s) tilechar = CHAR_TILE_NEdS;
			else if(door_n && door_s && !door_e) tilechar = CHAR_TILE_NdESd;
			else if(door_e && door_s && !door_n) tilechar = CHAR_TILE_NEdSd;
			else if(door_n && door_e && !door_s) tilechar = CHAR_TILE_NdEdS;
			else if(door_n && door_e && door_s) tilechar = CHAR_TILE_NdEdSd;
		}				
		else
		if(wall_e && wall_s && wall_w && !wall_e)
		{
			if(!door_e && !door_s && !door_w) tilechar = CHAR_TILE_ESW;
			else if(door_e && !door_s && !door_w) tilechar = CHAR_TILE_EdSW;
			else if(door_w && !door_e && !door_s) tilechar = CHAR_TILE_ESWd;
			else if(door_s && !door_e && !door_w) tilechar = CHAR_TILE_ESdW;
			else if(door_e && door_w && !door_s) tilechar = CHAR_TILE_EdSWd;
			else if(door_s && door_w && !door_e) tilechar = CHAR_TILE_ESdWd;
			else if(door_e && door_s && !door_w) tilechar = CHAR_TILE_EdSdW;
			else if(door_e && door_s && door_w) tilechar = CHAR_TILE_EdSdWd;
		}		
		
		// sets 17- 21
		else
		if(wall_n && wall_e && wall_s && wall_w)
		{
			if(door_w && !door_n && !door_e && !door_s) tilechar = CHAR_TILE_NESWd;
			else if(door_n && door_w && !door_e && !door_s) tilechar = CHAR_TILE_NdESWd;
			else if(door_n && door_s && door_w && !door_e) tilechar = CHAR_TILE_NdESdWd;

			else if(door_n && !door_e && !door_s && !door_w) tilechar = CHAR_TILE_NdESW;
			else if(door_n && door_e && !door_s && !door_w) tilechar = CHAR_TILE_NdEdSW;
			else if(door_n && door_e && door_w && !door_s) tilechar = CHAR_TILE_NdEdSWd;

			else if(door_e && !door_n && !door_s && !door_w) tilechar = CHAR_TILE_NEdSW;
			else if(door_e && door_s && !door_n && !door_w) tilechar = CHAR_TILE_NEdSdW;
			else if(door_n && door_e && door_s && !door_w) tilechar = CHAR_TILE_NdEdSdW;

			else if(door_s && !door_n && !door_e && !door_w) tilechar = CHAR_TILE_NESdW;
			else if(door_s && door_w && !door_n && !door_e) tilechar = CHAR_TILE_NESdWd;
			else if(door_e && door_s && door_w && !door_n) tilechar = CHAR_TILE_NEdSdWd;
			
			else if (door_n && door_s && !door_e && !door_w) tilechar = CHAR_TILE_NdESdW;
			else if (door_e && door_w && !door_n && !door_s) tilechar = CHAR_TILE_NEdSWd;
			
			else if (door_n && door_e && door_s && door_w) tilechar = CHAR_TILE_NdEdSdWd;
		}		
	}
	
	
	
	col = (tile.origin_x - minimap_topleft_x) / grid_roomwidth;
	row = (tile.origin_y - minimap_topleft_y) / -grid_roomwidth;
	
	if(col < 0 || col >= 18 || row < 0 || row >= 18)
		return;
	
	rowstring = minimap_tile_row[row];
	prefix = substring(rowstring, 0, col);
	suffix = substring(rowstring, col+1, 18-col+1);
	s = strcat(prefix, chr2str(tilechar), suffix);
	rowstring = zonecpy(rowstring, s);
	minimap_tile_row[row] = rowstring;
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

	InitialzeMapTileCharacterStrings();
	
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

void DrawMapIcon(vector pos, entity e, vector blipcolor, float alpha_ratio, float icon_scale) =
{
	local string icon, icon_blink, text;
	local vector iconimgsize, e_blipsize, ang, topleftvert, toprightvert, bottomrightvert, bottomleftvert, rgb, fontsize;
	local float imgalpha, maximgalpha, minimgalpha, imgscale, blink_animate, pulse, drawang;
	
//	e_blipsize_x = e_blipsize_y = e.blipsize;
	imgalpha = maximgalpha = 0.6*alpha_ratio;
	minimgalpha = 0.3*alpha_ratio;
	imgscale = 1;
	
	rgb = '1 1 1';
	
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
		drawfill(pos-e_blipsize*0.5, e_blipsize, blipcolor, imgalpha, 0);	
		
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

void DrawMiniMap() =
{
	local vector orig_mappos, pos, mappos, ofs, fontsize, slide_ofs, add_slide_ofs, slidingpos;
	local string s;
	local float count, alpha_ratio, minimapsize;
	
	if(!minimap_initialized)
		return;
	
	if(GameControl(CTRL_TOGGLEMAP, 0))
	{
		if(map_toggled)
			map_toggled = false;
		else
			map_toggled = true;
	}
	
	if(map_toggled)
	{
		fontsize = '24 24 0';
		alpha_ratio = 0.4;
		orig_mappos_x = (vid_size_x-18*fontsize_x)*0.5;
		orig_mappos_y = (vid_size_y-18*fontsize_y)*0.5;
	}
	else
	if(hide_minimap)
		return;
	else
	{
		minimapsize = cvar("cl_minimapsize");
		fontsize = '8 8 0'+'2 2 0'*minimapsize;
		alpha_ratio = 1;
		orig_mappos_x = vid_size_x - 18*fontsize_x;
		orig_mappos_y = vid_size_y - 18*fontsize_y;
		orig_mappos = orig_mappos + '-10 -10 0';		
	}
	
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

	mappos = orig_mappos + add_slide_ofs;	
	pos = mappos;
	
	drawfill(orig_mappos, fontsize*18, '0 0 0', 0.6*alpha_ratio, 0);
	
	if(minimap_slide == '0 0 0')
	{
		for(count = 0; count < 18; count+=1)
		{
			pos_y = mappos_y+count*fontsize_y;
			s = minimap_tile_row[count];
			drawstring(pos, s, fontsize, '1 1 1', 0.5*alpha_ratio, 0);
		}	
	}
	else
	{
		drawsetcliparea(orig_mappos_x, orig_mappos_y, fontsize_x*18, fontsize_y*18);
	
		slidingpos = mappos + '-1 -1 0'*9*fontsize_x;

		for(count = 0; count < 36; count+=1)
		{
			pos = slidingpos;
			pos_y = slidingpos_y+count*fontsize_y;
			s = minimap_tile_row_slide[count];
			drawstring(pos, s, fontsize, '1 1 1', 0.5*alpha_ratio, 0);
		}
		
		drawresetcliparea();
	}
	
	if(player_ent)
	{
		ofs_x = (player_ent.origin_x - minimap_topleft_x + grid_roomwidth*0.5)/grid_roomwidth*fontsize_x;
		ofs_y = (player_ent.origin_y - minimap_topleft_y - grid_roomwidth*0.5)/grid_roomwidth*fontsize_x*-1;
		pos = mappos+ofs;
		DrawMapIcon(pos, player_ent, '0 0 0', alpha_ratio, max(0.7, fontsize_x/24));
	}
}