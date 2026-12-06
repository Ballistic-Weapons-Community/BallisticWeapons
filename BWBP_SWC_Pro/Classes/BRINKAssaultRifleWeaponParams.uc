//=============================================================================
// BRINKAssaultRifleWeaponParams.
//
// What the BRINKAssaultRifle's game styles share whole: its camos. Each style's params class
// (BRINKAssaultRifleWeaponParamsArena, BRINKAssaultRifleWeaponParamsClassic, BRINKAssaultRifleWeaponParamsRealistic, BRINKAssaultRifleWeaponParamsTactical) extends this one.
//=============================================================================
class BRINKAssaultRifleWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=BRINK_Blue
		Index=0
		CamoName="Blue"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=BRINK_Jungle
		Index=1
		CamoName="Jungle"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.BRINKCamos.BrinkMat1Shine",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.BRINKCamos.BrinkMat2Shine",Index=2,AIndex=1,PIndex=2)
		Weight=10
	End Object

	Begin Object Class=WeaponCamo Name=BRINK_Winter
		Index=2
		CamoName="Winter"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.BRINKCamos.SnowBrinkMat1Shine",Index=1,AIndex=0,PIndex=1)
		WeaponMaterialSwaps(2)=(MaterialName="BWBP_Camos_Tex.BRINKCamos.SnowBrinkMat2Shine",Index=2,AIndex=1,PIndex=2)
		Weight=10
	End Object

	Camos(0)=WeaponCamo'BRINK_Blue'
	Camos(1)=WeaponCamo'BRINK_Jungle'
	Camos(2)=WeaponCamo'BRINK_Winter'
}
