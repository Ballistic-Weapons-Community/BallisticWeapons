// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=23d47aa8d9d4
//=============================================================================
// A73Attachment.
//
// 3rd person weapon attachment for A73 Skrith Rifle
//
// by Nolan "Dark Carnivour" Richert.
// Copyright(c) 2005 RuneStorm. All Rights Reserved.
//=============================================================================
class A62Attachment extends BallisticAttachment;

#exec OBJ LOAD FILE=BWBP_SkrithInv_Anims.ukx
var ForceRing ForceRing3rd;
var A62ShieldEffect3rd ShieldEffect3rd;

replication
{
    reliable if (bNetInitial && Role == ROLE_Authority)
        ShieldEffect3rd;
}

simulated function Destroyed()
{
    if (ShieldEffect3rd != None)
        ShieldEffect3rd.Destroy();

    if (ForceRing3rd != None)
        ForceRing3rd.Destroy();

    Super.Destroyed();
}

function InitFor(Inventory I)
{
    Super.InitFor(I);

	//if ( (Instigator.PlayerReplicationInfo == None) || (Instigator.PlayerReplicationInfo.Team == None)
	//	|| (Instigator.PlayerReplicationInfo.Team.TeamIndex > 1) )
		ShieldEffect3rd = Spawn(class'A62ShieldEffect3rd', I.Instigator);
	//else if ( Instigator.PlayerReplicationInfo.Team.TeamIndex == 0 )
	//	ShieldEffect3rd = Spawn(class'ShieldEffect3rdRED', I.Instigator);
	//else
	//	ShieldEffect3rd = Spawn(class'ShieldEffect3rdBLUE', I.Instigator);
    ShieldEffect3rd.SetBase(I.Instigator);
}



function SetBrightness(int b, bool hit)
{
    if (ShieldEffect3rd != None)
        ShieldEffect3rd.SetBrightness(b, hit);
}
defaultproperties
{
	MuzzleFlashClass=Class'BallisticProV55.A73FlashEmitter'
	ImpactManager=Class'BallisticProV55.IM_A73Knife'
	FlashScale=0.100000
	BrassMode=MU_None
	InstantMode=MU_Secondary
	FlashMode=MU_None
	TrackAnimMode=MU_Primary
	bRapidFire=True
	Mesh=SkeletalMesh'BWBP_SkrithInv_Anims.SkrithStaff3rd'
	WeaponClass=Class'A62SkrithStaff'
}
