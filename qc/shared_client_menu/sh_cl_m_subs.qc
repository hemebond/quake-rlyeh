void Menu_InputWarnings_Local() =
{
	local string s, str_invalidinput, str_invalidname, str_characterexists, str_dungeonexists, str_invalidpassword, str_minsurfacesize, str_minnumdungeons, str_minfloorsize, str_minnumfloors;

	str_invalidinput	= "Invalid input.";
	str_invalidname		= "Invalid name.";
	str_characterexists	= "Character already exists.";
	str_dungeonexists	= "Dungeon already exists.";
	str_invalidpassword = "Invalid password.";
	str_minsurfacesize		= "Surface size is too low.";
	str_minnumdungeons	= "Number of dungeons is too low.";
	str_minfloorsize			= "Floor size is too low.";
	str_minnumfloors			= "Number of floors is too low.";	
	
	switch(active_menu.bodystring)
	{
		case "INVALIDINPUT":	s = str_invalidinput;		break;
		case "INVALIDNAME":		s = str_invalidname;		break;
		case "CHARACTEREXISTS":	s = str_characterexists;		break;
		case "WORLDEXISTS":	s = str_dungeonexists;		break;
		case "INVALIDPASSWORD":	s = str_invalidpassword;	break;
		case "MINSURFACESIZE":			s = str_minsurfacesize;				break;
		case "MINNUMDUNGEONS":			s = str_minnumdungeons;				break;
		case "MINFLOORSIZE":			s = str_minfloorsize;				break;
		case "MINNUMFLOORS":			s = str_minnumfloors;				break;
	}
	
	if(s)
		Menu_Text(s);
	BR();
}