//=============================================================================
// G51WeaponParams.
//
// What the G51's game styles share whole: its camos. Each style's params class
// (G51WeaponParamsClassic, G51WeaponParamsComp, G51WeaponParamsRealistic, G51WeaponParamsTactical) extends this one.
//=============================================================================
class G51WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=G51_Black
		Index=0
		CamoName="Black"
		Weight=30
	End Object

	Camos(0)=WeaponCamo'G51_Black'
}
