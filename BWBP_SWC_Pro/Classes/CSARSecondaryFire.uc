// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors1) gen=d5b47d65021e
//=============================================================================
// SARSecondaryFire.
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2007 RuneStorm. All Rights Reserved.
//=============================================================================
class CSARSecondaryFire extends SARSecondaryFire;

event ModeDoFire()
{
	if (CSARAssaultRifle(Weapon).bLaserOn && CSARAssaultRifle(Weapon).bScopeView && CSARAssaultRifle(Weapon).bZoomOn)//CSARAssaultRifle(Weapon).ScopeViewTex != None)
	{
		//laser is on; using sights; scope on - disable laser
		//log("A");
		CSARAssaultRifle(Weapon).ServerSwitchLaserNew(false);
		CSARAssaultRifle(Weapon).TemporaryScopeDown(0.4);
		//CSARAssaultRifle(Weapon).SetScopeBehaviorNew();//was uncommented
	}
	else if (!CSARAssaultRifle(Weapon).bLaserOn && CSARAssaultRifle(Weapon).bScopeView && CSARAssaultRifle(Weapon).bZoomOn)//CSARAssaultRifle(Weapon).ScopeViewTex != None)
	{
		//laser is off; sights on; scope on - turn on laser
		//log("B");
		CSARAssaultRifle(Weapon).ServerSwitchLaserNew(!CSARAssaultRifle(Weapon).bLaserOn);
		CSARAssaultRifle(Weapon).TemporaryScopeDown(0.4);
		//CSARAssaultRifle(Weapon).SetScopeBehaviorNew();//was uncommented
	}
	else if (CSARAssaultRifle(Weapon).bLaserOn && CSARAssaultRifle(Weapon).bScopeView && !CSARAssaultRifle(Weapon).bZoomOn)//CSARAssaultRifle(Weapon).ScopeViewTex == None)
	{
		//laser is on, using sights, scope off
		//log("C");
		CSARAssaultRifle(Weapon).ServerSwitchLaserNew(!CSARAssaultRifle(Weapon).bLaserOn);//new
		CSARAssaultRifle(Weapon).TemporaryScopeDown(0.4);
		//CSARAssaultRifle(Weapon).SetScopeBehaviorNew();//was uncommented

	}
	else if (!CSARAssaultRifle(Weapon).bLaserOn && CSARAssaultRifle(Weapon).bScopeView && !CSARAssaultRifle(Weapon).bZoomOn)//CSARAssaultRifle(Weapon).ScopeViewTex == None)
	{
		//laser is off, using sights, scope off
		//log("D");
		CSARAssaultRifle(Weapon).TemporaryScopeDown(0.4);
		//CSARAssaultRifle(Weapon).SetScopeBehaviorNew();//was uncommented
	}
	else
	{
		if (Weapon.Role == ROLE_Authority)
			CSARAssaultRifle(Weapon).ServerSwitchLaserNew(!CSARAssaultRifle(Weapon).bLaserOn);
		//log("E");
	}	
}
defaultproperties
{

}
