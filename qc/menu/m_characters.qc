void Set_charactersexist() =
{
	local float searchhandle;

	searchhandle = search_begin("data/characters/*/characterinfo.dat", TRUE, TRUE);
	
	if(searchhandle == -1)
	{
		charactersexist = false;
		return;
	}
	
	charactersexist = true;
	search_end(searchhandle);	
}