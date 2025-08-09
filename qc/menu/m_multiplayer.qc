void DrawElement_MultiPlayerOption(float multiplayermenunum, string text, void() func) =
{
	local vector old_option_fontcolor;

	old_option_fontcolor = option_fontcolor;

	if(multiplayer_menu == multiplayermenunum)
	{
		func = SUB_Null;
	//	inactiveimage = activeimage;
		option_fontcolor = '1 0 0';
	}
	
//	Menu_Option_Image(inactiveimage, activeimage, func);

	Menu_Option_Text(text, func);
	
	option_fontcolor = old_option_fontcolor;
}

void DrawElement_MultiPlayerFrame() =
{
	vector startpos, option_pos_start, pos, picsize_top, picsize_mid, picsize_bottom, old_option_fontcolor;

	option_pos_start = option_pos;
	
	old_option_fontcolor = option_fontcolor;
	option_fontcolor = '0.5 0.5 0.5';
	option_fontsize = '14 14 0';
	
	option_size_x = 4*option_fontsize_x;
	DrawElement_MultiPlayerOption(MULTIPLAYER_HOST, "Host", Call_MultiPlayer_Host);
	option_pos = GetLastLinePos();
	option_pos_x += option_size_x;
	option_size_x = 4*option_fontsize_x;
	DrawElement_MultiPlayerOption(MULTIPLAYER_JOIN, "Join", Call_MultiPlayer_Join);
	
/*	startpos = option_pos_start;
	startpos_x += option_size_x;
	startpos += '13 -15 0';
	
	picsize_top = '13 39 0'*(vid_size_y/imageresheight);
	picsize_mid = '13 578 0'*(vid_size_y/imageresheight);
	picsize_bottom = '13 42 0'*(vid_size_y/imageresheight);
	
	pos = startpos;
	pos_y += picsize_top_y*0.5;
	drawpic(pos, "gfx/menu/menu_vertical_separator_mid.tga", picsize_mid, '1 1 1', 1, 0);
	
	pos = startpos;
	drawpic(pos, "gfx/menu/menu_vertical_separator_top.tga", picsize_top, '1 1 1', 1, 0);
	
	pos = startpos;
	pos_y += picsize_mid_y + picsize_top_y*0.5 - picsize_mid_y*0.5;
	drawpic(pos, "gfx/menu/menu_vertical_separator_bottom.tga", picsize_bottom, '1 1 1', 1, 0);*/
	
	option_pos = option_pos_start + '0 30 0';
	option_size						= '140 20 0';
	option_size_selectionbox = '0 0 0';
	option_sliderspacing		= option_size_x + 10;
	option_slidersize_x			= active_menu.menusize_x - border_size_x*2 - body_margin_x*2 - option_sliderspacing;
	option_spacing				= 0;
	option_fontcolor				= old_option_fontcolor;
	
	body_fontsize					= '8 8 0';
	body_textalignment		= '-1 0 0';
	body_alignment				= '-1 0 0';
	option_textalignment		= '-1 0 0';
	option_fontsize				= '10 10 0';
}

void SetCharInfoCvars() =
{
	cvar_set("cl_char_name", char_name);
	cvar_set("cl_char_filename", char_filename);
}

void SaveServerIPAndPortSettings() =
{
	local string ip, port;

	if(InvalidInputString(0))
		return;

	if(InvalidInputString(1))
		return;		
		
	ip = GetBufferString(currentmenu.buf_list, 0);
	port = GetBufferString(currentmenu.buf_list, 1);
	cvar_set("cl_lastserverip", ip);
	cvar_set("cl_lastserverport", port);
}

void LeaveWorld() =
{
	if(clientstate() == CS_CONNECTED && !isdemo())
		localcmd("cmd leaveworld\n");
	else
	{
		localcmd("disconnect\n");
		PlayMenuTrack();
	}
}

void JoinWorld() =
{
	startingworldtime = time+soundlength("sound/null.wav");
	hidemenutime = startingworldtime+frametime;
}

void JoinWorld_SP() =
{
	localcmd("maxplayers 1\n");
	JoinWorld();
}

void HostServer() =
{
	local string s;
	
	s = strcat("maxplayers ", ftos(cvar("sv_maxplayers")), "\n");
	localcmd(s);
	
	JoinWorld();
}

void JoinServer() =
{
	local string s;
	s = strcat("connect ", cvar_string("cl_lastserverip"), ":", cvar_string("cl_lastserverport"), "\n");
	localcmd(s);
}

void Draw_SearchingForServer() =
{
	local string s;
	local float f;
	local vector textblocksize;
	
	Menu_Start_Default("Joining Server", POS_AUTO, '340 0 0', __FUNC__);

	Menu_Text("Searching for server...");
	BR();
	
	textblocksize_x = active_menu.menusize_x - body_margin_x*2 - border_size_x*2;
	
	s = "If this takes longer than a few seconds there may issues connecting to the server you are trying to access.";
	f = active_menu.buf_textblock[0];
	f = DrawTextBlock(f, option_pos, -1, textblocksize, s, body_fontsize, body_fontcolor, body_fontalpha, body_fontflags);
	active_menu.buf_textblock[0] = f;	
	BR();
	
	Menu_Option_Text_Cancel("Cancel", CloseMenu);
	
	if(clientstate() == CS_CONNECTED && !isdemo())
	{
		SetCharInfoCvars();
		CloseAllSubMenus();	
	//	CloseMenuBranch(1);
		m_hide();
	}
	
	Menu_End();	
}

void CloseMultiPlayer() =
{
	if(multiplayer_menu == MULTIPLAYER_JOIN)
		SaveServerIPAndPortSettings();
	multiplayer_menu = false;
}

void AttemptToJoinServer() =
{
	if(InvalidInputString(0))
		return;

	if(InvalidInputString(1))
		return;		
		
	SaveServerIPAndPortSettings();
	joinservertime = time+soundlength("sound/null.wav");
	SetCurrentMenu(Draw_SearchingForServer);
//	hidemenutime = joinservertime+frametime;
}

void Draw_MultiPlayer_Join() =
{
	local vector input_size;
	
	Menu_Start_MultiPlayer(__FUNC__);
	
	DrawElement_MultiPlayerFrame();
	
	input_size_x = active_menu.menusize_x - border_size_x*2 - body_margin_x*2 - body_textbordersize_x*2 - body_fontsize_x*13;

	Menu_InputWarnings();	

	option_size_x = active_menu.menusize_x - border_size_x*2 - body_margin_x*2 - body_textbordersize_x*2;
	
	Menu_AlignedText("Server IP:", ALIGN_LEFT, true);
	Menu_Input(input_size, cvar_string("cl_lastserverip"), ALIGN_RIGHT, 1, AttemptToJoinServer, INPUTTYPE_NUMERICAL);
	
	option_pos = GetLastLinePos();
	option_pos_y += 14;
	
	Menu_AlignedText("Port:", ALIGN_LEFT, true);
	Menu_Input(input_size, cvar_string("cl_lastserverport"), ALIGN_RIGHT, 1, AttemptToJoinServer, INPUTTYPE_NUMERICAL);
	BR();
	BR();
	
	BeginBottomButtons(1, 2);
	DrawElement_BottomButton("Join Server", AttemptToJoinServer, option_current, 1, option_current, 1, MBT_BASIC);
	EndBottomButtons();
	
	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);
	
	Menu_End();	
}

void Call_MultiPlayer_Join() =
{
	multiplayer_menu = MULTIPLAYER_JOIN;

	SetDrawFunc(active_menu, Draw_MultiPlayer_Join, true);
	
	active_input = 1;
	currentmenu.CloseMenuFunc = CloseMultiPlayer;
}

void Draw_MultiPlayer_Host() =
{
	local vector input_size, option_size_old;
	local float option_pos_start, invalidworld;
	local string s;
	
	Menu_Start_MultiPlayer(__FUNC__);
	
	DrawElement_MultiPlayerFrame();
	
	option_pos_start = option_pos_x;
	option_size_old = option_size;
	option_sliderspacing = option_size_x + 20;
	option_size_x = GetDistToEdgeOfBody();

	Menu_Option_Text("World:", Call_WorldList);
	
	option_pos = GetLastLinePos();
	option_pos_x += option_sliderspacing;
	option_size_old = option_size;
	option_size_x = GetDistToEdgeOfBody();
	
	s = cvar_string("dungeon_gen_name");
	if(s == "")
	{
		invalidworld = true;
		s = "Choose a world.";
	}
	
	Menu_AlignedText(s, ALIGN_RIGHT, true);
	option_size = option_size_old;
	option_pos_x = option_pos_start;
	BR();

	option_slidersize_x = option_size_x - option_sliderspacing;
	Menu_Slider_Text("Max Players", 0, "sv_maxplayers", 2, 16, 15, 2);
	
	if(!invalidworld)
	{
		BeginBottomButtons(1, 2);
		DrawElement_BottomButton("Host Game", HostServer, option_current, 1, option_current, 1, MBT_BASIC);
		EndBottomButtons();
	}
	
	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);
	
	Menu_End();	
}

void Call_MultiPlayer_Host() =
{
	local float startingmultiplayermenu;

	SaveServerIPAndPortSettings();
	
	if(!multiplayer_menu)
		startingmultiplayermenu = true;
		
	multiplayer_menu = MULTIPLAYER_HOST;

	if(startingmultiplayermenu)
		SetCurrentMenu(Draw_MultiPlayer_Host);
	else
		SetDrawFunc(active_menu, Draw_MultiPlayer_Host, true);
	
	currentmenu.CloseMenuFunc = CloseMultiPlayer;
}

void Call_MultiPlayer() =
{
	Call_MultiPlayer_Host();
}