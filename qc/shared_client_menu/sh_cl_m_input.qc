float	bindmap_foreground;
float	bindmap_background;

float	NUM_GAMECONTROLS = 40;
float	BINDMAP0_CTRLSTART = 17;
float	cl_buttondown[NUM_GAMECONTROLS];

float	CTRL_MENUBUTTON1			= 0;
float	CTRL_MENUBUTTON2			= 1;
float	CTRL_ESCAPE					= 2;
float	CTRL_MENUNAVIGATEUP			= 3;
float	CTRL_MENUNAVIGATEDOWN		= 4;
float	CTRL_MENUNAVIGATELEFT		= 5;
float	CTRL_MENUNAVIGATERIGHT		= 6;
float	CTRL_CONFIRM				= 7;
float	CTRL_BACKSPACE				= 8;
float	CTRL_DELETE					= 9;
float	CTRL_MENUSCROLLWINDOWUP		= 10;
float	CTRL_MENUSCROLLWINDOWDOWN	= 11;
float	CTRL_SHIFT_LEFT				= 12;
float	CTRL_SHIFT_RIGHT			= 13;

float	CTRL_MODIFIER_SHIFT			= 14;
float	CTRL_MODIFIER_CTRL			= 15;
float	CTRL_MODIFIER_ALT			= 16;	

float	CTRL_MOVEFORWARD			= 17;
float	CTRL_MOVEBACK				= 18;
float	CTRL_MOVELEFT				= 19;
float	CTRL_MOVERIGHT				= 20;
float	CTRL_JUMP					= 21;
float	CTRL_SPRINT					= 22;

float	CTRL_ATTACK					= 23;
float	CTRL_CAST					= 24;
float	CTRL_INTERACT				= 25;
float	CTRL_TOGGLEMAP				= 26;
float	CTRL_GRABALL				= 27;
float	CTRL_TALK					= 28;
float	CTRL_TOGGLEINVENTORY		= 29;

float	CTRL_QB1					= 30;
float	CTRL_QB2					= 31;
float	CTRL_QB3					= 32;
float	CTRL_QB4					= 33;
float	CTRL_QB5					= 34;
float	CTRL_QB6					= 35;
float	CTRL_QB7					= 36;
float	CTRL_QB8					= 37;
float	CTRL_QB9					= 38;
float	CTRL_QB10					= 39;


vector GetDefaultKeyForControl(float ctrlid) =
{
	local float keynum, bindmap;
	local vector keyinfo;
	
	switch(ctrlid)
	{
		case CTRL_MOVEFORWARD:				keynum = stringtokeynum("w");			break;
		case CTRL_MOVEBACK:						keynum = stringtokeynum("s");			break;
		case CTRL_MOVELEFT:						keynum = stringtokeynum("a");			break;
		case CTRL_MOVERIGHT:						keynum = stringtokeynum("d");			break;
		case CTRL_JUMP:								keynum = K_SPACE;		break;
		case CTRL_SPRINT:							keynum = K_SHIFT;		break;
		
		case CTRL_ATTACK:							keynum = K_MOUSE1;		break;
		case CTRL_CAST:								keynum = K_MOUSE2;		break;
		case CTRL_INTERACT:						keynum = stringtokeynum("e");			break;
		case CTRL_TOGGLEMAP:					keynum = stringtokeynum("m");			break;
		case CTRL_GRABALL:							keynum = stringtokeynum("e");			bindmap = 2;	break;		
		case CTRL_TALK:								keynum = stringtokeynum("t");			break;
//		case CTRL_TALK_TEAM:						keynum = stringtokeynum("y");			break;
		case CTRL_TOGGLEINVENTORY:		keynum = K_TAB;			break;
		
		case CTRL_QB1:									keynum = stringtokeynum("1");			break;
		case CTRL_QB2:									keynum = stringtokeynum("2");			break;
		case CTRL_QB3:									keynum = stringtokeynum("3");			break;
		case CTRL_QB4:									keynum = stringtokeynum("4");			break;
		case CTRL_QB5:									keynum = stringtokeynum("5");			break;
		case CTRL_QB6:									keynum = stringtokeynum("6");			break;
		case CTRL_QB7:									keynum = stringtokeynum("7");			break;
		case CTRL_QB8:									keynum = stringtokeynum("8");			break;
		case CTRL_QB9:									keynum = stringtokeynum("9");			break;
		case CTRL_QB10:								keynum = stringtokeynum("0");			break;		
	}

	keyinfo_x = keynum;
	keyinfo_y = bindmap;
	
	return keyinfo;
}

float GetControlIDForBind(string bind) =
{
	local float ctrlid;

	switch(bind)
	{
		case "+forward":					ctrlid = CTRL_MOVEFORWARD;				break;
		case "+back":						ctrlid = CTRL_MOVEBACK;					break;
		case "+moveleft":					ctrlid = CTRL_MOVELEFT;					break;
		case "+moveright":					ctrlid = CTRL_MOVERIGHT;				break;	
		case "+jump":						ctrlid = CTRL_JUMP;						break;
		case "+button4":					ctrlid = CTRL_SPRINT;					break;
		
		case "+attack":						ctrlid = CTRL_ATTACK;					break;
		case "+button3":					ctrlid = CTRL_CAST;						break;
		case "impulse 100":					ctrlid = CTRL_INTERACT;					break;	
		case "impulse 101":					ctrlid = CTRL_TOGGLEMAP;				break;
		case "impulse 102":					ctrlid = CTRL_GRABALL;					break;
		case "messagemode":					ctrlid = CTRL_TALK;						break;
//		case "messagemode2":				ctrlid = CTRL_TALK_TEAM;				break;
		case "impulse 103":					ctrlid = CTRL_TOGGLEINVENTORY;		break;
		
		case "impulse 1":					ctrlid = CTRL_QB1;						break;
		case "impulse 2":					ctrlid = CTRL_QB2;						break;
		case "impulse 3":					ctrlid = CTRL_QB3;						break;
		case "impulse 4":					ctrlid = CTRL_QB4;						break;
		case "impulse 5":					ctrlid = CTRL_QB5;						break;
		case "impulse 6":					ctrlid = CTRL_QB6;						break;
		case "impulse 7":					ctrlid = CTRL_QB7;						break;		
		case "impulse 8":					ctrlid = CTRL_QB8;						break;
		case "impulse 9":					ctrlid = CTRL_QB9;						break;
		case "impulse 10":					ctrlid = CTRL_QB10;					break;	
		
		case "impulse 50":					ctrlid = CTRL_MENUBUTTON1;				break;
		case "impulse 51":					ctrlid = CTRL_MENUBUTTON2;				break;
		case "togglemenu":					ctrlid = CTRL_ESCAPE;					break;
		case "impulse 53":					ctrlid = CTRL_MENUNAVIGATEUP;			break;
		case "impulse 54":					ctrlid = CTRL_MENUNAVIGATEDOWN;			break;
		case "impulse 55":					ctrlid = CTRL_MENUNAVIGATELEFT;			break;
		case "impulse 56":					ctrlid = CTRL_MENUNAVIGATERIGHT;		break;
		case "impulse 57":					ctrlid = CTRL_CONFIRM;					break;
		case "impulse 58":					ctrlid = CTRL_BACKSPACE;				break;
		case "impulse 59":					ctrlid = CTRL_DELETE;					break;
		case "impulse 60":					ctrlid = CTRL_MENUSCROLLWINDOWUP;		break;
		case "impulse 61":					ctrlid = CTRL_MENUSCROLLWINDOWDOWN;		break;
		case "impulse 75":					ctrlid = CTRL_SHIFT_LEFT;				break;
		case "impulse 76":					ctrlid = CTRL_SHIFT_RIGHT;				break;
		
		case "impulse 80":					ctrlid = CTRL_MODIFIER_SHIFT;			break;
		case "impulse 81":					ctrlid = CTRL_MODIFIER_CTRL;			break;
		case "impulse 82":					ctrlid = CTRL_MODIFIER_ALT;				break;
		
		default:							ctrlid = -1;							break;
	
	}
	
	return ctrlid;
}

string GetBindForControlID(float ctrlid) =
{
	local string bind;

	#ifdef COMPILE_GAME_TOD
		bind = TOD_GetBindForControlID(ctrlid);
	#endif
	
	if(!bind)		
	switch(ctrlid)
	{
		case CTRL_MOVEFORWARD:				bind = "+forward";			break;
		case CTRL_MOVEBACK:					bind = "+back";				break;
		case CTRL_MOVELEFT:					bind = "+moveleft";			break;
		case CTRL_MOVERIGHT:				bind = "+moveright";		break;		
		case CTRL_JUMP:						bind = "+jump";				break;
		case CTRL_SPRINT:					bind = "+button4";			break;
		
		case CTRL_ATTACK:					bind = "+attack";			break;
		case CTRL_CAST:						bind = "+button3";			break;
		case CTRL_INTERACT:					bind = "impulse 100";		break;	
		case CTRL_TOGGLEMAP:				bind = "impulse 101";		break;
		case CTRL_GRABALL:					bind = "impulse 102";		break;
		case CTRL_TALK:						bind = "messagemode";		break;
//		case CTRL_TALK_TEAM:				bind = "messagemode2";		break;
		case CTRL_TOGGLEINVENTORY:		bind = "impulse 103";		break;
		
		case CTRL_QB1:						bind = "impulse 1";			break;
		case CTRL_QB2:						bind = "impulse 2";			break;
		case CTRL_QB3:						bind = "impulse 3";			break;
		case CTRL_QB4:						bind = "impulse 4";			break;
		case CTRL_QB5:						bind = "impulse 5";			break;
		case CTRL_QB6:						bind = "impulse 6";			break;
		case CTRL_QB7:						bind = "impulse 7";			break;		
		case CTRL_QB8:						bind = "impulse 8";			break;
		case CTRL_QB9:						bind = "impulse 9";			break;
		case CTRL_QB10:					bind = "impulse 10";			break;	
		
		case CTRL_MENUBUTTON1:				bind = "impulse 50";		break;
		case CTRL_MENUBUTTON2:				bind = "impulse 51";		break;
		case CTRL_ESCAPE:					bind = "togglemenu";		break;
		case CTRL_MENUNAVIGATEUP:			bind = "impulse 53";		break;
		case CTRL_MENUNAVIGATEDOWN:			bind = "impulse 54";		break;
		case CTRL_MENUNAVIGATELEFT:			bind = "impulse 55";		break;
		case CTRL_MENUNAVIGATERIGHT:		bind = "impulse 56";		break;
		case CTRL_CONFIRM:					bind = "impulse 57";		break;
		case CTRL_BACKSPACE:				bind = "impulse 58";		break;
		case CTRL_DELETE:					bind = "impulse 59";		break;
		case CTRL_MENUSCROLLWINDOWUP:		bind = "impulse 60";		break;
		case CTRL_MENUSCROLLWINDOWDOWN:		bind = "impulse 61";		break;
		case CTRL_SHIFT_LEFT:				bind = "impulse 75";		break;
		case CTRL_SHIFT_RIGHT:				bind = "impulse 76";		break;
		
		case CTRL_MODIFIER_SHIFT:			bind = "impulse 80";		break;
		case CTRL_MODIFIER_CTRL:			bind = "impulse 81";		break;
		case CTRL_MODIFIER_ALT:				bind = "impulse 82";		break;		
	}

	return bind;
}

float GetBindMapForControlID(float ctrlid) =
{
	local float bindmap;

	#ifdef COMPILE_GAME_TOD
		bindmap = TOD_GetBindMapForControlID(ctrlid);
	#endif
	
	if(!bindmap)	
	switch(ctrlid)
	{
		case CTRL_MOVEFORWARD:				bindmap = 0;		break;
		case CTRL_MOVEBACK:					bindmap = 0;		break;
		case CTRL_MOVELEFT:					bindmap = 0;		break;
		case CTRL_MOVERIGHT:				bindmap = 0;		break;		
		case CTRL_JUMP:						bindmap = 0;		break;
		case CTRL_SPRINT:					bindmap = 0;		break;
		
		case CTRL_ATTACK:					bindmap = 0;		break;
		case CTRL_CAST:						bindmap = 0;		break;
		case CTRL_INTERACT:					bindmap = 0;		break;
		case CTRL_TOGGLEMAP:				bindmap = 0;		break;
		case CTRL_GRABALL:					bindmap = 0;		break;
		case CTRL_TALK:						bindmap = 0;		break;
//		case CTRL_TALK_TEAM:				bindmap = 0;		break;
		case CTRL_TOGGLEINVENTORY:	bindmap = 0;		break;
		
		case CTRL_QB1:						bindmap = 0;		break;
		case CTRL_QB2:						bindmap = 0;		break;
		case CTRL_QB3:						bindmap = 0;		break;
		case CTRL_QB4:						bindmap = 0;		break;
		case CTRL_QB5:						bindmap = 0;		break;
		case CTRL_QB6:						bindmap = 0;		break;
		case CTRL_QB7:						bindmap = 0;		break;	
		case CTRL_QB8:						bindmap = 0;		break;
		case CTRL_QB9:						bindmap = 0;		break;
		case CTRL_QB10:					bindmap = 0;		break;
		
		case CTRL_MENUBUTTON1:				bindmap = 1;		break;
		case CTRL_MENUBUTTON2:				bindmap = 1;		break;
		case CTRL_ESCAPE:					bindmap = 1;		break;
		case CTRL_MENUNAVIGATEUP:			bindmap = 1;		break;
		case CTRL_MENUNAVIGATEDOWN:			bindmap = 1;		break;
		case CTRL_MENUNAVIGATELEFT:			bindmap = 1;		break;
		case CTRL_MENUNAVIGATERIGHT:		bindmap = 1;		break;
		case CTRL_CONFIRM:					bindmap = 1;		break;
		case CTRL_BACKSPACE:				bindmap = 1;		break;
		case CTRL_DELETE:					bindmap = 1;		break;
		case CTRL_MENUSCROLLWINDOWUP:		bindmap = 1;		break;
		case CTRL_MENUSCROLLWINDOWDOWN:		bindmap = 1;		break;	
		case CTRL_SHIFT_LEFT:				bindmap = 1;		break;
		case CTRL_SHIFT_RIGHT:				bindmap = 1;		break;
		
		case CTRL_MODIFIER_SHIFT:			bindmap = 1;		break;
		case CTRL_MODIFIER_CTRL:			bindmap = 1;		break;
		case CTRL_MODIFIER_ALT:				bindmap = 1;		break;			
	
		default:							bindmap = -1;		break;
	}

	return bindmap;
}

float KeyNumberHasDefaultBind(float keynum, float bindmap) =
{
	local float count;
	local vector keyinfo;
	
	keyinfo_x = keynum;
	keyinfo_y = bindmap;
	
	for(count = BINDMAP0_CTRLSTART; count < NUM_GAMECONTROLS; count+=1)
	{
		if(keyinfo == GetDefaultKeyForControl(count))
			return TRUE;
	}

	return FALSE;
}

float GetControlIDForKeyNumber(float keynum, float bindmap) =
{
	local string key, bind;
	local float ctrlid;
	
	bind = getkeybind_bindmap(keynum, bindmap);
	
	if(!bind)
		return -1;
	
	ctrlid = GetControlIDForBind(bind);
	
	return ctrlid;
}

float GameControlState(float keynum) =
{
	local float ctrlid, count, state;
	
	for(count = 0; count < 5; count++)
	{
		switch(count)
		{
			case 0:			ctrlid = GetControlIDForKeyNumber(keynum, bindmap_foreground);		break;
			case 1:			ctrlid = GetControlIDForKeyNumber(keynum, bindmap_background);		break;
			case 2:			if(GameControl(CTRL_MODIFIER_SHIFT, 1))		ctrlid = GetControlIDForKeyNumber(keynum, 2);		break;
			case 3:			if(GameControl(CTRL_MODIFIER_CTRL, 1))		ctrlid = GetControlIDForKeyNumber(keynum, 3);		break;
			case 4:			if(GameControl(CTRL_MODIFIER_ALT, 1))		ctrlid = GetControlIDForKeyNumber(keynum, 4);		break;
		}
		
		if(ctrlid >= 0)
			state = cl_buttondown[ctrlid];
	}	

	return state;
}

void ReleaseModifiedButtonsInConsole(float ctrlid) =
{
	local string bind, s;
	
	bind = GetBindForControlID(ctrlid);
	if(substring(bind, 0, 1) != "+")
		return;

	s = strcat("-", substring(bind, 1, strlen(bind)-1), "\n");
	localcmd(s);
}

void SendModifiedCommand(float key, float bindmap) =
{
	local string b;
	
	b = getkeybind_bindmap(key, bindmap);
	if(strlen(b) > 0)
	{
		b = strcat(b, "\n");
		localcmd(b);
	}
}

float SetModifiedButtonState(float keynum, float bindmap, float state, float BUTTONSTATE) =
{
	local float ctrlid, newstate;

	ctrlid = GetControlIDForKeyNumber(keynum, bindmap);
	if(ctrlid < 0)
		return false;
		
	newstate = cl_buttondown[ctrlid];
	if(state)
	{
		if(!(newstate & BUTTONSTATE))
			SendModifiedCommand(keynum, bindmap);
		newstate = newstate | BUTTONSTATE;
	}
	else
		newstate = newstate - (newstate & BUTTONSTATE);

	cl_buttondown[ctrlid] = newstate;
	
	if(!newstate)
		ReleaseModifiedButtonsInConsole(ctrlid);
		
	return true;
}

void ClearModifiedButtonStatesForModifier(float newstate, float BUTTONSTATE, float ctrlid) =
{
	if(!(newstate & BUTTONSTATE))
		return;
		
	newstate = newstate - (newstate & BUTTONSTATE);
	cl_buttondown[ctrlid] = newstate;

	if(!newstate)
		ReleaseModifiedButtonsInConsole(ctrlid);
}

void SetGameControlState(float keynum, float state) =
{
	local float ctrlid, count, modifier_game, modifier_menu, CTRL, newstate;
	
	ctrlid = GetControlIDForKeyNumber(keynum, 1);
	
	if(GameControl(CTRL_MODIFIER_SHIFT, 1) && ctrlid != CTRL_MODIFIER_SHIFT)
		modifier_game += SetModifiedButtonState(keynum, 2, state, BUTTONSTATE_SHIFT);
//	else
	if(GameControl(CTRL_MODIFIER_CTRL, 1) && ctrlid != CTRL_MODIFIER_CTRL)
		modifier_game += SetModifiedButtonState(keynum, 3, state, BUTTONSTATE_CTRL);
//	else
	if(GameControl(CTRL_MODIFIER_ALT, 1) && ctrlid != CTRL_MODIFIER_ALT)
		modifier_game += SetModifiedButtonState(keynum, 4, state, BUTTONSTATE_ALT);

	if(!state)
	if(ctrlid == CTRL_MODIFIER_SHIFT || ctrlid == CTRL_MODIFIER_CTRL || ctrlid == CTRL_MODIFIER_ALT)
	{
		for(CTRL = BINDMAP0_CTRLSTART; CTRL < NUM_GAMECONTROLS; CTRL+=1)
		{
			newstate = cl_buttondown[CTRL];
	
			if(ctrlid == CTRL_MODIFIER_SHIFT)
				ClearModifiedButtonStatesForModifier(newstate, BUTTONSTATE_SHIFT, CTRL);
			else
			if(ctrlid == CTRL_MODIFIER_CTRL)
				ClearModifiedButtonStatesForModifier(newstate, BUTTONSTATE_CTRL, CTRL);
			else
			if(ctrlid == CTRL_MODIFIER_ALT)
				ClearModifiedButtonStatesForModifier(newstate, BUTTONSTATE_ALT, CTRL);
		}
	}			
	
	for(count = 0; count < 2; count+=1)
	{
		ctrlid = -1;
		switch(count)
		{
			case 0:
				if(!(bindmap_foreground == 0 && state && modifier_game) && !(bindmap_foreground == 1 && state && modifier_menu))
					ctrlid = GetControlIDForKeyNumber(keynum, bindmap_foreground);
				break;
			case 1:	
				if(!(bindmap_background == 0 && state && modifier_game) && !(bindmap_background == 1 && state && modifier_menu))
					ctrlid = GetControlIDForKeyNumber(keynum, bindmap_background);	
				break;
		}
		
		if(ctrlid >= 0)
		{
			newstate = cl_buttondown[ctrlid];
			if(state)
				newstate = newstate | BUTTONSTATE_NORMAL;
			else
				newstate = newstate - (newstate & BUTTONSTATE_NORMAL);

			cl_buttondown[ctrlid] = newstate;
		}
	}
}

float GameControl(float CTRL, float buttonstate) =
{
//	buttonstate
//	-1	= button release 
//	0	= normal keypress
//	1	= button held down

	local float keynum, bindmap;
	local string key, keybind, bind;

	if(buttonstate > 0)
	{
		if(cl_buttondown[CTRL])
			return true;
		else
			return false;	
	}

//	if(cl_button == -K_MWHEELUP || cl_button == -K_MWHEELDOWN)
//		buttonstate = -1;
	
	if(buttonstate == 0)
	if(ignorerepeatingkeys)
	if(keyrepeating)
		return false;
	
	keynum = cl_button;
	
	if(buttonstate == -1)
		keynum = keynum*-1;

	if(keynum <= 0)
		return false;
	
	bind = GetBindForControlID(CTRL);
	bindmap = GetBindMapForControlID(CTRL);
	
//	key = keynumtostring(keynum);
	keybind = getkeybind_bindmap(keynum, bindmap);

	if(keybind == bind)
		return true;
	
	return false;
}

void SetKeyRepeatTime() =
{
	if(!keyrepeattime)
		keyrepeattime = time + 0.5;
	else
		keyrepeattime = time + 0.1;
}

void ClearHeldButtons() =
{
	local float count;
	
	for(count = 0; count < NUM_GAMECONTROLS; count+=1)
		cl_buttondown[count] = 0;
}

void ClearAllInputValues() =
{
	local float count;

	input_cursorpos = 0;		
	input_cursorscreenpos = '0 0 0';
	active_input = false;
	active_textblock = false;
	active_vkb = false;
	vkb_uppercase = false;

	option_lastclick = 0;
	option_current_sendtobottomoflist = false;
	atbottomofscrollingwindow = false;
	gotobottomofscrollingwindow = false;
	
//	if(active_menu)
//	{
//		active_menu.user_current_option = 0;
//	}
	keyrepeating = true;
/*	if(!dontclearbuttons)
	{
		keyrepeating = false;
		keyrepeattime = 0;	
	//	ClearHeldButtons();
		
		cl_button = 0;
		cl_button_ucs = 0;	
		cl_lastbutton = 0;
		cl_lastbutton_ucs = 0;	

//		for(count = 0; count < NUM_GAMECONTROLS; count++)
//			cl_buttondown[count] = 0;
	}	*/
	
	dontclearbuttons = false;	
}

void ClearInput() =
{
//	if(cl_button == K_MOUSE1)
	if(GameControl(CTRL_MENUBUTTON1, 0))
	if(!option_lastclick)
	if(!keyrepeating)
		option_lastclick = -1;

//	if(cl_button == -K_MOUSE1)
	if(GameControl(CTRL_MENUBUTTON1, -1))
		option_lastclick = 0;

	if(keyrepeattime && /*active_input &&*/ keyrepeattime < time)
	{
		keyrepeating = true;
		cl_button = cl_lastbutton;
		cl_button_ucs = cl_lastbutton_ucs;
		SetKeyRepeatTime();
	}
	else
	{
		keyrepeating = false;
		cl_button = 0;
		cl_button_ucs = 0;
	}

	if(cl_button_ucs_vkb)
		cl_button_ucs = cl_button_ucs_vkb;
	cl_button_ucs_vkb = 0;
	
//	CURSOROVERMENU = false;	
}

void ReleaseKey(float nKey) =
{
	cl_button = -nKey;
//	if(nKey == cl_lastbutton)
//	{
		cl_lastbutton = 0;
		cl_lastbutton_ucs = 0;
//	}

	keyrepeattime = 0;
	SetGameControlState(nKey, false);
}

void FastKeyRelease() =
{
	if(!cl_release)
		return;

	ReleaseKey(cl_release);
	cl_release = 0;
}

void InterfaceKeys(float bKeyReleased, float nKey, float UCS) =
{
	local float dKey;

	if(nKey == K_MWHEELUP || nKey == K_MWHEELDOWN)
		bKeyReleased = false;
		
	if(bKeyReleased)
	{
	//	if(!cl_button)
			ReleaseKey(nKey);
	//	else
	//		SetGameControlState(nKey, false);
		//	cl_release = nKey;
	}
	else
//	if(GameControlState(nKey) != 1)
	{
		if(hidemenutime)
			return;
		
		if(keyrepeattime)
		if(cl_lastbutton == nKey)
			return;

		cl_button = nKey;
		cl_button_ucs = UCS;
	
		keyrepeattime = 0;
		
		if(nKey == K_MWHEELUP || nKey == K_MWHEELDOWN)
			return;
			
		SetKeyRepeatTime();
		cl_lastbutton = nKey;
		cl_lastbutton_ucs = UCS;

		SetGameControlState(nKey, true);
	}
}