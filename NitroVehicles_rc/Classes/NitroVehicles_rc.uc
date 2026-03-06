class NitroVehicles_Rc extends Resource;

//textures
#exec OBJ LOAD FILE=Textures\NitroVehiclesTex.utx PACKAGE=NitroVehicles_rc
#exec TEXTURE IMPORT FILE="Textures\nv_cicada.tga" NAME="nv_cicada" GROUP="Icons" Alpha=1 FLAGS=1 LODSET=5 MIPS=OFF
#exec TEXTURE IMPORT FILE="Textures\nv_plane.tga" NAME="nv_plane" GROUP="Icons" Alpha=1 FLAGS=1 LODSET=5 MIPS=OFF
#exec TEXTURE IMPORT FILE="Textures\nv_spma.tga" NAME="nv_spma" GROUP="Icons" Alpha=1 FLAGS=1 LODSET=5 MIPS=OFF
#exec TEXTURE IMPORT FILE="Textures\nv_repair.tga" NAME="nv_repair" GROUP="Icons" Alpha=1 FLAGS=1 LODSET=5 MIPS=OFF
#exec TEXTURE IMPORT FILE="Textures\nv_shield.tga" NAME="nv_shield" GROUP="Icons" Alpha=1 FLAGS=1 LODSET=5 MIPS=OFF
#exec TEXTURE IMPORT FILE="Textures\nv_nitro.tga" NAME="nv_nitro" GROUP="Icons" Alpha=1 FLAGS=1 LODSET=5 MIPS=OFF
#exec TEXTURE IMPORT FILE="Textures\nv_gun.tga" NAME="nv_gun" GROUP="Icons" Alpha=1 FLAGS=1 LODSET=5 MIPS=OFF
#exec TEXTURE IMPORT FILE="Textures\SkidMark.tga" NAME="SkidMark" GROUP="Skid" LODSET=2 Alpha=1 MODULATED=1 UCLAMPMODE=CLAMP VCLAMPMODE=CLAMP

//sounds
#exec AUDIO IMPORT FILE="Sounds\boing_spring.wav" NAME="boing_spring" GROUP="JumpSounds"
#exec AUDIO IMPORT FILE="Sounds\fart-1.wav" NAME="fart-1" GROUP="Farts"
#exec AUDIO IMPORT FILE="Sounds\fart-2.wav" NAME="fart-2" GROUP="Farts"
#exec AUDIO IMPORT FILE="Sounds\fart-3.wav" NAME="fart-3" GROUP="Farts"
#exec AUDIO IMPORT FILE="Sounds\fart-4.wav" NAME="fart-4" GROUP="Farts"
#exec AUDIO IMPORT FILE="Sounds\fart-5.wav" NAME="fart-5" GROUP="Farts"
#exec AUDIO IMPORT FILE="Sounds\fart-6.wav" NAME="fart-6" GROUP="Farts"
#exec AUDIO IMPORT FILE="Sounds\fart-7.wav" NAME="fart-7" GROUP="Farts"
#exec AUDIO IMPORT FILE="Sounds\fart-8.wav" NAME="fart-8" GROUP="Farts"
#exec AUDIO IMPORT FILE="Sounds\fart-9.wav" NAME="fart-9" GROUP="Farts"
#exec AUDIO IMPORT FILE="Sounds\PRVxChargeUp.wav" NAME="PRVxChargeUp" GROUP="PRVx"
#exec AUDIO IMPORT FILE="Sounds\EnergyBallFire.wav" NAME="EnergyBallFire" GROUP="EnergyBall"
#exec AUDIO IMPORT FILE="Sounds\EnergyBallExplode.wav" NAME="EnergyBallExplode" GROUP="EnergyBall"
#exec AUDIO IMPORT FILE="Sounds\Skid_Rock.wav" NAME="Skid_Rock" GROUP="Skid"
#exec AUDIO IMPORT FILE="Sounds\Skid_Grass.wav" NAME="Skid_Grass" GROUP="Skid"
#exec AUDIO IMPORT FILE="Sounds\Skid_Sand.wav" NAME="Skid_Sand" GROUP="Skid"
#exec AUDIO IMPORT FILE="Sounds\Skid_Dirt.wav" NAME="Skid_Dirt" GROUP="Skid"
#exec AUDIO IMPORT FILE="Sounds\MeepMeep2.wav" NAME="MeepMeep2" GROUP="Horns"
#exec AUDIO IMPORT FILE="Sounds\DriverRegen.wav" NAME="DriverRegen" GROUP="General"
#exec AUDIO IMPORT FILE="Sounds\Slap.wav" NAME="Slap" GROUP="General"
#exec AUDIO IMPORT FILE="Sounds\EMPFire.wav" NAME="EMPFire" GROUP="EMP"
#exec AUDIO IMPORT FILE="Sounds\EMPAim.wav" NAME="EMPAim" GROUP="EMP"

#exec AUDIO IMPORT FILE="Sounds\DP_Fire.wav" NAME="DP_Fire" GROUP="EONS"
#exec AUDIO IMPORT FILE="Sounds\DP_Explode.wav" NAME="DP_Explode" GROUP="EONS"
