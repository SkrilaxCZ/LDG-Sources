class NitroSound extends Effects;

#exec OBJ LOAD FILE=..\Sounds\GeneralAmbience.uax

defaultproperties
{
	bHidden=True
	bHardAttach=True
	bNoDelete=False
	SoundRadius=400
	SoundVolume=255
	AmbientSound=Sound'GeneralAmbience.firefx1'
}