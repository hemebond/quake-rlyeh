float	CPM_DOORLOCKED					= 1;
float	CPM_HEALTHPOTION					= 2;
float	CPM_MANAPOTION						= 3;
float	CPM_HEALTHUPGRADE				= 4;
float	CPM_MANAUPGRADE					= 5;
float	CPM_BOMB									= 6;
float	CPM_ITEMPICKUP_MULTIPLE		= 7;
float	CPM_ITEMPICKUP_SINGLE			= 8;
float	CPM_ITEMUSED							= 9;
float	CPM_INVENTORYFULL				= 10;
float CPM_RUNELEARNED_CONTROL	= 11;
float	CPM_RUNELEARNED_FORK		= 12;
float CPM_RUNELEARNED_ELEMENT	= 13;

#ifdef CODE_CLIENT
string GetCenterPrintMessage(float msgid) =
{
	local string s;
	
	switch(msgid)
	{
		case CPM_DOORLOCKED:							s = "This door is locked.;Use bombs to get around or look for keys in later patches.";	break;	
		case CPM_HEALTHPOTION:						s = "Got a Health Potion.";		break;
		case CPM_MANAPOTION:							s = "Got a Mana Potion.";		break;
		case CPM_HEALTHUPGRADE:						s = "+10 Maximum Health!";		break;
		case CPM_MANAUPGRADE:						s = "+10 Maximum Mana!";		break;
		case CPM_BOMB:										s = "Got a Bomb.";					break;		
		case CPM_ITEMPICKUP_MULTIPLE:			s = "Got %s %ss.";		break;
		case CPM_ITEMPICKUP_SINGLE:				s = "Got a %s.";			break;		
		case CPM_ITEMUSED:									s = "Used a %s.";				break;
		case CPM_INVENTORYFULL:						s = "Inventory is full.";		break;
		case CPM_RUNELEARNED_CONTROL:		s = "Learned Control Rune: %s.";	break;
		case CPM_RUNELEARNED_FORK:				s = "Learned Fork Rune: %s.";			break;
		case CPM_RUNELEARNED_ELEMENT:			s = "Learned Element Rune: %s.";	break;		
	}	
	
	return s;
}
#endif