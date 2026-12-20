// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=c12082a2b0dd
class A700RedeemerFire extends A700ProjectileFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
function Projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local Projectile p;

    p = Super.SpawnProjectile(Start,Dir);
    if ( p == None )
        p = Super.SpawnProjectile(Instigator.Location,Dir);
    if ( p == None )
    {
	 	Weapon.Spawn(class'IE_A700RocketExplodeR');
		//Weapon.HurtRadius(500, 400, class'DamTypeRedeemer', 100000, Instigator.Location);
	}
    return p;
}

function float MaxRange()
{
	return 20000;
}
defaultproperties
{
	ProjSpawnOffset=(X=100.000000,Z=0.000000)
	BallisticFireSound=(Sound=Sound'BW_Core_WeaponSound.G5.G5-Fire1')
	bSplashDamage=True
	bRecommendSplashDamage=True
	FireForce="redeemer_shoot"
	FireRate=1.000000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_A700Rockets'
	ShakeRotTime=2.000000
	ShakeOffsetMag=(X=-20.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=2.000000
	ProjectileClass=Class'BWBP_SWC_Pro.A700Rocket'
	BotRefireRate=0.500000
}
