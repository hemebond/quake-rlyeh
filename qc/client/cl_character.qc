void SendPlayerInfoToServer() =
{
	local string filename, s, t, line;
	local float file, numtokens, readinginfo, readinginventory, readingspellbook, readingquickbar;
	
	filename = strcat("data/", char_filename);
	file = FileOpen(filename, FILE_READ);

	if(file == -1)
	{
		print("ERROR: Wrong character filename!\n");
		return;
	}
	
	s = strcat("cmd setplayerinfo NAME \"", char_name, "\"");

	for(line = fgets(file); line; line = fgets(file))
	{
		numtokens = tokenize(line);
		readinginfo = false;
		
		t = argv(0);
		
		switch(t)
		{
			case "INFO_INVENTORY":	readinginventory = true;		break;
			case "END_INVENTORY":		readinginventory = false;	break;
			case "INFO_SPELLBOOK":	readingspellbook = true;		break;
			case "END_SPELLBOOK":	readingspellbook = false;	break;			
			case "INFO_QUICKBAR":		readingquickbar = true;		break;
			case "END_QUICKBAR":		readingquickbar = false;		break;			
			default:	readinginfo = true;		break;
		}
		
		if(readinginfo)
		{
			if(readinginventory)
				s = strcat(s, " ITEM ", line);
			else
			if(readingspellbook)
				s = strcat(s, " SB ", line);
			else
			if(readingquickbar)
				s = strcat(s, " QB ", line);
			else
				s = strcat(s, " ", line);
		}
	}
	
	s = strcat(s, "\n");

	localcmd(s);
	
	fclose(file);
}

void SaveCharacter(string info) =
{
	local string stringblock_inventory, stringblock_spellbook, stringblock_quickbar, s, t, sbspell_runestring;
	local float file, count, numtokens, char_health, char_maxhealth, char_mana, char_maxmana, itemslot, itemtype, itemvariant, itemstack, sbslot, sbspellbookid, qbslot, qbqbclass, qbtype, qbvariant, qbspellbookid, leavingworld, exitgame, runes_control, runes_fork, runes_element;
	
	numtokens = tokenize(info);

	for(count = 0; count < numtokens; count+=1)
	{
		t = argv(count);
	
		switch(t)
		{
			case "HEALTH":
				char_health = stof(argv(count+1));
				char_maxhealth = stof(argv(count+2));
				count+=2;
				break;
			
			case "MANA":
				char_mana = stof(argv(count+1));
				char_maxmana = stof(argv(count+2));
				count+=2;
				break;
		
			case "RUNES":
				runes_control = stof(argv(count+1));
				runes_fork = stof(argv(count+2));
				runes_element = stof(argv(count+3));
				break;
				
			case "ITEM":
				itemslot = stof(argv(count+1));
				itemtype = stof(argv(count+2));
				itemvariant = stof(argv(count+3));
				itemstack = stof(argv(count+4));
				count += 4;				
				stringblock_inventory = strcat(stringblock_inventory, ftos(itemslot), " ", ftos(itemtype));
				stringblock_inventory = strcat(stringblock_inventory, " ", ftos(itemvariant), " ", ftos(itemstack), "\n");
				break;
				
			case "SB":
				sbslot = stof(argv(count+1));
				sbspellbookid = stof(argv(count+2));
				sbspell_runestring = argv(count+3);
				count+=3;				
				stringblock_spellbook = strcat(stringblock_spellbook, ftos(sbslot), " ", ftos(sbspellbookid));
				stringblock_spellbook = strcat(stringblock_spellbook, " \"", sbspell_runestring, "\"\n");
				break;
				
			case "QB":
				qbslot = stof(argv(count+1));
				qbqbclass = stof(argv(count+2));
				
				if(qbqbclass == CLASS_ITEM)
				{
					qbtype = stof(argv(count+3));
					qbvariant = stof(argv(count+4));
					count += 4;
					stringblock_quickbar = strcat(stringblock_quickbar, ftos(qbslot), " ", ftos(qbqbclass));
					stringblock_quickbar = strcat(stringblock_quickbar, " ", ftos(qbtype), " ", ftos(qbvariant), "\n");					
				}
				else
				if(qbqbclass == CLASS_SPELL)
				{
					qbspellbookid = stof(argv(count+3));
					count += 3;
					stringblock_quickbar = strcat(stringblock_quickbar, ftos(qbslot), " ", ftos(qbqbclass));
					stringblock_quickbar = strcat(stringblock_quickbar, " ", ftos(qbspellbookid),"\n");
				}
					
				break;				
			
			case "LEAVEWORLD":			leavingworld = true;		break;
			case "EXITGAME":				exitgame = true;				break;
		}
	}	

	file = FileOpen(char_filename, FILE_WRITE);

	s = strcat("INFO_NAME \"", char_name, "\"\n");
	fputs(file, s);
		
	s = strcat("HEALTH ", ftos(char_health), " ", ftos(char_maxhealth), "\n");
	fputs(file, s);
	
	s = strcat("MANA ", ftos(char_mana), " ", ftos(char_maxmana), "\n");
	fputs(file, s);
	
	s = strcat("RUNES ", ftos(runes_control), " ", ftos(runes_fork), " ", ftos(runes_element), "\n");
	fputs(file, s);
			
	fputs(file, "INFO_INVENTORY\n");
	fputs(file, stringblock_inventory);
	fputs(file, "END_INVENTORY\n");
	
	fputs(file, "INFO_SPELLBOOK\n");
	fputs(file, stringblock_spellbook);
	fputs(file, "END_SPELLBOOK\n");
	
	fputs(file, "INFO_QUICKBAR\n");
	fputs(file, stringblock_quickbar);
	fputs(file, "END_QUICKBAR\n");
		
	fclose(file);

	if(exitgame)
		localcmd("menu_cmd m_quit\n");
	else
	if(leavingworld)
		localcmd("menu_cmd m_disconnect\n");
}