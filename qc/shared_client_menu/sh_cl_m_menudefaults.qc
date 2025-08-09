void Menu_Defaults() =
{
	local vector imgsize;

	menu_appearance				= HIDE_BRIGHTNESS | HIDE_ALPHA;
	menu_background				= "";
	menu_hidebrightness			= 0;
	menu_hidealpha				= 0;
	menu_image_mousecursor		= "gfx/menu/cursor.tga";
	
	border_size					= '0 0 0'*(vid_size_y/imageresheight);
	border_drawsize			= '0 0 0'*(vid_size_y/imageresheight);
	border_ofs					= '0 0 0'*(vid_size_y/imageresheight);
	border_top_left_drawsize			= '0 0 0'*(vid_size_y/imageresheight);
	border_top_right_drawsize			= '0 0 0'*(vid_size_y/imageresheight);
	border_bottom_left_drawsize		= '0 0 0'*(vid_size_y/imageresheight);
	border_bottom_right_drawsize	= '0 0 0'*(vid_size_y/imageresheight);
	border_top_left_ofs			= '0 0 0'*(vid_size_y/imageresheight);
	border_top_right_ofs		= '0 0 0'*(vid_size_y/imageresheight);
	border_bottom_left_ofs	= '0 0 0'*(vid_size_y/imageresheight);
	border_bottom_right_ofs	= '0 0 0'*(vid_size_y/imageresheight);
	border_appearance			= 0;//IMAGE;// | BACKGROUND;// | IMAGE_STRETCH;// | TITLE_FOOTER;
	border_image_topleft		= "";
	border_image_topright		= "";
	border_image_bottomleft		= "";
	border_image_bottomright	= "";
	border_image_top			= "";
	border_image_bottom			= "";
//	border_size = drawgetimagesize(border_image_topleft);
	
	// use the following if TITLE_FOOTER is not used
		border_image_left				= "";
		border_image_right				= "";
	
	// use the following if TITLE_FOOTER is used
		border_image_titleleft			= "";
		border_image_titleright			= "";
		border_image_titlefooterleft	= "";
		border_image_titlefooterright	= "";
		border_image_titlefooter		= "";
		border_image_bodyleft			= "";
		border_image_bodyright			= "";
		
	border_imagecolor			= '1 1 1';
	border_bgcolor				= '0.2 0.1 0.1';
	border_imagealpha			= 1;
	border_bgalpha				= 0.5;
	border_imageflags			= 0;//DRAWFLAG_ADDITIVE;
	border_bgflags				= DRAWFLAG_NORMAL;
	
	title_appearance			= 0;//BACKGROUND;// | IMAGE_STRETCH;
	title_image					= "";	
	title_image_left			= "";
	title_image_right			= "";
	title_image_offset		= '0 -0 0'*(vid_size_y/imageresheight);
	title_image_size			= '0 0 0'*(vid_size_y/imageresheight);
	title_size						= '0 45 0';
	title_bgspread				= '0 0 0';
	title_font					= FONT_MENU;
	title_textalignment			= '0 0 0';	// Range is -1 to 1, positive is up & right, negative is down & left, 0 is center.
	title_textbordersize		= '4 4 0';
	title_fontsize				= '24 24 0';	
	title_fontcolor				= '0.6 0 0';//'0.9 0.8 0.8';
	title_imagecolor			= '1 1 1';
	title_bgcolor				= '0.1 0 0';	
	title_fontalpha				= 1;
	title_imagealpha			= 1;
	title_bgalpha				= 1;
	title_fontflags				= DRAWFLAG_ADDITIVE;
	title_imageflags			= DRAWFLAG_NORMAL;
	title_bgflags				= DRAWFLAG_NORMAL;
	
	body_appearance				= BACKGROUND;//IMAGE;
	body_bgimage				= "";	
	body_bgspread				= '0 0 0';
	body_margin					= '12 12 0';
	body_alignment				= '0 0 0';	// affects buttons and images
	body_font					= FONT_MENU;
	body_textalignment			= '0 0 0';
	body_textbordersize			= '4 4 0';
	body_fontsize				= '8 8 0';
	body_fontcolor				= '0.7 0.7 0.7';
	body_imagecolor				= '1 1 1';
	body_imagebgcolor			= '0.2 0.2 0.2';
	body_bgcolor				= '0.1 0 0';	
	body_bgimagecolor			= '1 1 1';		
	body_fontalpha				= 1;
	body_imagealpha				= 1;
	body_imagebgalpha			= 1;
	body_bgalpha				= 0.8;
	body_bgimagealpha			= 1;	
	body_fontflags				= DRAWFLAG_ADDITIVE;
	body_imageflags				= DRAWFLAG_NORMAL;
	body_imagebgflags			= DRAWFLAG_NORMAL;
	body_bgflags				= DRAWFLAG_NORMAL;	
	body_bgimageflags			= DRAWFLAG_NORMAL;	
	
	option_appearance			= 0;//BACKGROUND_HIGHLIGHTONLY;//BACKGROUND;// | IMAGE_STRETCH;	// add LIST_HORIZONTAL
	option_image				= "";//"gfx/menu/rm_button_mid_hl.tga";		
	option_image_left			= "";//"gfx/menu/rm_button_left_hl.tga";
	option_image_right			= "";//"gfx/menu/rm_button_right_hl.tga";	
	option_image_highlight		= "";//"gfx/menu/rm_button_mid_hl.tga";
	option_image_left_highlight	= "";//"gfx/menu/rm_button_left_hl.tga";
	option_image_right_highlight = "";//"gfx/menu/rm_button_right_hl.tga";	
	option_image_selected		= "";
	option_image_selected_offset = '0 0 0';	
	option_size					= '100 20 0';
	option_size_selectionbox	= '0 0 0';
	option_spacing				= 0;	
	option_infospacing			= 150;
	
	option_font					= FONT_MENU;
	option_textalignment		= '0 0 0';	// Range is -1 to 1, positive is up & right, negative is down & left, 0 is center.
	option_textbordersize		= '4 4 0';
	option_fontsize				= '12 12 0';		
	option_fontcolor			= '0.81 0.44 0';//'0.41 0.24 0';//'0.7 0.3 0.3';
	option_imagecolor			= '1 1 1';
	option_bgcolor				= '0.1 0 0';//'0.1 0.1 0.2';
	option_fontcolor_highlight	= '1 1 1';
	option_imagecolor_highlight	= '1 1 1';
	option_bgcolor_highlight	= '0.3 0 0';//'0.1.5 0.1.5 0.4';
	option_fontalpha			= 1;
	option_imagealpha			= 1;
	option_imagealpha_highlight	= 1;
	option_bgalpha				= 0.5;
	option_fontflags			= DRAWFLAG_NORMAL;
	option_imageflags			= DRAWFLAG_NORMAL;
	option_bgflags				= DRAWFLAG_NORMAL;	

	option_sliderimage				= "";
	option_sliderimage_left		= "";
	option_sliderimage_right	= "";
	option_sliderhandleimage	= "";
	option_slidersize					= '229 2 0'*(vid_size_y/imageresheight);
	option_slidersize_left			= '0 0 0'*(vid_size_y/imageresheight);
	option_slidersize_right		= '0 0 0'*(vid_size_y/imageresheight);
	option_sliderhandlesize		= '12 24 0'*(vid_size_y/imageresheight);
	option_sliderspacing		= 188;
	option_sliderinfospacing	= 350;
	option_slideralpha			= 1;
	option_slideralpha_highlight = 1;
	option_sliderhandlealpha	= 1;
	option_sliderhandlealpha_highlight = 1;
	option_slider_alignment		= '0 0 0';
	option_slidercolor_highlight =	'0.4 0 0';
	option_sliderhandlecolor_highlight = '1 0 0';
	option_slider_fontsize		= '8 8 0';
	option_slidercolor			= '0.2 0 0';
	option_sliderhandlecolor	= '0.5 0 0';
	
	option_checkbox_imgname = "";
	option_check_imgname = "";
	option_checkbox_imgsize = '24 24 0 '*(vid_size_y/imageresheight);
	option_check_imgsize = '12 12 0 '*(vid_size_y/imageresheight);	
	option_checkbox_ofs		= '0 0 0'*(vid_size_y/imageresheight);
	option_checkboxcolor				= '0.2 0 0';
	option_checkboxcolor_highlight = '0.4 0 0';
	option_checkcolor			= '0.5 0 0';
	option_checkcolor_highlight	= '1 0 0';
		
	scrollbar_toparrowimage					= "gfx/menu/scrollbar_up.tga";
	scrollbar_toparrowimage_active			= "gfx/menu/scrollbar_up.tga";
	scrollbar_bottomarrowimage				= "gfx/menu/scrollbar_down.tga";
	scrollbar_bottomarrowimage_active	= "gfx/menu/scrollbar_down.tga";
	scrollbar_image									= "gfx/menu/scrollbar_bg.tga";
	scrollbar_image_top							= "";
	scrollbar_image_bottom						= "";	
	scrollbar_handleimage						= "";
	scrollbar_handleimage_top					= "";
	scrollbar_handleimage_bottom			= "";
	
	scrollbar_imagesize_top						= '0 0 0'*(vid_size_y/imageresheight);
	scrollbar_imagesize_bottom				= '0 0 0'*(vid_size_y/imageresheight);		
	scrollbar_toparrowimagesize				= '24 24 0'*(vid_size_y/imageresheight);
	scrollbar_bottomarrowimagesize		= '24 24 0'*(vid_size_y/imageresheight);
	scrollbar_imagewidth							= 24*(vid_size_y/imageresheight);
	
	scrollbar_size_top								= '0 0 0'*(vid_size_y/imageresheight);
	scrollbar_size_bottom							= '0 0 0'*(vid_size_y/imageresheight);
	scrollbar_toparrowsize						= '24 24 0'*(vid_size_y/imageresheight);
	scrollbar_bottomarrowsize					= '24 24 0'*(vid_size_y/imageresheight);	
	scrollbar_width									= 24*(vid_size_y/imageresheight);
	
	scrollbar_top_ofs									= '0 0 0'*(vid_size_y/imageresheight);
	scrollbar_bottom_ofs							= '0 0 0'*(vid_size_y/imageresheight);
	scrollbar_width_ofs								= 0*(vid_size_y/imageresheight);
	scrollbar_toparrow_ofs						= '0 0 0'*(vid_size_y/imageresheight);
	scrollbar_bottomarrow_ofs					= '0 0 0'*(vid_size_y/imageresheight);
	
	scrollbar_handlewidth							= 20*(vid_size_y/imageresheight);
	scrollbar_handlesize_top					= '0 0 0'*(vid_size_y/imageresheight);
	scrollbar_handlesize_bottom				= '0 0 0'*(vid_size_y/imageresheight);
	scrollbar_handlewidth_ofs					= 2*(vid_size_y/imageresheight);
	
	scrollbar_arrowcolor		= '0.4 0 0';
	scrollbar_arrowcolor_highlight = '0.6 0 0';
	scrollbar_barcolor			= '0.4 0 0';
	scrollbar_handlecolor		= '0.2 0 0';
	scrollbar_handlecolor_highlight	= '0.6 0 0';
		
	bottombutton_ofs			= '0 0 0';	
	
	input_font					= FONT_DEFAULT;
	input_fontsize				= '12 12 0';	
	input_fontcolor				= '0.61 0.44 0';
	incrementcontrol_fontsize	= '8 8 0';
}

void Menu_Start_Default(string title, vector pos, vector bsize, string filename) =
{
	Menu_Defaults();
	Menu_Start(title, pos, bsize, filename);
}

void Menu_Start_Main(string filename) =
{
	Menu_Defaults();
	
	border_appearance		= 0;
	body_bgimage			= "";
	body_fontsize				= '14 14 0';
	title_size						= '0 80 0';
	title_fontsize				= '40 40 0';	
	option_fontsize			= '18 18 0';
	option_size					= '0 46 0'*(vid_size_y/imageresheight);
//	option_size_selectionbox	= '394 68 0'*(vid_size_y/imageresheight);
	option_spacing			= 0;
		
	Menu_Start("R'lyeh City", POS_AUTO, '500 0 0', filename);
}

/*void Menu_Start_ExitConfirmation(string filename) =
{
	Menu_Defaults();
	
//	title_image					= "gfx/menu/header_exit.tga";
//	option_appearance		= IMAGE;
//	option_size					= '158 83 0'*(vid_size_y/imageresheight);
		
	Menu_Start("Exit?", POS_AUTO, '500 130 0', filename);
}*/

void Menu_Start_Confirmation(string title, string filename) =
{
	Menu_Defaults();
	
//	title_size						= '0 30 0';
//	title_image					= "";
//	option_appearance		= IMAGE;
	option_fontsize			= '18 18 0';
	option_size					= '0 46 0'*(vid_size_y/imageresheight);
//	option_size					= '158 83 0'*(vid_size_y/imageresheight);
		
	Menu_Start(title, POS_AUTO, '350 0 0', filename);
}

void OptionsMenu_Defaults() =
{
//	title_size								= '0 10 0';
	body_alignment					= '-1 0 0';
//	body_margin						= '12 12 0';
	body_textalignment			= '-1 0 0';	
//	option_appearance				= IMAGE;
	option_textalignment			= '-1 0 0';
	option_size 							= '100 20 0';
//	option_size							= '233 86 0'*(vid_size_y/imageresheight);
//	option_size_selectionbox	= '233 68 0'*(vid_size_y/imageresheight);
}

void Menu_Start_Options(string filename) =
{
	local vector msize;

	Menu_Defaults();
	OptionsMenu_Defaults();
	
	msize_x = 435;
	msize_y = 336 + title_size_y;
	
	Menu_Start("Options", POS_AUTO, msize, filename);
}

/*void Menu_Start_Video(string filename) =
{
	Menu_Defaults();
	OptionsMenu_Defaults();
	
//	title_image					= "gfx/menu/header_video_options.tga";

	Menu_Start_Options("Video", filename);
}

void Menu_Start_Audio(string filename) =
{
	Menu_Defaults();
	OptionsMenu_Defaults();
	
//	title_image					= "gfx/menu/header_audio_options.tga";

	Menu_Start_Options("Audio", filename);
}

void Menu_Start_Controls(string filename) =
{
	Menu_Defaults();
	OptionsMenu_Defaults();
	
//	title_image					= "gfx/menu/header_controls_options.tga";

	Menu_Start_Options("Controls", filename);
}*/

void Menu_Start_WorldSettings(string title, string filename) =
{
	Menu_Defaults();
		
//	title_image					= "gfx/menu/header_game_hosting_setup.tga";
//	title_size								= '0 0 0';
//	body_margin						= '24 60 0';
	body_fontsize						= '12 12 0';
	option_textalignment			= '-1 0 0';
	option_fontsize					= '12 12 0';		
		
	option_size						= '0 20 0';
	option_spacing				= 0;		
		
	Menu_Start(title, POS_AUTO, '400 0 0', filename);
}

void Menu_Start_CharacterSetup(string title, string filename) =
{
	Menu_Defaults();
		
//	title_image					= "gfx/menu/header_character_setup.tga";
//	title_size								= '0 0 0';
//	body_margin						= '24 60 0';
	body_fontsize						= '8 8 0';
	option_textalignment			= '-1 0 0';
	option_fontsize					= '10 10 0';		
		
	option_size						= '0 20 0';
	option_spacing				= 0;		
		
	Menu_Start(title, POS_AUTO, '400 0 0', filename);
}

void MultiPlayerMenu_Defaults() =
{
	Menu_Defaults();
//	title_size								= '0 0 0';
	body_alignment					= '-1 0 0';
//	body_margin						= '24 60 0';
	body_textalignment			= '-1 0 0';	
//	option_appearance				= IMAGE;
	option_textalignment			= '-1 0 0';
//	option_size							= '302 83 0'*(vid_size_y/imageresheight);
//	option_size_selectionbox	= '302 68 0'*(vid_size_y/imageresheight);
}

void Menu_Start_MultiPlayer(string filename) =
{
	MultiPlayerMenu_Defaults();
	Menu_Start("Multiplayer", POS_AUTO, '400 440 0', filename);
}

/*void Menu_Start_MultiPlayerJoin(string filename) =
{
	MultiPlayerMenu_Defaults();
	
//	title_image					= "gfx/menu/header_blank.tga";

	Menu_Start_MultiPlayer("Join", filename);
}

void Menu_Start_MultiPlayerHost(string filename) =
{
	MultiPlayerMenu_Defaults();
	
//	title_image					= "gfx/menu/header_game_hosting_setup.tga";

	Menu_Start_MultiPlayer("Host", filename);
}*/

void Menu_Start_Credits(string filename) =
{
	Menu_Defaults();
//	title_image					= "gfx/menu/header_credits.tga";
	body_fontsize = '12 12 0';
//	option_size = '0 9 0';
	
	Menu_Start("Credits", POS_AUTO, '600 0 0', filename);
}

void  Menu_Slots_Defaults() =
{	
	menu_appearance						= 0;

	border_size					= '1 1 0';
	border_appearance			= BACKGROUND;
	border_image_topleft		= "";
	border_image_topright		= "";
	border_image_bottomleft		= "";
	border_image_bottomright	= "";
	border_image_top			= "";
	border_image_bottom			= "";
	
	// use the following if TITLE_FOOTER is not used
		border_image_left				= "";
		border_image_right				= "";
	
	// use the following if TITLE_FOOTER is used
		border_image_titleleft			= "";
		border_image_titleright			= "";
		border_image_titlefooterleft	= "";
		border_image_titlefooterright	= "";
		border_image_titlefooter		= "";
		border_image_bodyleft			= "";
		border_image_bodyright			= "";
		
	border_bgcolor				= '0.2 0.1 0.1';
	border_bgalpha				= 0.5;
	border_bgflags				= DRAWFLAG_NORMAL;	
	
	title_appearance			= BACKGROUND;
	title_image					= "";		
	title_image_left			= "";
	title_image_right			= "";
	title_image_offset		= '0 0 0';
	title_size						= '0 9 0';
	title_fontsize				= '8 8 0';		
	title_textalignment		= '0 -1 0';
	title_textbordersize		= '0 0 0';
	title_fontcolor				= '1 1 1';
	title_bgcolor				= '0.1 0 0';	
	title_fontalpha				= 1;
	title_bgalpha				= 0.8;
	title_fontflags				= DRAWFLAG_ADDITIVE;
	title_bgflags					= DRAWFLAG_NORMAL;
	
	body_alignment 				= '-1 0 0';
	body_margin					= '2 2 0';
	
	option_appearance						= BACKGROUND | IMAGE | IMAGE_STRETCH;
//	option_bgcolor 							= '0.2 0 0';
//	option_bgalpha							= 0.5;
	option_textalignment					= '1 -1 0';	// Range is -1 to 1, positive is up & right, negative is down & left, 0 is center.
	option_textbordersize					= '1 1 0';
	option_fontsize							= '7 7 0';		
	option_fontcolor							= '1 1 1';
	option_fontcolor_highlight			= '1 1 1';
	option_imagealpha						= 1;
	option_imagealpha_highlight		= 1;
	option_imagecolor						= '1 1 1';
	option_imagecolor_highlight		= '1 0.5 0.5';	
}

void Menu_Start_Container(string title, vector pos, vector bsize, string filename) =
{
	Menu_Defaults();
	Menu_Slots_Defaults();
	Menu_Start(title, pos, bsize, filename);
}

void Menu_Start_Inventory(string title, vector pos, vector bsize, string filename) =
{
	Menu_Defaults();
	active_menu.menu_style				= STYLE_PARENT;
	Menu_Slots_Defaults();
	Menu_Start(title, pos, bsize, filename);
}

void Menu_Start_QuickBar(string title, vector pos, vector bsize, string filename) =
{
	Menu_Defaults();
	active_menu.menu_style				= STYLE_TOOLBAR;
	Menu_Slots_Defaults();
	Menu_Start(title, pos, bsize, filename);
}

void Menu_Start_SpellCreation(string filename) =
{
	Menu_Defaults();
		
//	title_image					= "gfx/menu/header_game_hosting_setup.tga";
	title_size								= '0 20 0';
	
	body_margin						= '24 60 0';
//	body_fontsize						= '8 8 0';
//	option_textalignment			= '-1 0 0';
	option_fontsize					= '8 8 0';		
		
//	option_size						= '0 20 0';
//	option_spacing				= 0;		
		
	body_textalignment = '-1 0 0';
	body_alignment		= '-1 0 0';
	
//	option_appearance	= BACKGROUND;
	option_textalignment = '0 0 0';	
		
	Menu_Start("Spell Creation", POS_AUTO, '600 440 0', filename);
}

/*void SetOptionImages_AltSettings_1() =
{
	option_image				= "gfx/menu/rm_field_mid_hl.tga";		
	option_image_left			= "gfx/menu/rm_field_left_hl.tga";
	option_image_right			= "gfx/menu/rm_field_right_hl.tga";	
	option_image_highlight		= "gfx/menu/rm_field_mid_hl.tga";
	option_image_left_highlight	= "gfx/menu/rm_field_left_hl.tga";
	option_image_right_highlight = "gfx/menu/rm_field_right_hl.tga";	
}

void SetOptionImages_Settings_Default() =
{
	option_image				= "gfx/menu/rm_button_mid_hl.tga";		
	option_image_left			= "gfx/menu/rm_button_left_hl.tga";
	option_image_right			= "gfx/menu/rm_button_right_hl.tga";	
	option_image_highlight		= "gfx/menu/rm_button_mid_hl.tga";
	option_image_left_highlight	= "gfx/menu/rm_button_left_hl.tga";
	option_image_right_highlight = "gfx/menu/rm_button_right_hl.tga";	
}*/