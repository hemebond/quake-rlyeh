entity		masterlist_spellchain;
.entity		masterspellchain;
.entity		masterspellchain_prev;
void MasterSpellChain_Add(entity e) =	{	masterlist_spellchain = LinkedList_Add(e, masterlist_spellchain, masterspellchain, masterspellchain_prev);	}
void MasterSpellChain_Remove(entity e) =	{	masterlist_spellchain = LinkedList_Remove(e, masterlist_spellchain, masterspellchain, masterspellchain_prev);	}

entity		masterlist_bodyparticlechain;
.entity		masterbodyparticlechain;
.entity		masterbodyparticlechain_prev;
void MasterBodyParticleChain_Add(entity e) =	{	masterlist_bodyparticlechain = LinkedList_Add(e, masterlist_bodyparticlechain, masterbodyparticlechain, masterbodyparticlechain_prev);	}
void MasterBodyParticleChain_Remove(entity e) =	{	masterlist_bodyparticlechain = LinkedList_Remove(e, masterlist_bodyparticlechain, masterbodyparticlechain, masterbodyparticlechain_prev);	}

entity		list_areagroupchain;
.entity		areagroupchain;
.entity		areagroupchain_prev;
void AreaGroupChain_Add(entity e) =	{	list_areagroupchain = LinkedList_Add(e, list_areagroupchain, areagroupchain, areagroupchain_prev);	}
void AreaGroupChain_Remove(entity e) =	{	list_areagroupchain = LinkedList_Remove(e, list_areagroupchain, areagroupchain, areagroupchain_prev);	}

entity		list_homelessattachmentchain;
.entity		homelessattachmentchain;
.entity		homelessattachmentchain_prev;
void HomelessAttachmentChain_Add(entity e) =	{	list_homelessattachmentchain = LinkedList_Add(e, list_homelessattachmentchain, homelessattachmentchain, homelessattachmentchain_prev);	}
void HomelessAttachmentChain_Remove(entity e) =	{	list_homelessattachmentchain = LinkedList_Remove(e, list_homelessattachmentchain, homelessattachmentchain, homelessattachmentchain_prev);	}

entity		list_homelessroomobjchain;
.entity		homelessroomobjchain;
.entity		homelessroomobjchain_prev;
void HomelessRoomObjChain_Add(entity e) =	{	list_homelessroomobjchain = LinkedList_Add(e, list_homelessroomobjchain, homelessroomobjchain, homelessroomobjchain_prev);	}
void HomelessRoomObjChain_Remove(entity e) =	{	list_homelessroomobjchain = LinkedList_Remove(e, list_homelessroomobjchain, homelessroomobjchain, homelessroomobjchain_prev);	}

entity		list_homelesswoundchain;
.entity		homelesswoundchain;
.entity		homelesswoundchain_prev;
void HomelessWoundChain_Add(entity e) =	{	list_homelesswoundchain = LinkedList_Add(e, list_homelesswoundchain, homelesswoundchain, homelesswoundchain_prev);	}
void HomelessWoundChain_Remove(entity e) =	{	list_homelesswoundchain = LinkedList_Remove(e, list_homelesswoundchain, homelesswoundchain, homelesswoundchain_prev);	}

entity		list_homelessbeamchain;
.entity		homelessbeamchain;
.entity		homelessbeamchain_prev;
void HomelessBeamChain_Add(entity e) =	{	list_homelessbeamchain = LinkedList_Add(e, list_homelessbeamchain, homelessbeamchain, homelessbeamchain_prev);	}
void HomelessBeamChain_Remove(entity e) =	{	list_homelessbeamchain = LinkedList_Remove(e, list_homelessbeamchain, homelessbeamchain, homelessbeamchain_prev);	}

entity		list_playerchain;
.entity		playerchain;
.entity		playerchain_prev;
void PlayerChain_Add(entity e) =	{	list_playerchain = LinkedList_Add(e, list_playerchain, playerchain, playerchain_prev);	}
void PlayerChain_Remove(entity e) =	{	list_playerchain = LinkedList_Remove(e, list_playerchain, playerchain, playerchain_prev);	}

entity		list_aichain;
.entity		aichain;
.entity		aichain_prev;
void AIChain_Add(entity e) =	{	list_aichain = LinkedList_Add(e, list_aichain, aichain, aichain_prev);	}
void AIChain_Remove(entity e) =	{	list_aichain = LinkedList_Remove(e, list_aichain, aichain, aichain_prev);	}

entity		list_hunterchain;
.entity		hunterchain;
.entity		hunterchain_prev;
void HunterChain_Add(entity e) =	{	list_hunterchain = LinkedList_Add(e, list_hunterchain, hunterchain, hunterchain_prev);	}
void HunterChain_Remove(entity e) =	{	list_hunterchain = LinkedList_Remove(e, list_hunterchain, hunterchain, hunterchain_prev);	}

entity		list_debrischain;
.entity		debrischain;
.entity		debrischain_prev;
void DebrisChain_Add(entity e) =	{	list_debrischain = LinkedList_Add(e, list_debrischain, debrischain, debrischain_prev);	}
void DebrisChain_Remove(entity e) =	{	list_debrischain = LinkedList_Remove(e, list_debrischain, debrischain, debrischain_prev);	}

entity		list_velocitychain;
.entity		velocitychain;
.entity		velocitychain_prev;
void VelocityChain_Add(entity e) =	{	list_velocitychain = LinkedList_Add(e, list_velocitychain, velocitychain, velocitychain_prev);	}
void VelocityChain_Remove(entity e) =	{	list_velocitychain = LinkedList_Remove(e, list_velocitychain, velocitychain, velocitychain_prev);	}

entity		list_effectchain;
.entity		effectchain;
.entity		effectchain_prev;
void EffectChain_Add(entity e) =	{	list_effectchain = LinkedList_Add(e, list_effectchain, effectchain, effectchain_prev);	}
void EffectChain_Remove(entity e) =	{	list_effectchain = LinkedList_Remove(e, list_effectchain, effectchain, effectchain_prev);	}

entity		list_shakechain;
.entity		shakechain;
.entity		shakechain_prev;
void ShakeChain_Add(entity e) =	{	list_shakechain = LinkedList_Add(e, list_shakechain, shakechain, shakechain_prev);	}
void ShakeChain_Remove(entity e) =	{	list_shakechain = LinkedList_Remove(e, list_shakechain, shakechain, shakechain_prev);	}

.entity		list_roomchain;	// for tiles belongingto chunks on server
.entity		roomchain;
.entity		roomchain_prev;
void RoomChain_Add(entity o, entity e) =	{	o.list_roomchain = LinkedList_Add(e, o.list_roomchain, roomchain, roomchain_prev);	}
void RoomChain_Remove(entity o, entity e) =	{	o.list_roomchain = LinkedList_Remove(e, o.list_roomchain, roomchain, roomchain_prev);	}

entity		list_tilechain; // for all tiles
.entity		tilechain;
.entity		tilechain_prev;
void TileChain_Add(entity e) =	{	list_tilechain = LinkedList_Add(e, list_tilechain, tilechain, tilechain_prev);	}
void TileChain_Remove(entity e) =	{	list_tilechain = LinkedList_Remove(e, list_tilechain, tilechain, tilechain_prev);	}

.entity		list_wallchain;
.entity		wallchain;
.entity		wallchain_prev;
void WallChain_Add(entity o, entity e) =	{	o.list_wallchain = LinkedList_Add(e, o.list_wallchain, wallchain, wallchain_prev);	}
void WallChain_Remove(entity o, entity e) =	{	o.list_wallchain = LinkedList_Remove(e, o.list_wallchain, wallchain, wallchain_prev);	}

.entity		list_roomobjchain;
.entity		roomobjchain;
.entity		roomobjchain_prev;
void RoomObjChain_Add(entity o, entity e) =	{	o.list_roomobjchain = LinkedList_Add(e, o.list_roomobjchain, roomobjchain, roomobjchain_prev);	}
void RoomObjChain_Remove(entity o, entity e) =	{	o.list_roomobjchain = LinkedList_Remove(e, o.list_roomobjchain, roomobjchain, roomobjchain_prev);	}

.entity		list_objchain;
.entity		objchain;
.entity		objchain_prev;
void ObjChain_Add(entity o, entity e) =	{	o.list_objchain = LinkedList_Add(e, o.list_objchain, objchain, objchain_prev);	}
void ObjChain_Remove(entity o, entity e) =	{	o.list_objchain = LinkedList_Remove(e, o.list_objchain, objchain, objchain_prev);	}

.entity		list_bodyparticlechain;
.entity		bodyparticlechain;
.entity		bodyparticlechain_prev;
void BodyParticleChain_Add(entity o, entity e) =	{	o.list_bodyparticlechain = LinkedList_Add(e, o.list_bodyparticlechain, bodyparticlechain, bodyparticlechain_prev);	}
void BodyParticleChain_Remove(entity o, entity e) =	{	o.list_bodyparticlechain = LinkedList_Remove(e, o.list_bodyparticlechain, bodyparticlechain, bodyparticlechain_prev);	}

entity		list_homelessbodyparticlechain;
.entity		homelessbodyparticlechain;
.entity		homelessbodyparticlechain_prev;
void HomelessBodyParticleChain_Add(entity e) =	{	list_homelessbodyparticlechain = LinkedList_Add(e, list_homelessbodyparticlechain, homelessbodyparticlechain, homelessbodyparticlechain_prev);	}
void HomelessBodyParticleChain_Remove(entity e) =	{	list_homelessbodyparticlechain = LinkedList_Remove(e, list_homelessbodyparticlechain, homelessbodyparticlechain, homelessbodyparticlechain_prev);	}

entity		list_centerprintchain;
.entity		centerprintchain;
.entity		centerprintchain_prev;
void CenterPrintChain_Add(entity e) =		{	list_centerprintchain = LinkedList_Add(e, list_centerprintchain, centerprintchain, centerprintchain_prev);	}
void CenterPrintChain_Remove(entity e) =		{	list_centerprintchain = LinkedList_Remove(e, list_centerprintchain, centerprintchain, centerprintchain_prev);	}

entity		list_dlightchain;
.entity		dlightchain;
.entity		dlightchain_prev;
void DLightChain_Add(entity e) =	{	list_dlightchain = LinkedList_Add(e, list_dlightchain, dlightchain, dlightchain_prev);	}
void DLightChain_Remove(entity e) =	{	list_dlightchain = LinkedList_Remove(e, list_dlightchain, dlightchain, dlightchain_prev);	}

.entity		list_spellchain;
.entity		spellchain;
.entity		spellchain_prev;
void SpellChain_Add(entity o, entity e) =	{	o.list_spellchain = LinkedList_Add(e, o.list_spellchain, spellchain, spellchain_prev);	}
void SpellChain_Remove(entity o, entity e) =	{	o.list_spellchain = LinkedList_Remove(e, o.list_spellchain, spellchain, spellchain_prev);	}

#ifdef CODE_CLIENT
.entity		list_beamchain;
.entity		beamchain;
.entity		beamchain_prev;
void BeamChain_Add(entity o, entity e) =	{	o.list_beamchain = LinkedList_Add(e, o.list_beamchain, beamchain, beamchain_prev);	}
void BeamChain_Remove(entity o, entity e) =	{	o.list_beamchain = LinkedList_Remove(e, o.list_beamchain, beamchain, beamchain_prev);	}
#endif

#ifdef CODE_SERVER
.entity		list_inventorychain;
.entity		inventorychain;
.entity		inventorychain_prev;
void InventoryChain_Add(entity o, entity e) =	{	o.list_inventorychain = LinkedList_Add(e, o.list_inventorychain, inventorychain, inventorychain_prev);	}
void InventoryChain_Remove(entity o, entity e) =	{	o.list_inventorychain = LinkedList_Remove(e, o.list_inventorychain, inventorychain, inventorychain_prev);	}
#endif

#ifdef CODE_CLIENT
entity		list_inventorychain;
.entity		inventorychain;
.entity		inventorychain_prev;
void InventoryChain_Add(entity e) =	{	list_inventorychain = LinkedList_Add(e, list_inventorychain, inventorychain, inventorychain_prev);	}
void InventoryChain_Remove(entity e) =	{	list_inventorychain = LinkedList_Remove(e, list_inventorychain, inventorychain, inventorychain_prev);	}
#endif

#ifdef CODE_CLIENT
entity		list_containerinventorychain;
.entity		containerinventorychain;
.entity		containerinventorychain_prev;
void ContainerInventoryChain_Add(entity e) =	{	list_containerinventorychain = LinkedList_Add(e, list_containerinventorychain, containerinventorychain, containerinventorychain_prev);	}
void ContainerInventoryChain_Remove(entity e) =	{	list_containerinventorychain = LinkedList_Remove(e, list_containerinventorychain, containerinventorychain, containerinventorychain_prev);	}
#endif

#ifdef CODE_SERVER
.entity		list_quickbarchain;
.entity		quickbarchain;
.entity		quickbarchain_prev;
void QuickBarChain_Add(entity o, entity e) =	{	o.list_quickbarchain = LinkedList_Add(e, o.list_quickbarchain, quickbarchain, quickbarchain_prev);	}
void QuickBarChain_Remove(entity o, entity e) =	{	o.list_quickbarchain = LinkedList_Remove(e, o.list_quickbarchain, quickbarchain, quickbarchain_prev);	}
#endif

#ifdef CODE_CLIENT
entity		list_quickbarchain;
.entity		quickbarchain;
.entity		quickbarchain_prev;
void QuickBarChain_Add(entity e) =	{	list_quickbarchain = LinkedList_Add(e, list_quickbarchain, quickbarchain, quickbarchain_prev);	}
void QuickBarChain_Remove(entity e) =	{	list_quickbarchain = LinkedList_Remove(e, list_quickbarchain, quickbarchain, quickbarchain_prev);	}
#endif

#ifdef CODE_SERVER
.entity		list_spellbookchain;
.entity		spellbookchain;
.entity		spellbookchain_prev;
void SpellBookChain_Add(entity o, entity e) =	{	o.list_spellbookchain = LinkedList_Add(e, o.list_spellbookchain, spellbookchain, spellbookchain_prev);	}
void SpellBookChain_Remove(entity o, entity e) =	{	o.list_spellbookchain = LinkedList_Remove(e, o.list_spellbookchain, spellbookchain, spellbookchain_prev);	}
#endif

#ifdef CODE_CLIENT
entity		list_spellbookchain;
.entity		spellbookchain;
.entity		spellbookchain_prev;
void SpellBookChain_Add(entity e) =	{	list_spellbookchain = LinkedList_Add(e, list_spellbookchain, spellbookchain, spellbookchain_prev);	}
void SpellBookChain_Remove(entity e) =	{	list_spellbookchain = LinkedList_Remove(e, list_spellbookchain, spellbookchain, spellbookchain_prev);	}
#endif

#ifdef CODE_SERVER
entity		list_spellforkchain;
.entity		spellforkchain;
.entity		spellforkchain_prev;
void SpellForkChain_Add(entity e) =	{	list_spellforkchain = LinkedList_Add(e, list_spellforkchain, spellforkchain, spellforkchain_prev);	}
void SpellForkChain_Remove(entity e) =	{	list_spellforkchain = LinkedList_Remove(e, list_spellforkchain, spellforkchain, spellforkchain_prev);	}
#endif

#ifdef CODE_CLIENT
entity		list_areachain;
.entity		areachain;
.entity		areachain_prev;
void AreaChain_Add(entity e) =	{	list_areachain = LinkedList_Add(e, list_areachain, areachain, areachain_prev);	}
void AreaChain_Remove(entity e) =	{	list_areachain = LinkedList_Remove(e, list_areachain, areachain, areachain_prev);	}

entity		list_areavisibilityextensionchain;
.entity		areavisibilityextensionchain;
.entity		areavisibilityextensionchain_prev;
void AreaVisibilityExtensionChain_Add(entity e) =	{	list_areavisibilityextensionchain = LinkedList_Add(e, list_areavisibilityextensionchain, areavisibilityextensionchain, areavisibilityextensionchain_prev);	}
void AreaVisibilityExtensionChain_Remove(entity e) =	{	list_areavisibilityextensionchain = LinkedList_Remove(e, list_areavisibilityextensionchain, areavisibilityextensionchain, areavisibilityextensionchain_prev);	}
#endif

/*entity		list_skippednavaichain;
.entity		skippednavaichain;
.entity		skippednavaichain_prev;
void SkippedNavAIChain_Add(entity e) =	{	list_skippednavaichain = LinkedList_Add(e, list_skippednavaichain, skippednavaichain, skippednavaichain_prev);	}
void SkippedNavAIChain_Remove(entity e) =	{	list_skippednavaichain = LinkedList_Remove(e, list_skippednavaichain, skippednavaichain, skippednavaichain_prev);	}*/

entity		list_navchain;
entity		last_navchain;
.entity		navchain;
.entity		navchain_prev;

void NavChain_Append(entity e) =
{
	if(e.navchain || e.navchain_prev || e == list_navchain)
		return;
		
	list_navchain = LinkedList_Append(e, list_navchain, last_navchain, navchain, navchain_prev);
	last_navchain = e;
}

void NavChain_Remove(entity e) =
{
	if(!(e.navchain || e.navchain_prev || e == list_navchain))
		return;
		
	if(e == last_navchain)
		last_navchain = e.navchain_prev;

	list_navchain = LinkedList_Remove(e, list_navchain, navchain, navchain_prev);
}

entity		list_walkchain;
entity		last_walkchain;
.entity		walkchain;
.entity		walkchain_prev;

void WalkChain_Append(entity e) =
{
	if(e.walkchain || e.walkchain_prev || e == list_walkchain)
		return;
		
	list_walkchain = LinkedList_Append(e, list_walkchain, last_walkchain, walkchain, walkchain_prev);
	last_walkchain = e;
}

void WalkChain_Remove(entity e) =
{
	if(!(e.walkchain || e.walkchain_prev || e == list_walkchain))
		return;
		
	if(e == last_walkchain)
		last_walkchain = e.walkchain_prev;

	list_walkchain = LinkedList_Remove(e, list_walkchain, walkchain, walkchain_prev);
}