//=============================================================================
// SoftView - gives SoftDepth its moment before each frame, and the console
// command "soft".
//
//   soft              what is on, and how many effects were soft last frame
//   soft on / off     kept in SoftParticles.ini
//   soft all          every effect that can be, or only SoftEmitters
//   soft map          the Emitters a map came with too (lamp glows can get a lot weaker)
//   soft fade 64      how far from a surface the fading starts
//   soft show         the depth picture in the corner of the screen, the two it is made from, and under those the
//                     pictures the Emitters wear
//   soft demo         steam, soot and fire where you are looking
//   soft clear        takes them away again
//=============================================================================
class SoftView extends Interaction;

var SoftDepth	Depth;
var bool		bShow;

event NotifyLevelChange()
{
	Depth = None;
	Master.RemoveInteraction(self);
}

function PreRender(Canvas C)
{
	if (Depth != None && !Depth.bDeleteMe)
		Depth.Frame(C);
}

function PostRender(Canvas C)
{
	local int i;

	if (Depth != None && !Depth.bDeleteMe)
		Depth.Done();
	if (!bShow || Depth == None || Depth.bDeleteMe || Depth.DepthShow == None)
		return;
	C.SetPos(8, 8);
	C.DrawColor = C.MakeColor(255, 255, 255, 255);
	C.DrawTile(Depth.DepthShow, C.SizeX * 0.3, C.SizeY * 0.3, 0, 0, Depth.W, Depth.H);
	C.SetPos(16 + C.SizeX * 0.3, 8);
	C.DrawTile(Depth.WhiteShow, C.SizeX * 0.3, C.SizeY * 0.3, 0, 0, Depth.W, Depth.H);
	C.SetPos(24 + C.SizeX * 0.6, 8);
	C.DrawTile(Depth.BlackShow, C.SizeX * 0.3, C.SizeY * 0.3, 0, 0, Depth.W, Depth.H);
	for (i = 0; i < Depth.Big.Length; i++)
		if (Depth.Masks[i] != None && Depth.Masks[i].Show != None)
		{
			C.SetPos(8 + i * C.SizeX * 0.12, 12 + C.SizeY * 0.3);
			C.DrawTile(Depth.Masks[i].Show, C.SizeX * 0.115, C.SizeY * 0.115, 0, 0, Depth.W, Depth.H);
		}
}

exec function Soft(optional string What)
{
	local PlayerController PC;
	local SoftEmitter E;
	local vector Eye, HitLocation, HitNormal;
	local rotator Rot;
	local Actor A;

	PC = ViewportOwner.Actor;
	if (PC == None || Depth == None || Depth.bDeleteMe)
		return;
	What = Caps(What);
	if (What == "ON" || What == "OFF")
	{
		Depth.bOn = (What == "ON");
		Depth.SaveConfig();
	}
	else if (What == "ALL")
	{
		Depth.bAll = !Depth.bAll;
		Depth.SaveConfig();
	}
	else if (What == "MAP")
	{
		Depth.bMap = !Depth.bMap;
		Depth.SaveConfig();
	}
	else if (Left(What, 5) == "FADE ")
	{
		Depth.FadeDistance = FClamp(float(Mid(What, 5)), 4.0, 120.0);
		Depth.SaveConfig();
	}
	else if (What == "SHOW")
		bShow = !bShow;
	else if (What == "DEMO")
	{
		PC.PlayerCalcView(A, Eye, Rot);
		if (PC.Trace(HitLocation, HitNormal, Eye + vector(Rot) * 2000.0, Eye, false) == None)
			return;
		HitLocation += HitNormal * 4.0;
		Rot = rotator(HitNormal);
		PC.Spawn(class'SoftSteam', , , HitLocation - 140.0 * (vect(0, 1, 0) >> PC.Rotation), Rot);
		PC.Spawn(class'SoftFire', , , HitLocation, Rot);
		PC.Spawn(class'SoftSoot', , , HitLocation + 140.0 * (vect(0, 1, 0) >> PC.Rotation), Rot);
		return;
	}
	else if (What == "CLEAR")
	{
		foreach PC.DynamicActors(class'SoftEmitter', E)
			E.Destroy();
		return;
	}
	PC.ClientMessage("Soft particles" @ OnOff(Depth.bOn) $ ", every effect" @ OnOff(Depth.bAll) $ ", fade"
		@ int(Depth.FadeDistance) $ ":" @ Depth.SoftCount @ "soft," @ int(Depth.FogFrom) @ "to" @ int(Depth.FogTo) @ "units off");
}

function string OnOff(bool b)
{
	if (b)
		return "on";
	return "off";
}

defaultproperties
{
     bVisible=True
     bActive=False
}
