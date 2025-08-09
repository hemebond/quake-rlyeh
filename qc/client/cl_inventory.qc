void CloseInventorySub() =
{
//	hide_reticle -= 1;
	menu_inventory_sub = world;
	
//	if(!hide_reticle)
//		localcmd("cmd caninteract\n");
}

void ClearSpellBookMove() =
{
	spell_dragslot = world;
	spell_dragslotstart = world;
}

void RemoveSpellBookIcon(entity e) =
{
	if(!e)
		return;

	e.variant = 0;
	e.spell_control = 0;
	e.spellbookid = 0;
	e.spell_runestring = freezone(e.spell_runestring);
	ClearSpellBookMove();
}

void MoveSpellBookSpell() =
{
	local string s;
	
	s = strcat("cmd movespellbookslot ", ftos(spell_dragslot.slot_number), " ", ftos(spell_listslot.slot_number),"\n");
	localcmd(s);
	
	RemoveSpellBookIcon(spell_dragslot);
	RemoveSpellBookIcon(spell_listslot);
//	drawinfoforobj = world;
}

void DeleteSpellBookSpell() =
{
	local string s;
	
	s = strcat("cmd deletespellbookslot ", ftos(spell_deleteslot.spellbookid), "\n");
	localcmd(s);
	
	RemoveSpellBookIcon(spell_deleteslot);
	CloseMenu();
}

void Draw_DeleteSpellBookSpellConfirmation() =
{
	Menu_Start_Confirmation("Delete Spell?", __FUNC__);

	Menu_Option_Text("Yes", DeleteSpellBookSpell);
	Menu_Option_Text("No", CloseMenu);	
	
	Menu_End();
}

void CallDeleteSpellBookSpellConfirmation() =
{
	SetCurrentMenu(Draw_DeleteSpellBookSpellConfirmation);
	menu_inventory_sub = currentmenu;
	currentmenu.CloseMenuFunc = CloseInventorySub;
	currentmenu.closebeforemenuonESC = true;
	HideReticleForMenu();
//	currentmenu.hide_reticle = true;
//	hide_reticle += 1;	
	spell_deleteslot = spell_dragslot;
	ClearSpellBookMove();
}

void ClearInventoryMove() =
{
	inv_dragslot = world;
	inv_dragslotstart = world;
}

void RemoveInventoryIcon() =
{
	inv_dragslot.type = 0;
	inv_dragslot.variant = 0;
	inv_dragslot.stack = 0;
	ClearInventoryMove();
}

void MoveInventorySlot() =
{
	local string s;
	
	s = strcat("cmd moveinventoryslot ", ftos(inv_dragslot.slot_number), " ", ftos(inv_listslot.slot_number), "\n");
	localcmd(s);
	
	RemoveInventoryIcon();
}

void DropInventorySlot() =
{
	local string s;
	
	s = strcat("cmd dropinventoryslot ", ftos(inv_dragslot.slot_number), "\n");
	localcmd(s);
	
	RemoveInventoryIcon();
}

void SplitInventorySlot() =
{
	local float splitamount;
	local string s;
	
	splitamount = stof(GetBufferString(active_menu.buf_list, 0));
	
	if(splitamount <= 0 || splitamount > inv_splitfromslot.stack)
	{
		currentmenu.bodystring = "INVALIDINPUT";
		return;
	}
	
	s = strcat("cmd splitinventoryslot ", ftos(inv_splitfromslot.slot_number), " ", ftos(inv_splittoslot.slot_number));
	s = strcat(s, " ", ftos(splitamount), "\n");
	localcmd(s);	
	
	if(splitamount == inv_splitfromslot.stack)
	{
		inv_dragslot = inv_splitfromslot;
		RemoveInventoryIcon();
	}
	
	CloseMenu();
}

void Draw_InventoryStackSplit() =
{
	local vector input_size;
	local string s;
	
	Menu_Start_Default("Split Stack", POS_AUTO, '340 0 0', __FUNC__);
	
	input_size_x = active_menu.menusize_x - border_size_x*2 - body_margin_x*2 - body_textbordersize_x*2 - body_fontsize_x*13;

	Menu_InputWarnings();	
	
	body_fontsize = '10 10 0';	
	option_size_x = 230;		

	s = "How many?";
	input_size_x = 100;//option_size_x - border_size_x*2 - body_margin_x*2 - body_textbordersize_x*2 - (strlen(s)+1)*body_fontsize_x;
//	input_size_x = option_size_x - (strlen(s)+1)*body_fontsize_x;
	Menu_Input_Numerical(s, input_size, ftos(inv_splitfromslot.stack), true, true, true, 1, inv_splitfromslot.stack, 1, SplitInventorySlot);
	BR();

	option_size_x = 100;	
	Menu_Option_Text("Confirm", SplitInventorySlot);
	
	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);
	
	Menu_End();	
}

void CombineInventorySlots() =
{
		local string s;
	
	s = strcat("cmd combineinventoryslots ", ftos(inv_dragslot.slot_number), " ", ftos(inv_listslot.slot_number), "\n");
	localcmd(s);
	
	if(inv_dragslot.stack+inv_listslot.stack <= 999)
		RemoveInventoryIcon();
		
	ClearInventoryMove();
}

void MoveInventorySlot_CheckStack() =
{

	if(inv_dragslot.stack)
	if(inv_listslot.type == inv_dragslot.type)
	if(inv_listslot.variant == inv_dragslot.variant)
	if(inv_dragslot.stack < 999)
	if(inv_listslot.stack < 999)	
	{
		CombineInventorySlots();
		return;
	}
	
//	if(inv_listslot.type || inv_dragslot.stack <= 1)
//	{
		MoveInventorySlot();
		return;
//	}
	
	inv_splitfromslot = inv_dragslot;
	inv_splittoslot = inv_listslot;
	SetCurrentMenu(Draw_InventoryStackSplit);
	menu_inventory_sub = currentmenu;
//	currentmenu.ESCFunc = ESCFunc_Ignore;
	currentmenu.CloseMenuFunc = CloseInventorySub;
	currentmenu.closebeforemenuonESC = true;
	HideReticleForMenu();
//	currentmenu.hide_reticle = true;
	active_input = 1;
//	hide_reticle += 1;
	
	ClearInventoryMove();
}

void ClearContainerMove() =
{
	containerinv_dragslot = world;
	containerinv_dragslotstart = world;
}

void RemoveContainerIcon() =
{
	containerinv_dragslot.type = 0;
	containerinv_dragslot.variant = 0;
	containerinv_dragslot.stack = 0;
	ClearContainerMove();
}

void CombineContainerSlots() =
{
		local string s;
	
	s = strcat("cmd combinecontainerslots ", ftos(containerinv_dragslot.slot_number), " ", ftos(containerinv_listslot.slot_number), "\n");
	localcmd(s);
	
	if(containerinv_dragslot.stack+containerinv_listslot.stack <= 999)
		RemoveContainerIcon();
		
	ClearContainerMove();
}

void MoveContainerSlot() =
{
	local string s;
	
	s = strcat("cmd movecontainerslot ", ftos(containerinv_dragslot.slot_number), " ", ftos(containerinv_listslot.slot_number), "\n");
	localcmd(s);
	
	RemoveContainerIcon();
}

void MoveContainerSlot_CheckStack() =
{

	if(containerinv_dragslot.stack)
	if(containerinv_listslot.type == containerinv_dragslot.type)
	if(containerinv_listslot.variant == containerinv_dragslot.variant)
	if(containerinv_dragslot.stack < 999)
	if(containerinv_listslot.stack < 999)	
	{
		CombineContainerSlots();
		return;
	}
	
//	if(containerinv_listslot.type || containerinv_dragslot.stack <= 1)
//	{
		MoveContainerSlot();
		return;
//	}
	
	containerinv_splitfromslot = containerinv_dragslot;
	containerinv_splittoslot = containerinv_listslot;
	SetCurrentMenu(Draw_InventoryStackSplit);
	menu_inventory_sub = currentmenu;
	currentmenu.CloseMenuFunc = CloseInventorySub;
	currentmenu.closebeforemenuonESC = true;
	HideReticleForMenu();
	active_input = 1;
	
	ClearContainerMove();
}

void MoveContainerSlotToInventory() =
{
	local string s;
	
	s = strcat("cmd movecontainerslottoinventory ", ftos(containerinv_dragslot.slot_number), " ", ftos(inv_listslot.slot_number), "\n");
	localcmd(s);
	
	RemoveContainerIcon();
}

void CombineContainerSlotToInventory() =
{
	local string s;
	
	s = strcat("cmd combinecontainerslottoinventory ", ftos(containerinv_dragslot.slot_number), " ", ftos(inv_listslot.slot_number), "\n");
	localcmd(s);
	
	if(containerinv_dragslot.stack+inv_listslot.stack <= 999)
		RemoveContainerIcon();
		
	ClearContainerMove();
}

void MoveFromContainerToInventory_CheckStack() =
{
	if(containerinv_dragslot.stack)
	if(inv_listslot.type == containerinv_dragslot.type)
	if(inv_listslot.variant == containerinv_dragslot.variant)
	if(containerinv_dragslot.stack < 999)
	if(inv_listslot.stack < 999)	
	{
		CombineContainerSlotToInventory();
		return;
	}
	
//	if(inv_listslot.type || containerinv_dragslot.stack <= 1)
//	{
		MoveContainerSlotToInventory();
		return;
//	}
	
	containerinv_splitfromslot = containerinv_dragslot;
	inv_splittoslot = inv_listslot;
	SetCurrentMenu(Draw_InventoryStackSplit);
	menu_inventory_sub = currentmenu;
	currentmenu.CloseMenuFunc = CloseInventorySub;
	currentmenu.closebeforemenuonESC = true;
	HideReticleForMenu();
	active_input = 1;
	
	ClearContainerMove();
}

void MoveInventorySlotToContainer() =
{
	local string s;
	
	s = strcat("cmd moveinventoryslottocontainer ", ftos(inv_dragslot.slot_number), " ", ftos(containerinv_listslot.slot_number), "\n");
	localcmd(s);
	
	RemoveInventoryIcon();
}

void CombineInventorySlotToContainer() =
{
	local string s;
	
	s = strcat("cmd combineinventoryslottocontainer ", ftos(inv_dragslot.slot_number), " ", ftos(containerinv_listslot.slot_number), "\n");
	localcmd(s);
	
	if(inv_dragslot.stack+containerinv_listslot.stack <= 999)
		RemoveInventoryIcon();
		
	ClearInventoryMove();
}

void MoveFromInventoryToContainer_CheckStack() =
{
	if(inv_dragslot.stack)
	if(containerinv_listslot.type == inv_dragslot.type)
	if(containerinv_listslot.variant == inv_dragslot.variant)
	if(inv_dragslot.stack < 999)
	if(containerinv_listslot.stack < 999)	
	{
		CombineInventorySlotToContainer();
		return;
	}
	
//	if(containerinv_listslot.type || inv_dragslot.stack <= 1)
//	{
		MoveInventorySlotToContainer();
		return;
//	}
	
	inv_splitfromslot = inv_dragslot;
	containerinv_splittoslot = containerinv_listslot;
	SetCurrentMenu(Draw_InventoryStackSplit);
	menu_inventory_sub = currentmenu;
	currentmenu.CloseMenuFunc = CloseInventorySub;
	currentmenu.closebeforemenuonESC = true;
	HideReticleForMenu();
	active_input = 1;
	
	ClearInventoryMove();
}

void UseItem() =
{
	local string s;
	s = strcat("cmd useitem ", ftos(inv_listslot.type), " ", ftos(inv_listslot.variant), " ", ftos(inv_listslot.slot_number), "\n");
	localcmd(s);	
}

void SetSpell() =
{
	local string s;
	s = strcat("cmd setspell ", ftos(spell_listslot.spellbookid), "\n");
	localcmd(s);	
}

void Draw_Inventory();
void Draw_SpellBook();

void SetStatusWindow_Inventory() =	{	status_tab = STAB_INVENTORY;		menu_inventory.DrawMenu = Draw_Inventory;	}
void SetStatusWindow_SpellBook() =	{	status_tab = STAB_SPELLBOOK;		menu_inventory.DrawMenu = Draw_SpellBook;	}

void ToggleStatusPosition() =
{
	local float statusposition;
	
	statusposition = cvar("cl_statusposition");
	statusposition = !statusposition;
	cvar_set("cl_statusposition", ftos(statusposition));
}

void DrawElement_StatusToolBar() =
{
	local vector option_pos_start, selectionborder, pos;
	local float selectionnum;
	local string opimg;
	
	option_pos_start = option_pos;

	option_bgalpha				= 1;
	
	option_size = '16 16 0';
	selectionborder = '1 1 0';
	
	if(active_menu.DrawMenu == Draw_Inventory)
		selectionnum = 0;
	else
	if(active_menu.DrawMenu == Draw_SpellBook)
		selectionnum = 1;
	
	pos = option_pos;
	pos_x += (option_size_x+selectionborder_x*2)*selectionnum;
	drawfill(pos, option_size+selectionborder*2, '0.5 0 0', 1, 0);
	
	option_pos += selectionborder;
	
	opimg = "gfx/hud/ico_inventory.tga";
	Menu_Option("", opimg, opimg, SetStatusWindow_Inventory, 0); 
	
	option_pos = GetLastLinePos();
	option_pos_x += option_size_x+selectionborder_x*2;
	
	opimg = "gfx/hud/ico_spellbook.tga";
	Menu_Option("", opimg, opimg, SetStatusWindow_SpellBook, 0); 

//	option_pos = GetLastLinePos();	
//	option_pos_x = option_pos_start_x + active_menu.menusize_x - body_margin_x - border_size_x - option_size_x - option_spacing - selectionborder_x;
//	Menu_Option("<->", "", "", ToggleStatusPosition, 0); 
	
	option_pos_x = option_pos_start_x;
	option_pos_y += selectionborder_y+2;
	
		option_bgalpha				= 0.5;
}

void Draw_Inventory() =
{
	local vector pos, option_pos_start, itemboxsize, msize;
	local float col, row, numcols, numrows;
	local entity e;
	local string s_stack;
	local void() opfunc;
	
	numrows = 5;
	numcols = 5;
	itemboxsize = '32 32 0';

	msize_x = (itemboxsize_x)*numcols+body_margin_x*2+border_size_x*2;
	
	if(cvar("cl_statusposition") == 1)
		pos_x = vid_size_x - msize_x - 10;
	else
		pos_x = 10;
	
	pos_y = 120;
	
	Menu_Start_Inventory("Inventory", pos, msize, __FUNC__);

	DrawElement_StatusToolBar();
	
	option_size = itemboxsize;
	option_pos_start = option_pos;

	e = list_inventorychain;
	for(row = 0; row < numrows; row+=1)
	{
		option_pos_y = option_pos_start_y + (option_size_y+option_spacing)*row;
	
		for(col = 0; col < numcols; col+=1)
		{
			option_pos_x = option_pos_start_x + (option_size_x+option_spacing)*col;
			GetItemInfo(e.type, e.variant);

			if(e.stack > 0)
				s_stack = ftos(e.stack);
			else
				s_stack = "";
			
			opfunc = SUB_Null;
			
			if(inv_dragslot)
			{
				if(e != inv_dragslot)
					opfunc = MoveInventorySlot_CheckStack;
				else
				{
					iteminfo_icon = "";
					s_stack = "";
					opfunc = ClearInventoryMove;
				}
			}
			else
			if(containerinv_dragslot)
				opfunc = MoveFromContainerToInventory_CheckStack;
			else
			if(!spell_dragslot)
			if(!qb_dragslot)
			if(e.type)
				opfunc = UseItem;

			inv_listslot = e;
			option_lastclick = 0;
			Menu_Option(s_stack, iteminfo_icon, iteminfo_icon, opfunc, 0); 
			inv_listslot = world;
			option_pos = GetLastLinePos();

			if(DRAWMOUSE)
			if(!menu_inventory_sub)
			if(!containerinv_dragslot)
			if(!spell_dragslot)
			if(!qb_dragslot)
			{
				if(e.type)
				if(CursorInsideBox(option_pos, itemboxsize_x, itemboxsize_y))
				{
					ignorerepeatingkeys = true;
					if(GameControl(CTRL_MENUBUTTON1,  0))
					{
						inv_dragslotstart = e;
						dragstartpos = mousepos;
						startdrag = true;
					}
						
					ignorerepeatingkeys = false;	
					
					if(!inv_dragslot)
					{
						drawinfoforobj = e;
						drawinfo_stack = e.stack;
					}
				}
			}
			
			e = e.inventorychain;
		}
	}
	
	BR();
	
	Menu_End();
}

void RemoveRuneFromSpellCreationString() =
{
	local string s;
	local float count, numtokens;
	
	s = GetBufferString(active_menu.buf_list, 0);
	numtokens = tokenize(s);

	s = "";
	for(count = 0; count < numtokens-2; count+=1)
	{
		if(count)
			s = strcat(s, " ");
		s = strcat(s, argv(count));
	}
	
	if(numtokens)
	{
		SetBufferString(active_menu.buf_list, 0, s);
		active_menu.adust_user_current_option = -1;
	}
}

float CanAddRune(float runetype, float runevar) =
{
	local float numtokens, lastrunetype, lastrunevar, rt, element, elementcombo, count;
	local string s;
	
	if(runetype == RUNETYPE_CONTROL && !(spellrunes_control & runevar))
		return false;
	
	if(runetype == RUNETYPE_FORK && !(spellrunes_fork & runevar))
		return false;

	if(runetype == RUNETYPE_ELEMENT && !(spellrunes_element & runevar))
		return false;		
	
	s = GetBufferString(active_menu.buf_list, 0);
	numtokens = tokenize(s);

	if(numtokens)
	{
		lastrunetype = stof(argv(numtokens-2));
		lastrunevar = stof(argv(numtokens-1));
		
		if(runetype == RUNETYPE_ELEMENT)
		if(lastrunetype == RUNETYPE_ELEMENT)
		{
			count = numtokens-2;
			for(rt = stof(argv(count)); rt == RUNETYPE_ELEMENT; rt = stof(argv(count)))
			{
				element = stof(argv(count+1));
				elementcombo = elementcombo | element;
				count-=2;
			}
			
			if(elementcombo & runevar)
				return false;
		}
		
		if(runetype == RUNETYPE_CONTROL)
//		if(runevar != RUNE_CTRL_FLY && runevar != RUNE_CTRL_DIRECT)
			return false;
	/*	else
		if(lastrunetype == RUNETYPE_FORK)
		if(lastrunevar == RUNE_FORK_SPLIT)
			return true;*/
		
		if(runetype == RUNETYPE_FORK)
		if(lastrunetype == RUNETYPE_ELEMENT)
			return true;
		else
		if(lastrunetype == RUNETYPE_CONTROL)
		{
			if(lastrunevar == RUNE_CTRL_SELF || lastrunevar == RUNE_CTRL_TOUCH)
				return true;
		}
		else
		if(lastrunevar == runevar)
			return true;
		
		if(runetype == RUNETYPE_ELEMENT)
	//	if(lastrunetype == RUNETYPE_FORK && lastrunevar == RUNE_FORK_SPLIT)
	//		return false;
	//	else
			return true;
	}
	else
	{
		if(runetype == RUNETYPE_CONTROL)
			return true;
	}
	
	return false;
}

void AddRuneToSpellCreationString(float runetype, float runevar) =
{
	local string s;

	s = GetBufferString(active_menu.buf_list, 0);
	if(strlen(s))
		s = strcat(s, " ");
	s = strcat(s, ftos(runetype), " ", ftos(runevar));
	SetBufferString(active_menu.buf_list, 0, s);
	active_menu.adust_user_current_option = 1;
}

void AddControlRuneToSpellCreationString() =		{	AddRuneToSpellCreationString(RUNETYPE_CONTROL, active_menu.listid);	}
void AddForkRuneToSpellCreationString() =			{	AddRuneToSpellCreationString(RUNETYPE_FORK, active_menu.listid);	}
void AddElementRuneToSpellCreationString() =	{	AddRuneToSpellCreationString(RUNETYPE_ELEMENT, active_menu.listid);	}

void AddSpellToSpellBook() =
{
	local string s, runestring;
	
	runestring = GetBufferString(active_menu.buf_list, 0);
	SetBufferString(active_menu.buf_list, 0, "");
	
	s = strcat("cmd addspelltospellbook ", runestring, "\n");
	localcmd(s);
}

void Draw_RuneList() =
{
	local vector runeboxsize, runeoptionsize, option_pos_start, pos, combowidthbox, fontsize;
	local string runestring;
	local float lineheight, count, runestringlen, runetype, runevar, numelements, elementcombo, combiningelements, canfork;
	
	Menu_Start_SpellCreation(__FUNC__);
	
	fontsize = '6 6 0';
	
	lineheight = body_fontsize_y+6;
	runeboxsize = '48 48 0';
	runeoptionsize = '64 24 0';
	
	option_pos_start = option_pos;
	
	runestring = GetBufferString(active_menu.buf_list, 0);
	runestringlen = tokenize(runestring);
	
	option_size = runeboxsize;
	for(count = 0; count < runestringlen; count+=2)
	{
		option_pos = option_pos_start;
		option_pos_x += (runeboxsize_x+option_spacing)*(count*0.5);

		runetype = stof(argv(count));
		runevar = stof(argv(count+1));
		
				if(!combiningelements)
				if(runetype == RUNETYPE_ELEMENT)
					combiningelements = true;
					
				if(runetype != RUNETYPE_ELEMENT)
				{
					numelements = 0;
					elementcombo = 0;
					combiningelements = false;
				}
				
				canfork = true;
				
				if(combiningelements)
				{
					numelements += 1;
					elementcombo = elementcombo | runevar;
					
					if(count == runestringlen-2 || stof(argv(count+2)) != RUNETYPE_ELEMENT)
					{
						GetSpellInfo(elementcombo, 0);
						
						if(spellinfo_name != "")
						{
							pos_x = option_pos_x - (runeboxsize_x+option_spacing)*(numelements-1);
							pos_y = option_pos_y + runeboxsize_y+option_spacing;
							combowidthbox_x = (runeboxsize_x+option_spacing)*numelements - option_spacing;
							combowidthbox_y = 2;
						
							drawfill(pos, combowidthbox, '0.6 0 0', 1, 0);
						
							pos_x = pos_x + combowidthbox_x*0.5 - strlen(spellinfo_name)*0.5*fontsize_x;
							pos_y += 4;
							drawstring(pos, spellinfo_name, fontsize, '1 1 0', 1, 0);
							canfork = true;
						}
						else
							canfork = false;
					}
				}
		
		SetRuneInfo(runetype, runevar);
		
		active_menu.listid = count;
//		Menu_Option(ri_name, "", "", SUB_Null, 0); 
		drawfill(option_pos, runeboxsize, '0.3 0 0', 1, 0);
		Menu_Text(ri_name);
		
//		option_pos = GetLastLinePos();
	}
	
	option_pos_x = option_pos_start_x;
	option_pos_y += lineheight;
	BR();

	option_size = '100 20 0';
	if(runestringlen <= 0)
		OPTION_VERSION_MIN = 999999;
	Menu_Option("Delete Rune", "", "", RemoveRuneFromSpellCreationString, 0); 
	OPTION_VERSION_MIN = 0;
	
	option_pos = GetLastLinePos();
	option_pos_x += option_size_x+option_spacing;
	if(spellinfo_name == "" || !combiningelements)
		OPTION_VERSION_MIN = 999999;
	Menu_Option("Add To Spell Book", "", "", AddSpellToSpellBook, 0); 
	OPTION_VERSION_MIN = 0;
	option_pos_x = option_pos_start_x;
	option_size = '0 20 0';
	
	BR();
	
	option_pos_start = option_pos;
	
	option_size_x = GetMenuWidth();	
	Menu_Text("Control Runes");
	option_pos_y += lineheight;

	option_size = runeoptionsize;	
	count = 0;
	for(runevar = 4; runevar <= MAXRUNECONTROL; runevar=runevar*2)
	{
		option_pos_x = option_pos_start_x+(runeoptionsize_x+option_spacing)*count;
		SetRuneInfo(RUNETYPE_CONTROL, runevar);
		active_menu.listid = runevar;
		
		if(!CanAddRune(RUNETYPE_CONTROL, runevar))
			OPTION_VERSION_MIN = 999999;
		Menu_Option(ri_name, "", "", AddControlRuneToSpellCreationString, 0); 
		OPTION_VERSION_MIN = 0;
		option_pos = GetLastLinePos();
		count+=1;		
	}

	BR();		
	option_pos_x = option_pos_start_x;
	option_pos_y += lineheight;
	option_size_y = 20;
	option_size_x = GetMenuWidth();	
	Menu_Text("Element Runes");
	option_pos_y += lineheight;
	
	count = 0;
	option_size = runeoptionsize;	
	for(runevar = 1; runevar <= MAXRUNEELEMENT; runevar=runevar*2)
	{
		option_pos_x = option_pos_start_x+(runeoptionsize_x+option_spacing)*count;
		SetRuneInfo(RUNETYPE_ELEMENT, runevar);
		active_menu.listid = runevar;
		if(!CanAddRune(RUNETYPE_ELEMENT, runevar))
			OPTION_VERSION_MIN = 999999;
		Menu_Option(ri_name, "", "", AddElementRuneToSpellCreationString, 0); 
		OPTION_VERSION_MIN = 0;
		option_pos = GetLastLinePos();
		count+=1;
	}	

	BR();		
	option_pos_x = option_pos_start_x;
	option_pos_y += lineheight;
	option_size_x = GetMenuWidth();
	option_size_y = 20;
	Menu_Text("Fork Runes");
	option_pos_y += lineheight;
	
	option_size = runeoptionsize;
	count = 0;
	for(runevar = 1; runevar <= MAXRUNEFORK; runevar=runevar*2)
	{
		option_pos_x = option_pos_start_x+(runeoptionsize_x+option_spacing)*count;
		SetRuneInfo(RUNETYPE_FORK, runevar);
		active_menu.listid = runevar;
		if(!CanAddRune(RUNETYPE_FORK, runevar) || !canfork)
			OPTION_VERSION_MIN = 999999;
		Menu_Option(ri_name, "", "", AddForkRuneToSpellCreationString, 0); 
		OPTION_VERSION_MIN = 0;
		option_pos = GetLastLinePos();
		count+=1;
	}
	
	option_pos_x = option_pos_start_x;

	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);	
	
	Menu_End();	
}

void CallRuneList() =
{
	SetCurrentMenu(Draw_RuneList);
	menu_inventory_sub = currentmenu;
	currentmenu.CloseMenuFunc = CloseInventorySub;
	currentmenu.closebeforemenuonESC = true;
	currentmenu.buf_list = CreateBuffer();
	HideReticleForMenu();
//	currentmenu.hide_reticle = true;
//	hide_reticle += 1;	
}

void Draw_SpellBook() =
{
	local vector pos, option_pos_start, spellboxsize, msize;
	local float col, row, numcols, numrows;
	local entity e;
	local string s_stack;
	local void() opfunc;
	
	numrows = 5;
	numcols = 5;
	spellboxsize = '32 32 0';

	msize_x = (spellboxsize_x)*numcols+body_margin_x*2+border_size_x*2;
	
	if(cvar("cl_statusposition") == 1)
		pos_x = vid_size_x - msize_x - 10;
	else
		pos_x = 10;

	pos_y = 120;
	
	Menu_Start_Inventory("Spell Book", pos, msize, __FUNC__);

	DrawElement_StatusToolBar();
	
	option_size = spellboxsize;
	option_pos_start = option_pos;

	e = list_spellbookchain;
	for(row = 0; row < numrows; row+=1)
	{
		option_pos_y = option_pos_start_y + (option_size_y+option_spacing)*row;
	
		for(col = 0; col < numcols; col+=1)
		{
			option_pos_x = option_pos_start_x + (option_size_x+option_spacing)*col;
			GetSpellInfo(e.variant, e.spell_control);

			opfunc = SUB_Null;

			if(e == spell_dragslot)
				opfunc = ClearSpellBookMove;
			else
			if(spell_dragslot)
				opfunc = MoveSpellBookSpell;
			else
			if(!inv_dragslot)
			if(!containerinv_dragslot)
			if(!qb_dragslot)
			if(e.spellbookid)
				opfunc = SetSpell;
			
			spell_listslot = e;
			option_lastclick = 0;
			Menu_Option("", spellinfo_icon, spellinfo_icon, opfunc, 0); 
			spell_listslot = world;
			option_pos = GetLastLinePos();

			if(DRAWMOUSE)
			if(!hide_reticle)
			if(!inv_dragslot)
			if(!containerinv_dragslot)
			if(!qb_dragslot)
			{
				if(e.variant)
				if(CursorInsideBox(option_pos, spellboxsize_x, spellboxsize_y))
				{
					ignorerepeatingkeys = true;
					if(GameControl(CTRL_MENUBUTTON1,  0))
					{
						spell_dragslotstart = e;
						dragstartpos = mousepos;
					}

					ignorerepeatingkeys = false;					
					
					if(!spell_dragslot)
						drawinfoforobj = e;
				}
			
				if(spell_dragslotstart == e)
				if(GameControl(CTRL_MENUBUTTON1,  1))
				{
					vector diff = dragstartpos-mousepos;
					if(diff*diff > MOUSEDRAG_DEADZONE_1)
						spell_dragslot = spell_dragslotstart;
				}
		
			}
			e = e.spellbookchain;
		}
	}
	
	BR();
	
	option_pos_x = option_pos_start_x;
	option_size = '90 16 0';
	option_textalignment = '0 0 0';
	option_textbordersize = '4 4 0';
	Menu_Option_Text("Spell Creation", CallRuneList);
	
	Menu_End();
}


void GetContainerItem() =
{
	local string s;
	
	s = strcat("cmd getcontaineritem ", ftos(containerinv_listslot.slot_number), "\n");
	localcmd(s);
	
	ClearContainerMove();
}

void Draw_Container() =
{
	local vector pos, option_pos_start, itemboxsize, msize;
	local float col, row, numcols, numrows;
	local entity e;
	local string s_stack;
	local void() opfunc;
	
	numrows = 5;
	numcols = 5;
	itemboxsize = '32 32 0';

	msize_x = (itemboxsize_x)*numcols+body_margin_x*2+border_size_x*2;
	
	pos_x = (vid_size_x-msize_x)*0.5;
	pos_y = 120;
	
	Menu_Start_Container("Container", pos, msize, __FUNC__);

	option_size = itemboxsize;
	option_pos_start = option_pos;

	e = list_containerinventorychain;
	for(row = 0; row < numrows; row+=1)
	{
		option_pos_y = option_pos_start_y + (option_size_y+option_spacing)*row;
	
		for(col = 0; col < numcols; col+=1)
		{
			option_pos_x = option_pos_start_x + (option_size_x+option_spacing)*col;
			GetItemInfo(e.type, e.variant);

			if(e.stack > 0)
				s_stack = ftos(e.stack);
			else
				s_stack = "";
			
			opfunc = SUB_Null;
			
			if(containerinv_dragslot)
			{
				if(e != containerinv_dragslot)
					opfunc = MoveContainerSlot_CheckStack;
				else
				{
					iteminfo_icon = "";
					s_stack = "";
					opfunc = ClearContainerMove;
				}
			}
			else
			if(inv_dragslot)
				opfunc = MoveFromInventoryToContainer_CheckStack;
			else
			if(!spell_dragslot)
			if(!qb_dragslot)
			if(e.type)
				opfunc = GetContainerItem;
				
			containerinv_listslot = e;
			option_lastclick = 0;
			Menu_Option(s_stack, iteminfo_icon, iteminfo_icon, opfunc, 0); 
			containerinv_listslot = world;
			option_pos = GetLastLinePos();

			if(DRAWMOUSE)
			if(!menu_inventory_sub)
			if(!inv_dragslot)
			if(!spell_dragslot)
			if(!qb_dragslot)
			{
				if(e.type)
				if(CursorInsideBox(option_pos, itemboxsize_x, itemboxsize_y))
				{
					ignorerepeatingkeys = true;
					if(GameControl(CTRL_MENUBUTTON1,  0))
					{
						containerinv_dragslotstart = e;
						startdrag = true;
						dragstartpos = mousepos;
					}
				
					ignorerepeatingkeys = false;	
					
					if(!containerinv_dragslot)
					{
						drawinfoforobj = e;
						drawinfo_stack = e.stack;
					}
				}
			}
			e = e.containerinventorychain;
		}
	}
	
	BR();
	
	Menu_End();
}

void CallContainerMenu(string inv_string) =
{
	if(!menu_inventory)
	{
		status_tab = STAB_INVENTORY;
		dontclearbuttons = true;
		SetCurrentMenu(Draw_Inventory);
		menu_inventory = currentmenu;
		currentmenu.closebeforemenuonESC = true;
		currentmenu.ESCFunc = ESC_Func_Inventory;
	//	currentmenu.ESCFunc = ESCFunc_Ignore;
	}

	CreateContainerSlotsFromInventoryString(inv_string);
	
	if(!menu_container)
	{
		dontclearbuttons = true;
		SetCurrentMenu(Draw_Container);
		menu_container = currentmenu;
		currentmenu.closebeforemenuonESC = true;
		currentmenu.ESCFunc = ESC_Func_Inventory;
		HideReticleForMenu();
	//	currentmenu.hide_reticle = true;
	//	hide_reticle += 1;
		//	currentmenu.ESCFunc = ESCFunc_Ignore;
	}
}

void	UpdateContainerSlot(entity item) =
{
	local float count;
	local entity e;
	
	if(item == list_containerinventorychain || item.containerinventorychain_prev)
		return;
		
	for(e = list_containerinventorychain; e; e = e.containerinventorychain)
	{
		if(count == item.slot_number)
		{
			if(e == list_containerinventorychain)
				list_containerinventorychain = item;
				
			item.containerinventorychain_prev = e.containerinventorychain_prev;
			item.containerinventorychain = e.containerinventorychain;
			
			if(e.containerinventorychain)
				e.containerinventorychain.containerinventorychain_prev = item;
				
			if(e.containerinventorychain_prev)
				e.containerinventorychain_prev.containerinventorychain = item;
			
			if(e != item)
				Remove(e);
			break;
		}
		
		count+=1;
	}
	
//	drawinfoforobj_last = world;
}

void ClearContainerSlots() =
{
	local entity e, nexte;

	for(e = list_containerinventorychain; e; e = nexte)
	{
		nexte = e.containerinventorychain;
	//	ContainerInventoryChain_Remove(e);
	//	Remove(e);	
		e.type = 0;
		e.variant = 0;
		e.stack = 0;
	}
}

void CreateContainerSlotsFromInventoryString(string inv_string) =
{
	local float numtokens, count, slotcount;
	local string t;
	local entity e;
	
	ClearContainerSlots();
	
	numtokens = tokenize(inv_string);
	for(count = 0; count <= numtokens; count+=2)
	{
		t = argv(count);
		switch(t)
		{
			case DT_OBJ_START:			e = spawn();		e.slotclass = CLASS_ITEM;		count -=1;											break;
			case DT_OBJ_SLOT:			e.slot_number = stof(argv(count+1));				break;
			case DT_OBJ_TYPE:			e.type = stof(argv(count+1));							break;
			case DT_OBJ_VARIANT:		e.variant = stof(argv(count+1));						break;
			case DT_OBJ_STACK:			e.stack = stof(argv(count+1));							break;
			case DT_OBJ_END:				UpdateContainerSlot(e);				count -=1;	break;
		}
	}
}

void	UpdateInventorySlot() =
{
	local float count;
	local entity e;

	self.slotclass = CLASS_ITEM;
	self.slot_number = ReadByte();
	self.stack = ReadShort();
	self.type = ReadByte();
	self.variant = ReadByte();

	getqbstacks = true;
	
	if(self == list_inventorychain || self.inventorychain_prev)
		return;
		
	for(e = list_inventorychain; e; e = e.inventorychain)
	{
		if(count == self.slot_number)
		{
			if(e == list_inventorychain)
				list_inventorychain = self;
				
			self.inventorychain_prev = e.inventorychain_prev;
			self.inventorychain = e.inventorychain;
			
			if(e.inventorychain)
				e.inventorychain.inventorychain_prev = self;
				
			if(e.inventorychain_prev)
				e.inventorychain_prev.inventorychain = self;
			
			if(e != self)
				Remove(e);
			break;
		}
		
		count+=1;
	}
	
//	drawinfoforobj_last = world;
}

void SetSpellStatsFromRuneString(entity spell, string runestring) =
{
	local float count, runestringlen, runetype, runevar;

	runestringlen = tokenize(runestring);
	count = 0;
	for(count = 0; count < runestringlen && (!spell.spell_control || !spell.variant); count+=2)
	{
		runetype = stof(argv(count));
		runevar = stof(argv(count+1));

		if(runetype == RUNETYPE_CONTROL)
			spell.spell_control = runevar;
		else
		if(runetype == RUNETYPE_ELEMENT)
			spell.variant = runevar;
	}
}

void	UpdateSpellBookSlot() =
{
	local float count;
	local entity e;

	self.slotclass = CLASS_SPELL;
	self.slot_number = ReadByte();
	self.spellbookid = ReadByte();
	self.spell_runestring = zonecpy(self.spell_runestring, ReadString());
	self.variant = 0;
	self.spell_control = 0;
	
	SetSpellStatsFromRuneString(self, self.spell_runestring);
	
	if(self == list_spellbookchain || self.spellbookchain_prev)
		return;
		
	for(e = list_spellbookchain; e; e = e.spellbookchain)
	{
		if(count == self.slot_number)
		{
			if(e == list_spellbookchain)
				list_spellbookchain = self;
				
			self.spellbookchain_prev = e.spellbookchain_prev;
			self.spellbookchain = e.spellbookchain;
			
			if(e.spellbookchain)
				e.spellbookchain.spellbookchain_prev = self;
				
			if(e.spellbookchain_prev)
				e.spellbookchain_prev.spellbookchain = self;
			
			if(e != self)
				Remove(e);
			break;
		}
		
		count+=1;
	}
	
//	drawinfoforobj_last = world;
}

void	UpdateQuickBarSlot() =
{
	local float count;
	local entity e;

	self.slot_number = ReadByte();
	self.qbclass = ReadByte();
	self.type = ReadByte();
	self.variant = ReadByte();
	self.spellbookid = ReadByte();
	
	getqbstacks = true;
	
	if(self == list_quickbarchain || self.quickbarchain_prev)
		return;
		
	for(e = list_quickbarchain; e; e = e.quickbarchain)
	{
		if(count == self.slot_number)
		{
			if(e == list_quickbarchain)
				list_quickbarchain = self;
				
			self.quickbarchain_prev = e.quickbarchain_prev;
			self.quickbarchain = e.quickbarchain;
			
			if(e.quickbarchain)
				e.quickbarchain.quickbarchain_prev = self;
				
			if(e.quickbarchain_prev)
				e.quickbarchain_prev.quickbarchain = self;
			
			if(e != self)
				Remove(e);
			break;
		}
		
		count+=1;
	}
	
//	drawinfoforobj_last = world;
}