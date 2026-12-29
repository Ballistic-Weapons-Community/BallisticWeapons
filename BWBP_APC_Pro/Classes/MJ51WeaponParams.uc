//=============================================================================
// MJ51WeaponParams.
//
// What the MJ51's game styles share whole: its camos. Each style's params class
// (MJ51WeaponParamsArena, MJ51WeaponParamsClassic, MJ51WeaponParamsRealistic, MJ51WeaponParamsTactical) extends this one.
//=============================================================================
class MJ51WeaponParams extends BallisticWeaponParams;

defaultproperties
{
	Begin Object Class=WeaponCamo Name=MJ51_Black
		Index=0
		CamoName="Black"
		Weight=30
	End Object

	Camos(0)=WeaponCamo'MJ51_Black'
}
