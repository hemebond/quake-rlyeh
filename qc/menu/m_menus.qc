/*void CreateWorldForNewGame() =
{
	local float file;
	local string filename, s;

	filename = strcat("worlds/_", uri_escape(world_name));
	filename = strcat(filename, "/worldinfo.dat");

	file = FileOpen(filename, FILE_READ);
	if(file == -1)
	{
		file = FileOpen(filename, FILE_WRITE);
		s = strcat("NEWWORLD ", ftos(worldsize), "\n");
		fputs(file, s);
		fclose(file);	
	}
	else
		fclose(file);
		
//	cvar_set("dungeon_gen_name", char_name);
//	cvar_set("dungeon_gen_maxgeneratedtiles", "2000");
		
	JoinWorld_SP();
}*/

void SetWorldName(string name) =
{
	world_name = zonecpy(world_name, name);
}

void ConfirmWorldSettings() =
{
	local float worldsize_surfacesize, worldsize_surfacedensity, worldsize_numdungeons, worldsize_floorsize, worldsize_rampsdown, worldsize_numfloors, file;
	local string filename, s, worldname;

	 if(InvalidInputString(0))
		return;	
	
	worldname = GetBufferString(active_menu.buf_list, 0);
	
	filename = strcat("worlds/_", uri_escape(worldname));
	filename = strcat(filename, "/worldinfo.dat");

	file = FileOpen(filename, FILE_READ);
	if(file != -1)
	{
		fclose(file);
		currentmenu.bodystring = "WORLDEXISTS";
		return;
	}
	
	worldsize_surfacesize = stof(GetBufferString(active_menu.buf_list, 1));
	worldsize_surfacedensity = stof(GetBufferString(active_menu.buf_list, 2));
	worldsize_numdungeons = stof(GetBufferString(active_menu.buf_list, 3));
	worldsize_floorsize = stof(GetBufferString(active_menu.buf_list, 4));
	worldsize_rampsdown = stof(GetBufferString(active_menu.buf_list, 5));
	worldsize_numfloors = stof(GetBufferString(active_menu.buf_list, 6));
	
	if(worldsize_surfacesize < 1 || worldsize_numdungeons < 1 || worldsize_floorsize < 1 || worldsize_rampsdown < 1 || worldsize_numfloors < 1)
	{
		currentmenu.bodystring = "INVALIDINPUT";
		return;
	}
	
	worldsize_surfacesize = min(worldsize_surfacesize, 16777215);
	worldsize_surfacedensity = bound(0.1, worldsize_surfacedensity, 1);
	worldsize_numdungeons = min(worldsize_numdungeons, 16777215);
	worldsize_floorsize = min(worldsize_floorsize, 16777215);
	worldsize_rampsdown = min(worldsize_rampsdown, 16777215);
	worldsize_numfloors = min(worldsize_numfloors, 16777215);	
	
	file = FileOpen(filename, FILE_WRITE);
	s = strcat("NEWWORLD ", ftos(worldsize_surfacesize), " ", ftos(worldsize_surfacedensity), " ", ftos(worldsize_numdungeons));
	s = strcat(s, " ", ftos(worldsize_floorsize), " ", ftos(worldsize_rampsdown), " ", ftos(worldsize_numfloors), "\n");
	fputs(file, s);
	fclose(file);	
	
	cvar_set("dungeon_gen_name", worldname);
	SetWorldName(worldname);
//	cvar_set("dungeon_gen_maxgeneratedtiles", ftos(worldsize));
//	JoinWorld();

	CloseMenuBranch(1);
//	Call_WorldList();
}

/*void SetDungeonSize_200()	=	{	SetBufferString(active_menu.buf_list, 1, "200");	}
void SetDungeonSize_500()	=	{	SetBufferString(active_menu.buf_list, 1, "500");	}
void SetDungeonSize_1000()	=	{	SetBufferString(active_menu.buf_list, 1, "1000");	}
void SetDungeonSize_2000()	=	{	SetBufferString(active_menu.buf_list, 1, "2000");	}
void SetDungeonSize_5000()	=	{	SetBufferString(active_menu.buf_list, 1, "5000");	}
void SetDungeonSize_20000()	=	{	SetBufferString(active_menu.buf_list, 1, "20000");	}*/

void Draw_WorldSettings() =
{
	local string s;
	local float optioncolstart, f;
	local vector input_size;
	
	Menu_Start_WorldSettings("New World Settings", __FUNC__);

//	option_size_x = 200;
	optioncolstart = option_pos_x;

	Menu_InputWarnings();
	
//	body_fontsize = '10 10 0';	
	option_size_x =  active_menu.menusize_x - border_size_x*2 - body_margin_x*2 - body_textbordersize_x*2;		
	option_size_y = 20;
	
	s = "World Name:";
	Menu_AlignedText(s, ALIGN_LEFT, true);
	input_size_x = active_menu.menusize_x - border_size_x*2 - body_margin_x*2 - body_textbordersize_x*2 - (strlen(s)+1)*body_fontsize_x;
//	input_size_y = 20;
	
	Menu_Input_All(input_size, string_null, ALIGN_RIGHT, 0, ConfirmWorldSettings);

	input_size_x = option_size_x - (19+1)*body_fontsize_x;
	Menu_Input_Numerical("Surface Size:", input_size, cvar_string("dungeon_gen_maxgeneratedtilesforsurface"), true, true, true, 1, 16777215, 1, ConfirmWorldSettings);	
	
	Menu_Input_Numerical("Surface Density:", input_size, cvar_string("dungeon_gen_chance_surfacesplit"), true, true, true, 0.1, 1, 0.1, ConfirmWorldSettings);	
	
//	input_size_x = option_size_x - (19+1)*body_fontsize_x;
	Menu_Input_Numerical("Number of Dungeons:", input_size, cvar_string("dungeon_gen_maxgenerateddungeons"), true, true, true, 1, 16777215, 1, ConfirmWorldSettings);	
	
//	input_size_x = option_size_x - (19+1)*body_fontsize_x;
	Menu_Input_Numerical("Floor Size:", input_size, cvar_string("dungeon_gen_maxgeneratedtilesperfloor"), true, true, true, 1, 16777215, 1, ConfirmWorldSettings);
	Menu_Input_Numerical("Ramps Down:", input_size, cvar_string("dungeon_gen_maxgeneratedrampsdownperfloor"), true, true, true, 1, 16777215, 1, ConfirmWorldSettings);
	
//	input_size_x = option_size_x - (19+1)*body_fontsize_x;
	Menu_Input_Numerical("Number of Floors:", input_size, cvar_string("dungeon_gen_maxgeneratedfloors"), true, true, true, 1, 16777215, 1, ConfirmWorldSettings);
	
/*	Menu_Option_Text("Tiny                200", SetDungeonSize_200);	
	Menu_Option_Text("Small               500", SetDungeonSize_500);
	Menu_Option_Text("Med                1000", SetDungeonSize_1000);	
	Menu_Option_Text("Large              2000", SetDungeonSize_2000);
	Menu_Option_Text("X-Large            5000", SetDungeonSize_5000);
	Menu_Option_Text("Huge              20000", SetDungeonSize_20000);*/
	BR();

	body_fontsize = '9 9 0';
//	option_pos_x += ((active_menu.menusize_x - body_margin_x*2 - border_size_x*2) - 280)*0.5;
	s = "WARNING: Maximum world size is unknown. Extremely large worlds may produce unexpected results and require long generation times.";
	f = active_menu.buf_contents;
	f = DrawTextBlock(f, option_pos, -1, '1 0 0'*option_size_x, s, body_fontsize, body_fontcolor, body_fontalpha, body_fontflags);
	active_menu.buf_contents = f;
	option_pos_x = optioncolstart;
	
/*	BR();
	
	option_size_x = 70;
	Menu_Option_Text("Accept", ConfirmWorldSettings);
	option_size_x = 50;
	Menu_Option_Text_Cancel("Back", CloseMenu);*/
	
	BeginBottomButtons(1, 1);
	DrawElement_BottomButton("Confirm", ConfirmWorldSettings, option_current, 1, option_current, 1, MBT_BASIC);
	EndBottomButtons();
	
//	Menu_Option_Text("Create", ConfirmCharacterSettings);
//	Menu_Option_Text_Cancel("Back", CloseMenu);
	
	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);	
	
	Menu_End();
}

void Call_WorldSettings() =
{
	SetCurrentMenu(Draw_WorldSettings);
//	currentmenu.user_current_option = 8;
	active_input = 1;
}

void Set_World() =
{
	world_name = zonecpy(world_name, active_menu.listitemstring);
	cvar_set("dungeon_gen_name", active_menu.listitemstring);
	CloseMenu();
//	JoinWorld();
}

void ListOption_WorldList(float count) =
{
	local string s, ver;
	local vector option_pos_start;
	
	s = GetBufferString(active_menu.buf_list, count);
	tokenize(s);
	
	active_menu.listitemstring = argv(0);
	ver = argv(1);
	Menu_Option_Text(active_menu.listitemstring, Set_World);
//	option_pos_start = option_pos;
	option_pos = GetLastLinePos();
//	option_pos_x += option_size_x - (strlen(ver)+1)*body_fontsize_x;
	Menu_AlignedText(ver, ALIGN_RIGHT, true);
	BR();
//	option_pos = option_pos_start;
}

void Draw_WorldList() =
{
	local float numworlds, numlistoptions, count, windowwidth, bottombuttons;
	
	Menu_Start_WorldSettings("World List", __FUNC__);

	windowwidth = active_menu.menusize_x - border_size_x*2 - body_margin_x*2;
	
	if(active_menu.bodystring == "NOWORLDS")
	{
		BR();
		Menu_Text("No worlds.");
		BR();
	}
	else
	{	
		option_textalignment = '-1 0 0';	
		body_textalignment = '-1 0 0';
		numworlds = GetBufferSize(active_menu.buf_list);
		numlistoptions = Draw_ScollingList(numworlds, 14, 0, windowwidth, 15, 15, SUB_Null, ListOption_WorldList);
	}

	body_textalignment = '0 0 0';
	option_textalignment = '0 0 0';		
	
	BeginBottomButtons(1, 1);
	DrawElement_BottomButton("New", Call_WorldSettings, option_current-1, 1, option_current+2, option_current+2, MBT_BASIC);
	EndBottomButtons();
	
	DrawElement_CloseWindow(CloseMenu, option_current-2, 0, option_current, option_current);
	
//	Menu_Option_Text_Cancel("New", Call_WorldSettings);
//	Menu_Option_Text_Cancel("Back", CloseMenu);
	
	Menu_End();
}

void Call_WorldList() =
{
	local float searchhandle, count, numfiles, file;
	local string filename, world_data, world_ver, line;
	
	if(gamemode == GAMEMODE_MULTIPLAYER)
	{
		Call_MultiPlayer();
		return;
	}
	
	SetCurrentMenu(Draw_WorldList);
	
	searchhandle = search_begin("data/worlds/*/worldinfo.dat", TRUE, TRUE);
	if(searchhandle == -1)
	{
		currentmenu.bodystring = "NOWORLDS";
		return;
	}
	
	currentmenu.buf_list = CreateBuffer();
	
	numfiles = search_getsize(searchhandle);	
	
	for(count = 0; count < numfiles; count++)
	{
		world_ver = "";
		filename = search_getfilename(searchhandle, count);
		world_data = filename;
		world_data = substring(world_data, 13, strlen(world_data)-27);
		world_data = uri_unescape(world_data);
		
		file = FileOpen(filename, FILE_READ);
		
		for(line = fgets(file); line; line = fgets(file))
		{
			tokenize(line);
			if(argv(0) == "WORLD_VERSION")
			{
				world_ver = argv(1);
				break;
			}
		}
		
		fclose(file);
		world_data = strcat("\"", world_data, "\" ", world_ver);
		
		if(!HasDuplicateStringInList(currentmenu.buf_list, world_data))
			AddBufferString(currentmenu.buf_list, world_data, 0);
	}	
	
	search_end(searchhandle);	
	SortBuffer(currentmenu.buf_list, 99, FALSE);	
}

void SetCharacterName(string charname, string filename) =
{
	if(strlen(charname) < 1)
		return;

	char_name = zonecpy(char_name, charname);
	char_filename = zonecpy(char_filename, filename);	
	
	SetCharInfoCvars();
	
//	s = strcat("name ", playername, "\n");
//	localcmd(s);
}

void ConfirmCharacterSettings() =
{
	local float worldsize, file, startgame;
	local string filename, s, charname;

	 if(InvalidInputString(0))
		return;	
	
	charname = GetBufferString(active_menu.buf_list, 0);
	
	filename = strcat("characters/_", uri_escape(charname));
	filename = strcat(filename, "/characterinfo.dat");

	file = FileOpen(filename, FILE_READ);
	if(file != -1)
	{
		fclose(file);
		currentmenu.bodystring = "CHARACTEREXISTS";
		return;
	}
	
	file = FileOpen(filename, FILE_WRITE);

	s = strcat("INFO_NAME \"", charname, "\"\n");
	fputs(file, s);
		
/*	fputs(file, "INFO_INVENTORY\n");
	fputs(file, "END_INVENTORY\n");
		
	fputs(file, "INFO_QUICKBAR\n");
	fputs(file, "END_QUICKBAR\n");*/
		
	fclose(file);

	SetCharacterName(charname, filename);
	
/*	startgame = !active_menu.dontstartgame;

	if(startgame)
	{
		CloseMenu();
		CreateWorldForNewGame();
	}
	else*/
		CloseMenuBranch(1);

//	Call_WorldList();
}

void Draw_CharacterSettings() =
{
	local vector input_size;
	
	Menu_Start_CharacterSetup("New Character Settings", __FUNC__);
	
	input_size_x = active_menu.menusize_x - border_size_x*2 - body_margin_x*2 - body_textbordersize_x*2 - body_fontsize_x*16;

	Menu_InputWarnings();	
//	BR();

	Menu_AlignedText("Character Name:", ALIGN_LEFT, true);

	Menu_Input_All(input_size, "", ALIGN_RIGHT, 0, ConfirmCharacterSettings);
//	BR();

	BeginBottomButtons(1, 1);
	DrawElement_BottomButton("Confirm", ConfirmCharacterSettings, option_current, 1, option_current, 1, MBT_BASIC);
	EndBottomButtons();
	
//	Menu_Option_Text("Create", ConfirmCharacterSettings);
//	Menu_Option_Text_Cancel("Back", CloseMenu);
	
	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);
	
	Menu_End();	
}

void Call_CharacterSettings() =
{
	SetCurrentMenu(Draw_CharacterSettings);
	active_input = 1;
}

void Call_CharacterSettings_ChangeCharacter() =
{
	Call_CharacterSettings();
//	currentmenu.dontstartgame = true;
}

void Set_Character() =
{
	local string s, charname, filename;

	s = active_menu.listitemstring;
	
	tokenize(s);
	charname = argv(0);
	filename = argv(1);
	
	SetCharacterName(charname, filename);
	CloseMenu();
//	if(clientstate() == CS_CONNECTED && !isdemo())
//		LeaveWorld();
//	Call_WorldList();
}

void ListOption_CharacterList(float count) =
{
	local string s, charname;
	
	s = GetBufferString(active_menu.buf_list, count);
	active_menu.listitemstring = s;	
	tokenize(s);
	charname = argv(0);
	Menu_Option_Text(charname, Set_Character);
}

void Draw_CharacterList() =
{
	local float numchars, numlistoptions, count, windowwidth, bottombuttons;
	
	Menu_Start_CharacterSetup("Character List", __FUNC__);

	windowwidth = active_menu.menusize_x - border_size_x*2 - body_margin_x*2;
	
	if(active_menu.bodystring == "NOCHARACTERS")
	{
		BR();
		Menu_Text("No characters.");
		BR();
	}
	else
	{	
		option_textalignment = '-1 0 0';	
		body_textalignment = '-1 0 0';
		numchars = GetBufferSize(active_menu.buf_list);
		numlistoptions = Draw_ScollingList(numchars, 14, 0, windowwidth, 0, 0, SUB_Null, ListOption_CharacterList);
	}

	body_textalignment = '0 0 0';
	option_textalignment = '0 0 0';		
	
	BeginBottomButtons(1, 3);
	DrawElement_BottomButton("New", Call_CharacterSettings_ChangeCharacter, option_current, 1, option_current, 1, MBT_BASIC);
	EndBottomButtons();
	
//	Menu_Option_Text_Cancel("New", Call_CharacterSettings);
//	Menu_Option_Text_Cancel("Back", CloseMenu);
	
	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);
	
	Menu_End();
}

void Call_CharacterList() =
{
	local float searchhandle, count, numfiles, file;
	local string filename, character_data, line;
	
	SetCurrentMenu(Draw_CharacterList);
	
	searchhandle = search_begin("data/characters/*/characterinfo.dat", TRUE, TRUE);
	if(searchhandle == -1)
	{
		currentmenu.bodystring = "NOCHARACTERS";
		return;
	}
	
	currentmenu.buf_list = CreateBuffer();
	
	numfiles = search_getsize(searchhandle);	
	
	for(count = 0; count < numfiles; count++)
	{
		character_data = "";
		filename = search_getfilename(searchhandle, count);
	//	character_data = filename;
	//	character_data = substring(character_data, 16, strlen(character_data)-34);
	//	character_data = uri_unescape(character_data);
		
		file = FileOpen(filename, FILE_READ);
		
		for(line = fgets(file); line; line = fgets(file))
		{
			tokenize(line);
			if(argv(0) == "INFO_NAME")
			{
				character_data = argv(1);
				break;
			}
		}
		
		fclose(file);
		
		filename = substring(filename, 5, strlen(filename)-5);
		character_data = strcat("\"", character_data, "\" ", filename);
		
		if(!HasDuplicateStringInList(currentmenu.buf_list, character_data))
			AddBufferString(currentmenu.buf_list, character_data, 0);
	}	
	
	search_end(searchhandle);	
	SortBuffer(currentmenu.buf_list, 99, FALSE);	
}

/*void Call_CharacterList_SP() =
{
	gamemode = GAMEMODE_SINGLEPLAYER;
	Call_CharacterList();
}

void Call_CharacterList_MP() =
{
	gamemode = GAMEMODE_MULTIPLAYER;
	Call_CharacterList();
}*/

void ResumeGame() =
{
//	cvar_set("dungeon_gen_name", char_name);
	JoinWorld_SP();
}

void Exit() =
{
	if(clientstate() == CS_CONNECTED && !isdemo())
		localcmd("cmd exitgame\n");
	else
		localcmd("menu_cmd m_quit\n");
}

void Draw_ExitConfirmation() =
{
//	Menu_Start_ExitConfirmation(__FUNC__);
	Menu_Start_Confirmation("Exit?", __FUNC__);
	
//	option_pos_x -= (option_size_x+option_spacing)*0.5 - 4;
	Menu_Option_Text("Yes", Exit);
	Menu_Option_Text("No", CloseMenu);
//	Menu_Option_Image_Confirm("gfx/menu/button_yes_inactive.tga", "gfx/menu/button_yes_active.tga", Exit);
//	option_pos = GetLastLinePos();
//	option_pos_x += option_size_x+option_spacing;
//	Menu_Option_Image_Cancel("gfx/menu/button_no_inactive.tga", "gfx/menu/button_no_active.tga", CloseMenu);
	
	Menu_End();
}

void Draw_MainMenu() =
{
	local void() resumeoption;
	local vector imgsize, pos;
	local float gameinprogress;
	local string resumetext;
	
	Menu_Start_Main( __FUNC__);
	
/*	imgsize = '408 90 0'*(vid_size_y/imageresheight);
	pos = active_menu.menupos;
	pos_x += (active_menu.menusize_x-imgsize_x)*0.5;
	pos_y += 210;
	drawpic(pos, "gfx/menu/main_menu_chapter1.tga", imgsize, '1 1 1', 1, 0);*/

	if(clientstate() == CS_CONNECTED && !isdemo())
		gameinprogress = true;

	//	if(charactersexist)
	if(!gameinprogress)
	{
//		option_pos_y += 8;
		Menu_Option_Text("Character", Call_CharacterList);
		Menu_Text(char_name);
		option_pos_y += body_fontsize_y + 8;
		
		Menu_Option_Text("World", Call_WorldList);
		Menu_Text(world_name);
		option_pos_y += body_fontsize_y + 8;
		
//		Menu_Option_Text("Character", Call_CharacterSettings);
//		Menu_Option_Text("Multiplayer", Call_MultiPlayer);
//		Menu_Option_Text("Character List", Call_CharacterList);
	//	Menu_Option_Image("gfx/menu/button_new_game_inactive.tga", "gfx/menu/button_new_game_active.tga", Call_CharacterSettings);
	//	Menu_Option_Image("gfx/menu/button_play_online_inactive.tga", "gfx/menu/button_play_online_active.tga", Call_MultiPlayer);
	//	Menu_Option_Image("gfx/menu/button_change_character_inactive.tga", "gfx/menu/button_change_character_active.tga", Call_CharacterList);		
	}
		
	if(gameinprogress)
	{
		resumetext = "Resume Game";
		resumeoption = m_toggle;
	}
	else
	if(strlen(char_name))
	if(strlen(world_name))
	{
		resumetext = "Single Player";
		resumeoption = ResumeGame;
	}
	
	if(resumeoption)
	{
		Menu_Option_Text(resumetext, resumeoption);
	//	Menu_Option_Image("gfx/menu/button_resume_inactive.tga", "gfx/menu/button_resume_active.tga", resumeoption);
	
		if(!gameinprogress)
			Menu_Option_Text("Multi Player", Call_MultiPlayer);
	}
	
	if(gameinprogress)
		Menu_Option_Text("Leave World", LeaveWorld);
//		Menu_Option_Image("gfx/menu/button_leave_inactive.tga", "gfx/menu/button_leave_active.tga", LeaveWorld);	

	Menu_Option_Text("Options", Call_Options);	
//	Menu_Option_Image("gfx/menu/button_options_inactive.tga", "gfx/menu/button_options_active.tga", Call_Options);

	if(!gameinprogress)
		Menu_CallSubMenu_Text("Credits", Draw_Credits);
	//	Menu_CallSubMenu_Image("gfx/menu/button_credits_inactive.tga", "gfx/menu/button_credits_active.tga", Draw_Credits);
	
	Menu_CallSubMenu_Text("Quit", Draw_ExitConfirmation);	
//	Menu_CallSubMenu_Image("gfx/menu/button_exit_inactive.tga", "gfx/menu/button_exit_active.tga", Draw_ExitConfirmation);
	
	BR();
	
	Menu_End();
}

void MainMenuESCFunc() =
{
	if(clientstate() == CS_CONNECTED)
		m_toggle();
//	else
//		Call_QuitConfirmationMenu();
}

void CloseMainMenu() =
{
	menu_main = world;
}

void SpawnMainMenu() =
{
	SetCurrentMenu(Draw_MainMenu);
	currentmenu.ESCFunc = MainMenuESCFunc;
	menu_main = currentmenu;
	currentmenu.CloseMenuFunc = CloseMainMenu;
}