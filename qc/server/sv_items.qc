float cobj_charpos;
float	cobj_endcharpos;
float	cobj_slot;
float	cobj_type;
float	cobj_variant;
float	cobj_stack;

void UseItemFromInventory(float TYPE, float VAR, float SLOT) =
{
	local entity e;
	local float used;
	
	for(e = self.list_inventorychain; e; e = e.inventorychain)
	{
		if((SLOT && e.slot_number == SLOT)
		|| (!SLOT && e.type == TYPE && e.variant == VAR))
		{
			GetItemInfo(TYPE, VAR);
			used = iteminfo_usefunc();

			if(used)
			{
				if(e.stack > 0)
					e.stack = e.stack - 1;
					
				if(!e.stack)
				{
					e.type = 0;
					e.variant = 0;
				}
				
				e.SendFlags = e.SendFlags | SFL_ISNEW;
				
				if(used < 2)
					TE_CenterPrint_ItemUsed(self, TYPE, VAR);
			}
			
			break;
		}
	}
}

float SubtractAmmo(float VAR, float AMOUNT) =
{
	local entity eslot;
	
	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.type == ITEM_AMMO)
		if(eslot.variant == VAR)
		if(eslot.stack >= AMOUNT)
		{
			eslot.stack = eslot.stack-AMOUNT;
			
			if(!eslot.stack)
			{
				eslot.type = 0;
				eslot.variant = 0;
			}
			
			eslot.SendFlags = eslot.SendFlags | SFL_ISNEW;
			return TRUE;
		}
	}
	
	return FALSE;
}

void ClearContainerObjectValues() =
{
	cobj_charpos = 0;
	cobj_endcharpos = 0;
	cobj_slot = 0;
	cobj_type = 0;
	cobj_variant = 0;
	cobj_stack = 0;
}

float GetContainerSlotInfo(string s, float slotnum) =
{
	local float numtokens, count, founditem, charpos, e_charpos;
	local string t;

	ClearContainerObjectValues();
	
//	s = self.containerobj.inventory_string;
	numtokens = tokenize(s);
	for(count = 0; count <= numtokens && !founditem; count+=2)
	{
		t = argv(count);

		switch(t)
		{
			case DT_OBJ_START:			e_charpos = charpos;	count -=1;											break;
			case DT_OBJ_SLOT:			cobj_slot = stof(argv(count+1));			charpos += strlen(argv(count+1))+1;			break;
			case DT_OBJ_TYPE:			cobj_type = stof(argv(count+1));			charpos += strlen(argv(count+1))+1;				break;
			case DT_OBJ_VARIANT:		cobj_variant = stof(argv(count+1));		charpos += strlen(argv(count+1))+1;				break;
			case DT_OBJ_STACK:			cobj_stack = stof(argv(count+1));			charpos += strlen(argv(count+1))+1;				break;
			case DT_OBJ_END:
				if(cobj_slot == slotnum)
				{
					founditem = TRUE;
					cobj_charpos = e_charpos;
					cobj_endcharpos = min(strlen(s), charpos+strlen(t)+1);
				}
				count -=1;
				break;
			default:	charpos += strlen(argv(count+1))+1;				break;
		}

		charpos += strlen(t)+1;
	}
	
	if(!founditem)
		ClearContainerObjectValues();
	
	return founditem;
}

void SetInventoryStringForContainer(entity cobj, string s) =
{
	cobj.inventory_string = zonecpy(cobj.inventory_string, s);
	if(!strlen(cobj.inventory_string))
		cobj.worldtime_reset = worldtime+RESETTIME_CHEST;
}

void SetQuickBarSlot(float qb_slotnum, float qb_qbclass, float qb_type, float qb_variant, float qb_spellbookid) =
{
	local entity qbslot, sbslot;
	
	for(qbslot = self.list_quickbarchain; qbslot; qbslot = qbslot.quickbarchain)
	{
		if(qbslot.slot_number == qb_slotnum)
			break;
	}

	if(!qbslot)
		return;

	if(qb_qbclass == CLASS_SPELL)
	{
		for(sbslot = self.list_spellbookchain; sbslot; sbslot = sbslot.spellbookchain)
		{
			if(sbslot.spellbookid == qb_spellbookid)
				break;
		}		
	
		if(!sbslot)
			return;
	}
		
	qbslot.qbclass = qb_qbclass;
	qbslot.type = qb_type;
	qbslot.variant = qb_variant;
	qbslot.spellbookid = qb_spellbookid;
	
	qbslot.SendFlags = qbslot.SendFlags | SFL_ISNEW;
}

void SetQuickBarSlotFromString(string s) =
{
	local float qb_slotnum, qb_qbclass, qb_type, qb_variant, qb_spellbookid;

	tokenize(s);

	qb_slotnum = stof(argv(1));
	qb_qbclass = stof(argv(2));
	
	if(qb_qbclass == CLASS_ITEM)
	{
		qb_type = stof(argv(3));
		qb_variant = stof(argv(4));
	}
	else
	if(qb_qbclass == CLASS_SPELL)
		qb_spellbookid = stof(argv(3));
	
	SetQuickBarSlot(qb_slotnum, qb_qbclass, qb_type, qb_variant, qb_spellbookid);
}

void MoveQuickBarSlot(string s) =
{
	local entity eslot;
	local float slotnumA, slotnumB, eslotB_type, eslotB_variant, eslotB_qbclass, eslotB_spellbookid;
	local entity eslotA, eslotB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));
	
	for(eslot = self.list_quickbarchain; eslot; eslot = eslot.quickbarchain)
	{
		if(eslot.slot_number == slotnumA)
			eslotA = eslot;
		else
		if(eslot.slot_number == slotnumB)
			eslotB = eslot;
			
		if(eslotA)
		if(eslotB)
			break;
	}

	if(!eslotA || !eslotB)
		return;
	
	eslotB_qbclass = eslotB.qbclass;	
	eslotB_type = eslotB.type;
	eslotB_variant = eslotB.variant;
	eslotB_spellbookid = eslotB.spellbookid;

	eslotB.qbclass = eslotA.qbclass;	
	eslotB.type = eslotA.type;
	eslotB.variant = eslotA.variant;
	eslotB.spellbookid = eslotA.spellbookid;

	eslotA.qbclass = eslotB_qbclass;		
	eslotA.type = eslotB_type;
	eslotA.variant = eslotB_variant;
	eslotA.spellbookid = eslotB_spellbookid;
	
	eslotA.SendFlags = eslotA.SendFlags | SFL_ISNEW;
	eslotB.SendFlags = eslotB.SendFlags | SFL_ISNEW;
}

void	ClearQuickBarValues(entity eslot) =
{
	eslot.qbclass = 0;
	eslot.type = 0;
	eslot.variant = 0;
	eslot.spellbookid = 0;
}

void RemoveQuickBarSlot(string s) =
{
	local entity eslot;
	local float slotnum;

	tokenize(s);
	
	slotnum = stof(argv(1));
	
	for(eslot = self.list_quickbarchain; eslot; eslot = eslot.quickbarchain)
	{
		if(eslot.slot_number == slotnum)
			break;
	}	

	if(!eslot)
		return;
	
	ClearQuickBarValues(eslot);
	eslot.SendFlags = eslot.SendFlags | SFL_ISNEW;
}

void AddSpellToSpellBook(entity e, string runestring) =
{
	local float count, added, existingid;
	local entity eslot, newslot;

	for(eslot = e.list_spellbookchain; eslot; eslot = eslot.spellbookchain)
	{
		if(!eslot.spellbookid)
		{
			added = TRUE;
			eslot.spell_runestring = zonecpy(eslot.spell_runestring, runestring);
			break;
		}
		
		count+=1;
	}

	if(!added)
		return;
		
	newslot = eslot;
	
	for(count = 1; count <= 25; count+=1)
	{
		existingid = FALSE;
		for(eslot = e.list_spellbookchain; eslot; eslot = eslot.spellbookchain)
		{
			if(eslot.spellbookid == count)
			{
				existingid = TRUE;
				break;
			}
		}	

		if(!existingid)
		{
			newslot.spellbookid = count;
			break;
		}
	}
	
	newslot.SendFlags = newslot.SendFlags | SFL_ISNEW;
}

void AddNewSpellToSpellBook(string s) =
{
	s = substring(s, strlen(argv(0))+1, -1);
	AddSpellToSpellBook(self, s);
}

void SetSpellBookSlot(float sbslot, float sbspellbookid, string sbspell_runestring) =
{
	local float count;
	local entity eslot;

	for(eslot = self.list_spellbookchain; eslot; eslot = eslot.spellbookchain)
	{
		if(eslot.slot_number == sbslot)
		{
			eslot.spellbookid = sbspellbookid;
			eslot.spell_runestring = zonecpy(eslot.spell_runestring, sbspell_runestring);
			eslot.SendFlags = eslot.SendFlags | SFL_ISNEW;
			break;
		}
	}		
}

void MoveSpellBookSlot(string s) =
{
	local entity eslot;
	local float slotnumA, slotnumB, eslotB_spellbookid;
	local string eslotB_spell_runestring;
	local entity eslotA, eslotB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));
	
	for(eslot = self.list_spellbookchain; eslot; eslot = eslot.spellbookchain)
	{
		if(eslot.slot_number == slotnumA)
			eslotA = eslot;
		else
		if(eslot.slot_number == slotnumB)
			eslotB = eslot;
			
		if(eslotA)
		if(eslotB)
			break;
	}
	
	if(!eslotA || !eslotB)
		return;
	
	eslotB_spellbookid = eslotB.spellbookid;
	eslotB_spell_runestring = eslotB.spell_runestring;
	
	eslotB.spellbookid = eslotA.spellbookid;
	eslotB.spell_runestring = eslotA.spell_runestring;
	
	eslotA.spellbookid = eslotB_spellbookid;
	eslotA.spell_runestring = eslotB_spell_runestring;
	
	eslotA.SendFlags = eslotA.SendFlags | SFL_ISNEW;
	eslotB.SendFlags = eslotB.SendFlags | SFL_ISNEW;	
}

void DeleteSpellBookSlot(string s) =
{
	local float del_spellbookid;
	local entity eslot;

	tokenize(s);
	
	del_spellbookid = stof(argv(1));

	if(!del_spellbookid)
		return;
	
	for(eslot = self.list_quickbarchain; eslot; eslot = eslot.quickbarchain)
	{
		if(eslot.spellbookid == del_spellbookid)
		{
			ClearQuickBarValues(eslot);
			eslot.SendFlags = eslot.SendFlags | SFL_ISNEW;
		}
	}
	
	for(eslot = self.list_spellbookchain; eslot; eslot = eslot.spellbookchain)
	{
		if(eslot.spellbookid == del_spellbookid)
			break;
	}
	
	if(!eslot)
		return;
		
	eslot.spellbookid = 0;
	eslot.spell_runestring = freezone(eslot.spell_runestring);
	eslot.SendFlags = eslot.SendFlags | SFL_ISNEW;
}

void SetInventorySlot(float itemslot, float itemtype, float itemvariant, float itemstack) =
{
	local float count;
	local entity eslot;

	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.slot_number == itemslot)
		{
			eslot.type = itemtype;
			eslot.variant = itemvariant;
			eslot.stack = itemstack;
			eslot.SendFlags = eslot.SendFlags | SFL_ISNEW;
			break;
		}
	}		
}

void MoveInventorySlot(string s) =
{
	local entity eslot;
	local float slotnumA, slotnumB, eslotB_type, eslotB_variant, eslotB_stack;
	local entity eslotA, eslotB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));
	
	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.slot_number == slotnumA)
			eslotA = eslot;
		else
		if(eslot.slot_number == slotnumB)
			eslotB = eslot;
			
		if(eslotA)
		if(eslotB)
			break;
	}
	
	if(!eslotA || !eslotB)
		return;
	
	eslotB_type = eslotB.type;
	eslotB_variant = eslotB.variant;
	eslotB_stack = eslotB.stack;
	
	eslotB.type = eslotA.type;
	eslotB.variant = eslotA.variant;
	eslotB.stack = eslotA.stack;
	
	eslotA.type = eslotB_type;
	eslotA.variant = eslotB_variant;
	eslotA.stack = eslotB_stack;	
	
	eslotA.SendFlags = eslotA.SendFlags | SFL_ISNEW;
	eslotB.SendFlags = eslotB.SendFlags | SFL_ISNEW;
}

void MoveContainerSlot(string s) =
{
	local entity eslot;
	local float eslotB_type, eslotB_variant, eslotB_stack, charposA, endcharposA, charposB, endcharposB;
	local float slotnumA, eA_charpos, eA_endcharpos, eA_slot, eA_type, eA_variant, eA_stack, founditemA;
	local float slotnumB, eB_charpos, eB_endcharpos, eB_slot, eB_type, eB_variant, eB_stack, founditemB;
	local string sA, sB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));
	s = self.containerobj.inventory_string;
	
	if(GetContainerSlotInfo(s, slotnumA))
	{
		sA = substring(s, 0, cobj_charpos);
		sB = substring(s, cobj_endcharpos, strlen(s)-cobj_endcharpos);
		s = strcat(sA, sB);

		eA_slot = cobj_slot;
		eA_type = cobj_type;
		eA_variant = cobj_variant;
		eA_stack = cobj_stack;
		founditemA = TRUE;
	}
	
	if(GetContainerSlotInfo(s, slotnumB))
	{
		sA = substring(s, 0, cobj_charpos);
		sB = substring(s, cobj_endcharpos, strlen(s)-cobj_endcharpos);
		s = strcat(sA, sB);
		
		eB_slot = cobj_slot;
		eB_type = cobj_type;
		eB_variant = cobj_variant;
		eB_stack = cobj_stack;
		founditemB = TRUE;
	}

	if(!founditemA)
		return;

	eslotB_type = eB_type;
	eslotB_variant = eB_variant;
	eslotB_stack = eB_stack;
	
	eB_type = eA_type;
	eB_variant = eA_variant;
	eB_stack = eA_stack;
	
	eA_type = eslotB_type;
	eA_variant = eslotB_variant;
	eA_stack = eslotB_stack;	
	
	if(eA_type)
	{
		s = strcat(s, DT_OBJ_START);
		s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
		s = strcat(s, " ", DT_OBJ_SLOT, " ", ftos(slotnumA));
		s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(eA_type));
		s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(eA_variant));
		s = strcat(s, " ", DT_OBJ_STACK, " ",  ftos(eA_stack));
		s = strcat(s, " ", DT_OBJ_END, " ");
	}
	
	if(eB_type)
	{
		s = strcat(s, DT_OBJ_START);
		s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
		s = strcat(s, " ", DT_OBJ_SLOT, " ", ftos(slotnumB));
		s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(eB_type));
		s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(eB_variant));
		s = strcat(s, " ", DT_OBJ_STACK, " ",  ftos(eB_stack));
		s = strcat(s, " ", DT_OBJ_END, " ");
	}	
	
	SetInventoryStringForContainer(self.containerobj, s);
	
	self.containerobj.SendFlags = self.containerobj.SendFlags | SFL_USE;
//	eslotB.SendFlags = eslotB.SendFlags | SFL_ISNEW;
}

void SplitInventorySlot(string s) =
{
	local entity eslot;
	local float slotnumA, slotnumB, stackamount;
	local entity eslotA, eslotB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));	
	stackamount = stof(argv(3));
	
	if(stackamount <= 0)
		return;
	
	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.slot_number == slotnumA)
			eslotA = eslot;
		else
		if(eslot.slot_number == slotnumB)
			eslotB = eslot;
			
		if(eslotA)
		if(eslotB)
			break;
	}

	if(!eslotA || stackamount > eslotA.stack || eslotB.type)
		return;
		
	eslotA.stack = eslotA.stack - stackamount;

	eslotB.type = eslotA.type;
	eslotB.variant = eslotA.variant;
	eslotB.stack = stackamount;

	if(!eslotA.stack)
	{
		eslotA.type = 0;
		eslotA.variant = 0;
	}
	
	eslotA.SendFlags = eslotA.SendFlags | SFL_ISNEW;
	eslotB.SendFlags = eslotB.SendFlags | SFL_ISNEW;	
}

void CombineInventorySlots(string s) =
{
	local entity eslot;
	local float slotnumA, slotnumB;
	local entity eslotA, eslotB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));	
	
	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.slot_number == slotnumA)
			eslotA = eslot;
		else
		if(eslot.slot_number == slotnumB)
			eslotB = eslot;
			
		if(eslotA)
		if(eslotB)
			break;
	}

	if(!eslotA || !eslotB)
		return;

	if(!eslotA.stack || !eslotB.stack)
		return;
		
	eslotB.stack = eslotB.stack + eslotA.stack;
	eslotA.stack = max(0, eslotB.stack - 999);
	eslotB.stack = min(999, eslotB.stack);
	
	if(!eslotA.stack)
	{
		eslotA.type = 0;
		eslotA.variant = 0;
	}
	
	eslotA.SendFlags = eslotA.SendFlags | SFL_ISNEW;
	eslotB.SendFlags = eslotB.SendFlags | SFL_ISNEW;	
}

void CombineContainerSlots(string s) =
{
	local entity eslot;

	local float charposA, endcharposA, charposB, endcharposB;
	local float slotnumA, eA_charpos, eA_endcharpos, eA_slot, eA_type, eA_variant, eA_stack, founditemA;
	local float slotnumB, eB_charpos, eB_endcharpos, eB_slot, eB_type, eB_variant, eB_stack, founditemB;	
	local string sA, sB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));	
	
	s = self.containerobj.inventory_string;
	
	if(GetContainerSlotInfo(s, slotnumA))
	{
		sA = substring(s, 0, cobj_charpos);
		sB = substring(s, cobj_endcharpos, strlen(s)-cobj_endcharpos);
		s = strcat(sA, sB);
	
		eA_slot = cobj_slot;
		eA_type = cobj_type;
		eA_variant = cobj_variant;
		eA_stack = cobj_stack;
		founditemA = TRUE;
	}
	
	if(GetContainerSlotInfo(s, slotnumB))
	{
		sA = substring(s, 0, cobj_charpos);
		sB = substring(s, cobj_endcharpos, strlen(s)-cobj_endcharpos);
		s = strcat(sA, sB);
	
		eB_slot = cobj_slot;
		eB_type = cobj_type;
		eB_variant = cobj_variant;
		eB_stack = cobj_stack;
		founditemB = TRUE;
	}

	if(!founditemA || !founditemB)
		return;

	if(!eA_stack || !eB_stack)
		return;
		
	eB_stack = eB_stack + eA_stack;
	eA_stack = max(0, eB_stack - 999);
	eB_stack = min(999, eB_stack);

	if(eA_stack)
	{
		s = strcat(s, DT_OBJ_START);
		s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
		s = strcat(s, " ", DT_OBJ_SLOT, " ", ftos(eA_slot));
		s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(eA_type));
		s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(eA_variant));
		s = strcat(s, " ", DT_OBJ_STACK, " ",  ftos(eA_stack));
		s = strcat(s, " ", DT_OBJ_END, " ");
	}
	
	if(eB_stack)
	{
		s = strcat(s, DT_OBJ_START);
		s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
		s = strcat(s, " ", DT_OBJ_SLOT, " ", ftos(eB_slot));
		s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(eB_type));
		s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(eB_variant));
		s = strcat(s, " ", DT_OBJ_STACK, " ",  ftos(eB_stack));
		s = strcat(s, " ", DT_OBJ_END, " ");
	}	
	
	SetInventoryStringForContainer(self.containerobj, s);
	
	self.containerobj.SendFlags = self.containerobj.SendFlags | SFL_USE;
//	eslotB.SendFlags = eslotB.SendFlags | SFL_ISNEW;	
}

void DropInventorySlot(string s) =
{
	local entity e, eslot, wslot;
	local float slotnum, stillholdingweapon;
	local vector ang, org, vel;
	
	tokenize(s);
	
	slotnum = stof(argv(1));
	
	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.slot_number == slotnum)
			break;
	}	

	if(!eslot)
		return;
		
	// UNEQUIP WEAPON IF NO MORE ARE LEFT	
	if(eslot.type == ITEM_WEAPON)
	{
		if(self.weapon == eslot.variant)
		{
			for(wslot = self.list_inventorychain; wslot; wslot = wslot.inventorychain)
			{
				if(wslot != eslot)
				if(wslot.type == ITEM_WEAPON)
				if(wslot.variant == eslot.variant)
				{
					stillholdingweapon = TRUE;
					break;
				}
			}
			
			if(!stillholdingweapon)
				Equip(ITEM_WEAPON, self.weapon); // TOGGLES IT OFF
		}
	}
		
	e = spawn();
	e.type = eslot.type;
	e.variant = eslot.variant;
	e.stack = eslot.stack;
	SpawnItem(e);
	
	org = EntCenter(self);
	
	ang = self.angles;
	ang_x = -45;
	makevectors(ang);
	
	vel = v_forward*200;
	
	setorigin(e, org);
	e.velocity = vel;
	e.angles_y = self.angles_y;
	
//	e.droppedby = self;
	self.touchtime = time+0.5;
	
	eslot.type = 0;
	eslot.variant = 0;
	eslot.stack = 0;
	eslot.SendFlags = eslot.SendFlags | SFL_ISNEW;
}

void CombineInventorySlotToContainer(string s) =
{
	local entity eslot;
	local float slotnumA, slotnumB, eslotB_type, eslotB_variant, eslotB_stack, e_slot, e_type, e_variant, e_stack, founditem;
	local entity eslotA, eslotB;
	local string sA, sB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));	
	
	s = self.containerobj.inventory_string;
	
	if(GetContainerSlotInfo(s, slotnumB))
	{
		sA = substring(s, 0, cobj_charpos);
		sB = substring(s, cobj_endcharpos, strlen(s)-cobj_endcharpos);
		s = strcat(sA, sB);
	
		e_slot = cobj_slot;
		e_type = cobj_type;
		e_variant = cobj_variant;
		e_stack = cobj_stack;
		founditem = TRUE;
	}	
	
	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.slot_number == slotnumA)
			eslotA = eslot;

		if(eslotA)
			break;
	}

	if(!founditem || !eslotA)
		return;

	if(!e_stack || !eslotA.stack)
		return;
		
	e_stack = e_stack + eslotA.stack;
	eslotA.stack = max(0, e_stack - 999);
	e_stack = min(999, e_stack);

	if(!eslotA.stack)
	{
		eslotA.type = 0;
		eslotA.variant = 0;
	}
	
	if(e_stack)
	{
		s = strcat(s, DT_OBJ_START);
		s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
		s = strcat(s, " ", DT_OBJ_SLOT, " ", ftos(e_slot));
		s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(e_type));
		s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(e_variant));
		s = strcat(s, " ", DT_OBJ_STACK, " ",  ftos(e_stack));
		s = strcat(s, " ", DT_OBJ_END, " ");
	}
	
	SetInventoryStringForContainer(self.containerobj, s);

	eslotA.SendFlags = eslotA.SendFlags | SFL_ISNEW;		
	self.containerobj.SendFlags = self.containerobj.SendFlags | SFL_USE;
}

void CombineContainerSlotToInventory(string s) =
{
	local entity eslot;
	local float slotnumA, slotnumB, e_slot, e_type, e_variant, e_stack, founditem;
	local entity eslotA, eslotB;
	local string sA, sB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));	
	
	s = self.containerobj.inventory_string;
	
	if(GetContainerSlotInfo(s, slotnumA))
	{
		sA = substring(s, 0, cobj_charpos);
		sB = substring(s, cobj_endcharpos, strlen(s)-cobj_endcharpos);
		s = strcat(sA, sB);
	
		e_slot = cobj_slot;
		e_type = cobj_type;
		e_variant = cobj_variant;
		e_stack = cobj_stack;
		founditem = TRUE;
	}	
	
	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.slot_number == slotnumB)
			eslotB = eslot;

		if(eslotB)
			break;
	}

	if(!founditem || !eslotB)
		return;

	if(!e_stack || !eslotB.stack)
		return;
		
	eslotB.stack = eslotB.stack + e_stack;
	e_stack = max(0, eslotB.stack - 999);
	eslotB.stack = min(999, eslotB.stack);

	if(e_stack)
	{
		s = strcat(s, DT_OBJ_START);
		s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
		s = strcat(s, " ", DT_OBJ_SLOT, " ", ftos(e_slot));
		s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(e_type));
		s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(e_variant));
		s = strcat(s, " ", DT_OBJ_STACK, " ",  ftos(e_stack));
		s = strcat(s, " ", DT_OBJ_END, " ");
	}
	
	SetInventoryStringForContainer(self.containerobj, s);
	
	self.containerobj.SendFlags = self.containerobj.SendFlags | SFL_USE;
	eslotB.SendFlags = eslotB.SendFlags | SFL_ISNEW;	
}

void MoveInventorySlotToContainer(string s) =
{
	local entity eslot;
	local float slotnumA, slotnumB, eslotB_type, eslotB_variant, eslotB_stack, e_slot, e_type, e_variant, e_stack, founditem;
	local entity eslotA, eslotB;
	local string sA, sB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));
	
	s = self.containerobj.inventory_string;
	
	if(GetContainerSlotInfo(s, slotnumB))
	{
		sA = substring(s, 0, cobj_charpos);
		sB = substring(s, cobj_endcharpos, strlen(s)-cobj_endcharpos);
		s = strcat(sA, sB);
	
		e_slot = cobj_slot;
		e_type = cobj_type;
		e_variant = cobj_variant;
		e_stack = cobj_stack;
		founditem = TRUE;
	}	
		
	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.slot_number == slotnumA)
			eslotA = eslot;
			
		if(eslotA)
			break;
	}
	
	if(!eslotA)
		return;
	
	eslotB_type = e_type;
	eslotB_variant = e_variant;
	eslotB_stack = e_stack;
	
	e_type = eslotA.type;
	e_variant = eslotA.variant;
	e_stack = eslotA.stack;
	
	eslotA.type = eslotB_type;
	eslotA.variant = eslotB_variant;
	eslotA.stack = eslotB_stack;	
	
	if(e_type)
	{
		s = strcat(s, DT_OBJ_START);
		s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
		s = strcat(s, " ", DT_OBJ_SLOT, " ", ftos(slotnumB));
		s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(e_type));
		s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(e_variant));
		s = strcat(s, " ", DT_OBJ_STACK, " ",  ftos(e_stack));
		s = strcat(s, " ", DT_OBJ_END, " ");
	}
	
	SetInventoryStringForContainer(self.containerobj, s);
	
	eslotA.SendFlags = eslotA.SendFlags | SFL_ISNEW;	
	self.containerobj.SendFlags = self.containerobj.SendFlags | SFL_USE;
}

void MoveContainerSlotToInventory(string s) =
{
	local entity eslot;
	local float slotnumA, slotnumB, eslotB_type, eslotB_variant, eslotB_stack, e_slot, e_type, e_variant, e_stack, founditem;
	local entity eslotA, eslotB;
	local string sA, sB;
	
	tokenize(s);
	
	slotnumA = stof(argv(1));
	slotnumB = stof(argv(2));
	
	s = self.containerobj.inventory_string;
	
	if(GetContainerSlotInfo(s, slotnumA))
	{
		sA = substring(s, 0, cobj_charpos);
		sB = substring(s, cobj_endcharpos, strlen(s)-cobj_endcharpos);
		s = strcat(sA, sB);
	
		e_slot = cobj_slot;
		e_type = cobj_type;
		e_variant = cobj_variant;
		e_stack = cobj_stack;
		founditem = TRUE;
	}	
	
	for(eslot = self.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.slot_number == slotnumB)
			eslotB = eslot;
			
		if(eslotB)
			break;
	}
	
	if(!founditem || !eslotB)
		return;
	
	eslotB_type = eslotB.type;
	eslotB_variant = eslotB.variant;
	eslotB_stack = eslotB.stack;
	
	eslotB.type = e_type;
	eslotB.variant = e_variant;
	eslotB.stack = e_stack;
	
	e_type = eslotB_type;
	e_variant = eslotB_variant;
	e_stack = eslotB_stack;	
	
	if(e_type)
	{
		s = strcat(s, DT_OBJ_START);
		s = strcat(s, " ", DT_OBJ_CLASS, " ", ftos(CLASS_ITEM));
		s = strcat(s, " ", DT_OBJ_SLOT, " ", ftos(e_slot));
		s = strcat(s, " ", DT_OBJ_TYPE, " ", ftos(e_type));
		s = strcat(s, " ", DT_OBJ_VARIANT, " ", ftos(e_variant));
		s = strcat(s, " ", DT_OBJ_STACK, " ",  ftos(e_stack));
		s = strcat(s, " ", DT_OBJ_END, " ");
	}
	
	SetInventoryStringForContainer(self.containerobj, s);
	
	self.containerobj.SendFlags = self.containerobj.SendFlags | SFL_USE;
	eslotB.SendFlags = eslotB.SendFlags | SFL_ISNEW;
}

void Item_Get(entity e, float fromcontainerslot) =
{
	local float stacked, newslot, count, stackamount, e_stack, e_type, e_variant;
	local entity eslot;

	if(fromcontainerslot)
	{
		GetContainerSlotInfo(e.containerobj.inventory_string, fromcontainerslot-1);
		stackamount = cobj_stack;
		e_stack = cobj_stack;
		e_type = cobj_type;
		e_variant = cobj_variant;
	}
	else
	{
		stackamount = self.stack;
		e_stack = self.stack;
		e_type = self.type;
		e_variant = self.variant;
	}

	if(e_stack)
	for(eslot = e.list_inventorychain; eslot; eslot = eslot.inventorychain)
	{
		if(eslot.type == e_type)
		if(eslot.variant == e_variant)
		if(eslot.stack)
		if(eslot.stack < 999)
		{
			eslot.stack = eslot.stack+e_stack;
			
			e_stack = max(0, eslot.stack - 999);
			eslot.stack = min(999, eslot.stack);
			eslot.SendFlags = eslot.SendFlags | SFL_ISNEW;
	
			if(!e_stack)
			{
				stacked = TRUE;
				break;
			}
		}
		
		count+=1;
	}

	if(!stacked)
	{
		count = 0;
		for(eslot = e.list_inventorychain; eslot; eslot = eslot.inventorychain)
		{
			if(!eslot.type)
			{
				newslot = TRUE;
				stacked = TRUE;
				eslot.type = e_type;
				eslot.variant = e_variant;
				eslot.stack = e_stack;
				if(!fromcontainerslot)
					self.stack = 0;
				eslot.SendFlags = eslot.SendFlags | SFL_ISNEW;
				break;
			}
			
			count+=1;
		}		
	}
	
	if(newslot || (e_stack < stackamount))
	{
		TE_Sound(world, item_pickup_sound, 0, e.origin);	
		TE_CenterPrint_ItemPickup(e, stackamount-e_stack, e_type, e_variant);
	}
	
	if(!stacked)
	{
		e.touchtime = time+0.5;
		TE_CenterPrint(item_user, CPM_INVENTORYFULL);	
	}
	else
	if(fromcontainerslot)
	{
		string s = e.containerobj.inventory_string;
		string sA = substring(s, 0, cobj_charpos);
		string sB = substring(s, cobj_endcharpos, strlen(s)-cobj_endcharpos);
		s = strcat(sA, sB);
		SetInventoryStringForContainer(e.containerobj, s);
		e.containerobj.SendFlags = e.containerobj.SendFlags | SFL_USE;
	}
	else
		Remove(self);
}

void Item_Get_Use() =	{	Item_Get(item_user, 0);	}

void PostItemSmash() =
{
	self.movetype = MOVETYPE_TOSS;
}

void PostChestItemSpawn_SetSolid() =
{
	GetItemInfo(self.type, self.variant);
	iteminfo_spawnfunc();
	self.solid = SOLID_BBOX;
	self.movetype = MOVETYPE_TOSS;
}

void Item_Touch() =
{
	local float heightdiff, hitvel;

//	if(other == self.droppedby)
	if(other.class == CLASS_PLAYER)
	if(time < other.touchtime)
	{
		other.touchtime = time+0.5;
		return;
	}
	
	if(other.hingeent)
	if(other.hingeent.avelocity_x != 0)
	if(self.origin != self.lastorigin)
	{
		heightdiff = (self.origin_z+self.maxs_z)-other.hingeent.origin_z;
		hitvel = other.hingeent.avelocity_x;
		
		if(heightdiff >= other.liddiffofs && hitvel < 0)
			Func_oself(other, other.usefunc);
		self.velocity = '0 0 0';
		self.movetype = MOVETYPE_NONE;
		self.solid = SOLID_CORPSE;
		setorigin(self, self.lastorigin);
		if(heightdiff >= other.liddiffofs)// && hitvel < 0)
		{
			self.nextthink = time+frametime;
			self.think = PostChestItemSpawn_SetSolid;
		}
		else
		{
			self.nextthink = time+0.2;
			self.think = PostChestItemSpawn_SetSolid;
		}
		
		return;
	}

	if(other.class != CLASS_PLAYER)
		return;
		
	Item_Get(other, 0);
}

entity SpawnItem(entity e) =
{
	GetItemInfo(e.type, e.variant);
	Func_oself(e, iteminfo_spawnfunc);	
	
	e.class = CLASS_ITEM;
	e.solid = SOLID_BBOX;
	e.movetype = MOVETYPE_TOSS;
	e.touch = Item_Touch;
	e.usefunc = Item_Get_Use;
	e.savefunc = SaveItem;

	e.SendEntity = SendTossedObject;
	e.SendFlags = SFL_ISNEW;
	VelocityChain_Add(e);	
	e.velent_remove = TRUE;
	
	return e;
}

void GetItemInfoForRandomItem() =
{
	local float t, v;

	t = random();
	if(t <= 0.2)
		t = ITEM_WEAPON;
	else
	if(t <= 0.5)
		t = ITEM_AMMO;
	else
	if(t <= 0.8)
		t = ITEM_POTION;
	else
		t = ITEM_RUNE;
	
	GetItemInfo(t, 0);
	v = max(1, ceil(random()*iteminfo_numvariants));
	GetItemInfo(t, v);
	iteminfo_type = t;
	iteminfo_var = v;
}

void SpawnRandomItems(entity ai, vector itemorg, vector forceorg, vector dmgvel) =
{
	local void() spawnfunc;
	local vector vel, org;
	local float count, droppeditems, numitems, r, spawnchance;
	local entity e;
	
	if(!ai.numdroppeditems_max)
		numitems = 1;
	else
		numitems = ai.numdroppeditems_min + max(1, ceil(random()*(ai.numdroppeditems_max-ai.numdroppeditems_min)))-1;
	
	for(droppeditems = 0; droppeditems < numitems; )
	{
		if(!ai.numdroppeditems_max)
			droppeditems = 1;
	
		r = random();
		if(r <= 0.65 || ai.numdroppeditems_min)
		for(count = 0; count < item_numvariants*5; count+=1)
		{
			GetItemInfoForRandomItem();

			if(!iteminfo_spawnchance)
			{
				count-=1;
				continue;
			}
			
			r = random();
			if(r > iteminfo_spawnchance)
				continue;

			droppeditems+=1;
			e = spawn();
			e.type = iteminfo_type;
			e.variant = iteminfo_var;
			e.stack = iteminfo_stack;
			SpawnItem(e);
			
			org = itemorg+randomvec()*16;
			
			vel = dmgvel;
			vel_z = 0;
			vel = (normalize(org-forceorg)*0+normalize(vel)*1+randomvec()*0.25)*vlen(dmgvel)*0.5;
			vel_z = 300;
			
			setorigin(e, org);
			e.velocity = vel;
			e.angles_y = 179-random()*358;
			break;
		}
	}
}