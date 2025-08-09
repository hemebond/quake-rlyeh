void DrawCenterPrintMessages() =
{
	local vector pos, fsize, cpmpos;
	local entity e, nexte;
	local float alph, basealpha, buffersize, count, hangtime, fadetime, fadeintime;
	local string s;
	
//	drawfont = FONT_USER2;
//	body_fontcolor = '0.46 0.62 0.75';
//	body_fontflags = 0;
	
	hangtime = 8;
	fadetime = 3;
	fadeintime = 0.5;
	basealpha = 0.7;
	
	cpmpos = '10 60 0';
	
	e = list_centerprintchain;	
	while(e)
	{
		nexte = e.centerprintchain;
	
		if(e.spawntime+hangtime > time)
		{
			alph = basealpha;
		
			if(time < e.spawntime+fadeintime)
				alph = alph - ((e.spawntime+fadeintime-time)/fadeintime)*fadeintime;
			else
			if(time > e.spawntime+(hangtime-fadetime))
				alph = (((e.spawntime+hangtime)-time)/fadetime)*basealpha;
			
			buffersize = GetBufferSize(e.buf_contents);
//			for(count = buffersize-1; count >= 0; count-=1)
			for(count = 0; count < buffersize; count+=1)
			{
				s = GetBufferString(e.buf_contents, count);
				fsize = FitFontSizeToWidth(s, vid_size_x-40, '10 10 0');
				pos_x = cpmpos_x;//(vid_size_x-stringwidth(s, 0, fsize))*0.5;
				if(pos_y == 0)
					pos_y = cpmpos_y;
				else
				if(count == 0)//< buffersize-1 && buffersize > 1)
					pos_y += 14;
				else
					pos_y += 10;
					
				drawstring(pos, s, fsize, e.color, alph, body_fontflags);
			}
		}
		else
		{
			CenterPrintChain_Remove(e);
			DeleteBuffer(e.buf_contents);
			Remove(e);
		}
			
		e = nexte;
	}
}

void SpawnCenterPrintText(string s, vector rgb) =
{
	local entity p, e;
	local float tokens, count;
	
	p = spawn();
	p.spawntime = time;
	p.color = rgb;
	p.buf_contents = CreateBuffer();
	
	tokens = tokenizebyseparator(s, "\n", ";");
	for(count = 0; count < tokens; count++)
		AddBufferString(p.buf_contents, argv(count), 0);
	
	for(e = list_centerprintchain; e.centerprintchain; e = e.centerprintchain)
	{}
	
	if(e)
	{
		e.centerprintchain = p;
		p.centerprintchain_prev = e;
	}
	
	if(!list_centerprintchain)
		list_centerprintchain = p;
	
//	CenterPrintChain_Add(e);
}

void TE_CenterPrintMessage() =
{
	local float msgid;
	local string s;
	
	msgid = ReadByte();
	s = GetCenterPrintMessage(msgid);
	SpawnCenterPrintText(s, '1 1 1');
}

void TE_CenterPrintMessage_ItemPickup() =
{
	local float msgid, itemstack, itemtype, itemvar;
	local string s, s_stack;
	
	itemstack = ReadShort();
	itemtype = ReadByte();
	itemvar = ReadByte();
	
	GetItemInfo(itemtype, itemvar);
	
	if(itemstack > 1)
	{
		s = GetCenterPrintMessage(CPM_ITEMPICKUP_MULTIPLE);	
		s_stack = ftos(itemstack);
		s = sprintf(s, s_stack, iteminfo_name);
	}
	else
	{
		s = GetCenterPrintMessage(CPM_ITEMPICKUP_SINGLE);	
		s = sprintf(s, iteminfo_name);	
	}
	
	SpawnCenterPrintText(s, '1 1 1');
}

void TE_CenterPrintMessage_ItemUsed() =
{
	local float msgid, itemtype, itemvar;
	local string s;
	
	itemtype = ReadByte();
	itemvar = ReadByte();
	
	s = GetCenterPrintMessage(CPM_ITEMUSED);
	
	GetItemInfo(itemtype, itemvar);
	
	s = sprintf(s, iteminfo_name);
	
	SpawnCenterPrintText(s, '1 1 1');
}

void TE_CenterPrintMessage_RuneLearned() =
{
	local float msgid, runetype, runevar;
	local string s;
	
	runetype = ReadByte();
	runevar = ReadByte();
	
	if(runetype == RUNETYPE_CONTROL)
		s = GetCenterPrintMessage(CPM_RUNELEARNED_CONTROL);
	else
	if(runetype == RUNETYPE_FORK)
		s = GetCenterPrintMessage(CPM_RUNELEARNED_FORK);
	else
	if(runetype == RUNETYPE_ELEMENT)
		s = GetCenterPrintMessage(CPM_RUNELEARNED_ELEMENT);
		
	SetRuneInfo(runetype, runevar);
	s = sprintf(s, ri_name);
	
	SpawnCenterPrintText(s, '1 1 0');
}

void DrawNameTags() =
{
	local float drawdist, inview, height, dist, frame_current;
	local vector diff, pos, fontsize, angtoplayer, pos_start, imgsize, camvieworg;
	local entity e;
	local string imgname, imgname1, imgname2;
	
	fontsize = '9 9 0';
	drawdist = 1600;
	imgname1 = "gfx/hud/ico_waiting_frame1.tga";
	imgname2 = "gfx/hud/ico_waiting_frame2.tga";
	imgsize = drawgetimagesize(imgname1)*0.8;
	
	if(chase_active)
	{
		makevectors(input_angles);
		camvieworg = player_vieworg+v_forward*24;		
	}
	else
		camvieworg = player_vieworg;
	
	for(e = list_playerchain; e; e = e.playerchain)
	{
		if(e == player_ent || !e.drawmask)
			continue;

		inview = false;			
	//	if(!chase_active)
	//	{
			angtoplayer = vectoangles(e.origin - camvieworg);	
			if(PositiveAngleDifference(input_angles_y, angtoplayer_y) <= 89)
				inview = true;
	//	}					
			
		diff = e.origin - player_ent.origin;			
		if(diff*diff < drawdist*drawdist)
		if(inview)
		{
			pos = cs_project(e.origin+'0 0 45');
			pos_start = pos;
			pos_x -= strlen(e.netname)*fontsize_x*0.5;
			pos_y -= fontsize_y*0.5;
			
		//	if(!chase_active)
		//		pos_y -= 16;
			
			pos_z = 0;
			drawstring(pos, e.netname, fontsize, '0 1 1', 0.8, 0);	

			if(e.buttonchat)
			{
				frame_current = GetFrameForTime(2, 0.5);
				if(frame_current == 0)
					imgname = imgname1;
				else
					imgname = imgname2;
				pos_x = pos_start_x;
				pos -= imgsize*0.5;
				pos_y -= fontsize_y + 8;
				drawpic(pos, imgname, imgsize, '0 1 1', 0.35, 0);
			}
		}
	}
}

void HideReticleForMenu() =
{
	currentmenu.hide_reticle_for_menu = true;
	hide_reticle += 1;	
}

void DrawHUD() =
{
	local vector pos, ofs, rgb, barofs, fontsize, barsize_mana_min, barsize_health, barsize_mana, barsize_spellcharge, barsize_health_lost, barsize_mana_lost, barsize_spellcharge_trail, charged_color;
	local float barheight,  inventory_bombs, inventory_potions_health, inventory_potions_mana, totalbarsize_health, totalbarsize_mana, totalbarsize_spellcharge, maxwidth, topoflowerhud, sp_control, sp_elements, element;
	local string spellname, s;
	
	fontsize = '8 8 0';
	barheight = 5;
	ofs = '1 0 0'*fontsize_x*7;
	barofs = '0 1 0'*(fontsize_y-barheight)*0.5;
	
	inventory_bombs = getstati(STAT_BOMBS_NUM);
	inventory_potions_health = getstati(STAT_POTIONS_HEALTH_NUM);
	inventory_potions_mana = getstati(STAT_POTIONS_MANA_NUM);

	totalbarsize_health = health_max/100*100;
	totalbarsize_mana = mana_max/100*100;
	totalbarsize_spellcharge = 3*75;
	
	barsize_mana_min_x = ((spell_cost*SPELLCOSTPERSECOND)/mana_max)*totalbarsize_mana;	
	barsize_health_x = totalbarsize_health*(health_cur/health_max);
	barsize_mana_x = totalbarsize_mana*(mana_cur/mana_max);
	barsize_spellcharge_x = totalbarsize_spellcharge*(sp_intensity/15);	
	barsize_health_lost_x = totalbarsize_health - barsize_health_x;
	barsize_mana_lost_x = totalbarsize_mana - barsize_mana_x;
	barsize_spellcharge_trail_x = totalbarsize_spellcharge - barsize_spellcharge_x;
	
	barsize_mana_min_y = barsize_health_y = barsize_mana_y = barsize_spellcharge_y = barsize_health_lost_y = barsize_mana_lost_y = barsize_spellcharge_trail_y = barheight;
	
	maxwidth = max(totalbarsize_health, totalbarsize_mana)+ofs_x;
	pos_x = 10;	//(vid_size_x - maxwidth)*0.5;
	pos_y = topoflowerhud = vid_size_y - fontsize_y*2 - 84;
	
	drawstring(pos, "Health", fontsize, '1 1 1', 1, 0);
	drawfill(pos+ofs+barofs, barsize_health, '1 0 0', 1, 0);
	drawfill(pos+ofs+barofs+'1 0 0'*barsize_health_x, barsize_health_lost, '0.5 0 0', 1, 0);
	
	pos_y += 10;
	
	drawstring(pos, "Mana", fontsize, '1 1 1', 1, 0);
	if(mana_cur >= spell_cost*SPELLCOSTPERSECOND)
		rgb = '0 0 1';
	else
		rgb = '1 0 1';
	drawfill(pos+ofs+barofs, barsize_mana, rgb, 1, 0);
	drawfill(pos+ofs+barofs+'1 0 0'*barsize_mana_x, barsize_mana_lost, '0 0 0.5', 1, 0);
	if(mana_cur >= spell_cost*SPELLCOSTPERSECOND)
		rgb = '0 1 1';
	else
		rgb = '0.8 0 0.8';	
	drawfill(pos+ofs+barofs, barsize_mana_min, rgb, 0.6, 0);

/*	drawstring(pos, "Bombs", fontsize, '1 1 1', 1, 0);
	drawstring(pos+'1 0 0'*fontsize_x*15, ftos(inventory_bombs), fontsize, '0.8 1 1', 1, 0);

	pos_y += fontsize_y;	
	drawstring(pos, "Health Potions", fontsize, '1 1 1', 1, 0);
	drawstring(pos+'1 0 0'*fontsize_x*15, ftos(inventory_potions_health), fontsize, '0.8 1 1', 1, 0);

	pos_y += fontsize_y;
	drawstring(pos, "Mana Potions", fontsize, '1 1 1', 1, 0);
	drawstring(pos+'1 0 0'*fontsize_x*15, ftos(inventory_potions_mana), fontsize, '0.8 1 1', 1, 0);*/

	pos_y += 10;
//	pos_y += fontsize_y*2;	
	GetItemInfo(ITEM_WEAPON, player_ent.weapon);
	if(!iteminfo_name)
		iteminfo_name = "Fists";
	drawstring(pos, "Weapon:", fontsize, '1 1 1', 1, 0);
	drawstring(pos+'1 0 0'*fontsize_x*8, iteminfo_name, fontsize, '0.8 1 1', 1, 0);
	
	// SPELLS
	pos_y += 10;
//	pos_y += fontsize_y;
	drawstring(pos, "Spell:", fontsize, '1 1 1', 1, 0);
	drawstring(pos+'1 0 0'*fontsize_x*8, spell_hudstring, fontsize, '0.8 1 1', 1, 0);
		
	if(sp_intensity)
	{
		pos_x = (vid_size_x - (fontsize_x*13+totalbarsize_spellcharge))*0.5;
		pos_y = topoflowerhud - 20;
	//	drawfill(pos, '1 0 0'*(vid_size_x - (fontsize_x*13+totalbarsize_spellcharge))*0.5+'0 10 0', '1 0 0', 0.5, 0);
		
		if(sp_intensity < 5)
			charged_color = '0.2 0.6 1';
		else
		if(sp_intensity < 10)
			charged_color = '0.4 0.8 1';
		else
		if(sp_intensity < 15)
			charged_color = '0.6 1 1';
		else
			charged_color = '1 1 1';
		
		drawstring(pos, "Spell Charge", fontsize, '1 1 1', 1, 0);
		drawfill(pos+'1 0 0'*fontsize_x*13+barofs, barsize_spellcharge, charged_color, 1, 0);
		drawfill(pos+'1 0 0'*fontsize_x*13+barofs+'1 0 0'*barsize_spellcharge_x, barsize_spellcharge_trail, '0.1 0.3 0.5', 1, 1);
	}
}

entity GetSpellBookEntForSpellBookID(float idnum) =
{
	local entity e;
	
	for(e = list_spellbookchain; e; e = e.spellbookchain)
	{
		if(e.spellbookid == idnum)
		break;
	}
	
	return e;
}

void GetSpellInfoForSpellBookID(float idnum) =
{
	local entity e;
	e = GetSpellBookEntForSpellBookID(idnum);
	GetSpellInfo(e.variant, e.spell_control);
}

void DrawObjInfoTemplate(vector pos, float oclass, string img, string objname) =
{
	local vector pos_start, imgsize, bgsize, bordersize, fontsize;
	local float spacing, f, cost, longeststring, skipdraw;
	local string s_stackable, description, s;
	
	pos_y += 24;
	
	if(drawinfoforobj != drawinfoforobj_last || drawinfo_worlditem_time != drawinfo_worlditem_time_last)
	{
		skipdraw = true;
		drawinfoforobj_last = drawinfoforobj;
		drawinfo_worlditem_time_last = drawinfo_worlditem_time;
		drawinfo_boxsize = '0 0 0';
		DeleteBuffer(drawinfo_descontents);
		drawinfo_descontents = 0;
	}
	
	imgsize = '32 32 0';
	bordersize = '4 4 0';
	fontsize = '7 7 0';
	spacing = 4;

	bgsize_x = drawinfo_boxsize_x;	//max(100, bordersize_x*2+imgsize_x+spacing*2+strlen(objname)*fontsize_x);
	bgsize_y = drawinfo_boxsize_y;	//bordersize_y*2+imgsize_y;
	
	if(pos_x > vid_size_x - bgsize_x)
		pos_x -= bgsize_x;
		
	if(pos_y > vid_size_y - bgsize_y)
		pos_y -= bgsize_y+48;
		
	if(!skipdraw)
		drawfill(pos, bgsize, '0.1 0 0', 1, 0);
	pos+=bordersize;
	pos_start = pos;

	if(!skipdraw)	
		drawpic(pos, img, imgsize, '1 1 1', 1, 0);
	pos_x+=imgsize_x+spacing;
	if(!skipdraw)
		drawstring(pos, objname, fontsize, '1 1 1', 1, 0);
	longeststring = strlen(objname);
	
	pos_y+=fontsize_y;	
	
	if(oclass == CLASS_ITEM)
	{
		if(iteminfo_stack)
			s_stackable = strcat("Total: ", ftos(drawinfo_stack), "");
		else
			s_stackable = "Unstackable";
		
		if(!skipdraw)		
			drawstring(pos, s_stackable, fontsize, '1 1 1', 1, 0);
		longeststring = max(longeststring, strlen(s_stackable));
		description = iteminfo_description;
	}
	else
	if(oclass == CLASS_SPELL)
	{
		cost = drawinfo_spellcost*SPELLCOSTPERSECOND;
		s = strcat("Min Mana To Cast: ", ftos_short(cost));
		if(!skipdraw)
			drawstring(pos, s, fontsize, '1 1 1', 1, 0);
		longeststring = max(longeststring, strlen(s));
		
		pos_y += fontsize_y;
		cost = drawinfo_spellcost*SPELLCOSTPERSECOND*1.5;
		s = strcat("Max Mana Cost: ", ftos_short(cost));
		if(!skipdraw)
			drawstring(pos, s, fontsize, '1 1 1', 1, 0);
		longeststring = max(longeststring, strlen(s));
		
		pos_y += fontsize_y;
		s = strcat("Runes: ", drawinfo_spellrunetext);
		if(!skipdraw)
			drawstring(pos, s, fontsize, '1 1 1', 1, 0);
		longeststring = max(longeststring, strlen(s));
		description = spellinfo_description;
	}
	
	drawinfo_boxsize_x = bordersize_x*2+imgsize_x+spacing*2+longeststring*fontsize_x;
	
	pos = pos_start;
	pos_y += imgsize_y + spacing + 2;
	
	body_textbordersize = '0 0 0';
	option_size = '0 0 0';	
	option_pos = pos;
	
	textblock_skipdraw = skipdraw;
	f = drawinfo_descontents;
	f = DrawTextBlock(f, pos, -1, '1 0 0'*(drawinfo_boxsize_x-bordersize_x*2), description, fontsize, '1 1 1', 1, 0);
	drawinfo_descontents = f;
	textblock_skipdraw = false;
	
	drawinfo_boxsize_y = (option_pos_y -pos_start_y)+bordersize_y*2;	
}

void DrawItemInfo(entity e) =
{
	local vector pos;

	if(e)
	{
		pos = mousepos;
		GetItemInfo(e.type, e.variant);
	}
	else
	{
		pos = vid_size*0.5 + '20 20 0';
		GetItemInfo(drawinfo_worlditem_type, drawinfo_worlditem_variant);
		drawinfo_stack = drawinfo_worlditem_stack;
	}
	
	DrawObjInfoTemplate(pos, CLASS_ITEM, iteminfo_icon, iteminfo_name);
}

void DrawSpellInfo(entity e) =
{
	local string rstring, s;

	if(e.slotclass != CLASS_SPELL)
		e = GetSpellBookEntForSpellBookID(e.spellbookid);

	if(drawinfoforobj != drawinfoforobj_last)
	{
		rstring = e.spell_runestring;
		drawinfo_spellcost = GetSpellCost(rstring);
		s = GetSpellRuneText(rstring);
		drawinfo_spellrunetext = zonecpy(drawinfo_spellrunetext, s);
	}
	
	GetSpellInfo(e.variant, e.spell_control);
	
	DrawObjInfoTemplate(mousepos, CLASS_SPELL, spellinfo_icon, spellinfo_name);
}

void DrawObjInfo(entity e) =
{
	if(e.qbclass == CLASS_ITEM || e.slotclass == CLASS_ITEM || e == world)
		DrawItemInfo(e);
	else
	if(e.qbclass == CLASS_SPELL || e.slotclass == CLASS_SPELL)
		DrawSpellInfo(e);
}

void SetQuickBarSlotToItem() =
{
	local string s;
	
	s = strcat("cmd setquickbarslot ", ftos(qb_listslot.slot_number), " ",  ftos(CLASS_ITEM));
	s = strcat(s, " ", ftos(inv_dragslot.type), " ", ftos(inv_dragslot.variant), "\n");
	localcmd(s);
	
	ClearInventoryMove();
}

void SetQuickBarSlotToSpell() =
{
	local string s;
	
	s = strcat("cmd setquickbarslot ", ftos(qb_listslot.slot_number), " ",  ftos(CLASS_SPELL), " ", ftos(spell_dragslot.spellbookid), "\n");
	localcmd(s);
	
	ClearSpellBookMove();
}

void ClearQBMove() =
{
	qb_dragslot = world;
	qb_dragslotstart = world;
}

void RemoveQBIcon() =
{
	qb_dragslot.qbclass = 0;	
	qb_dragslot.type = 0;
	qb_dragslot.variant = 0;
	qb_dragslot.spellbookid = 0;
	ClearQBMove();
}

void MoveQBSlot() =
{
	local string s;
	
	s = strcat("cmd movequickbarslot ", ftos(qb_dragslot.slot_number), " ", ftos(qb_listslot.slot_number), "\n");
	localcmd(s);

	RemoveQBIcon();
}

void RemoveQBSlot() =
{
	local string s;
	
	s = strcat("cmd removequickbarslot ", ftos(qb_dragslot.slot_number), "\n");
	localcmd(s);
	
	RemoveQBIcon();
}

void UseQuckBarSlot() =
{
	if(qb_listslot.qbclass == CLASS_ITEM)
	{
		inv_listslot = qb_listslot;
		UseItem();
		inv_listslot = world;
	}
	else
	if(qb_listslot.qbclass == CLASS_SPELL)
	{
		spell_listslot = qb_listslot;
		SetSpell();
		spell_listslot = world;
	}
}

float GetTotalStackForItem(entity qbslotent) =
{
	local entity e;
	local float total;
	
	for(e = list_inventorychain; e; e = e.inventorychain)
	{
		if(e.type == qbslotent.type)
		if(e.variant == qbslotent.variant)
			total += max(1, e.stack);
	}
	
	return total;
}

void Draw_QuickBar() =
{
	local vector pos, option_pos_start, itemboxsize, msize;
	local float col, row, numcols, numrows, slstack;
	local entity e;
	local string sloticon, key, s_stack;
	local void() opfunc;
	
	numrows = 1;
	numcols = 10;
	itemboxsize = '32 32 0';

	msize_x = (itemboxsize_x)*numcols+6;
	msize_y = (itemboxsize_y)*numrows+15;
	pos_x = 10;	//(vid_size_x - msize_x)*0.5;
	pos_y = vid_size_y - msize_y - 10;
	
	Menu_Start_QuickBar("Quick Bar", pos, msize, __FUNC__);

	option_size = itemboxsize;
	
	option_pos_start = option_pos;

	e = list_quickbarchain;
	for(row = 0; row < numrows; row+=1)
	{
		option_pos_y = option_pos_start_y + (option_size_y+option_spacing)*row;
	
		for(col = 0; col < numcols; col+=1)
		{
			option_pos_x = option_pos_start_x + (option_size_x+option_spacing)*col;
			
			sloticon = "";
			slstack = 0;
			s_stack = "";
			opfunc = SUB_Null;
			
			if(e.qbclass == CLASS_ITEM)
			{
				GetItemInfo(e.type, e.variant);
				sloticon = iteminfo_icon;
				if(getqbstacks)
					e.stack = GetTotalStackForItem(e);
				slstack = e.stack;
				s_stack = ftos(slstack);
			}
			else
			if(e.qbclass == CLASS_SPELL)
			{
				GetSpellInfoForSpellBookID(e.spellbookid);
				sloticon = spellinfo_icon;
			}

			if(inv_dragslot)
				opfunc = SetQuickBarSlotToItem;
			else
			if(spell_dragslot)
				opfunc = SetQuickBarSlotToSpell;
			else
			if(qb_dragslot)
			{
				if(e != qb_dragslot)
					opfunc = MoveQBSlot;
				else
				{
					sloticon = "";
					opfunc = ClearQBMove;
				}
			}			
			else
			if(e.qbclass)
				opfunc = UseQuckBarSlot;
			
			qb_listslot = e;
			Menu_Option(s_stack, sloticon, sloticon, opfunc, 0); 
			qb_listslot = world;
			option_pos = GetLastLinePos();
	
			key = GetKeyForControlID(CTRL_QB1+row+col, true);
//			key = substring(key, 1, strlen(key)-2);

			drawstring(option_pos+'2 2 0', key, '7 7 0', '1 1 1', 1, 0);
	
			if(DRAWMOUSE)
			if(!hide_reticle)
			if(!containerinv_dragslot)
			if(!inv_dragslot)
			if(!spell_dragslot)
			{
				if(e.qbclass)
				if(CursorInsideBox(option_pos, itemboxsize_x, itemboxsize_y))
				{
					ignorerepeatingkeys = true;
					if(GameControl(CTRL_MENUBUTTON1,  0))
					{
						qb_dragslotstart = e;
						dragstartpos = mousepos;
					}
	
					ignorerepeatingkeys = false;

					if(!qb_dragslot)
					{
						drawinfoforobj = e;		
						drawinfo_stack = slstack;
					}
				}	
				
				if(qb_dragslotstart == e)
				if(GameControl(CTRL_MENUBUTTON1,  1))
				{
					vector diff = dragstartpos-mousepos;
					if(diff*diff > MOUSEDRAG_DEADZONE_1)				
						qb_dragslot = qb_dragslotstart;
				}
			}
			
			e = e.quickbarchain;
		}
	}
	
	BR();
	
	Menu_End();
}

void ESC_Func_Inventory() =
{
	if(menu_inventory_sub)
	{
		currentmenu = menu_inventory_sub;
		CloseMenu();
		menu_inventory_sub = world;
	}

	currentmenu = menu_inventory;
	CloseMenu();
	menu_inventory = world;
	
	if(menu_container)
	{
		currentmenu = menu_container;
		CloseMenu();
		menu_container = world;
	//	hide_reticle -= 1;
	}
}

void HUDControls() =
{
	ignorerepeatingkeys = true;
	
	if(menu_container && GameControl(CTRL_INTERACT, 0))
		ESC_Func_Inventory();
	else	
	if(GameControl(CTRL_TOGGLEINVENTORY, 0))
	{
		if(menu_inventory)
		{
			ESC_Func_Inventory();
		}
		else
		{
			if(status_tab == STAB_INVENTORY)
				SetCurrentMenu(Draw_Inventory);
			else
			if(status_tab == STAB_SPELLBOOK)
				SetCurrentMenu(Draw_SpellBook);
			menu_inventory = currentmenu;
			currentmenu.closebeforemenuonESC = true;
			currentmenu.ESCFunc = ESC_Func_Inventory;//ESCFunc_Ignore;
		}
	}
	
	ignorerepeatingkeys = false;
}

void IconMoveFunc(void() offmenufunc, void() cancelmovefunc) =
{

	if(GameControl(CTRL_MENUBUTTON1, -1))
	{
		if(!CURSOROVERMENU)
			offmenufunc();
		else
			cancelmovefunc();
	}
	else
	if(GameControl(CTRL_MENUBUTTON2, 1))
		cancelmovefunc();		
}

void DrawMouse() =
{
	local vector lastmousepos, diff;
	local float mlook;
	local string moveicon_img;
	
	if(GameControl(CTRL_MENUBUTTON2, 1) && mousemovement)
		mlook = true;
	else
		mlook = false;
	
	if(currentmenu && !(currentmenu.menu_style & STYLE_TOOLBAR) && !DRAWMOUSE && !mlook)
	{
		DRAWMOUSE = true;
		setwantsmousemove(true);
	}
	else
	if((!currentmenu || (currentmenu.menu_style & STYLE_TOOLBAR) || mlook) && DRAWMOUSE)
	{
		DRAWMOUSE = false;
		setwantsmousemove(false);	
	}

	if(inv_dragslot)
		IconMoveFunc(DropInventorySlot, ClearInventoryMove);
		
	if(containerinv_dragslot)
		IconMoveFunc(ClearContainerMove, ClearContainerMove);
		
	if(spell_dragslot)	
		IconMoveFunc(CallDeleteSpellBookSpellConfirmation, ClearSpellBookMove);
		
	if(qb_dragslot)
		IconMoveFunc(RemoveQBSlot, ClearQBMove);
	
	if(!DRAWMOUSE)
	{
		if(!hide_reticle)
		if(drawinfo_worlditem_type)
			DrawObjInfo(world);
		return;
	}
	
				if(startdrag)
				{
					if(GameControl(CTRL_MENUBUTTON1,  1))
					{
						diff = dragstartpos-mousepos;
						if(diff*diff > MOUSEDRAG_DEADZONE_1)
						if(containerinv_dragslotstart)
							containerinv_dragslot = containerinv_dragslotstart;
						else
						if(inv_dragslotstart)
							inv_dragslot = inv_dragslotstart;
					}
					else
					if(GameControl(CTRL_MENUBUTTON1,  -1))
					{
						dragstartpos = '0 0 0';
						startdrag = false;
					}
					
				
				}
	
	lastmousepos = mousepos;
	mousepos = getmousepos();
			
	diff = mousepos-lastmousepos;	
			
	if(diff*diff > MOUSEDRAG_DEADZONESPEED_2)
	{
		arrowkeymovement = FALSE;	
		mousemovement = TRUE;
	}
	else
		mousemovement = FALSE;
	
	if(!menu_inventory_sub)
	{
		if(inv_dragslot)
		{
			GetItemInfo(inv_dragslot.type, inv_dragslot.variant);
			moveicon_img = iteminfo_icon;
		}
		else
		if(containerinv_dragslot)
		{
			GetItemInfo(containerinv_dragslot.type, containerinv_dragslot.variant);
			moveicon_img = iteminfo_icon;
		}
		else
		if(spell_dragslot)
		{
			GetSpellInfo(spell_dragslot.variant, spell_dragslot.spell_control);
			moveicon_img = spellinfo_icon;
		}
		else
		if(qb_dragslot)
		if(qb_dragslot.qbclass == CLASS_ITEM)
		{
			GetItemInfo(qb_dragslot.type, qb_dragslot.variant);
			moveicon_img = iteminfo_icon;
		}
		else
		if(qb_dragslot.qbclass == CLASS_SPELL)
		{
			GetSpellInfoForSpellBookID(qb_dragslot.spellbookid);
			moveicon_img = spellinfo_icon;
		}
		
		if(moveicon_img)
			drawpic(mousepos, moveicon_img, '32 32 0', '1 1 1', 1, 0);
	}
	
	drawpic(mousepos + '0 -2 0', menu_image_mousecursor, '28 38 0'*(vid_size_y/imageresheight), '1 1 1', 1, 0);	
	
	if(drawinfoforobj)
		DrawObjInfo(drawinfoforobj);
	else
	if(!hide_reticle)
	if(drawinfo_worlditem_type)
		DrawObjInfo(world);
}

void UpdateVWepFrameGroup(entity vwep, float wepframe, float wepfinalframe) =
{
	if(!vwep)
		return;
		
	vwep.beginframe = wepframe;
	vwep.finalframe = wepfinalframe;
		
/*	vwep.finalframe = wepfinalframe;	
		
	vwep.frame2 = vwep.frame;	
	vwep.frame = wepframe;
	vwep.frame2time = vwep.frame1time;
	vwep.frame1time = time+lerpdur;*/
	
//	if(vwep.frame >= 1)
//		vwep.idletime = time+4*(1/10);//frameduration(vwep.modelindex, vwep.frame);
}

void UpdateVWep(vector view_org, vector view_ang) =
{
	local vector diff, ang;
	local float vwepupdatevelspeed, len;
	
	if(!vwepent)
		return;
		
/*	if(vwepent.idletime)
	if(time >= vwepent.idletime)
	{
		vwepent.idletime = 0;
		UpdateVWepFrameGroup(vwepent, 0, 0);//vwepent.frame-2);
	}*/

	vwepent.lerpfrac = 0;
	if(time < vwepent.frame1time)	
		vwepent.lerpfrac = ((vwepent.frame1time-time) / (lerpdur));
//	skel_build(vwepent.skeletonindex, vwepent, vwepent.modelindex, 1/20, 1, 100000);
	
	diff = vwep_targetofs-vwep_ofs;
	if(diff*diff > 0)
	{
		len = vlen(diff);
		vwepupdatevelspeed = min(1400, len*8*frametime);//((len*len)*0.4+(0.8*len))*4)*frametime;
	//	if(vwepupdatevelspeed)
	//	{
	//		print(ftos(vwepupdatevelspeed/frametime));print("\n");}
		vwepupdatevelspeed = min(vwepupdatevelspeed, len);

		vwep_ofs = vwep_ofs+normalize(diff)*vwepupdatevelspeed;
	}

	makevectors(view_ang);
	setorigin(vwepent, view_org+v_right*5+vwep_ofs);
	ang = view_ang;
	ang_x = ang_x*-1;
	vwepent.angles = ang;
}

void SetVWepFrames() =
{
	local float anim_time;
	local vector frames;

	if(time < weaponframe_time)
		return;

	switch(self.weapon)
	{
		case 0:																			if(random() < 0.5){	frames_x = 1;		frames_y = 4;		}	else	{	frames_x = 5;		frames_y	= 8;	}	anim_time = 0.4;		break;
		case ITEM_WEAPON_AXE:											if(random() < 0.5){	frames_x = 1;		frames_y = 4;		}	else	{	frames_x = 5;		frames_y	= 8;	}	anim_time = 0.4;		break;
		case ITEM_WEAPON_SHOTGUN:									frames_x = 1;		frames_y = 6;		break;
		case ITEM_WEAPON_DOUBLEBARRELSHOTGUN:		frames_x = 1;		frames_y = 6;		break;
		case ITEM_WEAPON_NAILGUN:									frames_x = 1;		frames_y = 2;		anim_time = 0.2;		break;		
		case ITEM_WEAPON_MODIFIEDNAILGUN:					frames_x = 1;		frames_y = 8;		anim_time = 0.8;		break;		
		case ITEM_WEAPON_GRENADELAUNCHER:				frames_x = 1;		frames_y = 6;		break;		
		case ITEM_WEAPON_ROCKETLAUNCHER:					frames_x = 1;		frames_y = 5;		break;		
		case ITEM_WEAPON_CELLGUN:									frames_x = 1;		frames_y = 5;		anim_time = 0.2;		break;			
		case ITEM_WEAPON_LIGHTNINGGUN:						frames_x = 1;		frames_y = 4;		anim_time = 0.4;		break;				
	}
		
	SetAnimation(vwepent, frames_x, frames_y, false);	
	weaponframe_time = time + anim_time;	
}

void Predraw_VWep() =
{
	local float drawvwep;

	drawvwep = cvar("r_drawviewmodel");
	
	if(drawvwep && !chase_active)
		self.drawmask = MASK_NORMAL;
	else
		self.drawmask = false;

	if(self.beginframe != 0)
	if(!self.restartanim)
	if(self.frame == self.finalframe)
	if(!GameControl(CTRL_ATTACK, 1))
	{
		self.beginframe = 0;
		self.finalframe = 0;
	}

	AnimateModel(self);

	if(player_ent.shottime)
	if(time >= player_ent.shottime)
		WeaponShotEffects(player_ent, player_ent.weapon);
	
/*	if(self.frame > 0)
	if(time >= self.frame1time)
	if(self.frame == self.finalframe)
	{
		self.frame = 0;
		UpdateVWepFrameGroup(vwepent, 0, 0);
	}
	else	
	{
		self.frame2 = self.frame;	
		self.frame = self.frame + 1;
		self.frame2time = time;//self.frame1time;
		self.frame1time = time+lerpdur;
	}*/
}

void SpawnVWep() =
{
	vwepent = spawn();
	vwepent.drawmask = MASK_NORMAL;
	vwepent.effects = EF_NOSHADOW;
//	vwepent.renderflags = RF_VIEWMODEL;
	vwepent.predraw = Predraw_VWep;
//	setmodel(vwepent, player_vwep_model);
/*	vwepent.skeletonindex = skel_create(vwepent.modelindex);
	
	
	cl_weaponent = spawn();
	cl_weaponent.drawmask = MASK_NORMAL;
	cl_weaponent.effects = EF_NOSHADOW;
//	cl_weaponent.renderflags = RF_VIEWMODEL;
	setmodel(cl_weaponent, weapon_vwep_short_sword_model);
	setattachment(cl_weaponent, vwepent, "sword_socket");
	cl_weaponent.angles_x = -90;*/
}