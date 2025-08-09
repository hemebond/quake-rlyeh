/////////////////////////////////////////////////////////
// sys constants
///////////////////////////
// key constants

string	char_name;
string	char_filename;
string	world_name;
string	world_filename;

float	time_local;

float imageresheight = 1080;

float	unlocked_fpscamera;

float	BUTTONSTATE_NORMAL	= 1;
float	BUTTONSTATE_SHIFT	= 2;
float	BUTTONSTATE_CTRL	= 4;
float	BUTTONSTATE_ALT		= 8;

// sounds

float menubuttontype;
float MBT_BASIC		= 0;
float MBT_CONFIRM	= 1;
float MBT_CANCEL	= 2;
float MBT_BACK		= 3;
float MBT_QUIT		= 4;

float SOUND_MOUSEOVERCLICK	= 0;
//float SOUND_SCROLLBARCLICK	= 1;
float SOUND_BASICCLICK		= 2;
float SOUND_CONFIRMCLICK	= 3;
float SOUND_CANCELCLICK		= 4;
float SOUND_BACKCLICK		= 5;
float SOUND_QUITCLICK		= 6;
float SOUND_TYPECLICK		= 7;

float drawfont; // set this to one of the following for draw text routines to work with another font
float FONT_DEFAULT		= 0;
float FONT_CONSOLE		= 1;
float FONT_SBAR			= 2;
float FONT_NOTIFY		= 3;
float FONT_CHAT			= 4;
float FONT_CENTERPRINT	= 5;
float FONT_INFOBAR		= 6;
float FONT_MENU			= 7;
float FONT_USER0		= 8; // add to this the index, like FONT_USER+3 = user3. At least 8 of them are supported.
float FONT_USER1		= 9;
float FONT_USER2		= 10;
float FONT_USER3		= 11;

float findfont(string s) = #356; // find font by fontname and return it's index
float loadfont(string fontname, string fontmaps, string sizes, float slot, float fix_scale, float fix_voffset) = #357; 
// loads font immediately so stringwidth() function can be used just after builtin call
// returns a font slotnum (which is used to set drawfont to)
// first 3 parms are identical to "loadfont" console command ones
// slot could be one of FONT_ constants or result of findfont() or -1 to not use it
// if slot is given, font will be loaded to this slotnum and fontname become new title for it
// this way you can rename user* fonts to something more usable
// fix_* parms let you fix badly made fonts by applying some transformations to them
// fix_scale : per-character center-oriented scale (doesn't change line height at all)
// fix_voffset : vertical offset for each character, it's a multiplier to character height


void Font_Init(float LANGUAGE);


float TEXT_TITLE		= 0;
float TEXT_BODY			= 1;
float TEXT_OPTION		= 2;
float TEXT_INPUT		= 3;

entity	pulldownmenu;

.float	buf_contents;
.float	buf_translation;
.float	buf_list;
.float	buf_items;
.float	buf_textblock[5];
.float	buf_display;
//.float	hasinputbuffer;

.float	menu_style;
float	STYLE_NONE					= 0;
float	STYLE_SELECTABLE			= 1;
float	STYLE_PRIORITY				= 2;
float	STYLE_CAMERA				= 4;
float	STYLE_PERSPECTIVE			= 8;
float	STYLE_TOOLBAR				= 16;
float	STYLE_STARTFROM_BOTTOMLEFT	= 32;
float	STYLE_PERMENANT				= 64;
float	STYLE_NODIM					= 128;
float	STYLE_SLOWOPEN				= 256;
float	STYLE_FASTCLOSE				= 512;
float	STYLE_PARENT						= 1024;

float	BTTNPRESS_FORWARD;
float	BTTNPRESS_BACK;
float	BTTNPRESS_LEFT;
float	BTTNPRESS_RIGHT;
float	BTTNPRESS_UP;
float	BTTNPRESS_DOWN;

float	activatebuttononmousedown;
float	numericalincrementhasmin;
float	numericalincrementhasmax;
float	numericalincrementmin;
float	numericalincrementmax;
float	keyrepeating;
float	input_incrementsize;

.vector	view_ofs;	

// appearance flags to be used with menu_appearance, border_appaerance, title_appearance, body_appearance, and option_appearance, not all flags can be used in each area

float	BACKGROUND					= 1;	// specifies that the background will be filled with color												(all but menu) 
float	IMAGE_STRETCH				= 2;	// specifies that any images used will be stretched to fit the area instead of tiled								(all but menu)
float	IMAGE						= 4;	// specifies that an image will be drawn 						(only border needs to check this but images can be used in all areas)
float	TITLE_FOOTER				= 8;	// specifies that a border will be drawn between the title and the body										(border only)
float	BACKGROUND_HIGHLIGHTONLY	= 16;	// specifies that the option background will be filled with color, but only when highlighted							(options only)
float	LIST_HORIZONTAL				= 32;	// specifies that the option list will be formatted horizontally and the menu will also stretch horizontally instead of vertically		(options only)
float	SIZE_MANUAL					= 64;	// specifies that the menu height is not set automatcally (or width in the case that the menu is horizontal) 				(menu only)
float	HIDE_BRIGHTNESS				= 128;	// multiplies all menu colors by menu_hidebrightness when menu is not in focus									(menu only)
float	HIDE_ALPHA					= 256;	// multiplies all menu alpha by menu_hidealpha when menu is not in focus									(menu only)
float	IMAGE_FULLMENU				= 512;	// specifies that title image will cover the whole menu

vector	POS_AUTO			= '-1 -1 0';	// use as a menu position to have the menu automatically set in the top center half of the screen
vector	POS_MAIN_TR			= '320 31 0';	// top right corner of main menu
vector	POS_MAIN_CR			= '225 125 0';
vector	POS_CENTER_RIGHT	= '-3 -1 0';
vector	POS_TOP_RIGHT		= '-3 -2 0';

vector SIZE_AUTO		= '-1 -1 0';
vector SIZE_DEFAULT		= '-2 -2 0';
vector SIZE_FITWIDTH	= '-3 -3 0';

vector SIZE_MAIN_RIGHTPANE;
vector SIZE_MAIN_RIGHTPANE_BOTTOMLESS;
vector		WINDOWSIZE_RIGHTPANE			= '424 0 0';

float		ALIGN_TOP 				= 1;
float		ALIGN_BOTTOM 			= 2;
float		ALIGN_SENDTOBOTTOM		= 3;
float		ALIGN_RIGHT				= 4;
float		ALIGN_LEFT				= 5;
float		ALIGN_TOPLEFT			= 6;

//vector SIZE_MAIN_RIGHTPANE;

.string	m_filename;
float	menu_initializing;
float	menu_closing;
float	menu_appearance;
string	menu_background;
float	menu_drawMOTD;
.float	m_appearance;
float	menu_hidebrightness;
float	menu_hidealpha;
.float	m_hidealpha;
.float	menu_drawaftertime;
string	menu_image_mousecursor;

.float allowplayermovement;
float	newmenu_allowplayermovement;

vector	border_size;
vector	border_drawsize;
vector	border_ofs;
vector	border_top_left_drawsize;
vector	border_top_right_drawsize;
vector	border_bottom_left_drawsize;
vector	border_bottom_right_drawsize;
vector	border_top_left_ofs;
vector	border_top_right_ofs;
vector	border_bottom_left_ofs;
vector	border_bottom_right_ofs;
float	border_appearance;
string	border_image_topleft;
string	border_image_topright;
string	border_image_bottomleft;
string	border_image_bottomright;
string	border_image_top;
string	border_image_bottom;
string	border_image_left;
string	border_image_right;
string	border_image_titleleft;
string	border_image_titleright;
string	border_image_titlefooterleft;
string	border_image_titlefooterright;
string	border_image_titlefooter;
string	border_image_bodyleft;
string	border_image_bodyright;
vector	border_imagecolor;
vector	border_bgcolor;
float	border_imagealpha;
float	border_bgalpha;
float	border_imageflags;
float	border_bgflags;	
	
float	title_appearance;
string	title_image;		
string	title_image_left;
string	title_image_right;
vector	title_image_offset;
vector	title_image_size;
vector	title_size;
vector	title_bgspread;
float	title_font;
vector	title_textalignment;
vector	title_textbordersize;
vector	title_fontsize;	
vector	title_fontcolor;
vector	title_imagecolor;
vector	title_bgcolor;	
float	title_fontalpha;
float	title_imagealpha;
float	title_bgalpha;
float	title_fontflags;
float	title_imageflags;
float	title_bgflags;
	
float	body_appearance;
string	body_bgimage;	
vector	body_bgspread;
vector	body_margin;
vector	body_alignment;
float	body_font;
vector	body_textalignment;
vector	body_textbordersize;
vector	body_fontsize;
vector	body_fontcolor;
vector	body_imagecolor;
vector	body_imagebgcolor;
vector	body_bgcolor;	
vector	body_bgimagecolor;
float	body_fontalpha;
float	body_imagealpha;
float	body_imagebgalpha;
float	body_bgalpha;
float	body_bgimagealpha;
float	body_fontflags;
float	body_imageflags;
float	body_imagebgflags;
float	body_bgflags;	
float	body_bgimageflags;

float	body_alignment_horizontal_old;
vector	body_fontsize_old;
vector	body_fontcolor_old;
vector	body_textalignment_old;
vector	body_textbordersize_old;
float	body_imagealpha_old;

vector	option_pos;
	
float	option_appearance;
string	option_image;		
string	option_image_left;
string	option_image_right;
string	option_image_highlight;
string	option_image_left_highlight;
string	option_image_right_highlight;
string	option_image_selected;
vector	option_image_selected_offset;
vector	option_size;
vector	option_size_selectionbox;
float	option_spacing;	
float	option_infospacing;
string	option_sliderimage;
string	option_sliderimage_left;
string	option_sliderimage_right;
string	option_sliderhandleimage;
float	option_sliderspacing;
float	option_sliderinfospacing;
float	option_font;
vector	option_textalignment;
vector	option_textbordersize;
vector	option_fontsize;	
vector	option_fontcolor;
vector	option_slider_fontsize;
vector	option_imagecolor;
vector	option_slidercolor;
vector	option_sliderhandlecolor;
vector	option_bgcolor;
vector	option_checkcolor;
vector	option_checkboxcolor;
vector	option_fontcolor_highlight;
vector	option_imagecolor_highlight;
vector	option_slidercolor_highlight;
vector	option_sliderhandlecolor_highlight;
vector	option_bgcolor_highlight;
vector	option_checkcolor_highlight;
vector	option_checkboxcolor_highlight;
float	option_fontalpha;
float	option_imagealpha;
float	option_imagealpha_highlight;
float	option_slideralpha;
float	option_slideralpha_highlight;
float	option_sliderhandlealpha;
float	option_sliderhandlealpha_highlight;
vector	option_slider_alignment;
vector	option_slidersize;
vector	option_slidersize_left;
vector	option_slidersize_right;
vector	option_sliderhandlesize;
float	option_bgalpha;
float	option_fontflags;
float	option_imageflags;
float	option_bgflags;	

string	option_checkbox_imgname;
string	option_check_imgname;
vector	option_checkbox_imgsize;
vector	option_check_imgsize;	
vector	option_checkbox_ofs;

string	scrollbar_toparrowimage;
string	scrollbar_toparrowimage_active;
string	scrollbar_bottomarrowimage;
string	scrollbar_bottomarrowimage_active;
string	scrollbar_image;
string	scrollbar_image_top;
string	scrollbar_image_bottom;
string	scrollbar_handleimage;
string	scrollbar_handleimage_top;
string	scrollbar_handleimage_bottom;
	
vector	scrollbar_imagesize_top;
vector	scrollbar_imagesize_bottom;		
vector	scrollbar_toparrowimagesize;
vector	scrollbar_bottomarrowimagesize;
	
vector	scrollbar_size_top;
vector	scrollbar_size_bottom;
vector	scrollbar_toparrowsize;
vector	scrollbar_bottomarrowsize;
float	scrollbar_width;
float	scrollbar_imagewidth;

float	scrollbar_handlewidth;
vector	scrollbar_handlesize_top;
vector	scrollbar_handlesize_bottom;
float	scrollbar_handlewidth_ofs;

vector	scrollbar_top_ofs;
vector	scrollbar_bottom_ofs;
float	scrollbar_width_ofs;
vector	scrollbar_toparrow_ofs;
vector	scrollbar_bottomarrow_ofs;

vector	scrollbar_arrowcolor;
vector	scrollbar_arrowcolor_highlight;
vector	scrollbar_barcolor;
vector	scrollbar_handlecolor;
vector	scrollbar_handlecolor_highlight;

vector	bottombutton_ofs;
vector	bottombutton_pre_option_pos;
float		bottombutton_pre_option_appearance;

vector	incrementcontrol_fontsize;

float	input_font;
vector	input_fontsize;
vector	input_fontcolor;

//float	fontsize_multiplier;
//float	fontsize_multiplier_default;
//float	fontsize_multiplier_menu;
//float	fontsize_multiplier_user0;

//float	fontoffset_default;
//float	fontoffset_menu;
//float	fontoffset_user0;

//float	fontlinespacing;
//float	fontlinespacing_default;
//float	fontlinespacing_menu;
//float	fontlinespacing_user0;

vector	title_fontsize_base;
vector	body_fontsize_base;
vector	option_fontsize_base;
vector	input_fontsize_base;

vector	option_textalignment_old;
float	option_size_width_old;
float	option_size_height_old;
float	option_spacing_old;
vector	option_fontsize_old;
string	option_image_old;
string	option_image_highlight_old;

float	CURSOROVERMENU;

string	slider_cvar;
//string	slider_currentcvar;
float	slider_min;
//float	slider_max;
float	slider_increments;
float	slider_incrementsize;
float	slider_currentpos;

void() ApplyHideValues;
void() Menu_Defaults;

/*string		SEP_QUOTE	= "\"";
string		SEP_SPACE	= " ";
string		SEP_COLON	= ":";
string		SEP_EQUAL	= "=";
string		SEP_SEMI	= ";";
string		SEP_TAB		= "	";
string		SEP_A		= "…";*/

//string(string s) strtolower = #480; // returns the passed in string in pure lowercase form
//string(string s) strtoupper = #481; // returns the passed in string in pure uppercase form

//vector msize;	// for testing

float	DRAWMOUSE;
float	DRAWMOUSE_FORCEHIDE;
float	MOUSEDRAG_DEADZONE_1 = 100;
float	MOUSEDRAG_DEADZONESPEED_2 = 5;
vector	mousepos;
vector	dragstartpos;
float		startdrag;
vector	vid_size;
vector	vid_size_norm;
vector	vid_res;
float	vid_fullscreen;
//float	vid_pixelheight;
float menuActive;
float menuPrevTime;
float time;
float frametime;
float hidemenutime;
// demo text
string msg;
float msgtime;
.float	drawinglist;
.float	drawingscrollbar;
.float	closebeforemenuonESC;
float	ignorerepeatingkeys;
float	menutext;

float	slider_current;
float	slider_active;
var void() SliderRules;
var string(float val) ReadoutRules;

.vector		scrollbar_boxpos[5];
.vector		scrollbar_boxsize[5];
.vector		scrollbar_pos[5];
.vector		scrollbar_handlesize[5];
.vector		scrollbar_size[5];
.vector		scrollbar_ofs[5];
.vector		oldscrollbar_ofs;
.float		scrollbar_height[5];
.float		scrollbar_alignment[5];
float		WINDOWSCROLL;
vector		mousedrag_ofs;
float		scrollbar_incrementsize;
//vector		mousedrag_start;
float		atbottomofscrollingwindow;
float		gotobottomofscrollingwindow;
float		scrollwindow_up;
float		scrollwindow_down;
.float		scrollboxmeasurement;
float		optionsinscrollingwindow;


float	menu_count;
.float	draworder;
.void()	DrawMenu;
//.void() CloseMenuFunc; // not used
.vector	menusize;
.float	mflags;
//entity	menuundercursor;
entity	world;
//entity	focusmenu;
.float	guiclass;
float		GUI_MENU			= 1;
//.entity	chain;
//.entity	parent;
entity	currentmenu;
entity	active_menu;
.entity	parentmenu;
.entity basemenu;
//entity	focusnewmenu;
//entity	nextfocusmenu;
.vector	menupos;
.vector	menupos_init;

float		MF_CLOSEABLE			= 1;
float		MF_RESIZEABLE			= 2;
float		MF_INCREMENTAL			= 4;
float		MF_CONFIGURABLE			= 8;
float		MF_FLIPPABLE			= 16;
float		MF_ROTATEABLE			= 32;
float		MF_NOTITLE				= 64;
float		MF_HIDDEN				= 128;
float		MF_CONFIRMATION			= 256;
float		MF_UNLOGGED				= 512;
float		MF_TEMP					= 1024;
float		MF_ADMIN				= 2048;
float		MF_FULLSCREEN			= 4096;

.entity		linkcontrolstomenu;
float		arrowkeymovement;
float		mousemovement;
float		option_current;
float		option_lastclick;
.float		user_current_option;
.float	adust_user_current_option;
.float		user_current_selection;
entity		list_menuchain;
.entity		menuchain;
float		option_off;
float		option_last;
float		viewingtextlist;
float		selectedtextlist;
float		allowoptionselection;
float		collapsemenusonaction;
float		settingkeybind;
float		keyboardnavenabled = true;

.float		skippedoptionslots;

float		optionalt_up;
float		optionalt_down;
float		optionalt_left;
float		optionalt_right;
float		optionselection_horizontal;
float		current_optionalt_up;
float		current_optionalt_down;
float		current_optionalt_left;
float		current_optionalt_right;
float		current_optionselection_horizontal;	

float		option_current_sendtobottomoflist;

float		optionnum_min;
float		optionnum_max;

.float		page_current;
.float		page_total;

//float	total_args;
//float	count_args;

//string	mission_mapfile[100];
//string	mission_objectfile[100];
//string	gliststring_filenames;
//string	campaign_path;
//string	mission_path;

.string	bodystring;
//.string	liststring;
//.string liststring2;
.string	listitemstring;
.float	listid;

float	connected;


vector	lastimagepos;
vector	lastimagesize;
vector	active_image_pos;
//.float	errorimgnum;

//float	mousedrag;


float		cl_button;
float		cl_release;
float		cl_lastbutton;
float		cl_button_ucs;
float		cl_lastbutton_ucs;
float		cl_button_ucs_vkb;
float		keyrepeattime;
float		dontclearbuttons;

//float	clearmenusatendofframe;

.void()	CloseMenuFunc;
.void() ESCFunc;

//float	zones;

string	menu_func;

float	inputstring_shift;
float	inputstring_shift_disable;

float	active_input;
float	active_vkb;
float	vkb_uppercase;
float	active_textblock;
float	input_current;

float	INPUTTYPE_ALL		= 1; // all characters
float	INPUTTYPE_NUMERICAL	= 2; // numbers only
float	INPUTTYPE_TEXT		= 3; // numbers letters and spaces

float	maxinputchars;
float	input_cursorpos;
vector	input_cursorscreenpos;
float	textcursor_blinktime;
float	textcursor_nodraw;
float	textblock_skipdraw;
//float		cl_button_ucs;

float	adminmode;
entity	menu_death;

.float		buf_textblock_objectives_primary[20];
.float		buf_textblock_objectives_secondary[20];

.entity		targetent;

void CloseMenu();
void ClosePulldownMenu();

void Menu_Start(string title, vector pos, vector bsize, string filename);
//void ToggleESCMenu();
//float SH_CursorInsideBox(vector pos, float width, float height);
void ClearAllInputValues();
//void SetFont(float texttype, float fontnum);
//vector DrawFontSize(vector fontsize);
//void DrawString(vector pos, string text, vector fontsize, vector rgb, float alph, float flag);
void Menu_Image_Bordered(vector pos, string imgleft, string imgright, string imgcenter, vector imgboxsize, vector imgcolor, float imgalpha, float imgflags, float imgappearance);


// challenges

float		buf_list_challenges;


// localize

float	menu_resetlanguagebuffers;
float	languagefontscale;
float	LOCALIZE_GENERATING;
float	filetextline;
float	skiptranslation;

void Menu_InputWarnings_Local();
float GameControl(float CTRL, float buttonstate);
//void GenerateMenuFiles();