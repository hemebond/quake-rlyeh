void Sound_Init() =
{
/*	precache_sound ("sounds/gui/menu_hover.wav");
	precache_sound ("sounds/gui/menu_confirm.wav");
	precache_sound ("sounds/gui/menu_esc.wav");
	precache_sound ("sounds/gui/menu_type.wav");*/
}

void MenuSound(float soundnum) =
{
	local string s, soundname;

	switch(soundnum)
	{
		case SOUND_MOUSEOVERCLICK:		soundname = "sound/null.wav";				break;	
//		case SOUND_SCROLLBARCLICK:		soundname = "";			break;
		case SOUND_BASICCLICK:			soundname = "sound/null.wav";				break;
		case SOUND_CONFIRMCLICK:		soundname = "sound/null.wav";				break;
		case SOUND_CANCELCLICK:			soundname = "sound/null.wav";					break;
	//	case SOUND_BACKCLICK:			soundname = "";			break;
		case SOUND_QUITCLICK:			soundname = "sound/null.wav";				break;	
		case SOUND_TYPECLICK:			soundname = "sound/null.wav";					break;
	}

	s = strcat("play2 ", soundname);
	s = strcat(s, "\n");
	
	localcmd(s);
}