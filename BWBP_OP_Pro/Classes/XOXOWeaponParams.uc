//=============================================================================
// XOXOWeaponParams.
//
// What the XOXO's game styles share whole: its camos. Each style's params class
// (XOXOWeaponParamsClassic, XOXOWeaponParamsComp, XOXOWeaponParamsRealistic, XOXOWeaponParamsTactical) extends this one.
//=============================================================================
class XOXOWeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=XOXO_Pink
		Index=0
		CamoName="Love"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=XOXO_Purple
		Index=1
		CamoName="Lust"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.XOXOCamos.XOXOPurpleCamo-Shine",Index=1,AIndex=0,PIndex=0)
		Weight=15
	End Object

	Camos(0)=WeaponCamo'XOXO_Pink'
	Camos(1)=WeaponCamo'XOXO_Purple'
}
