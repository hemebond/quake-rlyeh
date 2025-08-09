void CreditTitle(string title) =
{
	body_fontcolor = '0.81 0.44 0';
	body_fontsize_old = body_fontsize;
	body_fontsize = '12 12 0';
	Menu_Text(title);
	body_fontcolor = '1 1 1';
	body_fontsize = body_fontsize_old;
}

void Draw_Credits() =
{
	Menu_Start_Credits(__FUNC__);
	
	CreditTitle("QuakeC Script / Music / Models: Tiles, Chest, Bag");
	BR();
	Menu_Text("daemon (Clay Cameron - daemonforge.org)");
	BR();BR();

	CreditTitle("Models: Shotgun, Cellgun");
	BR();
	Menu_Text("slapmap (slapmap.wordpress.com)");
	BR();BR();	
	
	CreditTitle("DarkPlaces Engine");
	BR();
	Menu_Text("LordHavoc (Forest Hale - icculus.org/twilight/darkplaces)");
	BR();
	Menu_Text("div0 (Rudolf Polzer)");
	BR();
	Menu_Text("Various Contributors (irc.anynet.org #darkplaces)");	
	BR();BR();		

	CreditTitle("Quake Textures / Models / Sounds");
	BR();
	Menu_Text("id Software");
	BR();

	DrawElement_CloseWindow(CloseMenu, 0, 0, 0, 0);
	
	Menu_End();
}