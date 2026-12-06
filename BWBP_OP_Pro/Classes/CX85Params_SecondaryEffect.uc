//=============================================================================
// CX85Params_SecondaryEffect.
//
// The values most CX85 SecondaryEffect blocks share (4 blocks in Classic, Comp, Realistic, Tactical).
// Each of those blocks starts from this class and sets only what differs.
//=============================================================================
class CX85Params_SecondaryEffect extends InstantEffectParams;

defaultproperties
{
	TraceRange=(Min=30000.000000,Max=30000.000000)
	Damage=5
	DamageType=Class'DTCX85Dart'
	DamageTypeHead=Class'DTCX85Dart'
	DamageTypeArm=Class'DTCX85Dart'
	FireSound=(Sound=Sound'BW_Core_WeaponSound.OA-SMG.OA-SMG_FireDart',Volume=1.350000)
	BotRefireRate=0.300000
	WarnTargetPct=0.300000
}
