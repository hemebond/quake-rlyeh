void ResetAudioToDefault() =
{
	cvar_set("volume", "0.7");
	cvar_set("bgmvolume", "0.4");
	cvar_set("ambient_level", "0.3");
	cvar_set("snd_channels", "2");
	cvar_set("snd_spatialization_control", "0");
}

void ToggleHeadphones() =	{		cvar_set("snd_spatialization_control", ftos(!cvar("snd_spatialization_control")));		}

void Draw_Audio() =
{
	local vector option_size_old;

	Menu_Start_Options(__FUNC__);
	
	DrawElement_OptionsFrame();
	
	option_size						= '200 20 0';
	option_sliderspacing		= option_size_x + 10;
	option_slidersize_x			= active_menu.menusize_x - border_size_x*2 - body_margin_x*2 - option_sliderspacing;
	
	option_size_old = option_size;
	
	option_size_x = GetDistToEdgeOfBody();
	
	Menu_Slider_Text("Effects", 0, "volume", 0, 1, 101, 4);
	
	Menu_Slider_Text("Music", 0, "bgmvolume", 0, 1, 101, 4);	

	Menu_Slider_Text("Ambient", 0, "ambient_level", 0, 1, 101, 4);		
	
	Menu_Slider_Text("Channels", 0, "snd_channels", 1, 8, 8, 1);	
	
	option_size_selectionbox = option_size;
	option_size_selectionbox_x = option_sliderspacing + option_checkbox_imgsize_x;
	
	Menu_Option_Text("Headphones", ToggleHeadphones);
	option_pos = GetLastLinePos();
	DrawElement_CheckBox(option_pos, option_sliderspacing, cvar("snd_spatialization_control"));	
	BR();	
	
	option_size_selectionbox = '0 0 0';
	
	BeginBottomButtons(1, 1);
	DrawElement_BottomButton("Reset", ResetAudioToDefault, 0, 0, 0, 0, MBT_BASIC);
	EndBottomButtons();	
	
	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);
	
	Menu_End();
}

void Call_Audio() =
{
	options_menu = OPTIONS_AUDIO;
	SetDrawFunc(active_menu, Draw_Audio, true);
	currentmenu.CloseMenuFunc = CloseOptions;
}