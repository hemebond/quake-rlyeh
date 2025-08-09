float GetTE_CenterPrint_MSG_TYPE(entity e) =
{
	local float MSG_TYPE;

	if(e)
	{
		MSG_TYPE = MSG_ONE;
		msg_entity = e;		
	}
	else
		MSG_TYPE = MSG_ALL;
		
	return MSG_TYPE;
}

void TE_CenterPrint(entity e, float msgid) =
{
	local float MSG_TYPE;
	MSG_TYPE = GetTE_CenterPrint_MSG_TYPE(e);	

	WriteByte(MSG_TYPE, SVC_TEMPENTITY);
	WriteByte(MSG_TYPE, TE_CENTERPRINT);
	WriteByte(MSG_TYPE, msgid);
}

void TE_CenterPrint_ItemPickup(entity e, float itemstack, float itemtype, float itemvar) =
{
	local float MSG_TYPE;
	MSG_TYPE = GetTE_CenterPrint_MSG_TYPE(e);	

	WriteByte(MSG_TYPE, SVC_TEMPENTITY);
	WriteByte(MSG_TYPE, TE_CENTERPRINT_ITEMPICKUP);
	WriteShort(MSG_TYPE, itemstack);
	WriteByte(MSG_TYPE, itemtype);
	WriteByte(MSG_TYPE, itemvar);	
}

void TE_CenterPrint_ItemUsed(entity e, float itemtype, float itemvar) =
{
	local float MSG_TYPE;
	MSG_TYPE = GetTE_CenterPrint_MSG_TYPE(e);	

	WriteByte(MSG_TYPE, SVC_TEMPENTITY);
	WriteByte(MSG_TYPE, TE_CENTERPRINT_ITEMUSED);
	WriteByte(MSG_TYPE, itemtype);
	WriteByte(MSG_TYPE, itemvar);	
}

void TE_CenterPrint_RuneLearned(entity e, float runetype, float runevar) =
{
	local float MSG_TYPE;
	MSG_TYPE = GetTE_CenterPrint_MSG_TYPE(e);	

	WriteByte(MSG_TYPE, SVC_TEMPENTITY);
	WriteByte(MSG_TYPE, TE_CENTERPRINT_RUNELEARNED);
	WriteByte(MSG_TYPE, runetype);
	WriteByte(MSG_TYPE, runevar);	
}

void TE_Sound(entity e, string soundstring, float soundnum, vector org) =
{
	if(e == world)
	{
		pointsound(org, soundstring, 1, ATTN_NORM);
		return;
	}
	
	msg_entity = e;
	WriteByte(MSG_ONE, SVC_TEMPENTITY);
	WriteByte(MSG_ONE, TE_SOUND);
	WriteByte(MSG_ONE, soundnum);
//	WriteCoord(MSG_ONE, org_x);
//	WriteCoord(MSG_ONE, org_y);
//	WriteCoord(MSG_ONE, org_z);
}