//=============================================================================
// X3WeaponParams.
//
// What the X3's game styles share whole: its camos. Each style's params class
// (X3WeaponParamsClassic, X3WeaponParamsComp, X3WeaponParamsRealistic, X3WeaponParamsTactical) extends this one.
//=============================================================================
class X3WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=X3_Silver
		Index=0
		CamoName="Silver"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=X3_Black
		Index=1
		CamoName="Black"
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(MaterialName="BWBP_Camos_Tex.X3Camos.KnifeA1Shine",Index=1,AIndex=0,PIndex=0)
		Weight=15
	End Object

	Camos(0)=WeaponCamo'X3_Silver'
	Camos(1)=WeaponCamo'X3_Black'
}
