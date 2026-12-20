// Ported from BW 2.5 by port25.py (BWBPRecolors4Main) gen=03f405c148fc
//==========================================================
// Ballistic Camo Attachment.
//
// Reads the camo from the weapon, then sets itself up with a beautiful new skin.
//
// by Azarael
//===========================================================
class BallisticCamoAttachment extends BallisticAttachment;

var() class<BallisticCamoWeapon> CamoWeapon;
var int SKCamoIndex;		// the add-on's own camo (-1: none yet)

replication
{
	reliable if (Role == ROLE_Authority)
		SKCamoIndex;
}

simulated function PostBeginPlay()
{
	Super.PostBeginPlay();
	
	if (Role == ROLE_Authority && BallisticCamoWeapon(Instigator.Weapon) != None)
		SKCamoIndex = BallisticCamoWeapon(Instigator.Weapon).SKCamoIndex;
}

//Do your camo changes here
simulated function PostNetBeginPlay()
{
	Super.PostNetBeginPlay();
	
	if (SKCamoIndex != default.SKCamoIndex) 
		Skins[0] = CamoWeapon.default.CamoMaterials[SKCamoIndex];
}
defaultproperties
{
	SKCamoIndex=-1
}
