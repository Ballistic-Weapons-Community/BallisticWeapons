//=============================================================================
// M46Params_PrimaryEffect.
//
// The values most M46 PrimaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class M46Params_PrimaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=12000.000000,Max=15000.000000)
	DamageType=Class'BallisticProV55.DTM46Assault'
	DamageTypeHead=Class'BallisticProV55.DTM46AssaultHead'
	DamageTypeArm=Class'BallisticProV55.DTM46Assault'
	PenetrateForce=150
	bPenetrate=True
	WarnTargetPct=0.2
	FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-AR.OA-AR_Fire1',Volume=1.750000,Slot=SLOT_Interact,bNoOverride=False)
}
