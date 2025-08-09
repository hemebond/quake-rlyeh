void DrawElement_OptionsOption(float optionsmenunum, string text, void() func) =
{
	local vector old_option_fontcolor;

	old_option_fontcolor = option_fontcolor;
	
	if(options_menu == optionsmenunum)
	{
		func = SUB_Null;
	//	text = strcat("[", text, "]");
	//	inactiveimage = activeimage;
		option_fontcolor = '1 0 0';
	}
//	else
//		text = strcat(" ", text, " ");
	
	Menu_Option_Text(text, func);
	
	option_fontcolor = old_option_fontcolor;
}

void DrawElement_OptionsFrame() =
{
	vector startpos, option_pos_start, pos, picsize_top, picsize_mid, picsize_bottom, old_option_fontcolor;

	option_pos_start = option_pos;
	
	old_option_fontcolor = option_fontcolor;
	option_fontcolor = '0.5 0.5 0.5';
	option_fontsize = '14 14 0';
	
	option_size_x = 10*option_fontsize_x;
	DrawElement_OptionsOption(OPTIONS_CONTROLS, "Controls", Call_Controls);
	option_pos = GetLastLinePos();
	option_pos_x += option_size_x;
	option_size_x = 7*option_fontsize_x;
	DrawElement_OptionsOption(OPTIONS_VIDEO, "Video", Call_Video);
	option_pos = GetLastLinePos();
	option_pos_x += option_size_x;
	option_size_x = 7*option_fontsize_x;
	DrawElement_OptionsOption(OPTIONS_AUDIO, "Audio", Call_Audio);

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

void CloseOptions() =
{
	options_menu = false;
}

void Call_Options() =
{
	Call_Controls();
}