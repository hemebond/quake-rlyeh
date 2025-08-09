void ClearBindsForBindmapControl(float ctrlid, float bindmap, float blockdefaultbind) =
{
	local float count, keynum, emptybindcount;
	local string keynums, key, bindstring, blankbindstring;

	if(bindmap == -1)
		bindmap = GetBindMapForControlID(ctrlid);
	bindstring = GetBindForControlID(ctrlid);
	
	for(keynums = findkeysforcommand(bindstring, bindmap); emptybindcount < 5; keynums = findkeysforcommand(bindstring, bindmap))
	{
		emptybindcount = 0;
		tokenize(keynums);
		for(count = 0; count < 5; count++)
		{
			keynum = stof(argv(count));

			if(keynum != -1)
			{
				if(blockdefaultbind && KeyNumberHasDefaultBind(keynum, bindmap))
					blankbindstring = " ";
				else
					blankbindstring = "";
			
				setkeybind_bindmap(keynum, blankbindstring, bindmap);	
			}
			else
				emptybindcount+=1;
		}	
	}
}

void ClearBindsForControl(float ctrlid, float blockdefaultbind) =
{
	ClearBindsForBindmapControl(ctrlid, -1, blockdefaultbind);
	ClearBindsForBindmapControl(ctrlid, 2, blockdefaultbind);
	ClearBindsForBindmapControl(ctrlid, 3, blockdefaultbind);
	ClearBindsForBindmapControl(ctrlid, 4, blockdefaultbind);
}

void SetDefaultControl(float ctrlid) =
{
	local float bindmap, keynum;
	local string bind;
	local vector keyinfo;
	
	ClearBindsForControl(ctrlid, true);
	bind = GetBindForControlID(ctrlid);
//	bindmap = GetBindMapForControlID(ctrlid);
	keyinfo = GetDefaultKeyForControl(ctrlid);
	setkeybind_bindmap(keyinfo_x, bind, keyinfo_y);
}

void ResetMouseInversion() =	{	cvar_set("m_pitch", "0.022");	control_mouseinverted = false;	};
void ResetSensitivity() =	{	cvar_set("sensitivity", "7");	};

void ResetControls() =
{
	local float count;
	
	ResetMouseInversion();
	ResetSensitivity();
	
	for(count = BINDMAP0_CTRLSTART; count < NUM_GAMECONTROLS; count+=1)
		SetDefaultControl(count);
		
	CloseMenu();
}

/*void ClearButton(float button, float bindmap) =
{
	if(KeyNumberHasDefaultBind(button, bindmap))
		setkeybind_bindmap(button, " ", bindmap);
	else
		setkeybind_bindmap(button, "", bindmap);
}*/

void SetNewControlKey() =
{
	local string bind;
	local float bindmap, button;

//	if(GameControl(CTRL_BACKSPACE, -1))		
//		return;
	
	if(cl_button >= 0)
		return;
		
	if(cl_button == stringtokeynum("JOY_UP"))					return;
	if(cl_button == stringtokeynum("JOY_DOWN"))					return;
	if(cl_button == stringtokeynum("JOY_LEFT"))					return;
	if(cl_button == stringtokeynum("JOY_RIGHT"))				return;
	if(cl_button == stringtokeynum("X360_BACK"))				return;	
	if(cl_button == stringtokeynum("X360_LEFT_THUMB_UP"))		return;
	if(cl_button == stringtokeynum("X360_LEFT_THUMB_DOWN"))		return;
	if(cl_button == stringtokeynum("X360_LEFT_THUMB_LEFT"))		return;
	if(cl_button == stringtokeynum("X360_LEFT_THUMB_RIGHT"))	return;
	if(cl_button == stringtokeynum("X360_RIGHT_THUMB_UP"))		return;
	if(cl_button == stringtokeynum("X360_RIGHT_THUMB_DOWN"))	return;
	if(cl_button == stringtokeynum("X360_RIGHT_THUMB_LEFT"))	return;
	if(cl_button == stringtokeynum("X360_RIGHT_THUMB_RIGHT"))	return;	
		
	if(GameControl(CTRL_BACKSPACE, -1))
		ClearBindsForControl(active_menu.listid, true);
	else
	{
		button = cl_button*-1;
		bind = GetBindForControlID(active_menu.listid);
		bindmap = GetBindMapForControlID(active_menu.listid);
		
		if(GameControl(CTRL_MODIFIER_SHIFT, 1))
			setkeybind_bindmap(button, bind, 2);
		else
		if(GameControl(CTRL_MODIFIER_CTRL, 1))
			setkeybind_bindmap(button, bind, 3);
		else
		if(GameControl(CTRL_MODIFIER_ALT, 1))
			setkeybind_bindmap(button, bind, 4);
		else		
			setkeybind_bindmap(button, bind, bindmap);
				
		CloseMenu();
	//	settingkeybind = false;
	}

//	SaveProfileConfig();
}

void Draw_ResetControlSettings() =
{
	Menu_Start_Default("Reset Controls to Defaults?", POS_AUTO, '340 0 0', __FUNC__);
		
	Menu_Option_Text("Yes", ResetControls);
	Menu_Option_Text("No", CloseMenu);
//	BeginBottomButtons(1, 1);
//	DrawElement_BottomButton("Cancel", CloseMenu, 0, 0, 0, 0, MBT_BASIC);		
//	EndBottomButtons();
	
	Menu_End();	
}

void Call_ResetControlSettings() =	{	SetCurrentMenu(Draw_ResetControlSettings);	}

void CloseMenuFunc_GetNewControlKey() =
{
	settingkeybind = false;
}

void Draw_GetNewControlKey() =
{
	local string s;
	local float leftcol;
	local vector oldbodyfontcolor;
	
	Menu_Start_Default("PRESS A KEY", POS_AUTO, '340 0 0', __FUNC__);
	
	option_size_x = active_menu.menusize_x - body_margin_x*2 - border_size_x*2 - 120;
	oldbodyfontcolor = body_fontcolor;	
	leftcol = option_pos_x;
	body_textalignment = '-1 0 0';
	
	Menu_Text("Control Name :");
	body_fontcolor = '1 1 1';	
	option_pos_x += 120;	
	Menu_Text(GetBufferString(active_menu.buf_list, 0));//active_menu.listitemstring);	
	option_pos_x = leftcol;	
	BR();
	body_fontcolor = oldbodyfontcolor;	
	
	Menu_Text("Assigned Keys:");
	body_fontcolor = option_fontcolor;	
	option_pos_x += 120;
	Menu_Text(strtoupper(GetKeyForControlID(active_menu.listid, false)));	
	option_pos_x = leftcol;
	BR();
	BR();
	body_fontcolor = oldbodyfontcolor;
	
	body_textalignment = '0 0 0';
	
	s = GetShortKeyListForControlID(CTRL_BACKSPACE, false);
	s = strcat(s, " TO CLEAR");
	Menu_Text(s);
	BR();
	Menu_Text("ESC TO BACK OUT");
	BR();
	
	SetNewControlKey();
	
	Menu_End();
}

void Call_GetNewControlKey() =
{
	ClearInput();
	SetCurrentMenu(Draw_GetNewControlKey);
	currentmenu.CloseMenuFunc = CloseMenuFunc_GetNewControlKey;
	currentmenu.listid = currentmenu.parentmenu.listid;
	currentmenu.buf_list = CreateBuffer();
	AddBufferString(currentmenu.buf_list, currentmenu.parentmenu.listitemstring, 0);
	settingkeybind = true;
}

void ResetControl() =	{	SetDefaultControl(active_menu.listid);	}

void DrawElement_Reset_MouseInversion() =
{
	local float oldcolpos;
	local vector oldoptionsize, oldoptionfontsize;
	
	oldcolpos = option_pos_x;
	oldoptionsize = option_size;
	oldoptionfontsize = option_fontsize;
	
	option_pos_x += option_size_x + 4;
	option_size_x = 36;
//	option_fontsize = '6 6 0';
	Menu_Option_Text("RESET", ResetMouseInversion);
	option_pos_x = oldcolpos;
	option_size = oldoptionsize;
//	option_fontsize = oldoptionfontsize;
}

void DrawElement_Reset_Sensitivity() =
{
	local float oldcolpos;
	local vector oldoptionsize, oldoptionfontsize;
	
	option_pos = GetLastLinePos();
	
	oldcolpos = option_pos_x;
	oldoptionsize = option_size;
	oldoptionfontsize = option_fontsize;
	
	option_pos_x += option_size_x + 4;
	option_size_x = 36;
//	option_fontsize = '6 6 0';
	Menu_Option_Text("RESET", ResetSensitivity);
	option_pos_x = oldcolpos;
	option_size = oldoptionsize;
//	option_fontsize = oldoptionfontsize;
}

void DrawElement_ControlKeySetting(float ctrlid, string ctrlname) =//, float width) =
{
	local string s;
	local float oldcolpos;
	local vector oldoptionsize, oldoptionfontsize;
	
	oldcolpos = option_pos_x;
	oldoptionsize = option_size;
	oldoptionfontsize = option_fontsize;
	
//	option_size_x = width;
	active_menu.listid = ctrlid;
	active_menu.listitemstring = ctrlname;
	
	Menu_Option_Text(ctrlname, Call_GetNewControlKey);
	
	option_pos = GetLastLinePos();
//	option_pos_x += 140;
	Menu_AlignedText(strtoupper(GetShortKeyListForControlID(ctrlid, true)), ALIGN_RIGHT, true);
//	option_pos_x -= 140;

	option_pos_x += option_size_x + 4;
	option_size_x = 36;
//	option_fontsize = '6 6 0';
	Menu_Option_Text("RESET", ResetControl);
	option_pos_x = oldcolpos;
	option_size = oldoptionsize;
//	option_fontsize = oldoptionfontsize;
}

void ToggleMouseInversion() =
{
	if(control_mouseinverted)
	{
		control_mouseinverted = false;
		cvar_set("m_pitch", "0.022");
	}
	else
	{
		control_mouseinverted = true;
		cvar_set("m_pitch", "-0.022");
	}	

}

void Draw_Controls() =
{
	local float option_pos_start, windowheight, windowstart, op_up, op_down;
	local vector scrollboxsize;
	
	Menu_Start_Options(__FUNC__);
	
	DrawElement_OptionsFrame();
	
	option_size						= '346 20 0';
	
	scrollboxsize_x = active_menu.menusize_x - body_margin_x*2 - border_size_x*2 - scrollbar_width - 5;
	scrollboxsize_y = (option_size_y+option_spacing)*14;//active_menu.menusize_y - body_margin_y*2 - border_size_y*2;//= '335 300 0';
	scrollbar_incrementsize = option_size_y + option_spacing;
	
//	drawfill(active_menu.menupos, active_menu.menusize, '1 0 0', 1, 0);
//	drawfill(active_menu.menupos, body_margin*2, '0 1 0', 1, 0);
//	drawfill(active_menu.menupos+body_margin*2, border_size*2, '0 0 1', 1, 0);
//	drawfill(active_menu.menupos+body_margin*2+border_size*2, '165 20 0', '1 1 1', 1, 0);
//	drawfill(active_menu.menupos+body_margin*2+border_size*2+'165 20 0', option_size, '1 1 1', 1, 0);
	
	windowstart = option_pos_y;
	option_pos_y = BeginScrollingWindow(option_pos, scrollboxsize, 0, 0);
	option_pos_start = option_pos_y;
	
//	option_size_selectionbox = option_size;
//	option_size_selectionbox_x = option_sliderspacing + 10;
	Menu_Option_Text("Invert Mouse", ToggleMouseInversion);
	option_pos = GetLastLinePos();
	DrawElement_CheckBox(option_pos, option_size_x - option_checkbox_imgsize_x, control_mouseinverted);
	option_size_selectionbox = '0 0 0';
	DrawElement_Reset_MouseInversion();
	
	option_slidersize_x = 140;
	option_sliderspacing = option_size_x-option_slidersize_x-option_textbordersize_x;
	Menu_Slider_Text("Mouse Speed", 0, "sensitivity", 0.5, 15, 146, 4);
	DrawElement_Reset_Sensitivity();
	
	DrawElement_ControlKeySetting(CTRL_MOVEFORWARD, "Move Forward");
	DrawElement_ControlKeySetting(CTRL_MOVEBACK, "Move Back");
	DrawElement_ControlKeySetting(CTRL_MOVELEFT, "Move Left");
	DrawElement_ControlKeySetting(CTRL_MOVERIGHT, "Move Right");
	DrawElement_ControlKeySetting(CTRL_JUMP, "Jump");
	DrawElement_ControlKeySetting(CTRL_SPRINT, "Sprint");
	BR();
	
	DrawElement_ControlKeySetting(CTRL_ATTACK, "Melee Attack");
	DrawElement_ControlKeySetting(CTRL_CAST, "Charge Spell");
	DrawElement_ControlKeySetting(CTRL_INTERACT, "Interact");
	DrawElement_ControlKeySetting(CTRL_GRABALL, "Grab All");	
	DrawElement_ControlKeySetting(CTRL_TOGGLEINVENTORY, "Toggle Status");	
	DrawElement_ControlKeySetting(CTRL_TOGGLEMAP, "Toggle Map");
	DrawElement_ControlKeySetting(CTRL_TALK, "Talk");
	BR();
	
	DrawElement_ControlKeySetting(CTRL_QB1, "Quick Bar Slot 1");
	DrawElement_ControlKeySetting(CTRL_QB2, "Quick Bar Slot 2");
	DrawElement_ControlKeySetting(CTRL_QB3, "Quick Bar Slot 3");
	DrawElement_ControlKeySetting(CTRL_QB4, "Quick Bar Slot 4");
	DrawElement_ControlKeySetting(CTRL_QB5, "Quick Bar Slot 5");
	DrawElement_ControlKeySetting(CTRL_QB6, "Quick Bar Slot 6");
	DrawElement_ControlKeySetting(CTRL_QB7, "Quick Bar Slot 7");
	DrawElement_ControlKeySetting(CTRL_QB8, "Quick Bar Slot 8");
	DrawElement_ControlKeySetting(CTRL_QB9, "Quick Bar Slot 9");
	DrawElement_ControlKeySetting(CTRL_QB10, "Quick Bar Slot 10");
	
	windowheight = option_pos_y - option_pos_start;
	EndScrollingWindow(windowheight, 0, 0);	
	
//	option_pos_y = windowstart+scrollboxsize_y+option_spacing;
	
	op_up = option_current;
	op_down = 1;

	BeginBottomButtons(1, 1);
	DrawElement_BottomButton("Reset", Call_ResetControlSettings, op_up, op_down, op_up, op_down, MBT_BASIC);
	EndBottomButtons();	
	
	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);
	
	Menu_End();
}

/*void Call_Controls() =
{
	options_menu = OPTIONS_CONTROLS;
	SetDrawFunc(active_menu, Draw_Controls, true);
	currentmenu.CloseMenuFunc = CloseOptions;
}*/

void Call_Controls() =
{
	local float startingoptionsmenu;

	if(!options_menu)
		startingoptionsmenu = true;
	
	options_menu = OPTIONS_CONTROLS;
	
	if(startingoptionsmenu)
		SetCurrentMenu(Draw_Controls);
	else
		SetDrawFunc(active_menu, Draw_Controls, true);
	
	currentmenu.CloseMenuFunc = CloseOptions;
}