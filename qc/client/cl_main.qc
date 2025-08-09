// --------------------------------------------------------------------------
// BEGIN REQUIRED CSQC FUNCTIONS

// CSQC_Init : Called every time the CSQC code is initialized (essentially at map load)
void CSQC_Init(void)
{
	languagefontscale = 1;
	
	precaches();
	Menu_Init();
	InitGridValues();
	
	PEF_TORCH_SMALL_FLAME			= particleeffectnum("PEF_TORCH_SMALL_FLAME");
	PEF_TORCH_SMALL_FLAME_SPARK		= particleeffectnum("PEF_TORCH_SMALL_FLAME_SPARK");
	PEF_TORCH_SMALL_FLAME_ASH		= particleeffectnum("PEF_TORCH_SMALL_FLAME_ASH");
	
	PEF_CAMPFIRE_LARGE_FLAME		= particleeffectnum("PEF_CAMPFIRE_LARGE_FLAME");
	PEF_CAMPFIRE_LARGE_FLAME_SPARK	= particleeffectnum("PEF_CAMPFIRE_LARGE_FLAME_SPARK");
	PEF_CAMPFIRE_LARGE_FLAME_ASH	= particleeffectnum("PEF_CAMPFIRE_LARGE_FLAME_ASH");	
	PEF_CAMPFIRE_LARGE_FLAME_SMOKE	= particleeffectnum("PEF_CAMPFIRE_LARGE_FLAME_SMOKE");
	
	PEF_ROCKET_TRAIL_SMOKE			= particleeffectnum("PEF_ROCKET_TRAIL_SMOKE");
	PEF_ROCKET_TRAIL_FLAME			= particleeffectnum("PEF_ROCKET_TRAIL_FLAME");
	PEF_GRENADE_TRAIL						= particleeffectnum("PEF_GRENADE_TRAIL");
//	PEF_BOMB_FUSE_SPARK				= particleeffectnum("PEF_BOMB_FUSE_SPARK");
//	PEF_BOMB_FUSE_SMOKE				= particleeffectnum("PEF_BOMB_FUSE_SMOKE");
	PEF_CELL_ELECTRICITY					= particleeffectnum("PEF_CELL_ELECTRICITY");
	PEF_CELL_ELECTRICITY2				= particleeffectnum("PEF_CELL_ELECTRICITY2");
	PEF_CELL_ELECTRICITY_HIT			= particleeffectnum("PEF_CELL_ELECTRICITY_HIT");
	PEF_LIGHTNING_HIT						= particleeffectnum("PEF_LIGHTNING_HIT");
	
	PEF_MUZZLEFLASH_SHOTGUN						= particleeffectnum("PEF_MUZZLEFLASH_SHOTGUN");
	PEF_MUZZLEFLASH_NAILGUN						= particleeffectnum("PEF_MUZZLEFLASH_NAILGUN");
	PEF_MUZZLEFLASH_GRENADELAUNCHER		= particleeffectnum("PEF_MUZZLEFLASH_GRENADELAUNCHER");
	PEF_MUZZLEFLASH_CELLGUN						= particleeffectnum("PEF_MUZZLEFLASH_CELLGUN");
	PEF_MUZZLEFLASH_LIGHTNINGGUN				= particleeffectnum("PEF_MUZZLEFLASH_LIGHTNINGGUN");
	
	PEF_HIT_BLOOD								= particleeffectnum("PEF_HIT_BLOOD");
	PEF_HIT_SPARK								= particleeffectnum("PEF_HIT_SPARK");
	PEF_HIT_DIRT									= particleeffectnum("PEF_HIT_DIRT");
	
	PEF_BOMB_EXPLODE				= particleeffectnum("PEF_BOMB_EXPLODE");
	PEF_SHOCKWAVE					= particleeffectnum("PEF_SHOCKWAVE");	
	PEF_SHOCKWAVE_END				= particleeffectnum("PEF_SHOCKWAVE_END");
	PEF_CEILING_DUST				= particleeffectnum("PEF_CEILING_DUST");
	PEF_FLOOR_SMOKE					= particleeffectnum("PEF_FLOOR_SMOKE");
	
	PEF_STONE_DUST_TRAIL			= particleeffectnum("PEF_STONE_DUST_TRAIL");
	PEF_SOIL_TRAIL					= particleeffectnum("PEF_SOIL_TRAIL");
	PEF_STONE_DUST_EXPLOSION		= particleeffectnum("PEF_STONE_DUST_EXPLOSION");
	PEF_SOIL_EXPLOSION				= particleeffectnum("PEF_SOIL_EXPLOSION");
	
	PEF_BLEED						= particleeffectnum("PEF_BLEED");
	PEF_BONEWOUND					= particleeffectnum("PEF_BONEWOUND");
	PEF_BONEWOUND_CHUNKS			= particleeffectnum("PEF_BONEWOUND_CHUNKS");
	
	char_name = zonecpy(char_name, cvar_string("cl_char_name"));
	char_filename = zonecpy(char_filename, cvar_string("cl_char_filename"));
	
	minimap_topleft = '-1 -1 0';
	
	InitSpellEffects();
	InitItemEffects();
	InitBodyParticleEffects();
	
//	InitializeRuneStrings();	
//	BuildMapTileCharacters();
	InitializeInventory();
	
	SetCurrentMenu(Draw_QuickBar);
	menu_quickbar = currentmenu;
	currentmenu.ESCFunc = ESCFunc_Ignore;
	
	localcmd("cd loop music/track1.ogg\n");
}
// CSQC_Shutdown : Called every time the CSQC code is shutdown (changing maps, quitting, etc)
void CSQC_Shutdown(void)
{
}
// CSQC_ConsoleCommand : Used to parse commands in the console that have been registered with the "registercmd" function
// Return value should be 1 if CSQC handled the command, otherwise return 0 to have the engine handle it.
float CSQC_ConsoleCommand(string strMessage)
{
	local float nReturn;
		nReturn = true;
		
	// Tokenize String
	tokenize(strMessage);
	
	// Acquire Command
	local string strCmd;
		strCmd = argv(0);
	
	switch(strCmd)
	{
		default:
			nReturn = false;
			break;
	}
	
	return nReturn;
}
// CSQC_InputEvent : Used to perform actions based on any key pressed or released by the client.
// Return value should be 1 if CSQC handled the key press, otherwise return 0 to have the key passed to the engine.
float CSQC_InputEvent(float inputstate, float inputx, float inputy)
{
/*	local float skipinput;

	if(inputstate < 2)
	switch(inputx)
	{
		case K_MOUSE1:	if(inputstate) tiltview -= tiltview & 1; else tiltview = tiltview | 1; break;
		case K_MOUSE2:	if(inputstate) tiltview -= tiltview & 2; else tiltview = tiltview | 2; break;
	}*/
	
	local float skipkey, keyreleased, key, ucskey;
	
	if(inputstate < 2)
	{
		keyreleased = inputstate;
		key = inputx;
		ucskey = inputy;
		
		InterfaceKeys(keyreleased, key, ucskey);

		if(!keyreleased)
			skipkey = !ServerKeys(key);	
	}
	
//	if(!skipkey)
//		serverkey();
	
	return skipkey;	
}

// END REQUIRED CSQC FUNCTIONS
// --------------------------------------------------------------------------

// --------------------------------------------------------------------------
// BEGIN OPTIONAL CSQC FUNCTIONS

// CSQC_Ent_Update : Called every frame that the server has indicated an update to the SSQC / CSQC entity has occured.
// The only parameter reflects if the entity is "new" to the client, meaning it just came into the client's PVS.

void CSQC_Ent_Update(float isnew) =
{
	float i;
	i = ReadByte();
	
	self.isshared = true;
	
	switch(i)
	{
		case ENT_PLAYER:						UpdatePlayer();				break;
		case ENT_BEAM:							UpdateBeam();				break;
		case ENT_TOSS:							UpdateTossedObject();	break;
		case ENT_PROJECTILE:				UpdateProjectile();			break;
		case ENT_AI:								UpdateAI();						break;
		case ENT_TILE:							UpdateTile();					break;
		case ENT_WOUND:						UpdateWound();				break;
		case ENT_OBJ:							UpdateObject();				break;
		case ENT_BODYPARTICLE:			UpdateBodyParticle();		break;
		case ENT_INVENTORYSLOT:		UpdateInventorySlot();		break;
		case ENT_SPELLBOOKSLOT:		UpdateSpellBookSlot();	break;
		case ENT_QUICKBARSLOT:			UpdateQuickBarSlot();		break;
	}
}

// CSQC_Ent_Remove : Called when the server requests a SSQC / CSQC entity to be removed.  Essentially call remove(self) as well.
void CSQC_Ent_Remove()
{
	Remove(self);
	remove(self);
}
// CSQC_Parse_StuffCmd : Provides the stuffcmd string in the first parameter that the server provided.  To execute standard behavior, simply execute localcmd with the string.
void CSQC_Parse_StuffCmd(string strMessage)
{	
	localcmd(strMessage);
}
// CSQC_Parse_Print : Provides the print string in the first parameter that the server provided.  To execute standard behavior, simply execute print with the string.
void CSQC_Parse_Print(string strMessage)
{
	print(strMessage);
}
// CSQC_Parse_CenterPrint : Provides the centerprint string in the first parameter that the server provided.  To execute standard behavior, simply execute cprint with the string.
void CSQC_Parse_CenterPrint(string strMessage)
{
	centerprint(strMessage);
}
// CSQC_Parse_TempEntity : Handles all temporary entity network data in the CSQC layer.
// You must ALWAYS first acquire the temporary ID, which is sent as a byte.
// Return value should be 1 if CSQC handled the temporary entity, otherwise return 0 to have the engine process the event.
float CSQC_Parse_TempEntity()
{
	local float bHandled;
		bHandled  = true;
	// Acquire TE ID
	local float nTEID;
		nTEID = ReadByte();
		
	switch(nTEID)
	{
		case TE_GETPLAYERINFO:							SendPlayerInfoToServer();								break;
		case TE_SAVECHARACTER:						SaveCharacter(ReadString());							break;
		
//		case TE_BLADEHITTOSOFT:			TE_BladeHit(TE_BLADEHITTOSOFT);		break;
//		case TE_BLADEHITTOSOLID:		TE_BladeHit(TE_BLADEHITTOSOLID);	break;
		case TE_CENTERPRINT:								TE_CenterPrintMessage();								break;
		case TE_CENTERPRINT_ITEMPICKUP:			TE_CenterPrintMessage_ItemPickup();			break;
		case TE_CENTERPRINT_ITEMUSED:			TE_CenterPrintMessage_ItemUsed();				break;	
		case TE_CENTERPRINT_RUNELEARNED:		TE_CenterPrintMessage_RuneLearned();		break;
		case TE_SOUND:											TE_Sound();														break;
		case TE_AREASPELL:									TE_AreaSpellEffect();										break;
		case TE_CHAINSPELL:								TE_ChainSpellEffect();										break;
		
		default:
			// No special logic for this temporary entity; return 0 so the engine can handle it
			bHandled = false;
			break;
	}
		
	return bHandled;
}