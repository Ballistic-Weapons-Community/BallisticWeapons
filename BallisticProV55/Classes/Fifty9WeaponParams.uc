//=============================================================================
// Fifty9WeaponParams.
//
// What the Fifty9's game styles share whole: its camos. Each style's params class
// (Fifty9WeaponParamsClassic, Fifty9WeaponParamsComp, Fifty9WeaponParamsRealistic, Fifty9WeaponParamsTactical) extends this one.
//=============================================================================
class Fifty9WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=Fifty_Blue
		Index=0
		CamoName="Blue"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=Fifty_Red
		Index=1
		CamoName="Red"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.Fifty9Camos.Fifty7Skin",Index=1,AIndex=0,PIndex=0)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=Fifty_Orange
		Index=2
		CamoName="Orange"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.Fifty9Camos.TigerUziSkin",Index=1,AIndex=0,PIndex=0)
		Weight=10
	End Object

	Camos(0)=WeaponCamo'Fifty_Blue'
	Camos(1)=WeaponCamo'Fifty_Red'
	Camos(2)=WeaponCamo'Fifty_Orange'
}
