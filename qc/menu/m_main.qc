void DrawVersion() =
{
	local vector pos;
	
	pos_x = vid_size_x - 8*13 - 10;
	pos_y = vid_size_y - 8 - 10;
	drawstring(pos, strcat("Version ", game_version), '8 8 0', '0.81 0.44 0', 1, 0);
}

void GameCommand(string strMessage) =
{
	if(isdemo())
		return;	

	local string s, rev;
	tokenize(strMessage);
	s = argv(0);
	
	switch(s)
	{
		case "m_disconnect":	hidemenutime = disconnecttime = time+soundlength("sound/null.wav");		hidemenutime += 0.1;	break;
		case "m_quit":				hidemenutime = -1;		quittime = time+soundlength("sound/null.wav");				break;
	
//		case "getplayerinfo":	SendPlayerInfoToServer();		break;
//		case "savecharacter":	SaveCharacter(strMessage);	break;
	}
}

void URI_Get_Callback(float id, float status, string data) =
{
	if(status)
		return;

	data = substring(data, 0, strlen(data)-1); // hack to remove line break at eof
}

void SetConSize(vector res) =
{
	vid_size = GetConSizeForResolution(res);
	vid_size_z = 0;

	cvar_set("vid_conwidth", ftos(vid_size_x));
	cvar_set("vid_conheight", ftos(vid_size_y));
}

void UpdateConfigVersion() =
{
	local float configversion, count, keynum;
	local string keynums;
	
	configversion = cvar("configversion");
	
/*	if(configversion < 1)
	{
		setkeybind_bindmap(K_SHIFT, "impulse 80", 1);
		setkeybind_bindmap(K_CTRL, "impulse 81", 1);
		setkeybind_bindmap(K_ALT, "impulse 82", 1);
	}*/
	
/*	if(configversion < 2)
	{
		keynums = findkeysforcommand("+speed", 0);
		tokenize(keynums);
		for(count = 0; count < 5; count+=1)
		{
			keynum = stof(argv(count));
			if(keynum != -1)
				setkeybind_bindmap(keynum, "+button4", 0);
		}
	}*/
	
	cvar_set("configversion", "0");
}

void m_init() =
{
	languagefontscale = 1;

	Video_Update(); // this is needed to set con size with vid_res

//	Set_charactersexist();
	
	Menu_Init();
	SpawnMainMenu();
	PlayMenuTrack();
//	local float file
//	file = fopen("chars.txt", FILE_WRITE);
//	fputs(file, chr2str(255, 254));
//	fclose(file);

	UpdateConfigVersion();
	
	//** init contros
	if(cvar("m_pitch") < 0)
		control_mouseinverted = true;
	//** end init controls	
		
	SetCharacterName(cvar_string("cl_char_name"), cvar_string("cl_char_filename"));
	SetWorldName(cvar_string("dungeon_gen_name"));
//	playgameintro = true;
}

void m_keyup(float key, float ascii) =
{
	InterfaceKeys(true, key, ascii);
}

void m_keydown(float key, float ascii) =
{
	InterfaceKeys(false, key, ascii);
}

// ================================================================
//	Main drawing procedure
// ================================================================
void m_display();
void m_draw() =
{
	local vector oldmousepos, bgsize, bgpos, newconsize;
	local float t, fadeinmenu;
	
	Video_Update();
	BindMap_Update();

	t = gettime();
	frametime = min(0.2, t - menuPrevTime);
	menuPrevTime = t;
	time += frametime;
//	time_local = time;

	if(menuActive)
	if(getkeydest() == KEY_GAME)
		m_display();
	
	if(playgameintro)
	{
		if((clientstate() == CS_CONNECTED && !isdemo()) || cl_button < 0 || time >= 8)
			playgameintro = false;
		else
		{
			local string img;
			local vector imgsize, pos;
			local float fadeinstarttime, fadeintime, fadeinendtime, fadeoutstarttime, fadeouttime, fadeoutendtime, alp;
		
			if(time < 4)
			{
				img = "gfx/splash/splash_kia_logo_grunge.tga";
				imgsize = '1920 1080 0';//*(vid_size_y/imageresheight);
				fadeinstarttime = 0;
				fadeintime = 1.2;
				fadeoutendtime = 4;				
				fadeouttime = 0.8;
			}
			else
			if(time < 8)
			{
				img = "gfx/splash/splash_tom_logo_full.tga";
				imgsize = '1920 1200 0';//*(vid_size_y/imageresheight);
				fadeinstarttime = 4;
				fadeintime = 1.2;
				fadeoutendtime = 8;				
				fadeouttime = 1.2;		
			}

			fadeinendtime = fadeinstarttime+fadeintime;
			fadeoutstarttime = fadeoutendtime-fadeouttime;
				
			if(time < fadeinendtime)
				alp = (time-fadeinstarttime)/fadeintime;
			else
			if(time >= fadeoutstarttime)
				alp = 1-(time-fadeoutstarttime)/fadeouttime;
			else
				alp = 1;

			imgsize = imgsize*(vid_size_x/imgsize_x);
			pos_y = (vid_size_y - imgsize_y)*0.5;				
				
			if(time < 8 - 1.2)
			{
				drawpic(pos, img, imgsize, '1 1 1', alp, 0);
				return;
			}
			else
				fadeinmenu = true;
		}
	}
	
	if(!menuActive)
		return;
	
	HandleResolutionChanges();
	if(time >= hidemenutime)
	if(hidemenutime > 0)
		hidemenutime = 0;
	
	if(startingworldtime)
	if(time >= startingworldtime)
	{
		startingworldtime = 0;
		SetCharInfoCvars();
		CloseAllSubMenus();
		localcmd("map start\n");
	}	

	if(joinservertime)
	if(time >= joinservertime)
	{
		joinservertime = 0;
		JoinServer();
	}	
	
	if(disconnecttime)
	if(time >= disconnecttime)
	{
		disconnecttime = 0;
		localcmd("disconnect\n");
		PlayMenuTrack();
	}
	
	if(quittime)
	if(time >= quittime)
	{
		quittime = 0;
		localcmd("quit\n");
	}	
	
	newconsize = GetConSizeForResolution(vid_res);	
	if(vid_size_x != newconsize_x)
		SetConSize(vid_res);	
	
	oldmousepos = mousepos;
	mousepos = getmousepos();
			
	if(mousepos != oldmousepos)
		arrowkeymovement = FALSE;		
		
//	drawfill('0 0 0', '1 0 0'*vid_size_x+'0 1 0'*vid_size_y, '0.1 0.1 0.1', 1, 0);
	
	if(!hidemenutime)// || hidemenutime-time <= frametime*2)	
	{
		if(menu_background != "")
		{
			bgsize = '1920 1080 0'*(vid_size_y/imageresheight);
			bgpos_x = (vid_size_x - bgsize_x)*0.5;
			drawpic(bgpos, menu_background, bgsize, '1 1 1', 1, 0);
		}		
	
	//	DrawCredits();
		DrawVersion();
		DrawMenus();

		if(menu_image_mousecursor != "")
			drawpic(mousepos + '0 -2 0', menu_image_mousecursor, '28 38 0'*(vid_size_y/imageresheight), '1 1 1', 1, 0);	
		
		if(fadeinmenu)
			drawpic(pos, img, imgsize, '1 1 1', alp, 0);
	}
	else
	if(hidemenutime)
		drawfill('0 0 0', vid_size, '0 0 0', 1, 0);
	
	frametime = 0;
	ClearInput();
}

void m_display() =
{
	menuActive = true;
	setkeydest(KEY_MENU);
	setbindmaps('1 0 0');
}

void m_hide() =
{
	menuActive = false;
	setkeydest(KEY_GAME);
	setbindmaps('0 1 0');
}

void m_toggle() =
{
	if(menuActive)
		m_hide();
	else
		m_display();
}

void m_shutdown() =
{
	m_hide();
}

void m_quit() =
{
	m_toggle();
}
