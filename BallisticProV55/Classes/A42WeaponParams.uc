//=============================================================================
// A42WeaponParams.
//
// What the A42's game styles share whole: its camos. Each style's params class
// (A42WeaponParamsClassic, A42WeaponParamsComp, A42WeaponParamsRealistic, A42WeaponParamsTactical) extends this one.
//=============================================================================
class A42WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=A42_Blue
		Index=0
		CamoName="Blue"
		Weight=30
	End Object

	Begin Object Class=WeaponCamo Name=A42_Red
		Index=1
		CamoName="Red"
		Weight=30
		WeaponMaterialSwaps(0)=(Material=Shader'BW_Core_WeaponTex.Hands.Hands-Shiny',Index=0,AIndex=-1,PIndex=-1)
		WeaponMaterialSwaps(1)=(Material=Shader'BW_Core_WeaponTex.A42Layouts.A48Skin_SD',Index=1,AIndex=0,PIndex=0)
	End Object

	Camos(0)=WeaponCamo'A42_Blue'
	Camos(1)=WeaponCamo'A42_Red'
}
