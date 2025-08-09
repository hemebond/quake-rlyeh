float	system_fullscreen;
float	system_fullscreen_safe;
vector	system_res;
vector	system_res_safe;
float	system_res_total;
float	system_res_current; 
float	system_resetresolutiontime;
float	system_applyvideosettingstime;
//float	system_callresolutionconfirmationtime;
float	system_resolutioncanceltime;
float	system_vsync;
float	system_antialiasing;
float	system_anisotropy;
float	system_texturequality;

void SetSystemResCurrentValue(float reset) =
{
	local vector res;
	
	system_res_current = -1;
	if(reset > 0)	// set value for slider position (menu only values)
		system_res = vid_res;
	
	for(system_res_total = 0; ; system_res_total+=1)
	{
		res = getresolution(system_res_total, 1);
		if(res_x == system_res_x)
		if(res_y == system_res_y)
			system_res_current = system_res_total;
		
		if(!res_x)
		if(!res_y)
			break;
	}
	
	if(reset != -1)
	if(system_res_current == -1)
	{
		system_res = '1024 768 0';
		SetSystemResCurrentValue(-1);
	}
}

void ConfirmResolutionChange() =
{
	system_fullscreen_safe = 0;
	system_res_safe = '0 0 0';
	system_resetresolutiontime = 0;	
	CloseMenu();
}

void CancelResolutionChange() =
{
	system_fullscreen = system_fullscreen_safe;
	system_res = system_res_safe;
	SetSystemResCurrentValue(false);
	
	cvar_set("vid_fullscreen",			ftos(system_fullscreen_safe));
	cvar_set("vid_width",				ftos(system_res_safe_x));
	cvar_set("vid_height",				ftos(system_res_safe_y));
	localcmd("vid_restart\n");
	ConfirmResolutionChange();
	hidemenutime = time+frametime;
}

void CallCancelResolutionChange() =
{
	system_resolutioncanceltime = time+soundlength("sound/null.wav");
	hidemenutime = system_resolutioncanceltime+frametime;
}

void Draw_ConfirmResolution() =
{
	if(time >= system_resetresolutiontime)
	{
		CallCancelResolutionChange();
		return;
	}

	Menu_Start_Default("CONFIRM", POS_AUTO, '300 0 0', __FUNC__);

	Menu_Text("Continue using this resolution?");
	BR();
	
	Menu_Text(ftos(ceil(system_resetresolutiontime - time)));
	BR();BR();
	
	Menu_Option_Text("Yes", ConfirmResolutionChange);
	Menu_Option_Text_Cancel("No", CallCancelResolutionChange);	
	
	Menu_End();
}

void ResetVideoSettingsToDefault() =
{
	system_fullscreen = 0;
	system_res = '1024 768 0';
	SetSystemResCurrentValue(false);
	system_vsync					= 0;
	system_antialiasing			= 1;
	system_anisotropy			= 1;
	system_texturequality		= 4 - 1;
	
	cvar_set("v_gamma", "1");
	cvar_set("r_glsl_offsetmapping",	"0");
	cvar_set("r_glsl_offsetmapping_reliefmapping", "0");	
	cvar_set("cl_particles_quality", "1");
	cvar_set("showfps", "0");
}

void SetSystemValues() =
{
	system_fullscreen 			= vid_fullscreen;
	system_res						= vid_res;
	system_vsync					= cvar("vid_vsync");
	system_antialiasing			= cvar("vid_samples");
	system_anisotropy			= cvar("gl_texture_anisotropy");
	system_texturequality		= 4 - cvar("gl_picmip");
}

void ConfirmNewResoultion() =
{
	system_fullscreen_safe = vid_fullscreen;
	system_res_safe = vid_res;
	
	cvar_set("vid_fullscreen",				ftos(system_fullscreen));
	cvar_set("vid_width",						ftos(system_res_x));
	cvar_set("vid_height",						ftos(system_res_y));
	cvar_set("vid_vsync",						ftos(system_vsync));
	cvar_set("vid_samples",					ftos(system_antialiasing));	
	cvar_set("gl_texture_anisotropy",	ftos(system_anisotropy));
	cvar_set("gl_picmip",						ftos(4 - system_texturequality));
	
	ClearAllInputValues();

	localcmd("vid_restart\n");
	hidemenutime = time+frametime;
	
	if(vid_res_x != system_res_x
	|| vid_res_y != system_res_y
	|| vid_fullscreen != system_fullscreen)
	{
		SetCurrentMenu(Draw_ConfirmResolution);
		currentmenu.ESCFunc = CancelResolutionChange;
		system_resetresolutiontime = time+10;	
	}
}

void HandleResolutionChanges() =
{
	if(system_resolutioncanceltime)
	if(time >= system_resolutioncanceltime)
	{
		system_resolutioncanceltime = 0;
		CancelResolutionChange();
	}
	
	if(system_applyvideosettingstime)
	if(time >= system_applyvideosettingstime)
	{
		system_applyvideosettingstime = 0;
		ConfirmNewResoultion();
	}
	
/*	if(system_callresolutionconfirmationtime)
	if(time >= system_callresolutionconfirmationtime)
	{
		system_callresolutionconfirmationtime = 0;
		SetCurrentMenu(Draw_ConfirmResolution);
		currentmenu.ESCFunc = CancelResolutionChange;
		system_resetresolutiontime = time+10;
	}*/
}

void ApplyVideoSettings() =
{
	system_applyvideosettingstime = time+soundlength("sound/null.wav");
	hidemenutime = system_applyvideosettingstime+frametime;
}

void SliderRules_Resolution() =
{
	system_res_current = GetSliderValue();
	system_res = getresolution(system_res_current, 1);
}

void ToggleFullscreen() =		{	system_fullscreen = !system_fullscreen;		SetSystemResCurrentValue(false);	}

void ToggleVSync() =		{	system_vsync = !system_vsync;	}

void SliderRules_Antialiasing() =		{	system_antialiasing		= GetSliderValue();					}

void SliderRules_Anisotropy() =			{	system_anisotropy		= GetSliderValue();					}

void SliderRules_TextureQuality() =	{	system_texturequality	= GetSliderValue();					}

void ToggleReliefMapping() =
{
	local float reliefmapping;

	reliefmapping = cvar("r_glsl_offsetmapping_reliefmapping");

	cvar_set("r_glsl_offsetmapping",								ftos(!reliefmapping));
	cvar_set("r_glsl_offsetmapping_reliefmapping",		ftos(!reliefmapping));
}

void ToggleShowFPS() =		{	cvar_set("showfps", ftos(!cvar("showfps")));		}

void Draw_Video() =
{
	local string s;
	local vector pos, option_size_old;
	local float op_up, op_down;
	
	Menu_Start_Options(__FUNC__);

	DrawElement_OptionsFrame();
	
	option_size						= '200 20 0';
	option_sliderspacing		= option_size_x + 10;
	option_slidersize_x			= active_menu.menusize_x - border_size_x*2 - body_margin_x*2 - option_sliderspacing;
	
	option_size_old = option_size;
	
	pos = option_pos;	
	s = strcat(ftos(system_res_x), " x ");
	s = strcat(s, ftos(system_res_y));
	option_pos_x += option_sliderspacing + (option_slidersize_x - strlen(s)*body_fontsize_x)*0.5 - body_textbordersize_x;
	Menu_AlignedText(s, ALIGN_LEFT, false);
	option_pos = pos;	
	option_pos_y += body_fontsize_y+2;
	
	SliderRules = SliderRules_Resolution;
	Menu_Slider_NoReadout_Text("Resolution", system_res_current, "", 0, system_res_total-1, system_res_total);
	SliderRules = SUB_Null;
	
	option_size_selectionbox = option_size;
	option_size_selectionbox_x = option_sliderspacing + option_checkbox_imgsize_x;
	
	Menu_Option_Text("Fullscreen", ToggleFullscreen);
	option_pos = GetLastLinePos();
	DrawElement_CheckBox(option_pos, option_sliderspacing, system_fullscreen);
	BR();
	
	Menu_Option_Text("V-Sync", ToggleVSync);
	option_pos = GetLastLinePos();
	DrawElement_CheckBox(option_pos, option_sliderspacing, system_vsync);	
	BR();
	
	option_size_x = GetDistToEdgeOfBody();
	SliderRules = SliderRules_Antialiasing;
	Menu_Slider_Text("Antialiasing", system_antialiasing, "", 1, 4, 4, 1);	
	SliderRules = SUB_Null;
	
	SliderRules = SliderRules_Anisotropy;
	Menu_Slider_Text("Anisotropic Filter", system_anisotropy, "", 1, 8, 8, 1);	
	SliderRules = SUB_Null;
	
	Menu_Slider_Text("Gamma", 0, "v_gamma", 0, 5, 59, 3);	
	
	SliderRules = SliderRules_TextureQuality;
	Menu_Slider_Text("Texture Quality", system_texturequality, "", 1, 4, 4, 4);
	SliderRules = SUB_Null;
	
	option_size = option_size_old;
	option_size_selectionbox = option_size;
	option_size_selectionbox_x = option_sliderspacing + option_checkbox_imgsize_x;	
	
	Menu_Option_Text("Relief Mapping", ToggleReliefMapping);
	option_pos = GetLastLinePos();
	DrawElement_CheckBox(option_pos, option_sliderspacing, cvar("r_glsl_offsetmapping_reliefmapping"));	
	BR();	
	
	option_size_x = GetDistToEdgeOfBody();
	option_size_selectionbox = '0 0 0';
		
	Menu_Slider_Text("Particles Quality", 0, "cl_particles_quality", 0, 4, 5, 1);	
	
	option_size = option_size_old;
	option_size_selectionbox = option_size;
	option_size_selectionbox_x = option_sliderspacing + option_checkbox_imgsize_x;
	
	Menu_Option_Text("Show FPS", ToggleShowFPS);
	option_pos = GetLastLinePos();
	DrawElement_CheckBox(option_pos, option_sliderspacing, cvar("showfps"));	
	BR();
	
	option_size_selectionbox = '0 0 0';
	
	op_up = option_current;
	op_down = 1;

	BeginBottomButtons(2, 1);
	DrawElement_BottomButton("Apply", ApplyVideoSettings, op_up, op_down, op_up+2, op_up+2, MBT_BASIC);
	DrawElement_BottomButton("Reset", ResetVideoSettingsToDefault, op_up, op_down, op_up+1, op_up+1, MBT_BASIC);
	EndBottomButtons();
	
	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);
	
	Menu_End();
}

void Call_Video() =
{
	options_menu = OPTIONS_VIDEO;
	
	SetSystemValues();
	SetSystemResCurrentValue(true);
		
	SetDrawFunc(active_menu, Draw_Video, true);
	
	currentmenu.CloseMenuFunc = CloseOptions;
}