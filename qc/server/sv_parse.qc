void ReceivePlayerInfo(string s) =
{
	local string c, t, sbspell_runestring;
	local float r, count, numtokens, itemslot, itemtype, itemvariant, itemstack, sbslot, sbspellbookid, qbslot, qbqbclass, qbtype, qbvariant, qbspellbookid;
	
	if(self.playerinfo_initialized)
		return;

	numtokens = tokenize(s);

	for(count = 1; count < numtokens; count+=1)
	{
		itemslot = 0;
		itemtype = 0;
		itemvariant = 0;
		itemstack = 0;		
		sbslot = 0;
		sbspellbookid = 0;
		sbspell_runestring = "";
		qbslot = 0;
		qbqbclass = 0;
		qbtype = 0;
		qbvariant = 0;
		qbspellbookid = 0;

		t = argv(count);
	
		switch(t)
		{
			case "NAME":	c = strcat("name ", argv(count+1), "\n");	clientcommand(self, c);	break;
	
			case "HEALTH":
				self.health = stof(argv(count+1));
				self.max_health = stof(argv(count+2));
				count+=2;
				break;

			case "MANA":
				self.mana = stof(argv(count+1));
				self.max_mana = stof(argv(count+2));
				count+=2;
				break;
				
			case "RUNES":
				self.spellrunes_control = stof(argv(count+1));
				self.spellrunes_fork = stof(argv(count+2));
				self.spellrunes_element = stof(argv(count+3));
				break;
				
			case "ITEM":
				itemslot = stof(argv(count+1));
				itemtype = stof(argv(count+2));
				itemvariant = stof(argv(count+3));
				itemstack = stof(argv(count+4));
				count += 4;
				SetInventorySlot(itemslot, itemtype, itemvariant, itemstack);					
				break;
				
			case "SB":
				sbslot = stof(argv(count+1));
				sbspellbookid = stof(argv(count+2));
				sbspell_runestring = argv(count+3);
				SetSpellBookSlot(sbslot, sbspellbookid, sbspell_runestring);
				count+=3;
				break;
				
			case "QB":
				qbslot = stof(argv(count+1));
				qbqbclass = stof(argv(count+2));
				
				if(qbqbclass == CLASS_ITEM)
				{
					qbtype = stof(argv(count+3));
					qbvariant = stof(argv(count+4));
					count += 4;
				}
				else
				if(qbqbclass == CLASS_SPELL)
				{
					qbspellbookid = stof(argv(count+3));
					count += 3;
				}
					
				SetQuickBarSlot(qbslot, qbqbclass, qbtype, qbvariant, qbspellbookid);	
				break;				
		}
	}
	
	if(!self.max_health)
		self.health = self.max_health = 100;
		
	if(!self.max_mana)
		self.mana = self.max_mana = 100;
	
	if(!self.spellrunes_control)
		self.spellrunes_control = RUNE_CTRL_THROW;
	
	if(!self.spellrunes_element)
	{
		r = random();
		
		if(r <= 0.2)
			self.spellrunes_element = RUNE_ELEMENT_FIRE;
		else
		if(r <= 0.4)
			self.spellrunes_element = RUNE_ELEMENT_WATER;
		else
		if(r <= 0.6)
			self.spellrunes_element = RUNE_ELEMENT_EARTH;
		else
		if(r <= 0.8)
			self.spellrunes_element = RUNE_ELEMENT_WIND;
		else
			self.spellrunes_element = RUNE_ELEMENT_ELECTRICITY;
	}
	
	self.playerinfo_initialized = TRUE;
}

void UseItemFromString(string s) =
{
	local float TYPE, VAR, SLOT, numtokens;

	numtokens = tokenize(s);
	TYPE = stof(argv(1));
	VAR = stof(argv(2));
	if(numtokens > 3)
		SLOT = stof(argv(3));
		
	UseItemFromInventory(TYPE, VAR, SLOT);
}

void SetSpellFromString(string s) =
{
	local float sbspellbookid;
	
	tokenize(s);
	sbspellbookid = stof(argv(1));
	SetSpellForQuickBarSlot(sbspellbookid);
}

void SV_ParseClientCommand (string s) =
{
	local string c;
	
	tokenize(s);
	c = argv(0);

// RESTRICTED COMMANDS

	if(c == "name")
		return;
	else

// GAME COMMANDS

	if(c == "caninteract")
		self.caninteracttime = time+frametime;
	else
	if(c == "leaveworld")
		LeaveWorld();
	else
	if(c == "exitgame")
		ExitGame();
	else
	if(c == "setplayerinfo")
		ReceivePlayerInfo(s);
	else
	if(c == "useitem")
		UseItemFromString(s);
	else
	if(c == "setspell")
		SetSpellFromString(s);
	else
	if(c == "getcontaineritem")
		Item_Get(self, stof(argv(1))+1);
	else
	if(c == "moveinventoryslot")
		MoveInventorySlot(s);
	else
	if(c == "moveinventoryslottocontainer")
		MoveInventorySlotToContainer(s);
	else
	if(c == "combineinventoryslottocontainer")
		CombineInventorySlotToContainer(s);
	else
	if(c == "combinecontainerslots")
		CombineContainerSlots(s);
	else
	if(c == "movecontainerslot")
		MoveContainerSlot(s);
	else
	if(c == "movecontainerslottoinventory")
		MoveContainerSlotToInventory(s);
	else
	if(c == "combinecontainerslottoinventory")
		CombineContainerSlotToInventory(s);
	else
	if(c == "setquickbarslot")
		SetQuickBarSlotFromString(s);
	else
	if(c == "movequickbarslot")
		MoveQuickBarSlot(s);
	else
	if(c == "removequickbarslot")
		RemoveQuickBarSlot(s);
	else
	if(c == "dropinventoryslot")
		DropInventorySlot(s);
	else
	if(c == "splitinventoryslot")
		SplitInventorySlot(s);
	else
	if(c == "combineinventoryslots")
		CombineInventorySlots(s);
	else
	if(c == "deletespellbookslot")
		DeleteSpellBookSlot(s);
	else
	if(c == "movespellbookslot")
		MoveSpellBookSlot(s);
	else
	if(c == "addspelltospellbook")
		AddNewSpellToSpellBook(s);
	else
		clientcommand(self, s);
}