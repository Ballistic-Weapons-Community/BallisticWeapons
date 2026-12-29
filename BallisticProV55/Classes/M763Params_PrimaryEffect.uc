//=============================================================================
// M763Params_PrimaryEffect.
//
// The values most M763 PrimaryEffect blocks share (8 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M763Params_PrimaryEffect extends ShotgunEffectParams;

defaultproperties
{
	DamageType=Class'BallisticProV55.DTM763Shotgun'
	DamageTypeHead=Class'BallisticProV55.DTM763ShotgunHead'
	DamageTypeArm=Class'BallisticProV55.DTM763Shotgun'
	MuzzleFlashClass=Class'BallisticProV55.M763FlashEmitter'
}
