// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=6b1f7c00f9b6
//=============================================
// Ballistic Camo Pickup
//
// Sweet-ass pickup with different skins.
//
// by Azarael
//=============================================

class BallisticCamoPickup extends BallisticWeaponPickup;

var int 		SKCamoIndex, SKOldCamoIndex;

replication
{
	reliable if (Role == ROLE_Authority)
		SKCamoIndex;
}

simulated function PostNetReceive()
{
	if (SKCamoIndex != SKOldCamoIndex)
	{
		SKOldCamoIndex = SKCamoIndex;
		Skins[0] = class<BallisticCamoWeapon>(InventoryType).default.CamoMaterials[SKCamoIndex];
	}
		
	Super.PostNetReceive();
}
defaultproperties
{
	SKCamoIndex=-1
	SKOldCamoIndex=-1
	bNetNotify=True
}
