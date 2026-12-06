//=============================================================================
// DragonsToothWeaponParams.
//
// What the DragonsTooth's game styles share whole: its camos. Each style's params class
// (DragonsToothWeaponParamsClassic, DragonsToothWeaponParamsComp, DragonsToothWeaponParamsRealistic, DragonsToothWeaponParamsTactical) extends this one.
//=============================================================================
class DragonsToothWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=DTS_Blue
		Index=0
		CamoName="Blue"
		Weight=1
	End Object

	Begin Object Class=WeaponCamo Name=DTS_Red
		Index=1
		CamoName="Red"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Shader'BWBP_SKC_Tex.DragonToothSword.DTS-Red',Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(Material=Shader'BWBP_SKC_Tex.DragonToothSword.DTS-BladeGlowRed',Index=2,AIndex=-1,PIndex=-1)
		Weight=1
	End Object

	Begin Object Class=WeaponCamo Name=DTS_Black
		Index=2
		CamoName="Black"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Shader'BWBP_SKC_Tex.DragonToothSword.DTS-MainBlackFinal',Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(Material=Shader'BWBP_SKC_Tex.DragonToothSword.DTS-BladeGlowBlack',Index=2,AIndex=-1,PIndex=-1)
		Weight=1
	End Object

	Begin Object Class=WeaponCamo Name=DTS_Gold
		Index=3
		CamoName="Gold"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Shader'BWBP_SKC_Tex.DragonToothSword.DTS-MainGoldFinal',Index=1,AIndex=0,PIndex=0)
		WeaponMaterialSwaps(2)=(Material=Shader'BWBP_SKC_Tex.DragonToothSword.DTS-BladeGlowGold',Index=2,AIndex=-1,PIndex=-1)
		Weight=1
	End Object

	Camos(0)=WeaponCamo'DTS_Blue'
	Camos(1)=WeaponCamo'DTS_Red'
	Camos(2)=WeaponCamo'DTS_Black'
	Camos(3)=WeaponCamo'DTS_Gold'
}
