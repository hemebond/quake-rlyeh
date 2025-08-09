string	game_version	= "0.051a";

float		VERSION;
float		SUBVERSION;
float		REVISION;

float		OPTION_VERSION_MIN;

.float		compilerarrayhack[1];
void CompilerArrayHack() =	{	self.(compilerarrayhack[0]) = 0;		}

float	CLASS_CHUNK			= 1;
float	CLASS_ROOM			= 2;
float	CLASS_WALL			= 3;
float	CLASS_TORCH 		= 4;
float	CLASS_PROJECTILE	= 5;
float	CLASS_SPELL			= 6;
float	CLASS_GIB			= 7;
float	CLASS_PLAYER		= 8;
float	CLASS_AI			= 9;
float	CLASS_OBJ			= 11;
float	CLASS_DEBRIS		= 12;
float	CLASS_ITEM			= 13;
float	CLASS_HINGE			= 14;
float	CLASS_WEAPON		= 15;
float	CLASS_BODYPARTICLE	= 16;
float CLASS_AREASPELLEFFECT = 17;
float	CLASS_BEAM			= 18;
float	CLASS_TERRAIN;

float	t_array[10];
float	t_array2[10];

string		string_null;
void		SUB_Null() = {}

.entity		chain_radiusdamage;
.entity		chain_aisoundalert;