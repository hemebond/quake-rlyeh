void Precaceh_Assets_Items() =
{
	precache_sound(item_spawn_sound);
	precache_sound(item_pickup_sound);	
}

void Precache_Assets_Firearms() =
{
	precache_model(weapon_shotgun_model);
	precache_model(weapon_doublebarrelshotgun_model);
	precache_model(weapon_grenadelauncher_model);
	precache_model(weapon_rocketlauncher_model);
	precache_model(weapon_nailgun_model);
	precache_model(weapon_modifiednailgun_model);
	precache_model(weapon_cellgun_model);
	precache_model(weapon_lightninggun_model);
	
	precache_model(ammo_shell_model);	
	precache_model(ammo_nail_model);	
	precache_model(ammo_grenade_model);	
	precache_model(ammo_grenade_fired_model);
	precache_model(ammo_rocket_model);	
	precache_model(ammo_rocket_fired_model);	
	precache_model(ammo_cell_model);	
}

void Precache_Assets_Potion_Health() =
{
	precache_model(item_potion_health_model);
	precache_sound(item_use_potion_health_sound);
	precache_sound(item_use_potion_upgrade_health_sound);	
}

void Precache_Assets_Potion_Mana() =
{
	precache_model(item_potion_mana_model);
	precache_sound(item_use_potion_mana_sound);
	precache_sound(item_use_potion_upgrade_mana_sound);	
}

void Precache_Assets_MiscItems() =
{
	precache_model(item_misc_bag_model);
}

#ifdef CODE_CLIENT
float	PEF_ITEM_SPAWN;
float	PEF_UPGRADE_HEALTH;	
float	PEF_UPGRADE_MANA;

void InitItemEffects() =
{
	PEF_ITEM_SPAWN					= particleeffectnum("PEF_ITEM_SPAWN");
	PEF_UPGRADE_HEALTH				= particleeffectnum("PEF_UPGRADE_HEALTH");
	PEF_UPGRADE_MANA				= particleeffectnum("PEF_UPGRADE_MANA");
}
#endif

#ifdef CODE_SERVER
void Equip(float TYPE, float VAR) =
{
	if(TYPE == ITEM_WEAPON)
	{
		if(VAR == self.weapon)
			self.weapon = 0;
		else
			self.weapon = VAR;

		self.weaponframe_time = 0;
		
		self.SendFlags = self.SendFlags | SFL_REFRESH;
		setmodel(self.vwepent, GetVWepModel(VAR));
	}
	
}
#endif

#ifdef CODE_SERVER
float ItemUse_Axe() =
{
	Equip(ITEM_WEAPON, ITEM_WEAPON_AXE);
	return FALSE;
}
#endif

void ItemSpawn_Axe() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_WEAPON;
	self.variant = ITEM_WEAPON_AXE;
	setmodel(self, weapon_axe_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Shotgun() =
{
	Equip(ITEM_WEAPON, ITEM_WEAPON_SHOTGUN);
	return FALSE;
}
#endif

void ItemSpawn_Shotgun() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_WEAPON;
	self.variant = ITEM_WEAPON_SHOTGUN;
	setmodel(self, weapon_shotgun_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_DoubleBarrelShotgun() =
{
	Equip(ITEM_WEAPON, ITEM_WEAPON_DOUBLEBARRELSHOTGUN);
	return FALSE;
}
#endif

void ItemSpawn_DoubleBarrelShotgun() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_WEAPON;
	self.variant = ITEM_WEAPON_DOUBLEBARRELSHOTGUN;
	setmodel(self, weapon_doublebarrelshotgun_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Nailgun() =
{
	Equip(ITEM_WEAPON, ITEM_WEAPON_NAILGUN);
	return FALSE;
}
#endif

void ItemSpawn_Nailgun() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_WEAPON;
	self.variant = ITEM_WEAPON_NAILGUN;
	setmodel(self, weapon_nailgun_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_ModifiedNailgun() =
{
	Equip(ITEM_WEAPON, ITEM_WEAPON_MODIFIEDNAILGUN);
	return FALSE;
}
#endif

void ItemSpawn_ModifiedNailgun() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_WEAPON;
	self.variant = ITEM_WEAPON_MODIFIEDNAILGUN;
	setmodel(self, weapon_modifiednailgun_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_GrenadeLauncher() =
{
	Equip(ITEM_WEAPON, ITEM_WEAPON_GRENADELAUNCHER);
	return FALSE;
}
#endif

void ItemSpawn_GrenadeLauncher() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_WEAPON;
	self.variant = ITEM_WEAPON_GRENADELAUNCHER;
	setmodel(self, weapon_grenadelauncher_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_RocketLauncher() =
{
	Equip(ITEM_WEAPON, ITEM_WEAPON_ROCKETLAUNCHER);
	return FALSE;
}
#endif

void ItemSpawn_RocketLauncher() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_WEAPON;
	self.variant = ITEM_WEAPON_ROCKETLAUNCHER;
	setmodel(self, weapon_rocketlauncher_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_LightningGun() =
{
	Equip(ITEM_WEAPON, ITEM_WEAPON_LIGHTNINGGUN);
	return FALSE;
}
#endif

void ItemSpawn_LightningGun() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_WEAPON;
	self.variant = ITEM_WEAPON_LIGHTNINGGUN;
	setmodel(self, weapon_lightninggun_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Cellgun() =
{
	Equip(ITEM_WEAPON, ITEM_WEAPON_CELLGUN);
	return FALSE;
}
#endif

void ItemSpawn_Cellgun() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_WEAPON;
	self.variant = ITEM_WEAPON_CELLGUN;
	setmodel(self, weapon_cellgun_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

void ItemSpawn_Shell() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_AMMO;
	self.variant = ITEM_AMMO_SHELL;
	setmodel(self, ammo_shell_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

void ItemSpawn_Nail() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_AMMO;
	self.variant = ITEM_AMMO_NAIL;
	setmodel(self, ammo_nail_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Grenade() =
{
	TossGrenade('200 200 0');
	return TRUE;
}
#endif

void ItemSpawn_Grenade() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_AMMO;
	self.variant = ITEM_AMMO_GRENADE;
	setmodel(self, ammo_grenade_model);		
	self.eventfunc = Grenade_Event;
	
//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

void ItemSpawn_Rocket() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_AMMO;
	self.variant = ITEM_AMMO_ROCKET;
	setmodel(self, ammo_rocket_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

void ItemSpawn_Cell() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_AMMO;
	self.variant = ITEM_AMMO_CELL;
	setmodel(self, ammo_cell_model);		

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_MED;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_MED;
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Potion_Health() =
{
	if(self.health >= self.max_health)
		return FALSE;

	self.health = min(self.max_health, self.health+25);
	TE_Sound(self, "", SOUND_ITEM_USE_POTION_HEALTH, self.origin);
	
	return TRUE;
}
#endif

void ItemSpawn_Potion_Health() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_POTION;
	self.variant = ITEM_POTION_HEALTH;
	setmodel(self, item_potion_health_model);	

//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_SMALL;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_SMALL - '0 0 1';
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Potion_Mana() =
{
	if(self.mana >= self.max_mana)
		return FALSE;

	self.mana = min(self.max_mana, self.mana+25);
	TE_Sound(self, "", SOUND_ITEM_USE_POTION_MANA, self.origin);
	
	return TRUE;
}
#endif

void ItemSpawn_Potion_Mana() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_POTION;
	self.variant = ITEM_POTION_MANA;
	setmodel(self, item_potion_mana_model);		
	
//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_SMALL;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_SMALL - '0 0 1';
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Potion_Upgrade_Health() =
{
	if(self.max_health >= 400)
		return FALSE;
		
	self.max_health = self.max_health+10;
	TE_Sound(self, "", SOUND_ITEM_USE_POTION_UPGRADE_HEALTH, self.origin);
	
	return TRUE;
}
#endif

void ItemSpawn_Potion_Upgrade_Health() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_POTION;
	self.variant = ITEM_POTION_UPGRADE_HEALTH;
	setmodel(self, item_potion_health_model);		
	
	#ifdef CODE_CLIENT
	self.(particle_effects[0]) = PEF_UPGRADE_HEALTH;
	self.light_lev = 60;
//	self.light_shake = '0.5 0.5 0.5';
//	self.light_shake_interval = 0.05;
	self.color = '1 0 0'*0.3;
	self.pflags = PFLAGS_FULLDYNAMIC;	
	EffectChain_Add(self);	
	#endif
	
//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_SMALL;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_SMALL - '0 0 1';
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Potion_Upgrade_Mana() =
{
	if(self.max_mana >= 400)
		return FALSE;

	self.max_mana = self.max_mana+10;
	TE_Sound(self, "", SOUND_ITEM_USE_POTION_UPGRADE_MANA, self.origin);	
	
	return TRUE;
}
#endif

void ItemSpawn_Potion_Upgrade_Mana() =
{
//	BASIC ENTITY SETUP	
	self.type = ITEM_POTION;
	self.variant = ITEM_POTION_UPGRADE_MANA;
	setmodel(self, item_potion_mana_model);		
	
	#ifdef CODE_CLIENT
	self.(particle_effects[0]) = PEF_UPGRADE_MANA;
	self.light_lev = 60;
//	self.light_shake = '0.5 0.5 0.5';
//	self.light_shake_interval = 0.05;
	self.color = '0 0 1'*0.3;
	self.pflags = PFLAGS_FULLDYNAMIC;	
	EffectChain_Add(self);	
	#endif	
	
//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_SMALL;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_SMALL - '0 0 1';
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Rune(float runetype, float runevar) =
{
	local float flagfield, rf_c, rf_f, rf_e;

	rf_c = self.spellrunes_control;
	rf_f = self.spellrunes_fork;
	rf_e = self.spellrunes_element;
	
	if(runetype == RUNETYPE_CONTROL)
		self.spellrunes_control = self.spellrunes_control | runevar;
	else
	if(runetype == RUNETYPE_FORK)
		self.spellrunes_fork = self.spellrunes_fork | runevar;
	else
	if(runetype == RUNETYPE_ELEMENT)
		self.spellrunes_element = self.spellrunes_element | runevar;
	
	if(self.spellrunes_control == rf_c)
	if(self.spellrunes_fork == rf_f)
	if(self.spellrunes_element == rf_e)
		return FALSE;
	
	TE_CenterPrint_RuneLearned(self, runetype, runevar);	
	
	return 2;
}
#endif

void ItemSpawn_Rune(string mdl) =
{
//	BASIC ENTITY SETUP	
	setmodel(self, mdl);		
	
//	STATS	
	#ifdef CODE_SERVER
	self.mins = self.mins_z*'0 0 1' + MINS_ITEM_SMALL;
	self.maxs = self.maxs_z*'0 0 1' + MAXS_ITEM_SMALL - '0 0 1';
	setsize(self, self.mins, self.maxs);	
	#endif
}

#ifdef CODE_SERVER
float ItemUse_Rune_Self() =			{	return ItemUse_Rune(RUNETYPE_CONTROL, RUNE_CTRL_SELF);		}
float ItemUse_Rune_Touch() =			{	return ItemUse_Rune(RUNETYPE_CONTROL, RUNE_CTRL_TOUCH);		}
float ItemUse_Rune_Throw() =		{	return ItemUse_Rune(RUNETYPE_CONTROL, RUNE_CTRL_THROW);		}
float ItemUse_Rune_Fly() =				{	return ItemUse_Rune(RUNETYPE_CONTROL, RUNE_CTRL_FLY);		}
float ItemUse_Rune_Guide() =			{	return ItemUse_Rune(RUNETYPE_CONTROL, RUNE_CTRL_GUIDE);		}
float ItemUse_Rune_Direct() =			{	return ItemUse_Rune(RUNETYPE_CONTROL, RUNE_CTRL_DIRECT);		}
float ItemUse_Rune_Split() =			{	return ItemUse_Rune(RUNETYPE_FORK, RUNE_FORK_SPLIT);		}
float ItemUse_Rune_Repeat() =		{	return ItemUse_Rune(RUNETYPE_FORK, RUNE_FORK_REPEAT);		}
float ItemUse_Rune_Chain() =			{	return ItemUse_Rune(RUNETYPE_FORK, RUNE_FORK_CHAIN);		}
float ItemUse_Rune_Area() =			{	return ItemUse_Rune(RUNETYPE_FORK, RUNE_FORK_AREA);		}
float ItemUse_Rune_Earth() =			{	return ItemUse_Rune(RUNETYPE_ELEMENT, RUNE_ELEMENT_EARTH);		}
float ItemUse_Rune_Wind() =			{	return ItemUse_Rune(RUNETYPE_ELEMENT, RUNE_ELEMENT_WIND);		}
float ItemUse_Rune_Fire() =			{	return ItemUse_Rune(RUNETYPE_ELEMENT, RUNE_ELEMENT_FIRE);		}
float ItemUse_Rune_Water() =			{	return ItemUse_Rune(RUNETYPE_ELEMENT, RUNE_ELEMENT_WATER);		}
float ItemUse_Rune_Electricty() =	{	return ItemUse_Rune(RUNETYPE_ELEMENT, RUNE_ELEMENT_ELECTRICITY);		}
float ItemUse_Rune_Life() =			{	return ItemUse_Rune(RUNETYPE_ELEMENT, RUNE_ELEMENT_LIFE);		}
float ItemUse_Rune_Death() =			{	return ItemUse_Rune(RUNETYPE_ELEMENT, RUNE_ELEMENT_DEATH);		}
float ItemUse_Rune_Space() =		{	return ItemUse_Rune(RUNETYPE_ELEMENT, RUNE_ELEMENT_SPACE);		}
#endif

void ItemSpawn_Rune_Self() =			{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Touch() =		{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Throw() =		{	ItemSpawn_Rune(item_misc_bag_model);		}	
void ItemSpawn_Rune_Fly() =				{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Guide() =		{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Direct() =		{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Ground() =		{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Repeat() =		{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Split() =			{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Chain() =		{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Area() =			{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Earth() =			{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Wind() =			{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Fire() =			{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Water() =		{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Electricty() =	{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Life() =			{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Death() =		{	ItemSpawn_Rune(item_misc_bag_model);		}
void ItemSpawn_Rune_Space() =		{	ItemSpawn_Rune(item_misc_bag_model);		}

void GetItemInfo(float TYPE, float VAR) =
{
	iteminfo_numvariants = 0;
	iteminfo_name = "";
	iteminfo_icon = "";
	iteminfo_description = "";
	iteminfo_spawnchance = 0;
	iteminfo_size = 0;
	iteminfo_stack = 0;
	iteminfo_spawnfunc = SUB_Null;
	iteminfo_usefunc = SUB_Null;

	if(TYPE == ITEM_WEAPON)
	{
		iteminfo_numvariants = 8;
	
		switch(VAR)
		{
			case ITEM_WEAPON_AXE:
				#ifdef CODE_CLIENT
				iteminfo_name = "Rusty Axe";
				iteminfo_icon = "gfx/items/weapon_axe.tga";
				iteminfo_description = "Slashing weapon. Deals 20 damage per strike.";
				#endif			
				iteminfo_spawnchance = 0.4;	
				iteminfo_size = 1;
				iteminfo_stack = 0;
				iteminfo_spawnfunc = ItemSpawn_Axe;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Axe;
				#endif						
				break;		

			case ITEM_WEAPON_SHOTGUN:
				#ifdef CODE_CLIENT
				iteminfo_name = "Shotgun";
				iteminfo_icon = "gfx/items/weapon_shotgun.tga";
				iteminfo_description = "Firearm. Fires shells.";
				#endif			
				iteminfo_spawnchance = 0.2;	
				iteminfo_size = 1;
				iteminfo_stack = 0;
				iteminfo_spawnfunc = ItemSpawn_Shotgun;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Shotgun;
				#endif			
				break;		
				
			case ITEM_WEAPON_DOUBLEBARRELSHOTGUN:
				#ifdef CODE_CLIENT
				iteminfo_name = "Double Barrel Shotgun";
				iteminfo_icon = "gfx/items/weapon_doublebarrelshotgun.tga";
				iteminfo_description = "Firearm. Fires 2 shells at once.";
				#endif			
				iteminfo_spawnchance = 0.16;	
				iteminfo_size = 1;
				iteminfo_stack = 0;
				iteminfo_spawnfunc = ItemSpawn_DoubleBarrelShotgun;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_DoubleBarrelShotgun;
				#endif				
				break;	
				
			case ITEM_WEAPON_NAILGUN:
				#ifdef CODE_CLIENT
				iteminfo_name = "Nail Gun";
				iteminfo_icon = "gfx/items/weapon_nailgun.tga";
				iteminfo_description = "Firearm. Fires nails at a rapid rate.";
				#endif			
				iteminfo_spawnchance = 0.15;	
				iteminfo_size = 1;
				iteminfo_stack = 0;
				iteminfo_spawnfunc = ItemSpawn_Nailgun;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Nailgun;
				#endif				
				break;	

			case ITEM_WEAPON_MODIFIEDNAILGUN:
				#ifdef CODE_CLIENT
				iteminfo_name = "Modified Nail Gun";
				iteminfo_icon = "gfx/items/weapon_modifiednailgun.tga";
				iteminfo_description = "Firearm. Fires nails at a very rapid rate and increased force.";
				#endif			
				iteminfo_spawnchance = 0.075;	
				iteminfo_size = 1;
				iteminfo_stack = 0;
				iteminfo_spawnfunc = ItemSpawn_ModifiedNailgun;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_ModifiedNailgun;
				#endif				
				break;		

			case ITEM_WEAPON_GRENADELAUNCHER:
				#ifdef CODE_CLIENT
				iteminfo_name = "Grenade Launcher";
				iteminfo_icon = "gfx/items/weapon_grenadelauncher.tga";
				iteminfo_description = "Firearm. Fires grenades.";
				#endif			
				iteminfo_spawnchance = 0.05;	
				iteminfo_size = 1;
				iteminfo_stack = 0;
				iteminfo_spawnfunc = ItemSpawn_GrenadeLauncher;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_GrenadeLauncher;
				#endif				
				break;					
				
			case ITEM_WEAPON_ROCKETLAUNCHER:
				#ifdef CODE_CLIENT
				iteminfo_name = "Rocket Launcher";
				iteminfo_icon = "gfx/items/weapon_rocketlauncher.tga";
				iteminfo_description = "Firearm. Fires rockets.";
				#endif			
				iteminfo_spawnchance = 0.04;	
				iteminfo_size = 1;
				iteminfo_stack = 0;
				iteminfo_spawnfunc = ItemSpawn_RocketLauncher;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_RocketLauncher;
				#endif				
				break;	

			case ITEM_WEAPON_CELLGUN:
				#ifdef CODE_CLIENT
				iteminfo_name = "Cell Gun";
				iteminfo_icon = "gfx/items/weapon_cellgun.tga";
				iteminfo_description = "Firearm. Fires cell charges at a rapid rate.";
				#endif			
				iteminfo_spawnchance = 0.03;	
				iteminfo_size = 1;
				iteminfo_stack = 0;
				iteminfo_spawnfunc = ItemSpawn_Cellgun;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Cellgun;
				#endif				
				break;				

			case ITEM_WEAPON_LIGHTNINGGUN:
				#ifdef CODE_CLIENT
				iteminfo_name = "Lightning Gun";
				iteminfo_icon = "gfx/items/weapon_lightninggun.tga";
				iteminfo_description = "Firearm. Fires an arc of electricity using cell charges.";
				#endif			
				iteminfo_spawnchance = 0.02;	
				iteminfo_size = 1;
				iteminfo_stack = 0;
				iteminfo_spawnfunc = ItemSpawn_LightningGun;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_LightningGun;
				#endif				
				break;						
		}
	}
	else
	if(TYPE == ITEM_AMMO)
	{
		iteminfo_numvariants = 5;
		
		switch(VAR)
		{
			case ITEM_AMMO_SHELL:
			#ifdef CODE_CLIENT
			iteminfo_name = "Shells";
			iteminfo_icon = "gfx/items/ammo_shells.tga";
			iteminfo_description = "Ammo for shotguns.";
			#endif				
			iteminfo_spawnchance = 1;	
			iteminfo_size = 1;
			iteminfo_stack = 10;
			iteminfo_spawnfunc = ItemSpawn_Shell;
			break;
			
			case ITEM_AMMO_NAIL:
			#ifdef CODE_CLIENT
			iteminfo_name = "Nails";
			iteminfo_icon = "gfx/items/ammo_nails.tga";
			iteminfo_description = "Nine inch long nails. Ammo for nail guns.";
			#endif				
			iteminfo_spawnchance = 1;	
			iteminfo_size = 1;
			iteminfo_stack = 20;
			iteminfo_spawnfunc = ItemSpawn_Nail;
			break;
			
			case ITEM_AMMO_GRENADE:
			#ifdef CODE_CLIENT
			iteminfo_name = "Grenades";
			iteminfo_icon = "gfx/items/ammo_grenades.tga";
			iteminfo_description = "Deals up to 200 physical and 1 structural damage in a 300 unit radius. Can be used as ammo for grenade launchers, or thrown by hand.";
			#endif				
			iteminfo_spawnchance = 1;	
			iteminfo_size = 1;
			iteminfo_stack = 1;
			iteminfo_spawnfunc = ItemSpawn_Grenade;
			#ifdef CODE_SERVER
			iteminfo_usefunc = ItemUse_Grenade;
			#endif
			break;
			
			case ITEM_AMMO_ROCKET:
			#ifdef CODE_CLIENT
			iteminfo_name = "Rockets";
			iteminfo_icon = "gfx/items/ammo_rockets.tga";
			iteminfo_description = "Ammo for rocket launchers.";
			#endif				
			iteminfo_spawnchance = 1;	
			iteminfo_size = 1;
			iteminfo_stack = 1;
			iteminfo_spawnfunc = ItemSpawn_Rocket;
			break;

			case ITEM_AMMO_CELL:
			#ifdef CODE_CLIENT
			iteminfo_name = "Cells";
			iteminfo_icon = "gfx/items/ammo_cells.tga";
			iteminfo_description = "Ammo for cell guns and lightning guns.";
			#endif				
			iteminfo_spawnchance = 1;	
			iteminfo_size = 1;
			iteminfo_stack = 2;
			iteminfo_spawnfunc = ItemSpawn_Cell;
			break;
		}
	}
	else
	if(TYPE == ITEM_POTION)
	{
		iteminfo_numvariants = 2;
	
		switch(VAR)
		{
			case ITEM_POTION_HEALTH:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Med Kit";
				iteminfo_icon = "gfx/items/medkit.tga";
				iteminfo_description = "Restores 25 health instantly.";
				#endif
				iteminfo_spawnchance = 0.3;
				iteminfo_size = 1;
				iteminfo_stack = 1;
				iteminfo_spawnfunc = ItemSpawn_Potion_Health;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Potion_Health;
				#endif				
				break;		
				
			case ITEM_POTION_MANA:		
				#ifdef CODE_CLIENT
				iteminfo_name = "Mana Relic";
				iteminfo_icon = "gfx/items/mana.tga";
				iteminfo_description = "Restores 25 mana instantly.";
				#endif
				iteminfo_spawnchance = 0.3;
				iteminfo_size = 1;
				iteminfo_stack = 1;
				iteminfo_spawnfunc = ItemSpawn_Potion_Mana;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Potion_Mana;
				#endif				
				break;		
				
		/*	case ITEM_POTION_UPGRADE_HEALTH:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Vitality Potion";
				iteminfo_icon = "gfx/items/ico_vitalitypotion.tga";
				iteminfo_description = "Permanently increases health by 10 points.";
				#endif				
				iteminfo_spawnchance = 0.006;
				iteminfo_size = 1;
				iteminfo_stack = 1;
				iteminfo_spawnfunc = ItemSpawn_Potion_Upgrade_Health;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Potion_Upgrade_Health;
				#endif				
				break;		
				
			case ITEM_POTION_UPGRADE_MANA:
				#ifdef CODE_CLIENT
				iteminfo_name = "Energy Potion";
				iteminfo_icon = "gfx/items/ico_energypotion.tga";
				iteminfo_description = "Permanently increases mana by 10 points.";
				#endif					
				iteminfo_spawnchance = 0.006;
				iteminfo_size = 1;
				iteminfo_stack = 1;
				iteminfo_spawnfunc = ItemSpawn_Potion_Upgrade_Mana;
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Potion_Upgrade_Mana;
				#endif				
				break;			*/		
		}
	}	
	else
	if(TYPE == ITEM_RUNE)
	{
		iteminfo_numvariants = 18;
		iteminfo_size = 1;
		iteminfo_stack = 1;	
	
		switch(VAR)
		{
			case ITEM_RUNE_CTRL_SELF:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Control Rune: Self";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Control Rune: Self.";
				#endif
		//		iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Self;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Self;
				#endif				
				break;
				
			case ITEM_RUNE_CTRL_TOUCH:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Control Rune: Touch";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Control Rune: Touch.";
				#endif
		//		iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Touch;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Touch;
				#endif				
				break;
				
			case ITEM_RUNE_CTRL_THROW:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Control Rune: Throw";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Control Rune: Throw.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Throw;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Throw;
				#endif				
				break;
				
			case ITEM_RUNE_CTRL_FLY:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Control Rune: Fly";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Control Rune: Fly.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Fly;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Fly;
				#endif				
				break;
				
			case ITEM_RUNE_CTRL_GUIDE:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Control Rune: Guide";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Control Rune: Guide.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Guide;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Guide;
				#endif				
				break;
				
			case ITEM_RUNE_CTRL_DIRECT:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Control Rune: Direct";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Control Rune: Direct.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Direct;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Direct;
				#endif				
				break;
				
			case ITEM_RUNE_FORK_SPLIT:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Fork Rune: Split";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Fork Rune: Split.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Split;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Split;
				#endif				
				break;
	
			case ITEM_RUNE_FORK_REPEAT:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Fork Rune: Repeat";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Fork Rune: Repeat.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Repeat;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Repeat;
				#endif				
				break;
	
			case ITEM_RUNE_FORK_CHAIN:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Fork Rune: Chain";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Fork Rune: Chain.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Chain;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Chain;
				#endif				
				break;
				
			case ITEM_RUNE_FORK_AREA:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Fork Rune: Area";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Fork Rune: Area.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Area;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Area;
				#endif				
				break;
				
			case ITEM_RUNE_ELEMENT_EARTH:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Element Rune: Earth";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Element Rune: Self.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Earth;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Earth;
				#endif				
				break;
				
			case ITEM_RUNE_ELEMENT_WIND:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Element Rune: Wind";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Element Rune: Wind.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Wind;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Wind;
				#endif				
				break;
				
			case ITEM_RUNE_ELEMENT_FIRE:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Element Rune: Fire";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Element Rune: Fire.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Fire;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Fire;
				#endif				
				break;
				
			case ITEM_RUNE_ELEMENT_WATER:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Element Rune: Water";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Element Rune: Water.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Water;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Water;
				#endif				
				break;
				
			case ITEM_RUNE_ELEMENT_ELECTRICITY:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Element Rune: Electricty";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Element Rune: Electricty.";
				#endif
				iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Electricty;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Electricty;
				#endif				
				break;
				
			case ITEM_RUNE_ELEMENT_LIFE:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Element Rune: Life";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Element Rune: Life.";
				#endif
	//			iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Life;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Life;
				#endif				
				break;
				
			case ITEM_RUNE_ELEMENT_DEATH:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Element Rune: Death";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Element Rune: Death.";
				#endif
	//			iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Death;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Death;
				#endif				
				break;

			case ITEM_RUNE_ELEMENT_SPACE:	
				#ifdef CODE_CLIENT
				iteminfo_name = "Element Rune: Space";
				iteminfo_icon = "gfx/items/ico_bag.tga";
				iteminfo_description = "Use to learn Element Rune: Space.";
				#endif
	//			iteminfo_spawnchance = 0.05;
				iteminfo_spawnfunc = ItemSpawn_Rune_Space;	
				#ifdef CODE_SERVER
				iteminfo_usefunc = ItemUse_Rune_Space;
				#endif				
				break;				
		}
	}
}

/*void SetupItemVariant(float VAR, void() precache_func, void() spawn_func, float spawn_chance) =
{
	if(precache_func != SUB_Null)
		precache_func();
	spawnfunc_item[VAR-1] = spawn_func;	
	#ifdef CODE_SERVER
		spawnchance_item[VAR-1] = spawn_chance;
	#endif
	item_numvariants+=1;
}*/

void Prepare_Assets_Items() =
{
	Precaceh_Assets_Items();
/*	SetupItemVariant(ITEM_BOMB, Precache_Assets_Bomb, ItemSpawn_Bomb, 1);
	SetupItemVariant(ITEM_SWORD, Precache_Assets_Sword, SUB_Null, 0);
	SetupItemVariant(ITEM_POTION_HEALTH, Precache_Assets_Potion_Health, ItemSpawn_Potion_Health, 0.3);
	SetupItemVariant(ITEM_POTION_MANA, Precache_Assets_Potion_Mana, ItemSpawn_Potion_Mana, 0.3);
	SetupItemVariant(ITEM_UPGRADE_HEALTH, SUB_Null, ItemSpawn_Upgrade_Health, 0.006);
	SetupItemVariant(ITEM_UPGRADE_MANA, SUB_Null, ItemSpawn_Upgrade_Mana, 0.006);	*/
	
	Precache_Assets_Firearms();
	Precache_Assets_Potion_Health();
	Precache_Assets_Potion_Mana();
	Precache_Assets_MiscItems();
	item_numvariants = 10;
}
/*
#ifdef CODE_SERVER
void CallSpawnItemForVariant(entity e, float itemvar) =
{
	switch(itemvar)
	{
		case ITEM_BOMB:					SpawnItem(e, ItemSpawn_Bomb);					break;
		case ITEM_POTION_HEALTH:		SpawnItem(e, ItemSpawn_Potion_Health);			break;
		case ITEM_POTION_MANA:			SpawnItem(e, ItemSpawn_Potion_Mana);			break;
		
		
	}
}
#endif
*/

#ifdef CODE_SERVER
float	SendInventorySlot(entity viewer, float sendflags) =
{
	WriteByte(MSG_ENTITY, ENT_INVENTORYSLOT);
	WriteByte(MSG_ENTITY, self.slot_number);
	WriteShort(MSG_ENTITY, self.stack);
	WriteByte(MSG_ENTITY, self.type);
	WriteByte(MSG_ENTITY, self.variant);
	
	return TRUE;
}

float SendSpellBookSlot(entity viewer, float sendflags) =
{
	WriteByte(MSG_ENTITY, ENT_SPELLBOOKSLOT);
	WriteByte(MSG_ENTITY, self.slot_number);
	WriteByte(MSG_ENTITY, self.spellbookid);
	WriteString(MSG_ENTITY, self.spell_runestring);
	
	return TRUE;
}

float	SendQuickBarSlot(entity viewer, float sendflags) =
{
	WriteByte(MSG_ENTITY, ENT_QUICKBARSLOT);
	WriteByte(MSG_ENTITY, self.slot_number);
	WriteByte(MSG_ENTITY, self.qbclass);
	WriteByte(MSG_ENTITY, self.type);
	WriteByte(MSG_ENTITY, self.variant);
	WriteByte(MSG_ENTITY, self.spellbookid);
	
	return TRUE;
}
#endif

void InitializeInventory() =
{
	local entity e;
	local float count;
	
	for(count = 0; count < 25; count+=1)
	{
		e = spawn();
		e.slot_number = 25-count-1;
		
		#ifdef CODE_SERVER
			setmodel(e, "null");
			e.drawonlytoclient = self;
			e.effects = e.effects | EF_NODEPTHTEST;
			e.SendEntity = SendInventorySlot;
			InventoryChain_Add(self, e);
		#endif
		
		#ifdef CODE_CLIENT
			InventoryChain_Add(e);
		#endif
	}
	
	#ifdef CODE_CLIENT
	for(count = 0; count < 25; count+=1)
	{
		e = spawn();
		e.slot_number = 25-count-1;	
		ContainerInventoryChain_Add(e);
	}
	#endif
		
	for(count = 0; count < 25; count+=1)
	{
		e = spawn();
		e.slot_number = 25-count-1;
		
		#ifdef CODE_SERVER
			setmodel(e, "null");
			e.drawonlytoclient = self;
			e.effects = e.effects | EF_NODEPTHTEST;
			e.SendEntity = SendSpellBookSlot;
			SpellBookChain_Add(self, e);
		#endif
		
		#ifdef CODE_CLIENT
			SpellBookChain_Add(e);
		#endif
	}	
	
	for(count = 0; count < 10; count+=1)
	{
		e = spawn();
		e.slot_number = 10-count-1;
		
		#ifdef CODE_SERVER
			setmodel(e, "null");
			e.drawonlytoclient = self;
			e.effects = e.effects | EF_NODEPTHTEST;
			e.SendEntity = SendQuickBarSlot;
			QuickBarChain_Add(self, e);			
		#endif
		
		#ifdef CODE_CLIENT
			QuickBarChain_Add(e);
		#endif
	}	
}