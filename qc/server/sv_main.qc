/*
+----+
|Main|
+=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-+
| Contains some 'base' subroutines. As a general rule nothing in this file   |
| does much, except to setup basic variables and entities.                   |
+=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-+
*/

void LightStyles_setup(); // Entities/Lights.QC

void main() = {}

void worldspawn() =
{
	local string line;

	precaches();
	
	LightStyles_setup();
	
	world_name			= zonecpy(world_name, cvar_string("dungeon_gen_name"));
	
//	MAXGENERATEDTILES			= cvar("dungeon_gen_maxgeneratedtiles");
//	MAXGENERATEDTILESPERFLOOR = cvar("dungeon_gen_maxgeneratedtilesperfloor");
	MAXGENERATEDTILESPERTICK	= cvar("dungeon_gen_maxgeneratedtilespertick");
	TILEGENERATIONTICKRATE		= cvar("dungeon_gen_tilegenerationtickrate");
	CHANCE_ROOMSPLIT			= cvar("dungeon_gen_chance_roomsplit");
	CHANCE_HALLSPLIT			= cvar("dungeon_gen_chance_hallsplit");	
//	CHANCE_SURFACESPLIT	= cvar("dungeon_gen_chance_surfacesplit");
//	CHANCE_CREATEROOM			= cvar("dungeon_gen_chance_createroom");
	CHANCE_CREATEROOMFROMROOM		= cvar("dungeon_gen_chance_createroomfromroom");
	CHANCE_CREATEROOMFROMHALL		= cvar("dungeon_gen_chance_createroomfromhall");		
	CHANCE_STRAIGHTHALLS		= cvar("dungeon_gen_chance_straighthalls");
	CHANCE_HALLDOOR				= cvar("dungeon_gen_chance_halldoor");
	
	InitGridValues();
	
//	InitializeRuneStrings();
	
	addstat(STAT_VWEPFRAME, 2, vwepframe);
	
	addstat(STAT_CHUNK_LEFT, 2, chunk_topleft_x);
	addstat(STAT_CHUNK_TOP, 2, chunk_topleft_y);
	
	addstat(STAT_HEALTH_MAX, 2, max_health);
	addstat(STAT_MANA, 2, mana);
	addstat(STAT_MANA_MAX, 2, max_mana);
	addstat(STAT_SPELL_INTENSITY, 8, spell_intensity);	

	addstat(STAT_BOMBS_NUM, 2, inventory_bombs);
	addstat(STAT_POTIONS_HEALTH_NUM, 2, inventory_potions_health);
	addstat(STAT_POTIONS_MANA_NUM, 2, inventory_potions_mana);
	
	addstat(STAT_BLURTIME, 8, blurtime);
	addstat(STAT_BLURTIME_START, 8, blurtime_start);
	addstat(STAT_BLURINTENSITY_START, 2, blurintensity_start);
	
//	addstat(STAT_HEALTHBLURDECREASETIME_TIME, 8, blur_healthblurdecreasetime_time);
//	addstat(STAT_HEALTHBLURDECREASETIME, 8, blur_healthblurdecreasetime);
	
	addstat(STAT_VWEPOFSX, 8, vwepofs_x);
	addstat(STAT_VWEPOFSY, 8, vwepofs_y);
	addstat(STAT_VWEPOFSZ, 8, vwepofs_z);
	
	addstat(STAT_DEATHTIME, 8, blur_death_time);
	
	addstat(STAT_RETICLEFLAGS, 2, reticleflags);
	
	addstat(STAT_WORLDITEM_TYPE, 2, worlditem_type);
	addstat(STAT_WORLDITEM_VARIANT, 2, worlditem_variant);	
	addstat(STAT_WORLDITEM_STACK, 2, worlditem_stack);	
	addstat(STAT_WORLDITEM_TIME, 8, worlditem_time);	
	
	addstat(STAT_RUNEFLAGS_CONTROL, 2, spellrunes_control);
	addstat(STAT_RUNEFLAGS_FORK, 2, spellrunes_fork);
	addstat(STAT_RUNEFLAGS_ELEMENT, 2, spellrunes_element);	
	

	local float file, worldid;
	local string filename;
	
	filename = strcat("worlds/_", uri_escape(world_name), "/worldinfo.dat");
	file = FileOpen(filename, FILE_READ);
	
	if(file == -1)
		InitializeDungeonGeneration();
	else
	{
		world_initialized = TRUE;
		for(line = fgets(file); line; line = fgets(file))
		{
			tokenize(line);
			switch(argv(0))
			{
				 case "NEWWORLD": 
					world_initialized = FALSE;
					MAXGENERATEDTILESFORSURFACE = stof(argv(1));
					CHANCE_SURFACESPLIT = stof(argv(2));
					MAXGENERATEDDUNGEONS = stof(argv(3));
					MAXGENERATEDTILESPERFLOOR = stof(argv(4));
					MAXGENERATEDRAMPSDOWNPERFLOOR = stof(argv(5));
					MAXGENERATEDFLOORS = stof(argv(6));
					InitializeDungeonGeneration();
					break;
					
				case "WORLD_ID":
					world_id = zonecpy(world_id, argv(1));
					break;
					
				case "WORLD_VERSION":
					world_version = zonecpy(world_version, argv(1));
					break;
					
				case "WORLD_TIME":
					worldtime = stof(argv(1));
					break;
					
				case "WORLD_NEWAREANUM":
					newareanum = stof(argv(1));
					break;
			}
		}
		
		fclose(file);
	}	
}

void SaveWorldInfo() =
{
		local float file;
		local string filename;
	
		filename = strcat("worlds/_", uri_escape(world_name), "/worldinfo.dat");

		file = FileOpen(filename, FILE_WRITE);
		fputs(file, strcat("WORLD_ID \"", world_id, "\"\n"));
		fputs(file, strcat("WORLD_VERSION ", world_version, "\n"));
		fputs(file, strcat("WORLD_TIME ", ftos(worldtime), "\n"));
		fputs(file, strcat("WORLD_NEWAREANUM ", ftos(newareanum), "\n"));
		fclose(file);	
}

void SetNewParms() = {}
	
void SetChangeParms() = {}
	
void StartFrame() =
{
	lastframetime = lastframetime_set;
	lastframetime_set = frametime;

	if(buf_roomgenerationchain)
	if(time > roomgenerationtime)	
	{
		roomgenerationtime = time+TILEGENERATIONTICKRATE;
		CreateDungeonAreas();
	}
	
	if(world_initialized)
		worldtime+=frametime;
	
	UpdateVelocityEnts();
}
	