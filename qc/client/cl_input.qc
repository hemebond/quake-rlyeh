void SH_MenuControls() =	{}
void SH_PreMenuControls() =	{}

void UpdateBindMap() =
{
//	ClearAllInputValues();
//	setbindmaps('0 0 0');
}

float ServerKeys(float key) =
{
	local string bind;

	if(key == K_ESCAPE)
	if(currentmenu)
	if(currentmenu.closebeforemenuonESC)
		return false;
	
	if(hide_reticle)
	if(GameControl(CTRL_INTERACT, 0))
		return false;
	
	if(DRAWMOUSE)
	{
		if(GameControl(CTRL_MENUBUTTON1, 0))
			return false;
			
		if(GameControl(CTRL_MENUBUTTON2, 0))
			return false;			
	}
	
	if(GameControl(CTRL_MODIFIER_SHIFT, 1))
	{
		bind = getkeybind_bindmap(key, 2);
		if(strlen(bind) > 0)
			return false;
	}
	
	if(GameControl(CTRL_MODIFIER_CTRL, 1))
	{
		bind = getkeybind_bindmap(key, 3);
		if(strlen(bind) > 0)
			return false;
	}
	
	if(GameControl(CTRL_MODIFIER_ALT, 1))
	{
		bind = getkeybind_bindmap(key, 4);
		if(strlen(bind) > 0)
			return false;
	}	
	
	return true;
}