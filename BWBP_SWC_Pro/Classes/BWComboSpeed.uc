// Ported from BW 2.5 by port25.py (BWBPSkrithRecolors2) gen=3fc68e5c2066
//Copy of the speed combo 
//Used to prevent bugs with the adrenaline shot

class BWComboSpeed extends Combo;

var xEmitter LeftTrail, RightTrail;

function StartEffect(xPawn P)
{
    LeftTrail = Spawn(class'SpeedTrail', P,, P.Location, P.Rotation);
    P.AttachToBone(LeftTrail, 'lfoot');

    RightTrail = Spawn(class'SpeedTrail', P,, P.Location, P.Rotation);
    P.AttachToBone(RightTrail, 'rfoot');

    P.AirControl *= 1.4;
    P.GroundSpeed *= 1.4;
    P.WaterSpeed *= 1.4;
    P.AirSpeed *= 1.4;
    P.JumpZ *= 1.5;
}

function StopEffect(xPawn P)
{
    if (LeftTrail != None)
        LeftTrail.Destroy();

    if (RightTrail != None)
        RightTrail.Destroy();

    P.AirControl /= 1.4;
    P.GroundSpeed /= 1.4;
    P.WaterSpeed /= 1.4;
    P.AirSpeed /= 1.4;
    P.JumpZ /= 1.5;

    //Level.Game.SetPlayerDefaults(P); //removed - was causing the bug!
}
defaultproperties
{
	ExecMessage="Speed!"
	Duration=16.000000
	ComboAnnouncementName="Speed"
	keys(0)=1
	keys(1)=1
	keys(2)=1
	keys(3)=1
}
