// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=e96018270cac
//=============================================================================
// FP7SecondaryFire.
// 
// FP7 Grenade rolled underhand
// 
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class AdrenShotPrimaryFire extends BallisticMeleeFire;

#exec OBJ LOAD FILE=BW_Core_WeaponSound.uax
var() class<DamageType>	DamageTypeHeadInjection;

function DoFireEffect()
{
}

function NotifiedDoFireEffect()
{
	local Vector StartTrace;
    	local Rotator Aim, PointAim;
	local int i;
	
	Aim = GetFireAim(StartTrace);
	Aim = Rotator(GetFireSpread() >> Aim);
	//log("In notifieddofireeffect - shouldn't see this twice");
	// Do trace for each point
	for	(i=0;i<NumSwipePoints;i++)
	{
		if (SwipePoints[i].Weight < 0)
			continue;
		PointAim = Rotator(Vector(SwipePoints[i].Offset) >> Aim);
		MeleeDoTrace(StartTrace, PointAim, i==WallHitPoint, SwipePoints[i].Weight);
	}
	// Do damage for each victim
	for (i=0;i<SwipeHits.length;i++)
	{
		OnTraceHit(SwipeHits[i].Victim, SwipeHits[i].HitLoc, StartTrace, SwipeHits[i].HitDir, 0, 0, 0);
		
		//log(SWipeHits[i].Victim);
		//BW.ConsumeAmmo(0, 1);
		if (BW.MagAmmo >= 1)
		{
			GiveAdrenaline(SwipeHits[i].Victim, SwipeHits[i].HitLoc, StartTrace, SwipeHits[i].HitDir, 0, 0);
			BW.ConsumeMagAmmo(1,1);
		}
	}
	SwipeHits.Length = 0;
}

// Figure out the damage, damagetype and potentially change victim, e.g. driver instead of vehicle
//Forces the victim to use an adrenaline combo
//Was originally going to give adrenaline
function GiveAdrenaline (Actor Other, vector HitLocation, vector TraceStart, vector Dir, int PenetrateCount, int WallCount, optional vector WaterHitLocation)
{
	local xPawn				Victim;
	local Controller			Con;

	//log("At start of GiveAdrenaline");
	Victim = xPawn(Other);
	Con = Victim.Controller;
	//log("Victim is: "$Victim);
	//log("Controller is: "$Con);
	if (Victim != None)
	{
		if (AdrenShot(BW).ComboNum == 0 && Victim.Controller.Adrenaline > 0 && Victim.CurrentCombo == None)
		{
			Victim.DoCombo(class'BWComboSpeed');
			if (xPlayer(Con) != None) 
			{
				//xPlayer(Con).ServerDoCombo(class'ComboSpeed');
				xPlayer(Con).ReceiveLocalizedMessage(class'ComboMessage',,,,class'BWComboSpeed');
				xPlayer(Con).PlayRewardAnnouncement(class'BWComboSpeed'.Default.ComboAnnouncementName, 1, True);
			}
		}
		else if (AdrenShot(BW).ComboNum == 1 && Victim.Controller.Adrenaline > 0 && Victim.CurrentCombo == None)
		{
			Victim.DoCombo(class'ComboDefensive' );
			if (xPlayer(Con) != None) 
			{
				xPlayer(Con).ServerDoCombo(class'ComboDefensive');
				xPlayer(Con).ReceiveLocalizedMessage(class'ComboMessage',,,,class'ComboDefensive');
				xPlayer(Con).PlayRewardAnnouncement(class'ComboDefensive'.Default.ComboAnnouncementName, 1, True);
			}
		}
		else if (AdrenShot(BW).ComboNum == 2 && Victim.Controller.Adrenaline > 0 && Victim.CurrentCombo == None)
		{
			Victim.DoCombo(class'ComboInvis' );
			if (xPlayer(Con) != None) 
			{
				xPlayer(Con).ServerDoCombo(class'ComboInvis');
				xPlayer(Con).ReceiveLocalizedMessage(class'ComboMessage',,,,class'ComboInvis');
				xPlayer(Con).PlayRewardAnnouncement(class'ComboInvis'.Default.ComboAnnouncementName, 1, True);
			}

		}
		else if (AdrenShot(BW).ComboNum == 3 && Victim.Controller.Adrenaline > 0 && Victim.CurrentCombo == None)
		{
			Victim.DoCombo(class'ComboBerserk' );
			if (xPlayer(Con) != None) 
			{
				xPlayer(Con).ServerDoCombo(class'ComboBerserk');
				xPlayer(Con).ReceiveLocalizedMessage(class'ComboMessage',,,,class'ComboBerserk');
				xPlayer(Con).PlayRewardAnnouncement(class'ComboBerserk'.Default.ComboAnnouncementName, 1, True);			
			}
		}
		else if (AdrenShot(BW).ComboNum == 4 && Victim.Controller.Adrenaline > 0 && Victim.CurrentCombo == None)
		{
			Victim.DoCombo(class'BonusPack.ComboMiniMe' );
			if (xPlayer(Con) != None) 
			{
				xPlayer(Con).ServerDoCombo(class'BonusPack.ComboMiniMe');
				xPlayer(Con).ReceiveLocalizedMessage(class'ComboMessage',,,,class'BonusPack.ComboMiniMe');
				xPlayer(Con).PlayRewardAnnouncement(class'ComboMiniMe'.Default.ComboAnnouncementName, 1, True);
			}
		}
		else if (AdrenShot(BW).ComboNum == 5 && Victim.Controller.Adrenaline > 0 && Victim.CurrentCombo == None)
		{
			Victim.DoCombo(class'BonusPack.ComboCrate' );
			if (xPlayer(Con) != None) 
			{
				xPlayer(Con).ServerDoCombo(class'BonusPack.ComboCrate');
				xPlayer(Con).ReceiveLocalizedMessage(class'ComboMessage',,,,class'BonusPack.ComboCrate');
				xPlayer(Con).PlayRewardAnnouncement(class'ComboCrate'.Default.ComboAnnouncementName, 1, True);
			}
		}
		AdrenShot(BW).PlaySound(AdrenShot(BW).HealSound, SLOT_Interact );

			
	}
}

// Always allow firing
simulated function bool AllowFire()
{
	if (!CheckReloading())
		return false;		// Is weapon busy reloading
	if (!CheckWeaponMode())
		return false;		// Will weapon mode allow further firing
	//log("In AllowFire");

    return true;
}
// A headshot with a vial loaded is an injection (BW 2.5 did this in its GetDamage copy)
function ApplyDamage(Actor Victim, int Damage, Pawn Instigator, vector HitLocation, vector MomentumDir, class<DamageType> DamageType)
{
	if (DamageType == DamageTypeHead && BW.MagAmmo > 0 && DamageTypeHeadInjection != None)
		DamageType = DamageTypeHeadInjection;
	super.ApplyDamage(Victim, Damage, Instigator, HitLocation, MomentumDir, DamageType);
}

defaultproperties
{
	DamageTypeHeadInjection=Class'BWBP_SWC_Pro.DTAdrenShotHeadInjection'
	SwipePoints(0)=(offset=(Pitch=0))
	SwipePoints(1)=(offset=(Pitch=0))
	SwipePoints(2)=(offset=(Pitch=0))
	SwipePoints(4)=(offset=(Pitch=0))
	SwipePoints(5)=(offset=(Pitch=0))
	SwipePoints(6)=(offset=(Pitch=0))
	Damage=(Min=1.000000,Max=3.000000)
	DamageType=Class'BWBP_SWC_Pro.DTAdrenShot'
	DamageTypeHead=Class'BWBP_SWC_Pro.DTAdrenShotHead'
	DamageTypeArm=Class'BWBP_SWC_Pro.DTAdrenShotLimb'
	bReleaseFireOnDie=False
	BallisticFireSound=(Sound=SoundGroup'BW_Core_WeaponSound.Knife.KnifeSlash',Radius=32.000000,bAtten=True)
	bAISilent=True
	bFireOnRelease=True
	bWaitForRelease=True
	PreFireAnim="PrepStab"
	FireAnim="Stab"
	FireRate=0.450000
	AmmoClass=Class'BWBP_SWC_Pro.Ammo_AdrenShot'
	AmmoPerFire=0
	ShakeRotMag=(X=32.000000,Y=8.000000)
	ShakeRotRate=(X=10000.000000,Y=10000.000000,Z=10000.000000)
	ShakeRotTime=1.500000
	ShakeOffsetMag=(X=-3.000000)
	ShakeOffsetRate=(X=-1000.000000)
	ShakeOffsetTime=1.500000
}
