string	spell_charge_sound = "sounds/spells/spell_charge.wav";
string	spell_fireball_cast1_sound = "sounds/spells/fireball_cast01.wav";
string	spell_fireball_direct1_sound = "sounds/spells/fireball_direct01.wav";
string	spell_fireball_fly1_sound = "sounds/spells/fireball_fly01.wav";
string	spell_fireball_impact1_sound = "sounds/spells/fireball_impact01.wav";
string	spell_icewind_cast1_sound = "sounds/spells/icespell_cast01.wav";
string	spell_icewind_impact1_sound = "sounds/spells/icespell_impact01.wav";

void Prepare_Assets_Spells() =
{
	precache_sound(spell_charge_sound);
	precache_sound(spell_fireball_cast1_sound);
	precache_sound(spell_fireball_direct1_sound);
	precache_sound(spell_fireball_fly1_sound);
	precache_sound(spell_fireball_impact1_sound);
	precache_sound(spell_icewind_cast1_sound);
	precache_sound(spell_icewind_impact1_sound);	
}

.string	spell_runestring;
.float	spell_intensity;
.float	spell_control;
float	SPELLCOSTPERSECOND = 3;
float	INTENSITYINCREASEPERSECOND = 10;

#ifdef CODE_SERVER
.float	spell_cost;
#endif

#ifdef CODE_SERVER
.float	spellrunes_control;
.float	spellrunes_fork;
.float	spellrunes_element;
#endif
#ifdef CODE_CLIENT
float	spellrunes_control;
float	spellrunes_fork;
float	spellrunes_element;
#endif

float RUNETYPE_CONTROL	= 1;
float	RUNETYPE_FORK		= 2;
float	RUNETYPE_ELEMENT	= 3;

float	RUNE_CTRL_SELF				= 1;
float	RUNE_CTRL_TOUCH			= 2;
float	RUNE_CTRL_THROW			= 4;
float	RUNE_CTRL_FLY					= 8;
float	RUNE_CTRL_GUIDE				= 16;
float	RUNE_CTRL_DIRECT			= 32;

float	MAXRUNECONTROL			= 32;

float	RUNE_FORK_SPLIT				= 1;
float RUNE_FORK_REPEAT			= 2;
float	RUNE_FORK_CHAIN				= 4;
float	RUNE_FORK_AREA				= 8;

float	MAXRUNEFORK					= 8;

float	RUNE_ELEMENT_EARTH				= 1;
float	RUNE_ELEMENT_WIND				= 2;
float	RUNE_ELEMENT_FIRE					= 4;
float	RUNE_ELEMENT_WATER				= 8;
float	RUNE_ELEMENT_ELECTRICITY	= 16;
float	RUNE_ELEMENT_LIFE					= 32;
float	RUNE_ELEMENT_DEATH				= 64;
float	RUNE_ELEMENT_SPACE				= 128;

float	MAXRUNEELEMENT						= 128;

float		ri_cost;
string	ri_name;

#ifdef CODE_CLIENT
string	currentspell_runestring;
float	spell_cost;
string	spell_name;
string	spell_runestring_text;
string	spell_hudstring;

float	PEF_FIREBALL_SMALL;
float	PEF_FIREBALL_MED;
float	PEF_FIREBALL_LARGE;
float	PEF_FIREBALL_IMPACT_SMALL;
float	PEF_FIREBALL_IMPACT_MED;
float	PEF_FIREBALL_IMPACT_LARGE;

float	PEF_STONE_SMALL;
float	PEF_STONE_MED;
float	PEF_STONE_LARGE;
float	PEF_STONE_IMPACT_SMALL;
float	PEF_STONE_IMPACT_MED;
float	PEF_STONE_IMPACT_LARGE;

float	PEF_GUST_SMALL;
float	PEF_GUST_MED;
float	PEF_GUST_LARGE;
float	PEF_GUST_IMPACT_SMALL;
float	PEF_GUST_IMPACT_MED;
float	PEF_GUST_IMPACT_LARGE;

float	PEF_WATERBALL_SMALL;
float	PEF_WATERBALL_MED;
float	PEF_WATERBALL_LARGE;
float	PEF_WATERBALL_IMPACT_SMALL;
float	PEF_WATERBALL_IMPACT_MED;
float	PEF_WATERBALL_IMPACT_LARGE;

float	PEF_SHOCK_SMALL;
float	PEF_SHOCK_MED;
float	PEF_SHOCK_LARGE;
float	PEF_SHOCK_IMPACT_SMALL;
float	PEF_SHOCK_IMPACT_MED;
float	PEF_SHOCK_IMPACT_LARGE;

float	PEF_ICEBALL_SMALL;
float	PEF_ICEBALL_MED;
float	PEF_ICEBALL_LARGE;
float	PEF_ICEBALL_IMPACT_SMALL;
float	PEF_ICEBALL_IMPACT_MED;
float	PEF_ICEBALL_IMPACT_LARGE;

void InitSpellEffects() =
{
	PEF_FIREBALL_SMALL				= particleeffectnum("PEF_FIREBALL_SMALL");
	PEF_FIREBALL_MED				= particleeffectnum("PEF_FIREBALL_MED");
	PEF_FIREBALL_LARGE				= particleeffectnum("PEF_FIREBALL_LARGE");
	PEF_FIREBALL_IMPACT_SMALL		= particleeffectnum("PEF_FIREBALL_IMPACT_SMALL");
	PEF_FIREBALL_IMPACT_MED			= particleeffectnum("PEF_FIREBALL_IMPACT_MED");
	PEF_FIREBALL_IMPACT_LARGE		= particleeffectnum("PEF_FIREBALL_IMPACT_LARGE");
	
	PEF_STONE_SMALL				= particleeffectnum("PEF_STONE_SMALL");
	PEF_STONE_MED				= particleeffectnum("PEF_STONE_MED");
	PEF_STONE_LARGE				= particleeffectnum("PEF_STONE_LARGE");
	PEF_STONE_IMPACT_SMALL		= particleeffectnum("PEF_STONE_IMPACT_SMALL");
	PEF_STONE_IMPACT_MED			= particleeffectnum("PEF_STONE_IMPACT_MED");
	PEF_STONE_IMPACT_LARGE		= particleeffectnum("PEF_STONE_IMPACT_LARGE");

	PEF_GUST_SMALL				= particleeffectnum("PEF_GUST_SMALL");
	PEF_GUST_MED				= particleeffectnum("PEF_GUST_MED");
	PEF_GUST_LARGE				= particleeffectnum("PEF_GUST_LARGE");
	PEF_GUST_IMPACT_SMALL		= particleeffectnum("PEF_GUST_IMPACT_SMALL");
	PEF_GUST_IMPACT_MED			= particleeffectnum("PEF_GUST_IMPACT_MED");
	PEF_GUST_IMPACT_LARGE		= particleeffectnum("PEF_GUST_IMPACT_LARGE");

	PEF_WATERBALL_SMALL				= particleeffectnum("PEF_WATERBALL_SMALL");
	PEF_WATERBALL_MED				= particleeffectnum("PEF_WATERBALL_MED");
	PEF_WATERBALL_LARGE				= particleeffectnum("PEF_WATERBALL_LARGE");
	PEF_WATERBALL_IMPACT_SMALL		= particleeffectnum("PEF_WATERBALL_IMPACT_SMALL");
	PEF_WATERBALL_IMPACT_MED			= particleeffectnum("PEF_WATERBALL_IMPACT_MED");
	PEF_WATERBALL_IMPACT_LARGE		= particleeffectnum("PEF_WATERBALL_IMPACT_LARGE");

	PEF_SHOCK_SMALL				= particleeffectnum("PEF_SHOCK_SMALL");
	PEF_SHOCK_MED				= particleeffectnum("PEF_SHOCK_MED");
	PEF_SHOCK_LARGE				= particleeffectnum("PEF_SHOCK_LARGE");
	PEF_SHOCK_IMPACT_SMALL		= particleeffectnum("PEF_SHOCK_IMPACT_SMALL");
	PEF_SHOCK_IMPACT_MED			= particleeffectnum("PEF_SHOCK_IMPACT_MED");
	PEF_SHOCK_IMPACT_LARGE		= particleeffectnum("PEF_SHOCK_IMPACT_LARGE");	
	
	PEF_ICEBALL_SMALL				= particleeffectnum("PEF_ICEBALL_SMALL");
	PEF_ICEBALL_MED					= particleeffectnum("PEF_ICEBALL_MED");
	PEF_ICEBALL_LARGE				= particleeffectnum("PEF_ICEBALL_LARGE");	
	PEF_ICEBALL_IMPACT_SMALL		= particleeffectnum("PEF_ICEBALL_IMPACT_SMALL");
	PEF_ICEBALL_IMPACT_MED			= particleeffectnum("PEF_ICEBALL_IMPACT_MED");
	PEF_ICEBALL_IMPACT_LARGE		= particleeffectnum("PEF_ICEBALL_IMPACT_LARGE");		
}
#endif

void SetRuneInfo(float runetype, float rune) =
{
	ri_cost = 0;
	ri_name = "";

	if(runetype == RUNETYPE_CONTROL)
	{
		switch(rune)
		{
			case RUNE_CTRL_SELF:							ri_cost = 2;		ri_name = "Self";					break;
			case RUNE_CTRL_TOUCH:						ri_cost = 1;		ri_name = "Touch";				break;
			case RUNE_CTRL_THROW:						ri_cost = 1.5;	ri_name = "Throw";				break;
			case RUNE_CTRL_FLY:							ri_cost = 2;		ri_name = "Fly";					break;
			case RUNE_CTRL_GUIDE:						ri_cost = 2.5;	ri_name = "Guide";				break;
			case RUNE_CTRL_DIRECT:						ri_cost = 4;		ri_name = "Direct";				break;
		}
	}
	else
	if(runetype == RUNETYPE_FORK)
	{
		switch(rune)
		{
			case RUNE_FORK_SPLIT:						ri_cost = 1;		ri_name = "Split";				break;
			case RUNE_FORK_REPEAT:						ri_cost = 2;		ri_name = "Repeat";			break;
			case RUNE_FORK_CHAIN:						ri_cost = 2;		ri_name = "Chain";				break;
			case RUNE_FORK_AREA:							ri_cost = 5;		ri_name = "Area";				break;
		}
	}
	else
	if(runetype == RUNETYPE_ELEMENT)
	{
		switch(rune)
		{
			case RUNE_ELEMENT_EARTH:					ri_name = "Earth";				break;
			case RUNE_ELEMENT_WIND:					ri_name = "Wind";				break;
			case RUNE_ELEMENT_FIRE:					ri_name = "Fire";					break;
			case RUNE_ELEMENT_WATER:				ri_name = "Water";				break;
			case RUNE_ELEMENT_ELECTRICITY:		ri_name = "Electricity";		break;
			case RUNE_ELEMENT_LIFE:					ri_name = "Life";					break;
			case RUNE_ELEMENT_DEATH:					ri_name = "Death";				break;
			case RUNE_ELEMENT_SPACE:				ri_name = "Space";				break;
		}
	}	
}

void GetSpellInfo(float spellvar, float delivery) =
{
	spellinfo_name = "";
	spellinfo_icon = "";
	spellinfo_description = "";
	spellinfo_castsound = "";
	spellinfo_flightsound = "";
	spellinfo_impactsound = "";
	spellinfo_rgb = '0 0 0';
	spellinfo_cost = 0;
	spellinfo_flightfx_small = 0;
	spellinfo_flightfx_med = 0;
	spellinfo_flightfx_large = 0;
	spellinfo_impactfx_small = 0;
	spellinfo_impactfx_med = 0;
	spellinfo_impactfx_large = 0;
	
	switch(spellvar)
	{
		case RUNE_ELEMENT_FIRE:
			spellinfo_cost = 1;
			if(delivery == RUNE_CTRL_DIRECT)	spellinfo_castsound = spell_fireball_direct1_sound;	else	spellinfo_castsound = spell_fireball_cast1_sound;
			spellinfo_flightsound = spell_fireball_fly1_sound;
			spellinfo_impactsound = spell_fireball_impact1_sound;
			#ifdef CODE_CLIENT
			spellinfo_name = "Fireball";
			spellinfo_icon = "gfx/spells/rune_fire.tga";
		/*	if(delivery == RUNE_CTRL_THROW)		spellinfo_icon = "gfx/spells/ico_fire_throw.tga";
			if(delivery == RUNE_CTRL_FLY)				spellinfo_icon = "gfx/spells/ico_fire_fly.tga";
			if(delivery == RUNE_CTRL_GUIDE)			spellinfo_icon = "gfx/spells/ico_fire_guide.tga";
			if(delivery == RUNE_CTRL_DIRECT)			spellinfo_icon = "gfx/spells/ico_fire_direct.tga";	*/		
			spellinfo_description = "Deals up to 60 fire damage.";
			spellinfo_rgb = '1 0.66 0.22'*0.4;
			spellinfo_flightfx_small	= PEF_FIREBALL_SMALL;					spellinfo_flightfx_med = PEF_FIREBALL_MED;						spellinfo_flightfx_large = PEF_FIREBALL_LARGE;
			spellinfo_impactfx_small = PEF_FIREBALL_IMPACT_SMALL;		spellinfo_impactfx_med = PEF_FIREBALL_IMPACT_MED;		spellinfo_impactfx_large = PEF_FIREBALL_IMPACT_LARGE;
			#endif				
			break;
			
		case RUNE_ELEMENT_EARTH:
			spellinfo_cost = 1;
			if(delivery == RUNE_CTRL_DIRECT)	spellinfo_castsound = spell_fireball_direct1_sound;	else	spellinfo_castsound = spell_fireball_cast1_sound;
			spellinfo_flightsound = spell_fireball_fly1_sound;
			spellinfo_impactsound = spell_fireball_impact1_sound;
			#ifdef CODE_CLIENT
			spellinfo_name = "Stone";
			spellinfo_icon = "gfx/spells/rune_earth.tga";
		/*	if(delivery == RUNE_CTRL_THROW)		spellinfo_icon = "gfx/spells/ico_fire_throw.tga";
			if(delivery == RUNE_CTRL_FLY)				spellinfo_icon = "gfx/spells/ico_fire_fly.tga";
			if(delivery == RUNE_CTRL_GUIDE)			spellinfo_icon = "gfx/spells/ico_fire_guide.tga";
			if(delivery == RUNE_CTRL_DIRECT)			spellinfo_icon = "gfx/spells/ico_fire_direct.tga";			*/
			spellinfo_description = "Deals up to 60 earth damage.";
			spellinfo_rgb = '0.37 0.2 0'*0.4;
			spellinfo_flightfx_small	= PEF_STONE_SMALL;					spellinfo_flightfx_med = PEF_STONE_MED;						spellinfo_flightfx_large = PEF_STONE_LARGE;
			spellinfo_impactfx_small = PEF_STONE_IMPACT_SMALL;		spellinfo_impactfx_med = PEF_STONE_IMPACT_MED;		spellinfo_impactfx_large = PEF_STONE_IMPACT_LARGE;
			#endif				
			break;

		case RUNE_ELEMENT_WIND:
			spellinfo_cost = 1;
			if(delivery == RUNE_CTRL_DIRECT)	spellinfo_castsound = spell_fireball_direct1_sound;	else	spellinfo_castsound = spell_fireball_cast1_sound;
			spellinfo_flightsound = spell_fireball_fly1_sound;
			spellinfo_impactsound = spell_fireball_impact1_sound;
			#ifdef CODE_CLIENT
			spellinfo_name = "Gust";
			spellinfo_icon = "gfx/spells/rune_wind.tga";
		/*	if(delivery == RUNE_CTRL_THROW)		spellinfo_icon = "gfx/spells/ico_fire_throw.tga";
			if(delivery == RUNE_CTRL_FLY)				spellinfo_icon = "gfx/spells/ico_fire_fly.tga";
			if(delivery == RUNE_CTRL_GUIDE)			spellinfo_icon = "gfx/spells/ico_fire_guide.tga";
			if(delivery == RUNE_CTRL_DIRECT)			spellinfo_icon = "gfx/spells/ico_fire_direct.tga";		*/	
			spellinfo_description = "Deals up to 60 wind damage.";
			spellinfo_rgb = '0.75 1 1'*0.4;
			spellinfo_flightfx_small	= PEF_GUST_SMALL;					spellinfo_flightfx_med = PEF_GUST_MED;						spellinfo_flightfx_large = PEF_GUST_LARGE;
			spellinfo_impactfx_small = PEF_GUST_IMPACT_SMALL;		spellinfo_impactfx_med = PEF_GUST_IMPACT_MED;		spellinfo_impactfx_large = PEF_GUST_IMPACT_LARGE;
			#endif				
			break;

		case RUNE_ELEMENT_WATER:
			spellinfo_cost = 1;
			if(delivery == RUNE_CTRL_DIRECT)	spellinfo_castsound = spell_fireball_direct1_sound;	else	spellinfo_castsound = spell_fireball_cast1_sound;
			spellinfo_flightsound = spell_fireball_fly1_sound;
			spellinfo_impactsound = spell_fireball_impact1_sound;
			#ifdef CODE_CLIENT
			spellinfo_name = "Waterball";
			spellinfo_icon = "gfx/spells/rune_water.tga";
		/*	if(delivery == RUNE_CTRL_THROW)		spellinfo_icon = "gfx/spells/ico_fire_throw.tga";
			if(delivery == RUNE_CTRL_FLY)				spellinfo_icon = "gfx/spells/ico_fire_fly.tga";
			if(delivery == RUNE_CTRL_GUIDE)			spellinfo_icon = "gfx/spells/ico_fire_guide.tga";
			if(delivery == RUNE_CTRL_DIRECT)			spellinfo_icon = "gfx/spells/ico_fire_direct.tga";		*/	
			spellinfo_description = "Deals up to 60 water damage.";
			spellinfo_rgb = '0.13 0.24 1'*0.4;
			spellinfo_flightfx_small	= PEF_WATERBALL_SMALL;					spellinfo_flightfx_med = PEF_WATERBALL_MED;						spellinfo_flightfx_large = PEF_WATERBALL_LARGE;
			spellinfo_impactfx_small = PEF_WATERBALL_IMPACT_SMALL;		spellinfo_impactfx_med = PEF_WATERBALL_IMPACT_MED;		spellinfo_impactfx_large = PEF_WATERBALL_IMPACT_LARGE;
			#endif				
			break;

		case RUNE_ELEMENT_ELECTRICITY:
			spellinfo_cost = 1;
			if(delivery == RUNE_CTRL_DIRECT)	spellinfo_castsound = spell_fireball_direct1_sound;	else	spellinfo_castsound = spell_fireball_cast1_sound;
			spellinfo_flightsound = spell_fireball_fly1_sound;
			spellinfo_impactsound = spell_fireball_impact1_sound;
			#ifdef CODE_CLIENT
			spellinfo_name = "Shock";
			spellinfo_icon = "gfx/spells/rune_electricity.tga";
		/*	if(delivery == RUNE_CTRL_THROW)		spellinfo_icon = "gfx/spells/ico_fire_throw.tga";
			if(delivery == RUNE_CTRL_FLY)				spellinfo_icon = "gfx/spells/ico_fire_fly.tga";
			if(delivery == RUNE_CTRL_GUIDE)			spellinfo_icon = "gfx/spells/ico_fire_guide.tga";
			if(delivery == RUNE_CTRL_DIRECT)			spellinfo_icon = "gfx/spells/ico_fire_direct.tga";		*/	
			spellinfo_description = "Deals up to 60 electricity damage.";
			spellinfo_rgb = '0.25 0.29 1'*0.4;
			spellinfo_flightfx_small	= PEF_SHOCK_SMALL;					spellinfo_flightfx_med = PEF_SHOCK_MED;						spellinfo_flightfx_large = PEF_SHOCK_LARGE;
			spellinfo_impactfx_small = PEF_SHOCK_IMPACT_SMALL;		spellinfo_impactfx_med = PEF_SHOCK_IMPACT_MED;		spellinfo_impactfx_large = PEF_SHOCK_IMPACT_LARGE;
			#endif				
			break;			
			
/*		case RUNE_ELEMENT_WATER | RUNE_ELEMENT_WIND:
			spellinfo_cost = 2;
			spellinfo_castsound = spell_icewind_cast1_sound;
			spellinfo_flightsound = "";
			spellinfo_impactsound = spell_icewind_impact1_sound;
			#ifdef CODE_CLIENT
			spellinfo_name = "Icewind";
			spellinfo_icon = "";			
			spellinfo_description = "";			
			spellinfo_rgb = '0.22 0.22 1'*0.4;
			spellinfo_flightfx_small	= PEF_ICEBALL_SMALL;						spellinfo_flightfx_med = PEF_ICEBALL_MED;							spellinfo_flightfx_large = PEF_ICEBALL_LARGE;			
			spellinfo_impactfx_small = PEF_ICEBALL_IMPACT_SMALL;		spellinfo_impactfx_med = PEF_ICEBALL_IMPACT_MED;		spellinfo_impactfx_large = PEF_ICEBALL_IMPACT_LARGE;
			#endif
			break;*/
	}
}

float GetSpellCost(string runestring) =
{
	local float count, cost, runestringlen, runetype, rune;
	
	runestringlen = tokenize(runestring);
	for(count = 0; count < runestringlen; count+=2)
	{
		runetype = stof(argv(count));
		rune = stof(argv(count+1));
		
		if(runetype == RUNETYPE_ELEMENT)
		{
			GetSpellInfo(rune, 0);
			cost+=spellinfo_cost;
		}
		else
		{
			SetRuneInfo(runetype, rune);
			cost+=ri_cost;
		}
	}	

	return cost;
}

#ifdef CODE_CLIENT
void SetSpellEffects(float VAR, float DELIVERY, float initialcast) =
{
	local float light_rad, PEF_SMALL, PEF_MED, PEF_LARGE;

	GetSpellInfo(VAR, DELIVERY);

	if(initialcast)
	{
		PEF_SMALL = spellinfo_flightfx_small;
		PEF_MED = spellinfo_flightfx_med;
		PEF_LARGE = spellinfo_flightfx_large;		
	}
	else
	{
		PEF_SMALL = spellinfo_impactfx_small;
		PEF_MED = spellinfo_impactfx_med;
		PEF_LARGE = spellinfo_impactfx_large;		
	
	}
	
	if(self.spell_intensity <= 5)
	{
		self.(particle_effects[0]) = PEF_SMALL;
		light_rad = 120;
	}
	else
	if(self.spell_intensity <= 10)
	{
		self.(particle_effects[0]) = PEF_MED;
		light_rad = 160;	
	}	
	else
	if(self.spell_intensity <= 15)
	{
		self.(particle_effects[0]) = PEF_LARGE;
		light_rad = 200;	
	}
	
	if(spellinfo_rgb != '0 0 0')
	{
		self.light_lev = light_rad;
		self.color = spellinfo_rgb;
		self.pflags = PFLAGS_FULLDYNAMIC | PFLAGS_NOSHADOW;	
	}
	
	self.adddrawrange = 2000;	
	EffectChain_Add(self);
	
	if(initialcast)
	{
		sound(self, CHAN_BODY, spellinfo_flightsound, 1, ATTN_NORM);
		if(time < self.spawntime+1)
			pointsound(self.origin, spellinfo_castsound, 1, ATTN_NORM);
	}
	else
		pointsound(self.origin, spellinfo_impactsound, 1, ATTN_NORM);
}

string GetSpellRuneText(string rstring) =
{
	local float count, runestringlen, runetype, runevar, rune;
	local string s;
	
	runestringlen = tokenize(rstring);	
	for(count = 0; count < runestringlen; count+=2)
	{
		runetype = stof(argv(count));
		runevar = stof(argv(count+1));
		
		if(runetype == RUNETYPE_ELEMENT)
		{
			for(rune = 1; rune < MAXRUNEELEMENT; rune=rune*2)
			{
				if(runevar & rune)
				{
					SetRuneInfo(runetype, rune);
					s = strcat(s, " + ");	
					s = strcat(s, ri_name);
				}
			}
		}
		else
		{
			SetRuneInfo(runetype, runevar);
			if(s != "")
				s = strcat(s, " + ");	
			s = strcat(s, ri_name);
		}
	}	
	
	return s;
}

void SetPlayerSpellInfo() =
{
	local string hudstring, s;
	local float count, runestringlen, elements, runevar, runetype;

	runestringlen = tokenize(currentspell_runestring);
	
	if(!runestringlen)
	{
		hudstring = "None Selected";	
		spell_name = freezone(spell_name);
		spell_runestring_text = freezone(spell_runestring_text);
		spell_hudstring = zonecpy(spell_hudstring, hudstring);
		return;
	}
	
	for(count = 0; count < runestringlen; count+=2)
	{
		runetype = stof(argv(count));
		runevar = stof(argv(count+1));
		
		if(s != "")
			s = strcat(s, " + ");		
		
		if(runetype == RUNETYPE_ELEMENT)
		{
			GetSpellInfo(runevar, 0);
			s = strcat(s, spellinfo_name);
		}	
		else
		{
			SetRuneInfo(runetype, runevar);
			s = strcat(s, ri_name);
		}
	}	

	spell_runestring_text = zonecpy(spell_runestring_text, s);	
	spell_hudstring = zonecpy(spell_hudstring, s);
	
	spell_cost = GetSpellCost(currentspell_runestring);
}
#endif