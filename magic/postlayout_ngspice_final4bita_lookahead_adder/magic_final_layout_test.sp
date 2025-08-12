
.TITLE   cla project  magic 

.include C:\ngspiceEverything\ngspice-43_64\Spice64\bin\TSMC_180nm.txt
.param supply=1.8
vdd vdd gnd dc 1.8

* Clock signal
Vclk clk gnd PULSE (0 1.8 2ns 0ns 0ns 3ns 6ns)



* Input Signals (a3a2a1a0 = 1101 && b3b2b1b0 = 1111 expected output ===>  c4 = 1 s3s2s1s0 = 1100)
* Input Signals for A = 1111 and B = 1101
Va0 a0_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns)  // A0 = 1
Va1 a1_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns)  // A1 = 1
Va2 a2_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns) // A2 = 1
Va3 a3_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns) // A3 = 1

Vb0 b0_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns)  // B0 = 1
Vb1 b1_in gnd 0v  //B1 = 0
Vb2 b2_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns) // B2 = 1
Vb3 b3_in gnd PULSE(0 1.8 0ns 0ns 0ns 5ns 10ns) // B3 = 1

 * SPICE3 file created from cla_final.ext - technology: scmos

.option scale=0.09u

M1000 gnd a_3445_784# a_3470_756# Gnd CMOSN w=20 l=2
+  ad=17640 pd=8334 as=100 ps=50
M1001 gnd g3 a_4078_672# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=240 ps=104
M1002 a_3111_637# a_3032_634# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1003 vdd c3 a_4393_561# w_4387_555# CMOSP w=40 l=2
+  ad=33370 pd=14236 as=400 ps=180
M1004 a_3465_363# a1_out vdd w_3459_357# CMOSP w=40 l=2
+  ad=400 pd=180 as=0 ps=0
M1005 a_3341_802# a_3229_799# a_3229_846# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1006 a_4111_539# a_3907_380# vdd w_4105_526# CMOSP w=120 l=2
+  ad=720 pd=252 as=0 ps=0
M1007 gnd a_3445_636# p2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=120 ps=52
M1008 gnd clk a_3331_356# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1009 s0_out a_4790_133# vdd w_4787_122# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1010 a_3331_143# a_3219_140# a_3219_187# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1011 vdd g0 a_3876_321# w_3870_315# CMOSP w=40 l=2
+  ad=0 pd=0 as=400 ps=180
M1012 a_4955_825# s3_out vdd w_4942_853# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1013 a_3242_883# a_3229_846# vdd w_3237_836# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1014 a_3308_849# a_3229_846# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1015 a_3445_628# b2_out vdd w_3439_615# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1016 gnd clk a_4889_508# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1017 a_4791_279# a_4777_276# a_4777_323# w_4785_266# CMOSP w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1018 a2_out a_3045_671# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1019 s2_out a_4790_589# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1020 a_4449_568# c3 a_4393_561# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1021 a_3232_224# a_3219_187# vdd w_3227_177# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1022 a_4396_617# p3 a_4396_609# w_4390_596# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1023 gnd a_3442_580# a_3467_552# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1024 c2 a_4130_444# vdd w_4142_463# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1025 a_3106_401# a_3027_398# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1026 a_3219_140# clk a_3233_97# w_3227_84# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1027 gnd a_3615_715# g3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1028 a_3040_435# a_3027_398# vdd w_3035_388# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1029 a_3027_351# clk a_3041_308# w_3035_295# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1030 a_3952_687# g1 a_3896_680# Gnd CMOSN w=60 l=2
+  ad=360 pd=132 as=300 ps=130
M1031 vdd a_3881_410# a_3907_380# w_3901_374# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1032 p1 a_3468_419# a_3619_373# w_3613_360# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1033 a_3462_159# a0_out vdd w_3456_153# CMOSP w=40 l=2
+  ad=400 pd=180 as=0 ps=0
M1034 vdd a_4400_284# a_4425_256# w_4453_250# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1035 a_3896_680# p2 vdd w_3890_674# CMOSP w=40 l=2
+  ad=440 pd=182 as=0 ps=0
M1036 a_4547_571# a_4418_533# vdd w_4541_558# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1037 a_4790_589# clk a_4856_555# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=240 ps=92
M1038 gnd clk a_3139_354# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1039 b1_out a_3232_437# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1040 a_4456_291# g0 a_4400_284# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1041 a_4078_672# a_3910_565# gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1042 a_3238_546# b2_in vdd w_3232_533# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1043 a_4456_436# c2 a_4400_429# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1044 a_4791_960# a_4777_957# a_4777_1004# w_4785_947# CMOSP w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1045 gnd a3_in a_3037_797# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1046 a_4400_284# p1 vdd w_4394_278# CMOSP w=40 l=2
+  ad=400 pd=180 as=0 ps=0
M1047 a_4400_429# p2 vdd w_4394_423# CMOSP w=40 l=2
+  ad=400 pd=180 as=0 ps=0
M1048 gnd a0_out a_3518_166# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1049 a_4554_439# a_4425_401# vdd w_4548_426# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1050 a_3041_95# a0_in vdd w_3035_82# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1051 a_4791_233# s1_in vdd w_4785_220# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1052 a_3893_495# p1 vdd w_3887_489# CMOSP w=40 l=2
+  ad=440 pd=182 as=0 ps=0
M1053 gnd a_3881_410# a_3907_380# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1054 a_3233_356# a_3219_353# a_3219_400# w_3227_343# CMOSP w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1055 a_3445_636# b2_out gnd Gnd CMOSN w=20 l=2
+  ad=120 pd=52 as=0 ps=0
M1056 gnd a_3882_605# a_3910_565# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1057 p0 a_3465_215# a_3616_169# w_3610_156# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1058 vdd b0_out a_3632_90# w_3626_84# CMOSP w=40 l=2
+  ad=0 pd=0 as=400 ps=180
M1059 a_4954_141# s0_out vdd w_4941_169# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1060 gnd p3 a_4396_617# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=120 ps=52
M1061 gnd a2_out a_3668_518# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1062 c4_out a_4790_1041# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1063 a_3949_510# p1 a_3949_502# Gnd CMOSN w=60 l=2
+  ad=360 pd=132 as=360 ps=132
M1064 gnd a_3468_419# p1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=120 ps=52
M1065 a_4791_914# c4 vdd w_4785_901# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1066 b2_out a_3237_673# vdd w_3234_662# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1067 s3_in a_4418_533# gnd Gnd CMOSN w=20 l=2
+  ad=120 pd=52 as=0 ps=0
M1068 c4 a_4078_672# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1069 a_4777_731# clk a_4791_688# w_4785_675# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1070 a_4954_601# s2_out vdd w_4941_629# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1071 vdd clk a_4791_52# w_4785_39# CMOSP w=80 l=2
+  ad=0 pd=0 as=480 ps=172
M1072 a_3944_789# p1 a_3944_781# Gnd CMOSN w=80 l=2
+  ad=480 pd=172 as=480 ps=172
M1073 a_4856_99# a_4777_96# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1074 gnd s1_in a_4777_276# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1075 vdd p2 a_3888_774# w_3882_768# CMOSP w=40 l=2
+  ad=0 pd=0 as=640 ps=272
M1076 gnd clk a_3144_590# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1077 s2_in a_4425_401# gnd Gnd CMOSN w=20 l=2
+  ad=120 pd=52 as=0 ps=0
M1078 a_4856_1007# a_4777_1004# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1079 s1_in a_4403_340# a_4554_294# w_4548_281# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1080 vdd b3_out a_3445_784# w_3439_778# CMOSP w=40 l=2
+  ad=0 pd=0 as=400 ps=180
M1081 a2_out a_3045_671# vdd w_3042_660# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1082 a_4856_781# a_4777_778# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1083 gnd a_3465_215# p0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=120 ps=52
M1084 a_4790_815# a_4777_778# vdd w_4785_768# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1085 a_4078_664# a_3912_741# a_4078_656# w_4072_635# CMOSP w=160 l=2
+  ad=960 pd=332 as=960 ps=332
M1086 a_3149_800# a_3037_797# a_3037_844# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1087 vdd b3_out a_3615_715# w_3609_709# CMOSP w=40 l=2
+  ad=0 pd=0 as=400 ps=180
M1088 vdd a_3615_715# g3 w_3635_679# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1089 a_3688_97# b0_out a_3632_90# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1090 gnd clk a_4889_734# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1091 gnd c4 a_4777_957# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1092 a_4111_555# g2 gnd Gnd CMOSN w=20 l=2
+  ad=220 pd=102 as=0 ps=0
M1093 a_4790_133# a_4777_96# vdd w_4785_86# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1094 a_3635_294# a1_out vdd w_3629_288# CMOSP w=40 l=2
+  ad=400 pd=180 as=0 ps=0
M1095 a_3448_840# a3_out a_3448_832# w_3442_819# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1096 vdd clk a_3051_800# w_3045_787# CMOSP w=80 l=2
+  ad=0 pd=0 as=480 ps=172
M1097 b1_out a_3232_437# vdd w_3229_426# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1098 a_4777_49# clk a_4791_6# w_4785_n7# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1099 gnd a0_in a_3027_138# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1100 vdd a_3462_159# a_3487_131# w_3515_125# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1101 vdd clk a_3041_141# w_3035_128# CMOSP w=80 l=2
+  ad=0 pd=0 as=480 ps=172
M1102 vdd b2_out a_3442_580# w_3436_574# CMOSP w=40 l=2
+  ad=0 pd=0 as=400 ps=180
M1103 a_3298_190# a_3219_187# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1104 a_4403_332# g0 vdd w_4397_319# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1105 a_3037_797# clk a_3051_754# w_3045_741# CMOSP w=80 l=2
+  ad=400 pd=170 as=480 ps=172
M1106 vdd a_3612_511# g2 w_3632_475# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1107 gnd a1_out a_3521_370# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1108 a_3599_794# a_3470_756# vdd w_3593_781# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1109 a_3045_671# clk a_3111_637# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1110 a_4393_561# p3 vdd w_4387_555# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1111 vdd a_4400_429# a_4425_401# w_4453_395# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1112 a_3139_141# a_3027_138# a_3027_185# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1113 gnd a_4400_284# a_4425_256# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1114 vdd clk a_3238_592# w_3232_579# CMOSP w=80 l=2
+  ad=0 pd=0 as=480 ps=172
M1115 a_3932_328# g0 a_3876_321# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1116 b3_out a_3242_883# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1117 s3_out a_4790_815# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1118 a_3046_590# a_3032_587# a_3032_634# w_3040_577# CMOSP w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1119 a_4111_547# a_3908_463# a_4111_539# w_4105_526# CMOSP w=120 l=2
+  ad=720 pd=252 as=0 ps=0
M1120 a_3876_321# p1 vdd w_3870_315# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1121 gnd a_4403_340# s1_in Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=120 ps=52
M1122 a_3882_605# p3 vdd w_3876_599# CMOSP w=40 l=2
+  ad=400 pd=180 as=0 ps=0
M1123 vdd a_3882_605# a_3910_565# w_3904_559# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1124 a_3632_90# a0_out vdd w_3626_84# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1125 a_3242_883# clk a_3308_849# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1126 a_3445_636# a2_out a_3445_628# w_3439_615# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1127 vdd clk a_4791_279# w_4785_266# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1128 a_3050_881# a_3037_844# vdd w_3045_834# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1129 a_3116_847# a_3037_844# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1130 gnd a3_out a_3671_722# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1131 gnd p3 a_4449_568# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1132 a_3232_437# clk a_3298_403# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=240 ps=92
M1133 a_4889_52# a_4777_49# a_4777_96# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1134 a_3106_188# a_3027_185# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1135 a_3040_222# a_3027_185# vdd w_3035_175# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1136 a_3336_592# a_3224_589# a_3224_636# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1137 gnd a_3612_511# g2 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1138 a_3027_138# clk a_3041_95# w_3035_82# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1139 a_4889_279# a_4777_276# a_4777_323# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1140 a_3952_695# p2 a_3952_687# Gnd CMOSN w=60 l=2
+  ad=360 pd=132 as=0 ps=0
M1141 gnd p3 a_3938_612# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=240 ps=92
M1142 gnd a3_out a_3448_840# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=120 ps=52
M1143 s3_in a_4396_617# a_4547_571# w_4541_558# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1144 b0_out a_3232_224# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1145 a3_out a_3050_881# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1146 gnd p1 a_4456_291# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1147 a_4403_340# g0 gnd Gnd CMOSN w=20 l=2
+  ad=120 pd=52 as=0 ps=0
M1148 gnd a_3911_648# a_4078_672# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1149 a_3224_589# clk a_3238_546# w_3232_533# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1150 a_3046_544# a2_in vdd w_3040_531# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1151 a_4791_508# a_4777_505# a_4777_552# w_4785_495# CMOSP w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1152 a1_out a_3040_435# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1153 gnd p2 a_4456_436# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1154 a_4951_372# s1_out vdd w_4938_400# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1155 vdd clk a_4791_960# w_4785_947# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1156 a_4955_1052# c4_out gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1157 p3 a_3470_756# gnd Gnd CMOSN w=20 l=2
+  ad=120 pd=52 as=0 ps=0
M1158 a_3040_435# clk a_3106_401# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1159 a_3243_802# a_3229_799# a_3229_846# w_3237_789# CMOSP w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1160 a_4791_462# s2_in vdd w_4785_449# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1161 s2_in a_4403_485# a_4554_439# w_4548_426# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1162 a_4889_960# a_4777_957# a_4777_1004# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1163 vdd p3 a_3896_680# w_3890_674# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1164 vdd p2 a_3893_495# w_3887_489# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1165 a_3233_143# a_3219_140# a_3219_187# w_3227_130# CMOSP w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1166 vdd clk a_3233_356# w_3227_343# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1167 a_3237_673# a_3224_636# vdd w_3232_626# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1168 gnd a2_out a_3445_636# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1169 gnd b2_in a_3224_589# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1170 a_3468_411# b1_out vdd w_3462_398# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1171 a_3041_354# a_3027_351# a_3027_398# w_3035_341# CMOSP w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1172 a_3233_310# b1_in vdd w_3227_297# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1173 c3 a_4111_555# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1174 a_3691_301# b1_out a_3635_294# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1175 a_4856_326# a_4777_323# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1176 gnd p2 a_3949_510# Gnd CMOSN w=60 l=2
+  ad=0 pd=0 as=0 ps=0
M1177 gnd p0 a_4777_49# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1178 a_4790_360# a_4777_323# vdd w_4785_313# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1179 vdd a_3893_495# a_3908_463# w_3902_457# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1180 a_4130_444# a_3902_291# gnd Gnd CMOSN w=20 l=2
+  ad=120 pd=52 as=0 ps=0
M1181 gnd a_3465_363# a_3490_335# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1182 a_4777_957# clk a_4791_914# w_4785_901# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1183 gnd a_4396_617# s3_in Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1184 a_4403_477# c2 vdd w_4397_464# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1185 a_4955_825# s3_out gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1186 s2_out a_4790_589# vdd w_4787_578# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1187 s1_out a_4790_360# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1188 a_3465_207# b0_out vdd w_3459_194# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1189 a_3944_797# p2 a_3944_789# Gnd CMOSN w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1190 vdd a_3445_784# a_3470_756# w_3498_750# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1191 gnd a_4393_561# a_4418_533# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1192 gnd a_3635_294# g1 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1193 a_4790_1041# a_4777_1004# vdd w_4785_994# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1194 b3_out a_3242_883# vdd w_3239_872# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1195 gnd s2_in a_4777_505# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1196 gnd a_4403_485# s2_in Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1197 a_3619_373# a_3490_335# vdd w_3613_360# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1198 a_3233_97# b0_in vdd w_3227_84# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1199 gnd a_3462_159# a_3487_131# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1200 a_4790_1041# clk a_4856_1007# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1201 a_3501_791# b3_out a_3445_784# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1202 vdd a_4393_561# a_4418_533# w_4446_527# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1203 a_3445_784# a3_out vdd w_3439_778# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1204 gnd a_3896_680# a_3911_648# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1205 gnd a_3893_495# a_3908_463# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1206 a_4790_815# clk a_4856_781# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1207 a_3468_419# b1_out gnd Gnd CMOSN w=20 l=2
+  ad=120 pd=52 as=0 ps=0
M1208 gnd b1_in a_3219_353# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1209 a_4078_672# g3 a_4078_664# w_4072_635# CMOSP w=160 l=2
+  ad=800 pd=330 as=0 ps=0
M1210 gnd a_4400_429# a_4425_401# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1211 gnd clk a_3341_802# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1212 vdd b2_out a_3612_511# w_3606_505# CMOSP w=40 l=2
+  ad=0 pd=0 as=400 ps=180
M1213 a_3232_437# a_3219_400# vdd w_3227_390# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1214 a_3888_774# p3 vdd w_3882_768# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1215 gnd clk a_3331_143# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1216 gnd a_3876_321# a_3902_291# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1217 vdd g0 a_3893_495# w_3887_489# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1218 vdd g1 a_3881_410# w_3875_404# CMOSP w=40 l=2
+  ad=0 pd=0 as=400 ps=180
M1219 s0_out a_4790_133# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1220 b0_out a_3232_224# vdd w_3229_213# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1221 a_3498_587# b2_out a_3442_580# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1222 a_4403_485# c2 gnd Gnd CMOSN w=20 l=2
+  ad=120 pd=52 as=0 ps=0
M1223 a1_out a_3040_435# vdd w_3037_424# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1224 vdd g0 a_3888_774# w_3882_768# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1225 a_3442_580# a2_out vdd w_3436_574# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1226 gnd a_3632_90# g0 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1227 a_3232_224# clk a_3298_190# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1228 gnd clk a_3149_800# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1229 a_3465_215# b0_out gnd Gnd CMOSN w=20 l=2
+  ad=120 pd=52 as=0 ps=0
M1230 a_3596_590# a_3467_552# vdd w_3590_577# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1231 a_3949_502# g0 a_3893_495# Gnd CMOSN w=60 l=2
+  ad=0 pd=0 as=300 ps=130
M1232 a_3937_417# g1 a_3881_410# Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=200 ps=90
M1233 a_4954_141# s0_out gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1234 gnd clk a_3139_141# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1235 p1 a_3490_335# gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1236 gnd p1 a_3932_328# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1237 gnd a0_out a_3688_97# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1238 a_4791_734# a_4777_731# a_4777_778# w_4785_721# CMOSP w=80 l=2
+  ad=480 pd=172 as=400 ps=170
M1239 vdd clk a_3046_590# w_3040_577# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1240 a_4111_555# g2 a_4111_547# w_4105_526# CMOSP w=120 l=2
+  ad=600 pd=250 as=0 ps=0
M1241 a_4130_436# a_3902_291# vdd w_4124_423# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1242 vdd a_3632_90# g0 w_3652_54# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1243 gnd a_3888_774# a_3912_741# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1244 a_4078_648# a_3910_565# vdd w_4072_635# CMOSP w=160 l=2
+  ad=960 pd=332 as=0 ps=0
M1245 c4 a_4078_672# vdd w_4174_694# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1246 a_3050_881# clk a_3116_847# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1247 a_4791_52# a_4777_49# a_4777_96# w_4785_39# CMOSP w=80 l=2
+  ad=0 pd=0 as=400 ps=170
M1248 p3 a_3448_840# a_3599_794# w_3593_781# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1249 a_4111_555# a_3907_380# gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1250 a_3040_222# clk a_3106_188# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1251 a_4777_276# clk a_4791_233# w_4785_220# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1252 a_4954_601# s2_out gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1253 gnd clk a_4889_279# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1254 a_3243_756# b3_in vdd w_3237_743# CMOSP w=80 l=2
+  ad=480 pd=172 as=0 ps=0
M1255 gnd b0_in a_3219_140# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1256 a_3303_639# a_3224_636# gnd Gnd CMOSN w=40 l=2
+  ad=240 pd=92 as=0 ps=0
M1257 a0_out a_3040_222# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1258 a_4078_672# a_3912_741# gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1259 vdd clk a_4791_508# w_4785_495# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1260 vdd b1_out a_3465_363# w_3459_357# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1261 a_3032_587# clk a_3046_544# w_3040_531# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1262 p2 a_3467_552# gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1263 a_3331_356# a_3219_353# a_3219_400# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1264 gnd p3 a_3952_695# Gnd CMOSN w=60 l=2
+  ad=0 pd=0 as=0 ps=0
M1265 gnd clk a_4889_960# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1266 a_3448_832# b3_out vdd w_3442_819# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1267 a_4889_508# a_4777_505# a_4777_552# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1268 vdd a_3896_680# a_3911_648# w_3905_642# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1269 a_4396_609# c3 vdd w_4390_596# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1270 a_3468_419# a1_out a_3468_411# w_3462_398# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1271 vdd clk a_3041_354# w_3035_341# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1272 a_3219_353# clk a_3233_310# w_3227_297# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1273 a_3045_671# a_3032_634# vdd w_3040_624# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1274 gnd a2_in a_3032_587# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1275 a_4791_6# p0 vdd w_4785_n7# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1276 a_3041_308# a1_in vdd w_3035_295# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1277 gnd a_3448_840# p3 Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1278 vdd b0_out a_3462_159# w_3456_153# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1279 a_4790_360# clk a_4856_326# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1280 vdd g1 a_3896_680# w_3890_674# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1281 a_3238_592# a_3224_589# a_3224_636# w_3232_579# CMOSP w=80 l=2
+  ad=0 pd=0 as=400 ps=170
M1282 a_4856_555# a_4777_552# gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1283 a_3139_354# a_3027_351# a_3027_398# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1284 vdd a_3876_321# a_3902_291# w_3896_285# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1285 s3_out a_4790_815# vdd w_4787_804# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1286 a_4790_589# a_4777_552# vdd w_4785_542# CMOSP w=50 l=2
+  ad=250 pd=110 as=0 ps=0
M1287 gnd g1 a_4130_444# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1288 gnd b3_in a_3229_799# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1289 vdd g2 a_3882_605# w_3876_599# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1290 a_4403_485# p2 a_4403_477# w_4397_464# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1291 vdd g0 a_4400_284# w_4394_278# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1292 a_3615_715# a3_out vdd w_3609_709# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1293 a_3671_722# b3_out a_3615_715# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1294 vdd c2 a_4400_429# w_4394_423# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1295 a_3298_403# a_3219_400# gnd Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1296 a_3518_166# b0_out a_3462_159# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1297 a_3465_215# a0_out a_3465_207# w_3459_194# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1298 vdd a_3442_580# a_3467_552# w_3495_546# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1299 a_4951_372# s1_out gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1300 gnd a1_out a_3691_301# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1301 a_3938_612# g2 a_3882_605# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1302 a3_out a_3050_881# vdd w_3047_870# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1303 a_3448_840# b3_out gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1304 gnd a3_out a_3501_791# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1305 vdd a_3888_774# a_3912_741# w_3906_735# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1306 a_3616_169# a_3487_131# vdd w_3610_156# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1307 a_4403_340# p1 a_4403_332# w_4397_319# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1308 a_4790_133# clk a_4856_99# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1309 a_4396_617# c3 gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1310 a_3668_518# b2_out a_3612_511# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1311 gnd a1_out a_3468_419# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1312 c2 a_4130_444# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1313 gnd a1_in a_3027_351# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1314 gnd p3 a_3944_797# Gnd CMOSN w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1315 a_3612_511# a2_out vdd w_3606_505# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1316 a_4554_294# a_4425_256# vdd w_4548_281# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1317 a_3881_410# p2 vdd w_3875_404# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1318 gnd a2_out a_3498_587# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1319 gnd p2 a_4403_485# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1320 a0_out a_3040_222# vdd w_3037_211# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1321 a_4791_688# s3_in vdd w_4785_675# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1322 a_3888_774# p1 vdd w_3882_768# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1323 a_3944_781# g0 a_3888_774# Gnd CMOSN w=80 l=2
+  ad=0 pd=0 as=400 ps=170
M1324 gnd clk a_3336_592# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1325 c3 a_4111_555# vdd w_4165_572# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1326 gnd clk a_4889_52# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1327 c4_out a_4790_1041# vdd w_4787_1030# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1328 a_3144_590# a_3032_587# a_3032_634# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1329 gnd a0_out a_3465_215# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1330 vdd b1_out a_3635_294# w_3629_288# CMOSP w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1331 p2 a_3445_636# a_3596_590# w_3590_577# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1332 gnd p2 a_3937_417# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=0 ps=0
M1333 a_3051_800# a_3037_797# a_3037_844# w_3045_787# CMOSP w=80 l=2
+  ad=0 pd=0 as=400 ps=170
M1334 a_4955_1052# c4_out vdd w_4942_1080# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1335 vdd clk a_4791_734# w_4785_721# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1336 a_4130_444# g1 a_4130_436# w_4124_423# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1337 gnd p1 a_4403_340# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1338 p0 a_3487_131# gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1339 a_4078_656# a_3911_648# a_4078_648# w_4072_635# CMOSP w=160 l=2
+  ad=0 pd=0 as=0 ps=0
M1340 s1_out a_4790_360# vdd w_4787_349# CMOSP w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1341 a_4889_734# a_4777_731# a_4777_778# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1342 vdd clk a_3243_802# w_3237_789# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1343 gnd a_3908_463# a_4111_555# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1344 a_4777_505# clk a_4791_462# w_4785_449# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1345 vdd a_3635_294# g1 w_3655_258# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1346 vdd clk a_3233_143# w_3227_130# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1347 s1_in a_4425_256# gnd Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=0 ps=0
M1348 b2_out a_3237_673# gnd Gnd CMOSN w=20 l=2
+  ad=100 pd=50 as=0 ps=0
M1349 vdd a_3465_363# a_3490_335# w_3518_329# CMOSP w=40 l=2
+  ad=0 pd=0 as=200 ps=90
M1350 a_3041_141# a_3027_138# a_3027_185# w_3035_128# CMOSP w=80 l=2
+  ad=0 pd=0 as=400 ps=170
M1351 a_3229_799# clk a_3243_756# w_3237_743# CMOSP w=80 l=2
+  ad=400 pd=170 as=0 ps=0
M1352 gnd s3_in a_4777_731# Gnd CMOSN w=20 l=2
+  ad=0 pd=0 as=100 ps=50
M1353 a_3051_754# a3_in vdd w_3045_741# CMOSP w=80 l=2
+  ad=0 pd=0 as=0 ps=0
M1354 a_3237_673# clk a_3303_639# Gnd CMOSN w=40 l=2
+  ad=200 pd=90 as=0 ps=0
M1355 a_3521_370# b1_out a_3465_363# Gnd CMOSN w=40 l=2
+  ad=0 pd=0 as=200 ps=90
C0 w_3040_577# a_3032_587# 0.08fF
C1 vdd clk 0.21fF
C2 w_4785_86# a_4777_96# 0.08fF
C3 a1_out a_3635_294# 0.12fF
C4 w_3887_489# p2 0.08fF
C5 w_3459_194# a_3465_207# 0.01fF
C6 vdd a_3635_294# 1.19fF
C7 w_3040_531# a_3032_587# 0.10fF
C8 w_3632_475# g2 0.06fF
C9 w_4785_n7# a_4791_6# 0.01fF
C10 vdd a_4777_49# 0.09fF
C11 gnd a_3487_131# 0.21fF
C12 w_3227_130# a_3219_187# 0.10fF
C13 a_3888_774# p2 0.10fF
C14 vdd a_4791_279# 0.82fF
C15 w_4787_122# s0_out 0.06fF
C16 gnd a_4403_340# 1.03fF
C17 p2 a_3445_636# 0.06fF
C18 p3 g2 0.62fF
C19 gnd a_4790_133# 0.08fF
C20 b3_out w_3239_872# 0.06fF
C21 vdd a_3040_222# 0.54fF
C22 p1 g2 0.17fF
C23 w_3882_768# vdd 0.35fF
C24 gnd a_3688_97# 0.41fF
C25 w_4785_n7# p0 0.08fF
C26 vdd a_3219_187# 0.16fF
C27 a_3037_844# w_3045_834# 0.08fF
C28 a_4396_617# a_4396_609# 0.82fF
C29 clk a_3219_353# 0.40fF
C30 w_4785_542# a_4790_589# 0.07fF
C31 w_4541_558# a_4547_571# 0.01fF
C32 w_3234_662# vdd 0.15fF
C33 gnd a0_out 0.38fF
C34 a_3219_140# a_3233_97# 0.82fF
C35 a_3027_138# a_3041_95# 0.82fF
C36 a_3445_636# a_3467_552# 0.23fF
C37 vdd a_3051_754# 0.82fF
C38 w_4105_526# a_3908_463# 0.08fF
C39 w_3905_642# vdd 0.09fF
C40 w_4397_319# p1 0.08fF
C41 g2 a_4111_555# 0.06fF
C42 gnd a_3298_190# 0.44fF
C43 w_3876_599# vdd 0.38fF
C44 vdd a_3050_881# 0.54fF
C45 w_4394_278# g0 0.08fF
C46 a_3635_294# a_3691_301# 0.41fF
C47 a_3442_580# a_3498_587# 0.41fF
C48 vdd g1 0.92fF
C49 clk a_4777_276# 0.40fF
C50 gnd a_4856_781# 0.44fF
C51 w_4165_572# vdd 0.09fF
C52 a_4400_284# a_4425_256# 0.05fF
C53 vdd a_3448_832# 0.82fF
C54 a_3032_587# a_3046_544# 0.82fF
C55 vdd s2_out 0.48fF
C56 w_4397_464# a_4403_477# 0.01fF
C57 w_4142_463# c2 0.06fF
C58 w_4787_578# vdd 0.11fF
C59 gnd a3_out 0.21fF
C60 a_4111_555# a_4111_547# 1.24fF
C61 w_3037_424# a1_out 0.06fF
C62 gnd a_3952_695# 0.62fF
C63 w_3037_424# vdd 0.11fF
C64 w_3652_54# g0 0.06fF
C65 vdd p2 1.13fF
C66 gnd a_3037_844# 0.05fF
C67 vdd a_4396_617# 0.05fF
C68 w_3035_388# a_3040_435# 0.07fF
C69 w_4785_449# a_4791_462# 0.01fF
C70 w_4548_426# s2_in 0.10fF
C71 w_3227_390# a_3232_437# 0.07fF
C72 w_4394_423# vdd 0.02fF
C73 gnd b2_out 0.32fF
C74 clk a3_in 0.26fF
C75 gnd a_3037_797# 0.26fF
C76 vdd a_3032_587# 0.09fF
C77 w_3462_398# a_3468_419# 0.10fF
C78 w_3875_404# a_3881_410# 0.15fF
C79 w_3901_374# vdd 0.09fF
C80 vdd a_3467_552# 0.57fF
C81 w_3227_390# a_3219_400# 0.08fF
C82 w_3629_288# b1_out 0.08fF
C83 w_3870_315# vdd 0.04fF
C84 gnd a_4954_601# 0.21fF
C85 gnd g0 0.44fF
C86 clk a_4790_815# 0.06fF
C87 a_4777_552# a_4889_508# 0.47fF
C88 a_4777_1004# a_4791_960# 0.82fF
C89 w_4548_281# vdd 0.11fF
C90 gnd c3 0.29fF
C91 vdd w_3237_836# 0.16fF
C92 w_3227_343# a_3233_356# 0.01fF
C93 w_3035_341# a_3041_354# 0.01fF
C94 w_4938_400# a_4951_372# 0.06fF
C95 vdd a_4777_552# 0.16fF
C96 gnd a_3442_580# 0.24fF
C97 w_3459_194# vdd 0.42fF
C98 w_3609_709# a_3615_715# 0.15fF
C99 clk a_3032_634# 0.61fF
C100 w_3442_819# a_3448_832# 0.01fF
C101 w_3609_709# b3_out 0.08fF
C102 a_4777_505# a_4791_462# 0.82fF
C103 vdd a_4791_508# 0.82fF
C104 w_3515_125# vdd 0.11fF
C105 w_3045_741# a_3037_797# 0.10fF
C106 a_4777_957# c4 0.06fF
C107 vdd a_4130_444# 0.02fF
C108 w_4785_39# vdd 0.25fF
C109 w_4785_675# a_4777_731# 0.10fF
C110 w_3227_297# a_3233_310# 0.01fF
C111 w_3035_295# a_3041_308# 0.01fF
C112 vdd a_3232_437# 0.54fF
C113 gnd a_3668_518# 0.41fF
C114 w_3456_153# gnd 0.24fF
C115 clk a_4790_589# 0.06fF
C116 clk w_4785_994# 0.36fF
C117 a_3242_883# a_3308_849# 0.41fF
C118 vdd a_4456_436# 0.03fF
C119 a_4078_672# g3 0.06fF
C120 gnd a_4403_485# 1.03fF
C121 a_4777_731# s3_in 0.06fF
C122 w_3436_574# a2_out 0.08fF
C123 a_3229_799# b3_in 0.06fF
C124 w_3227_130# a_3233_143# 0.01fF
C125 w_3035_128# a_3041_141# 0.01fF
C126 a_3232_437# a_3298_403# 0.41fF
C127 w_4394_278# a_4400_284# 0.15fF
C128 vdd a_3219_400# 0.16fF
C129 gnd b1_out 0.32fF
C130 w_4941_629# s2_out 0.06fF
C131 vdd a_4790_1041# 0.54fF
C132 a_4955_1052# gnd 0.21fF
C133 w_4785_220# clk 0.08fF
C134 vdd a_3041_354# 0.82fF
C135 a_3037_844# a_3037_797# 0.09fF
C136 w_4541_558# s3_in 0.10fF
C137 vdd a_3233_143# 0.82fF
C138 p3 g3 0.09fF
C139 a_3448_840# p3 0.06fF
C140 vdd a_3876_321# 1.02fF
C141 gnd a_3937_417# 0.41fF
C142 w_3876_599# g2 0.08fF
C143 w_4785_n7# clk 0.08fF
C144 vdd a_3632_90# 1.21fF
C145 vdd a1_in 0.01fF
C146 w_3456_153# a0_out 0.08fF
C147 w_3459_194# a_3465_215# 0.10fF
C148 gnd a_3521_370# 0.41fF
C149 a_3911_648# a_3910_565# 0.61fF
C150 g1 g2 0.09fF
C151 clk a_3040_435# 0.06fF
C152 vdd a_4777_96# 0.16fF
C153 w_4785_n7# a_4777_49# 0.10fF
C154 a_3219_400# a_3219_353# 0.09fF
C155 w_3626_84# a0_out 0.08fF
C156 w_3035_128# a_3027_185# 0.10fF
C157 vdd a_4456_291# 0.03fF
C158 w_4941_169# s0_out 0.06fF
C159 a_4777_957# w_4785_947# 0.08fF
C160 gnd a_3331_356# 0.41fF
C161 p3 a_3882_605# 0.12fF
C162 gnd a_3219_140# 0.26fF
C163 a3_out w_3047_870# 0.06fF
C164 w_3515_125# a_3462_159# 0.06fF
C165 vdd b0_out 0.46fF
C166 gnd a_4777_323# 0.05fF
C167 a_3445_636# a_3445_628# 0.82fF
C168 b2_out a_3442_580# 0.12fF
C169 a_4790_1041# a_4856_1007# 0.41fF
C170 p2 g2 0.26fF
C171 w_3237_743# vdd 0.25fF
C172 gnd a_4400_284# 0.24fF
C173 a_3882_605# a_3938_612# 0.41fF
C174 a_3032_634# a_3032_587# 0.09fF
C175 s2_out a_4790_589# 0.05fF
C176 clk a_3027_351# 0.40fF
C177 w_4787_578# a_4790_589# 0.06fF
C178 w_4387_555# a_4393_561# 0.15fF
C179 w_4785_721# vdd 0.25fF
C180 w_3613_360# p1 0.10fF
C181 a_3229_846# w_3237_789# 0.10fF
C182 gnd a_4889_279# 0.41fF
C183 vdd a_4777_778# 0.16fF
C184 w_3232_626# vdd 0.16fF
C185 w_3439_778# gnd 0.24fF
C186 vdd a_4791_960# 0.82fF
C187 gnd s0_out 0.26fF
C188 clk b1_in 0.26fF
C189 vdd a_3615_715# 1.02fF
C190 w_3887_489# a_3893_495# 0.10fF
C191 w_3436_574# vdd 0.02fF
C192 w_4394_278# p1 0.08fF
C193 vdd b3_out 1.77fF
C194 gnd p0 0.88fF
C195 vdd a_4791_688# 0.82fF
C196 w_3902_457# a_3893_495# 0.06fF
C197 w_3495_546# vdd 0.11fF
C198 vdd a_3229_846# 0.16fF
C199 a_4777_96# a_4889_52# 0.47fF
C200 vdd a_3237_673# 0.54fF
C201 clk a_3232_224# 0.06fF
C202 w_4785_495# a_4777_505# 0.08fF
C203 a_3027_185# a_3027_138# 0.09fF
C204 s0_out a_4790_133# 0.05fF
C205 a_4955_1052# w_4942_1080# 0.06fF
C206 w_4387_555# vdd 0.02fF
C207 gnd c4 0.21fF
C208 clk a_3027_185# 0.61fF
C209 a_4790_589# a_4856_555# 0.41fF
C210 a_4393_561# a_4449_568# 0.41fF
C211 vdd a_3910_565# 0.59fF
C212 gnd a_4078_672# 1.13fF
C213 w_4397_464# vdd 0.15fF
C214 vdd a_3501_791# 0.03fF
C215 gnd a_3308_849# 0.44fF
C216 a_4111_555# a_3908_463# 0.06fF
C217 vdd a_3445_628# 0.82fF
C218 w_3037_424# a_3040_435# 0.06fF
C219 w_3229_426# a_3232_437# 0.06fF
C220 w_3462_398# b1_out 0.08fF
C221 gnd s3_in 0.66fF
C222 w_3875_404# vdd 0.35fF
C223 c4_out w_4787_1030# 0.06fF
C224 clk a_4777_957# 0.40fF
C225 vdd a_3238_592# 0.82fF
C226 w_4124_423# a_3902_291# 0.08fF
C227 w_3459_357# a1_out 0.08fF
C228 w_3459_357# vdd 0.02fF
C229 p1 a_3468_419# 0.06fF
C230 b0_out a_3462_159# 0.12fF
C231 clk a_4777_731# 0.40fF
C232 gnd p3 0.81fF
C233 clk a_3242_883# 0.06fF
C234 a_3908_463# a_3907_380# 0.50fF
C235 vdd a_3596_590# 0.82fF
C236 w_3035_388# a_3027_398# 0.08fF
C237 gnd a_3224_636# 0.05fF
C238 w_3227_297# vdd 0.25fF
C239 gnd p1 0.80fF
C240 vdd a_4449_568# 0.03fF
C241 w_3655_258# vdd 0.09fF
C242 gnd a_3938_612# 0.41fF
C243 clk a_3045_671# 0.06fF
C244 vdd w_3239_872# 0.11fF
C245 clk a_3229_799# 0.40fF
C246 w_3442_819# b3_out 0.08fF
C247 w_3439_778# a3_out 0.08fF
C248 vdd b2_in 0.01fF
C249 w_3035_175# vdd 0.16fF
C250 p1 a_4403_340# 0.06fF
C251 gnd a_3224_589# 0.26fF
C252 w_4785_495# clk 0.08fF
C253 vdd a_3893_495# 1.37fF
C254 w_3518_329# a_3490_335# 0.06fF
C255 gnd a_4111_555# 0.85fF
C256 w_3610_156# vdd 0.11fF
C257 w_3635_679# a_3615_715# 0.06fF
C258 a_4790_1041# w_4785_994# 0.07fF
C259 w_3227_297# a_3219_353# 0.10fF
C260 vdd a_4403_477# 0.88fF
C261 g0 a_4400_284# 0.12fF
C262 w_4785_86# vdd 0.16fF
C263 w_4785_313# a_4790_360# 0.07fF
C264 vdd a_4400_429# 1.04fF
C265 gnd a_3907_380# 0.26fF
C266 a_3615_715# a_3671_722# 0.41fF
C267 vdd a_3881_410# 1.02fF
C268 w_3629_288# a_3635_294# 0.15fF
C269 gnd a_4777_505# 0.26fF
C270 a_3888_774# a_3944_781# 0.82fF
C271 clk w_3045_834# 0.36fF
C272 gnd s2_in 0.75fF
C273 g0 p0 0.09fF
C274 a_3912_741# a_3911_648# 0.42fF
C275 w_4072_635# a_3910_565# 0.08fF
C276 c4_out gnd 0.26fF
C277 w_3227_177# clk 0.36fF
C278 a_3944_789# a_3944_781# 0.82fF
C279 a_3888_774# a_3912_741# 0.05fF
C280 a_3468_419# a_3468_411# 0.82fF
C281 w_4548_281# a_4425_256# 0.08fF
C282 vdd a_3490_335# 0.57fF
C283 a_3448_840# a_3448_832# 0.82fF
C284 b3_out a_3445_784# 0.12fF
C285 gnd a_3902_291# 0.26fF
C286 a_3896_680# a_3911_648# 0.05fF
C287 w_3232_579# a_3224_636# 0.10fF
C288 vdd a_3518_166# 0.03fF
C289 w_3590_577# p2 0.10fF
C290 vdd a_4790_360# 0.54fF
C291 w_3876_599# a_3882_605# 0.15fF
C292 w_3227_84# b0_in 0.08fF
C293 s1_out a_4790_360# 0.05fF
C294 vdd a_3233_310# 0.82fF
C295 a2_out a_3445_636# 0.06fF
C296 gnd a_3465_363# 0.24fF
C297 a_3045_671# a_3111_637# 0.41fF
C298 a_4078_656# a_4078_648# 1.65fF
C299 w_4124_423# g1 0.08fF
C300 w_4390_596# c3 0.08fF
C301 w_3232_579# a_3224_589# 0.08fF
C302 vdd b0_in 0.01fF
C303 w_4785_39# a_4791_52# 0.01fF
C304 a_3027_398# a_3139_354# 0.47fF
C305 p3 a_3599_794# 0.82fF
C306 a_3445_784# a_3501_791# 0.41fF
C307 vdd s1_in 0.01fF
C308 w_3227_177# a_3219_187# 0.08fF
C309 w_3610_156# a_3465_215# 0.08fF
C310 gnd a_3139_354# 0.41fF
C311 w_4541_558# a_4396_617# 0.08fF
C312 w_3232_533# a_3224_589# 0.10fF
C313 w_3590_577# a_3467_552# 0.08fF
C314 gnd a_3027_138# 0.26fF
C315 p3 g0 0.25fF
C316 vdd a_4791_233# 0.82fF
C317 gnd a_3932_328# 0.41fF
C318 a_3910_565# g2 0.17fF
C319 clk a_3027_398# 0.61fF
C320 p3 c3 1.39fF
C321 w_3593_781# vdd 0.11fF
C322 gnd clk 2.73fF
C323 vdd a_4777_1004# 0.16fF
C324 gnd a_4856_99# 0.44fF
C325 vdd a_3465_207# 0.82fF
C326 p1 g0 5.36fF
C327 gnd a_3635_294# 0.05fF
C328 a_3050_881# w_3045_834# 0.07fF
C329 a_3242_883# w_3237_836# 0.07fF
C330 s3_in a_4547_571# 0.82fF
C331 w_3232_533# a_3238_546# 0.01fF
C332 w_3040_531# a_3046_544# 0.01fF
C333 w_4105_526# a_4111_555# 0.14fF
C334 w_3609_709# vdd 0.04fF
C335 gnd a_4777_49# 0.26fF
C336 a_4790_360# a_4856_326# 0.41fF
C337 a_3219_353# a_3233_310# 0.82fF
C338 a_3027_351# a1_in 0.06fF
C339 a_3037_844# w_3045_787# 0.10fF
C340 g1 a_3908_463# 1.04fF
C341 w_4174_694# vdd 0.09fF
C342 clk a_4790_133# 0.06fF
C343 a_3037_797# w_3045_787# 0.08fF
C344 a_4790_133# a_4856_99# 0.41fF
C345 gnd a_3040_222# 0.08fF
C346 a2_out a_3612_511# 0.12fF
C347 vdd a_3912_741# 0.59fF
C348 w_4105_526# a_3907_380# 0.08fF
C349 w_3040_577# vdd 0.25fF
C350 vdd s3_out 0.48fF
C351 gnd a_3219_187# 0.05fF
C352 a_4396_617# a_4418_533# 0.23fF
C353 c3 a_4111_555# 0.05fF
C354 w_4785_495# a_4777_552# 0.10fF
C355 vdd a_3896_680# 1.37fF
C356 w_3040_531# vdd 0.23fF
C357 p2 a_3908_463# 0.09fF
C358 a_4777_323# a_4889_279# 0.47fF
C359 a_4777_96# a_4791_52# 0.82fF
C360 clk a0_out 0.09fF
C361 vdd a2_out 0.78fF
C362 a_3462_159# a_3518_166# 0.41fF
C363 p0 a_3616_169# 0.82fF
C364 w_4785_495# a_4791_508# 0.01fF
C365 w_3887_489# vdd 0.11fF
C366 c4_out w_4942_1080# 0.06fF
C367 vdd a_3051_800# 0.82fF
C368 s1_in a_4777_276# 0.06fF
C369 gnd a_4889_960# 0.41fF
C370 w_3045_741# clk 0.08fF
C371 vdd a_3911_648# 0.59fF
C372 gnd a_4889_734# 0.41fF
C373 p2 c2 1.53fF
C374 w_3902_457# vdd 0.13fF
C375 a_4777_276# a_4791_233# 0.82fF
C376 vdd a_3888_774# 1.91fF
C377 gnd a_3050_881# 0.08fF
C378 w_4394_423# c2 0.08fF
C379 w_4124_423# a_4130_444# 0.10fF
C380 gnd g1 0.37fF
C381 w_3227_390# vdd 0.16fF
C382 b0_out a_3232_224# 0.05fF
C383 a0_out a_3040_222# 0.05fF
C384 w_3040_624# clk 0.36fF
C385 vdd a_4396_609# 0.88fF
C386 gnd s2_out 0.26fF
C387 w_3035_341# vdd 0.25fF
C388 a_3465_215# a_3465_207# 0.82fF
C389 w_3232_579# clk 0.08fF
C390 gnd a_3341_802# 0.41fF
C391 w_3462_398# a_3468_411# 0.01fF
C392 w_4453_395# a_4400_429# 0.06fF
C393 gnd a_3111_637# 0.44fF
C394 w_3518_329# vdd 0.11fF
C395 gnd p2 0.95fF
C396 w_3232_533# clk 0.08fF
C397 clk a_3037_844# 0.61fF
C398 vdd a_4393_561# 1.04fF
C399 w_4785_313# vdd 0.16fF
C400 gnd a_4396_617# 1.02fF
C401 w_3045_741# a_3051_754# 0.01fF
C402 w_4394_423# gnd 0.24fF
C403 w_3237_743# a_3243_756# 0.01fF
C404 a_4790_1041# w_4787_1030# 0.06fF
C405 vdd w_4785_901# 0.23fF
C406 clk a_3037_797# 0.40fF
C407 a_3893_495# a_3949_502# 0.62fF
C408 vdd a_3046_544# 0.82fF
C409 w_3896_285# a_3902_291# 0.06fF
C410 gnd a_3032_587# 0.26fF
C411 w_3037_211# vdd 0.11fF
C412 vdd w_3237_789# 0.25fF
C413 w_4787_804# s3_out 0.06fF
C414 vdd a_3612_511# 1.02fF
C415 gnd a_3467_552# 0.21fF
C416 w_3227_130# vdd 0.25fF
C417 w_4785_721# a_4777_731# 0.08fF
C418 c2 a_4130_444# 0.05fF
C419 a_4403_485# s2_in 0.06fF
C420 a_4777_778# a_4777_731# 0.09fF
C421 gnd a_4856_555# 0.44fF
C422 w_3227_84# vdd 0.25fF
C423 p1 a_4400_284# 0.12fF
C424 w_3227_343# clk 0.08fF
C425 w_4072_635# a_3912_741# 0.08fF
C426 a_4130_444# a_4130_436# 0.82fF
C427 w_3237_743# a_3229_799# 0.10fF
C428 vdd a1_out 0.69fF
C429 gnd a_4777_552# 0.05fF
C430 c4_out a_4955_1052# 0.05fF
C431 w_3234_662# b2_out 0.06fF
C432 w_3035_295# clk 0.08fF
C433 c4 a_4078_672# 0.05fF
C434 s2_in a_4554_439# 0.82fF
C435 w_3227_297# b1_in 0.08fF
C436 vdd s1_out 0.48fF
C437 s3_out a_4955_825# 0.05fF
C438 a3_out a_3050_881# 0.05fF
C439 b3_out a_3242_883# 0.05fF
C440 w_4548_281# a_4403_340# 0.08fF
C441 a_4777_731# a_4791_688# 0.82fF
C442 a_3615_715# g3 0.05fF
C443 w_4785_675# s3_in 0.08fF
C444 a_3037_797# a_3051_754# 0.82fF
C445 w_3882_768# g0 0.08fF
C446 w_3890_674# p3 0.08fF
C447 a_4400_429# a_4425_401# 0.05fF
C448 w_4785_266# a_4777_323# 0.10fF
C449 s3_out a_4790_815# 0.05fF
C450 gnd a_4130_444# 0.65fF
C451 a_3896_680# a_3952_687# 0.62fF
C452 clk a2_in 0.26fF
C453 w_4072_635# a_3911_648# 0.08fF
C454 w_3515_125# a_3487_131# 0.06fF
C455 a_3040_435# a_3106_401# 0.41fF
C456 b1_out a_3465_363# 0.12fF
C457 w_4548_281# a_4554_294# 0.01fF
C458 vdd a_3619_373# 0.82fF
C459 gnd a_3232_437# 0.08fF
C460 w_3439_615# a_3445_628# 0.01fF
C461 w_3606_505# a2_out 0.08fF
C462 w_3040_577# a_3032_634# 0.10fF
C463 vdd a_4954_141# 0.45fF
C464 w_4390_596# p3 0.08fF
C465 a_4777_1004# w_4785_994# 0.08fF
C466 a_3229_846# a_3229_799# 0.09fF
C467 vdd a_3219_353# 0.09fF
C468 w_4785_220# s1_in 0.08fF
C469 gnd a_4456_436# 0.41fF
C470 w_3904_559# a_3910_565# 0.06fF
C471 w_3035_82# a0_in 0.08fF
C472 w_3652_54# a_3632_90# 0.06fF
C473 w_4785_220# a_4791_233# 0.01fF
C474 w_3459_194# a0_out 0.08fF
C475 gnd a_3219_400# 0.05fF
C476 a_3237_673# a_3303_639# 0.41fF
C477 gnd a_4790_1041# 0.08fF
C478 g0 g1 0.26fF
C479 vdd a_3041_95# 0.82fF
C480 a_3465_363# a_3521_370# 0.41fF
C481 b1_out a_3635_294# 0.12fF
C482 a_3219_400# a_3233_356# 0.82fF
C483 a_3027_398# a_3041_354# 0.82fF
C484 w_3035_175# a_3027_185# 0.08fF
C485 vdd a_3691_301# 0.03fF
C486 s2_out a_4954_601# 0.05fF
C487 w_4165_572# c3 0.06fF
C488 w_3590_577# a_3596_590# 0.01fF
C489 p3 p1 0.25fF
C490 a_4791_914# w_4785_901# 0.01fF
C491 vdd a_4777_276# 0.09fF
C492 a_3910_565# a_3882_605# 0.05fF
C493 gnd a_3876_321# 0.05fF
C494 w_3442_819# vdd 0.12fF
C495 gnd a_3632_90# 0.05fF
C496 p2 g0 0.34fF
C497 a_3944_797# a_3944_789# 0.82fF
C498 s3_out w_4942_853# 0.07fF
C499 a_3242_883# w_3239_872# 0.06fF
C500 a_3050_881# w_3047_870# 0.06fF
C501 w_4787_804# vdd 0.11fF
C502 gnd a_4777_96# 0.05fF
C503 vdd a_3462_159# 1.04fF
C504 gnd a_4456_291# 0.41fF
C505 a_3224_636# a_3224_589# 0.09fF
C506 w_4446_527# a_4393_561# 0.06fF
C507 w_3635_679# vdd 0.09fF
C508 clk a_3219_140# 0.40fF
C509 a_3027_138# a0_in 0.06fF
C510 gnd b0_out 0.29fF
C511 clk a_4777_323# 0.61fF
C512 w_3606_505# a_3612_511# 0.15fF
C513 vdd a3_in 0.01fF
C514 w_4072_635# vdd 0.25fF
C515 w_3870_315# g0 0.08fF
C516 vdd a_4791_914# 0.82fF
C517 clk a0_in 0.25fF
C518 a_3632_90# a_3688_97# 0.41fF
C519 gnd a_3106_188# 0.44fF
C520 vdd a_3671_722# 0.03fF
C521 w_4941_629# vdd 0.09fF
C522 vdd a_4955_825# 0.45fF
C523 a_4777_323# a_4791_279# 0.82fF
C524 a_3442_580# a_3467_552# 0.05fF
C525 a0_out a_3632_90# 0.12fF
C526 w_3606_505# vdd 0.04fF
C527 gnd a_4777_778# 0.05fF
C528 vdd a_4790_815# 0.54fF
C529 a_4777_49# a_4791_6# 0.82fF
C530 g2 a_3612_511# 0.05fF
C531 a_3032_587# a2_in 0.06fF
C532 a_3224_589# a_3238_546# 0.82fF
C533 w_4142_463# a_4130_444# 0.06fF
C534 w_4397_464# c2 0.08fF
C535 a_3219_187# a_3219_140# 0.09fF
C536 vdd a_4078_664# 0.05fF
C537 w_4446_527# vdd 0.11fF
C538 gnd a_3615_715# 0.05fF
C539 p2 a_4403_485# 0.06fF
C540 w_3436_574# gnd 0.24fF
C541 vdd a_3445_784# 1.04fF
C542 w_4785_768# clk 0.36fF
C543 gnd b3_out 0.32fF
C544 clk p0 0.48fF
C545 w_4785_449# a_4777_505# 0.10fF
C546 vdd a_3032_634# 0.16fF
C547 w_3229_426# vdd 0.11fF
C548 a0_out b0_out 2.30fF
C549 gnd a_3229_846# 0.05fF
C550 vdd g2 0.74fF
C551 w_4785_449# s2_in 0.08fF
C552 p0 a_4777_49# 0.06fF
C553 gnd a_3237_673# 0.08fF
C554 clk b3_in 0.26fF
C555 w_4548_426# vdd 0.11fF
C556 w_4387_555# gnd 0.24fF
C557 w_4785_675# clk 0.08fF
C558 gnd a_3149_800# 0.41fF
C559 clk c4 0.50fF
C560 gnd a_3910_565# 0.87fF
C561 w_4453_395# vdd 0.11fF
C562 gnd a_3501_791# 0.41fF
C563 a_3908_463# a_3893_495# 0.05fF
C564 vdd a_4790_589# 0.54fF
C565 w_4397_319# vdd 0.15fF
C566 clk s3_in 0.50fF
C567 vdd w_4785_994# 0.16fF
C568 a_4777_1004# a_4777_957# 0.09fF
C569 vdd a_4111_547# 0.05fF
C570 w_3227_343# a_3219_400# 0.10fF
C571 w_4453_250# vdd 0.11fF
C572 w_3459_357# gnd 0.24fF
C573 vdd w_4942_853# 0.09fF
C574 w_4785_542# clk 0.36fF
C575 w_3035_341# a_3027_351# 0.08fF
C576 vdd a_4111_539# 1.29fF
C577 w_3613_360# a_3490_335# 0.08fF
C578 clk a_3224_636# 0.61fF
C579 g0 a_3876_321# 0.12fF
C580 w_4785_220# vdd 0.23fF
C581 w_4785_721# a_4791_734# 0.01fF
C582 w_3035_388# clk 0.36fF
C583 a_4777_505# s2_in 0.06fF
C584 w_3593_781# a_3448_840# 0.08fF
C585 g0 a_3632_90# 0.05fF
C586 w_4787_122# vdd 0.11fF
C587 gnd a_4449_568# 0.41fF
C588 a_4777_778# a_4791_734# 0.82fF
C589 w_4785_449# clk 0.08fF
C590 w_4787_804# a_4790_815# 0.06fF
C591 c2 a_4400_429# 0.12fF
C592 vdd a_4791_462# 0.82fF
C593 w_4785_n7# vdd 0.25fF
C594 clk a_3224_589# 0.40fF
C595 w_3042_660# a2_out 0.06fF
C596 w_3890_674# g1 0.08fF
C597 a3_out a_3615_715# 0.12fF
C598 a1_out a_3040_435# 0.05fF
C599 b1_out a_3232_437# 0.05fF
C600 w_3882_768# p3 0.08fF
C601 w_3593_781# a_3470_756# 0.08fF
C602 a3_out b3_out 2.26fF
C603 vdd a_3040_435# 0.54fF
C604 w_3035_295# a1_in 0.08fF
C605 w_3896_285# a_3876_321# 0.06fF
C606 gnd a_3893_495# 0.05fF
C607 a_3912_741# g3 0.31fF
C608 w_3439_615# a2_out 0.08fF
C609 w_3882_768# p1 0.08fF
C610 clk w_4785_947# 0.08fF
C611 vdd a_4425_401# 0.57fF
C612 w_4072_635# a_4078_664# 0.01fF
C613 w_3436_574# b2_out 0.08fF
C614 w_4785_266# clk 0.08fF
C615 w_3610_156# a_3487_131# 0.08fF
C616 w_3035_128# a_3027_138# 0.08fF
C617 w_3890_674# p2 0.08fF
C618 clk w_3045_787# 0.08fF
C619 vdd a_4951_372# 0.45fF
C620 gnd a_4400_429# 0.24fF
C621 w_3035_128# clk 0.08fF
C622 w_3439_615# a_3445_636# 0.10fF
C623 w_3035_82# a_3027_138# 0.10fF
C624 w_3876_599# p3 0.08fF
C625 s1_out a_4951_372# 0.05fF
C626 vdd a_3027_351# 0.09fF
C627 a_3037_844# a_3149_800# 0.47fF
C628 w_4785_266# a_4791_279# 0.01fF
C629 a2_out a_3045_671# 0.05fF
C630 b2_out a_3237_673# 0.05fF
C631 gnd a_3881_410# 0.05fF
C632 clk a_4777_505# 0.40fF
C633 w_3035_82# clk 0.08fF
C634 w_3590_577# a_3445_636# 0.08fF
C635 vdd a_3041_141# 0.82fF
C636 p3 g1 0.16fF
C637 w_3227_84# a_3233_97# 0.01fF
C638 w_3626_84# a_3632_90# 0.15fF
C639 w_4785_86# a_4790_133# 0.07fF
C640 a_3468_419# a_3490_335# 0.23fF
C641 vdd a_4403_332# 0.88fF
C642 w_4785_220# a_4777_276# 0.10fF
C643 w_3229_213# b0_out 0.06fF
C644 gnd a_3106_401# 0.44fF
C645 clk s2_in 0.50fF
C646 w_4390_596# a_4396_617# 0.10fF
C647 w_3040_577# a_3046_590# 0.01fF
C648 w_3232_579# a_3238_592# 0.01fF
C649 p1 g1 0.61fF
C650 vdd a_3233_97# 0.82fF
C651 vdd b1_in 0.01fF
C652 w_3456_153# b0_out 0.08fF
C653 gnd a_3490_335# 0.21fF
C654 s3_in a_4396_617# 0.06fF
C655 w_3436_574# a_3442_580# 0.15fF
C656 vdd a_4791_52# 0.82fF
C657 a_3219_400# a_3331_356# 0.47fF
C658 gnd a_3518_166# 0.41fF
C659 vdd a_4425_256# 0.57fF
C660 p3 p2 3.29fF
C661 a_4777_957# w_4785_901# 0.10fF
C662 w_3626_84# b0_out 0.08fF
C663 gnd a_4790_360# 0.08fF
C664 w_4387_555# c3 0.08fF
C665 w_3495_546# a_3442_580# 0.06fF
C666 p3 a_4396_617# 0.06fF
C667 gnd a_3331_143# 0.41fF
C668 p2 p1 3.12fF
C669 vdd a_3232_224# 0.54fF
C670 w_4165_572# a_4111_555# 0.06fF
C671 w_3498_750# vdd 0.11fF
C672 vdd a_3027_185# 0.16fF
C673 a_4955_825# w_4942_853# 0.06fF
C674 gnd s1_in 1.00fF
C675 a_3032_634# a_3144_590# 0.47fF
C676 w_3232_533# b2_in 0.08fF
C677 w_3042_660# vdd 0.11fF
C678 a_3219_353# b1_in 0.06fF
C679 clk a_3027_138# 0.40fF
C680 g1 a_3907_380# 0.09fF
C681 vdd a_3243_756# 0.82fF
C682 w_3439_615# vdd 0.25fF
C683 vdd a_4777_957# 0.09fF
C684 gnd a_4777_1004# 0.05fF
C685 a_4403_340# s1_in 0.06fF
C686 w_3870_315# p1 0.08fF
C687 a_3229_799# w_3237_789# 0.08fF
C688 vdd a_4777_731# 0.09fF
C689 w_4785_542# a_4777_552# 0.08fF
C690 w_3902_457# a_3908_463# 0.06fF
C691 w_3590_577# vdd 0.11fF
C692 vdd a_3242_883# 0.54fF
C693 clk a_4777_49# 0.40fF
C694 vdd g3 0.66fF
C695 w_3904_559# vdd 0.17fF
C696 p2 a_3907_380# 0.09fF
C697 a_4400_284# a_4456_291# 0.41fF
C698 s1_in a_4554_294# 0.82fF
C699 g1 a_3902_291# 0.34fF
C700 clk a_3040_222# 0.06fF
C701 w_4397_464# a_4403_485# 0.10fF
C702 vdd a_3045_671# 0.54fF
C703 a_3027_185# a_3139_141# 0.47fF
C704 gnd a_3912_741# 0.26fF
C705 g0 a_3893_495# 0.06fF
C706 w_4541_558# vdd 0.11fF
C707 vdd a_3229_799# 0.09fF
C708 gnd s3_out 0.26fF
C709 clk a_3219_187# 0.61fF
C710 a_4393_561# a_4418_533# 0.05fF
C711 w_3901_374# a_3907_380# 0.06fF
C712 w_4785_495# vdd 0.25fF
C713 gnd a_3896_680# 0.05fF
C714 vdd a_3470_756# 0.57fF
C715 gnd a_3116_847# 0.44fF
C716 vdd a_3882_605# 1.50fF
C717 gnd a2_out 0.38fF
C718 w_4124_423# vdd 0.25fF
C719 vdd w_4787_1030# 0.11fF
C720 a_4111_547# a_4111_539# 1.24fF
C721 w_3459_357# b1_out 0.08fF
C722 vdd a_3046_590# 0.82fF
C723 gnd a_3911_648# 0.50fF
C724 w_3613_360# vdd 0.11fF
C725 gnd a_3888_774# 0.05fF
C726 clk a_3050_881# 0.06fF
C727 w_4548_426# a_4425_401# 0.08fF
C728 w_3629_288# a1_out 0.08fF
C729 vdd a_3498_587# 0.03fF
C730 gnd a_3445_636# 1.02fF
C731 w_3629_288# vdd 0.15fF
C732 g1 a_3635_294# 0.05fF
C733 a_4777_552# a_4777_505# 0.09fF
C734 w_3035_341# a_3027_398# 0.10fF
C735 vdd a_4418_533# 0.57fF
C736 w_4453_395# a_4425_401# 0.06fF
C737 w_4394_278# vdd 0.02fF
C738 vdd w_3045_834# 0.16fF
C739 w_4785_768# a_4777_778# 0.08fF
C740 w_3237_743# b3_in 0.08fF
C741 w_3439_778# b3_out 0.08fF
C742 w_3613_360# a_3619_373# 0.01fF
C743 vdd a_3908_463# 0.74fF
C744 gnd a_3336_592# 0.41fF
C745 w_3227_177# vdd 0.16fF
C746 p1 a_3876_321# 0.12fF
C747 w_3906_735# a_3912_741# 0.06fF
C748 w_3442_819# a_3448_840# 0.10fF
C749 a_4403_485# a_4403_477# 0.82fF
C750 w_3609_709# a3_out 0.08fF
C751 gnd a_4393_561# 0.24fF
C752 w_4941_169# vdd 0.09fF
C753 a_4777_957# a_4791_914# 0.82fF
C754 vdd c2 0.65fF
C755 w_3652_54# vdd 0.09fF
C756 clk a_3032_587# 0.40fF
C757 w_3635_679# g3 0.06fF
C758 w_3593_781# a_3599_794# 0.01fF
C759 w_3498_750# a_3445_784# 0.06fF
C760 vdd a_4130_436# 0.82fF
C761 w_4397_319# a_4403_332# 0.01fF
C762 gnd a_3612_511# 0.05fF
C763 w_4785_675# a_4791_688# 0.01fF
C764 w_4072_635# g3 0.08fF
C765 w_3882_768# p2 0.08fF
C766 w_3906_735# a_3888_774# 0.06fF
C767 a1_out a_3468_419# 0.06fF
C768 gnd a_4889_508# 0.41fF
C769 w_3610_156# a_3616_169# 0.01fF
C770 w_4941_169# a_4954_141# 0.06fF
C771 clk w_3237_836# 0.36fF
C772 vdd a_3027_398# 0.16fF
C773 gnd a1_out 0.38fF
C774 clk a_4777_552# 0.61fF
C775 c4_out a_4790_1041# 0.05fF
C776 vdd gnd 2.80fF
C777 w_3232_626# a_3224_636# 0.08fF
C778 a_3881_410# a_3937_417# 0.41fF
C779 w_4453_250# a_4425_256# 0.06fF
C780 vdd a_3233_356# 0.82fF
C781 a_3229_846# a_3243_802# 0.82fF
C782 a_3037_844# a_3051_800# 0.82fF
C783 gnd s1_out 0.26fF
C784 a2_out b2_out 2.11fF
C785 vdd a_3487_131# 0.57fF
C786 w_3037_211# a0_out 0.06fF
C787 vdd a_4403_340# 0.05fF
C788 gnd a_3298_403# 0.44fF
C789 w_4785_39# clk 0.08fF
C790 w_4787_578# s2_out 0.06fF
C791 p2 g1 1.41fF
C792 vdd a_4790_133# 0.54fF
C793 w_4387_555# p3 0.08fF
C794 a_3902_291# a_3876_321# 0.05fF
C795 vdd a_3041_308# 0.82fF
C796 clk a_3232_437# 0.06fF
C797 w_4785_39# a_4777_49# 0.08fF
C798 vdd a_3688_97# 0.03fF
C799 p3 a_3910_565# 0.07fF
C800 gnd a_4954_141# 0.21fF
C801 w_3887_489# g0 0.08fF
C802 vdd a_4554_294# 0.82fF
C803 a_3445_784# a_3470_756# 0.05fF
C804 gnd a_3219_353# 0.26fF
C805 a_4791_960# w_4785_947# 0.01fF
C806 gnd a_3139_141# 0.41fF
C807 a_3888_774# g0 0.10fF
C808 vdd a0_out 0.69fF
C809 w_3610_156# p0 0.10fF
C810 gnd a_4856_326# 0.44fF
C811 a2_out a_3442_580# 0.12fF
C812 clk a_3219_400# 0.61fF
C813 w_3045_741# vdd 0.23fF
C814 a_4790_1041# clk 0.06fF
C815 gnd a_4856_1007# 0.44fF
C816 w_4394_423# p2 0.08fF
C817 gnd a_3691_301# 0.41fF
C818 a_3882_605# g2 0.12fF
C819 a_3032_634# a_3046_590# 0.82fF
C820 a_3224_636# a_3238_592# 0.82fF
C821 w_3040_531# a2_in 0.08fF
C822 w_3906_735# vdd 0.09fF
C823 gnd a_4889_52# 0.41fF
C824 a_3876_321# a_3932_328# 0.41fF
C825 gnd a_4777_276# 0.26fF
C826 w_4446_527# a_4418_533# 0.06fF
C827 w_3040_624# vdd 0.16fF
C828 gnd a_3465_215# 1.02fF
C829 a_3219_140# b0_in 0.06fF
C830 clk a1_in 0.26fF
C831 b2_out a_3612_511# 0.12fF
C832 vdd a_4791_734# 0.82fF
C833 w_3232_579# vdd 0.25fF
C834 vdd a3_out 1.03fF
C835 clk a_4777_96# 0.61fF
C836 gnd a_3462_159# 0.24fF
C837 g1 a_4130_444# 0.06fF
C838 c3 a_4393_561# 0.12fF
C839 a_3465_215# a_3487_131# 0.23fF
C840 w_3232_533# vdd 0.25fF
C841 vdd a_3037_844# 0.16fF
C842 a_4777_96# a_4777_49# 0.09fF
C843 g2 a_3908_463# 0.29fF
C844 vdd b2_out 0.55fF
C845 a_3462_159# a_3487_131# 0.05fF
C846 a_3219_187# a_3233_143# 0.82fF
C847 a_3027_185# a_3041_141# 0.82fF
C848 vdd w_4942_1080# 0.09fF
C849 w_4105_526# vdd 0.20fF
C850 p1 a_3893_495# 0.06fF
C851 vdd a_3037_797# 0.09fF
C852 w_3237_743# clk 0.08fF
C853 a_3224_589# b2_in 0.06fF
C854 vdd a_4078_648# 1.70fF
C855 gnd a_3671_722# 0.41fF
C856 w_4142_463# vdd 0.11fF
C857 vdd a_3599_794# 0.82fF
C858 w_4785_721# clk 0.08fF
C859 gnd a_4955_825# 0.21fF
C860 w_3462_398# a1_out 0.08fF
C861 vdd a_4954_601# 0.45fF
C862 gnd a_3952_687# 0.02fF
C863 w_3462_398# vdd 0.25fF
C864 clk a_4777_778# 0.61fF
C865 vdd g0 0.86fF
C866 a0_out a_3465_215# 0.06fF
C867 w_3232_626# clk 0.36fF
C868 gnd a_4790_815# 0.08fF
C869 vdd c3 0.65fF
C870 w_3227_343# vdd 0.25fF
C871 gnd a_3445_784# 0.24fF
C872 a0_out a_3462_159# 0.12fF
C873 a_3040_222# a_3106_188# 0.41fF
C874 vdd a_3442_580# 1.04fF
C875 gnd a_3032_634# 0.05fF
C876 w_3035_295# vdd 0.23fF
C877 gnd a_3944_797# 0.82fF
C878 clk a_3229_846# 0.61fF
C879 a_3612_511# a_3668_518# 0.41fF
C880 a_4777_552# a_4791_508# 0.82fF
C881 vdd a_4547_571# 0.82fF
C882 gnd g2 0.37fF
C883 clk a_3237_673# 0.06fF
C884 w_3896_285# vdd 0.09fF
C885 w_3045_741# a3_in 0.08fF
C886 vdd w_3047_870# 0.20fF
C887 w_3442_819# a3_out 0.08fF
C888 a_3949_510# a_3949_502# 0.62fF
C889 w_3459_357# a_3465_363# 0.15fF
C890 vdd a2_in 0.01fF
C891 gnd a_3144_590# 0.41fF
C892 w_3229_213# vdd 0.11fF
C893 w_3227_343# a_3219_353# 0.08fF
C894 vdd a_3668_518# 0.03fF
C895 w_3456_153# vdd 0.02fF
C896 gnd a_4790_589# 0.08fF
C897 a_3907_380# a_3881_410# 0.05fF
C898 w_4174_694# c4 0.06fF
C899 vdd a_4403_485# 0.05fF
C900 w_3626_84# vdd 0.14fF
C901 a_4777_778# a_4889_734# 0.47fF
C902 w_4174_694# a_4078_672# 0.06fF
C903 w_3890_674# a_3896_680# 0.10fF
C904 w_3593_781# p3 0.10fF
C905 a1_out b1_out 2.21fF
C906 w_4787_349# a_4790_360# 0.06fF
C907 w_4397_319# a_4403_340# 0.10fF
C908 vdd b1_out 0.46fF
C909 w_3870_315# a_3876_321# 0.15fF
C910 a_3912_741# a_4078_672# 0.06fF
C911 vdd a_4955_1052# 0.45fF
C912 w_3234_662# a_3237_673# 0.06fF
C913 w_3042_660# a_3045_671# 0.06fF
C914 w_3227_297# clk 0.08fF
C915 a_4790_815# a_4856_781# 0.41fF
C916 w_3498_750# a_3470_756# 0.06fF
C917 w_4785_313# a_4777_323# 0.08fF
C918 vdd a_4554_439# 0.82fF
C919 a_3229_799# a_3243_756# 0.82fF
C920 a_3037_797# a3_in 0.06fF
C921 vdd a_3937_417# 0.03fF
C922 w_3655_258# a_3635_294# 0.06fF
C923 a_3952_695# a_3952_687# 0.62fF
C924 clk b2_in 0.27fF
C925 w_3040_624# a_3032_634# 0.08fF
C926 w_3035_175# clk 0.36fF
C927 w_4072_635# a_4078_648# 0.01fF
C928 w_3227_130# a_3219_140# 0.08fF
C929 a3_out a_3445_784# 0.12fF
C930 vdd a_3521_370# 0.03fF
C931 gnd a_3040_435# 0.08fF
C932 a_4078_672# a_3911_648# 0.06fF
C933 w_3606_505# b2_out 0.08fF
C934 w_4787_122# a_4790_133# 0.06fF
C935 w_3227_84# a_3219_140# 0.10fF
C936 vdd a_3616_169# 0.82fF
C937 a_3229_846# a_3341_802# 0.47fF
C938 a_4777_1004# w_4785_947# 0.10fF
C939 gnd a_4425_401# 0.21fF
C940 w_4941_629# a_4954_601# 0.06fF
C941 w_4785_86# clk 0.36fF
C942 vdd a_3219_140# 0.09fF
C943 w_3035_175# a_3040_222# 0.07fF
C944 w_3227_177# a_3232_224# 0.07fF
C945 w_3459_194# b0_out 0.08fF
C946 a_3448_840# a_3470_756# 0.23fF
C947 vdd a_4777_323# 0.16fF
C948 gnd a_4951_372# 0.21fF
C949 w_3875_404# g1 0.08fF
C950 w_3904_559# a_3882_605# 0.06fF
C951 w_4390_596# a_4396_609# 0.01fF
C952 w_4785_39# a_4777_96# 0.10fF
C953 vdd a0_in 0.01fF
C954 p3 a_3911_648# 0.84fF
C955 w_3887_489# p1 0.08fF
C956 a_3027_398# a_3027_351# 0.09fF
C957 a_3465_363# a_3490_335# 0.05fF
C958 vdd a_4400_284# 1.04fF
C959 p3 a_3888_774# 0.10fF
C960 gnd a_3027_351# 0.26fF
C961 w_4105_526# g2 0.08fF
C962 p2 a_3910_565# 0.61fF
C963 vdd a_4791_6# 0.82fF
C964 w_4397_464# p2 0.08fF
C965 a_3888_774# p1 0.10fF
C966 w_3456_153# a_3462_159# 0.15fF
C967 c4 w_4785_901# 0.08fF
C968 w_3495_546# a_3467_552# 0.06fF
C969 w_3439_778# vdd 0.02fF
C970 w_3875_404# p2 0.08fF
C971 vdd s0_out 0.48fF
C972 w_3655_258# g1 0.06fF
C973 w_4785_768# vdd 0.16fF
C974 g0 g2 0.17fF
C975 a_4403_340# a_4403_332# 0.82fF
C976 a_3027_351# a_3041_308# 0.82fF
C977 a_3229_846# w_3237_836# 0.08fF
C978 vdd p0 0.01fF
C979 gnd a_4425_256# 0.21fF
C980 a_3224_636# a_3336_592# 0.47fF
C981 clk a_4790_360# 0.06fF
C982 w_4541_558# a_4418_533# 0.08fF
C983 w_4105_526# a_4111_547# 0.01fF
C984 p3 a_4393_561# 0.12fF
C985 p2 a_3596_590# 0.82fF
C986 w_3890_674# vdd 0.10fF
C987 a_3243_802# w_3237_789# 0.01fF
C988 a_3051_800# w_3045_787# 0.01fF
C989 gnd a_3232_224# 0.08fF
C990 vdd b3_in 0.01fF
C991 w_4105_526# a_4111_539# 0.01fF
C992 w_3632_475# a_3612_511# 0.06fF
C993 w_4785_675# vdd 0.23fF
C994 a_4403_340# a_4425_256# 0.23fF
C995 vdd c4 0.53fF
C996 w_4397_319# g0 0.08fF
C997 clk b0_in 0.26fF
C998 gnd a_3027_185# 0.05fF
C999 vdd a_4078_672# 0.08fF
C1000 clk s1_in 0.50fF
C1001 w_4390_596# vdd 0.15fF
C1002 s0_out a_4954_141# 0.05fF
C1003 a_4777_323# a_4777_276# 0.09fF
C1004 vdd s3_in 0.01fF
C1005 b0_out a_3632_90# 0.13fF
C1006 w_3632_475# vdd 0.09fF
C1007 vdd a_3243_802# 0.82fF
C1008 clk a_4777_1004# 0.61fF
C1009 gnd a_4777_957# 0.26fF
C1010 g1 a_3881_410# 0.12fF
C1011 vdd a_4078_656# 0.05fF
C1012 a_3219_187# a_3331_143# 0.47fF
C1013 w_4785_542# vdd 0.16fF
C1014 gnd a_4777_731# 0.26fF
C1015 vdd p3 1.32fF
C1016 gnd a_3242_883# 0.08fF
C1017 w_3229_426# b1_out 0.06fF
C1018 w_4548_426# a_4403_485# 0.08fF
C1019 vdd a_3224_636# 0.16fF
C1020 gnd g3 0.59fF
C1021 w_3035_388# vdd 0.16fF
C1022 p2 a_4400_429# 0.12fF
C1023 vdd p1 0.65fF
C1024 gnd a_3448_840# 1.02fF
C1025 vdd a_3938_612# 0.03fF
C1026 w_4124_423# a_4130_436# 0.01fF
C1027 w_4394_423# a_4400_429# 0.15fF
C1028 gnd a_3045_671# 0.08fF
C1029 w_4785_449# vdd 0.23fF
C1030 p2 a_3881_410# 0.15fF
C1031 w_3040_577# clk 0.08fF
C1032 a_3232_224# a_3298_190# 0.41fF
C1033 gnd a_3229_799# 0.26fF
C1034 vdd a_3224_589# 0.09fF
C1035 w_4548_426# a_4554_439# 0.01fF
C1036 w_4938_400# vdd 0.09fF
C1037 gnd a_3303_639# 0.44fF
C1038 w_3040_531# clk 0.08fF
C1039 a_3465_215# p0 0.06fF
C1040 gnd a_3470_756# 0.21fF
C1041 w_4938_400# s1_out 0.06fF
C1042 vdd a_4111_555# 0.08fF
C1043 w_3901_374# a_3881_410# 0.06fF
C1044 w_3613_360# a_3468_419# 0.08fF
C1045 p1 a_3619_373# 0.82fF
C1046 w_4787_349# vdd 0.11fF
C1047 gnd a_3882_605# 0.05fF
C1048 clk a2_out 0.09fF
C1049 vdd w_4785_947# 0.25fF
C1050 a_4777_1004# a_4889_960# 0.47fF
C1051 vdd a_3238_546# 0.82fF
C1052 w_4787_349# s1_out 0.06fF
C1053 w_4785_266# vdd 0.25fF
C1054 w_4785_721# a_4777_778# 0.10fF
C1055 vdd w_3045_787# 0.25fF
C1056 w_3518_329# a_3465_363# 0.06fF
C1057 vdd a_3907_380# 0.56fF
C1058 w_3035_128# vdd 0.25fF
C1059 gnd a_3498_587# 0.41fF
C1060 w_3227_390# clk 0.36fF
C1061 w_3035_295# a_3027_351# 0.10fF
C1062 vdd a_4777_505# 0.09fF
C1063 gnd a_4418_533# 0.21fF
C1064 w_3035_82# vdd 0.25fF
C1065 w_4394_278# gnd 0.24fF
C1066 w_3035_341# clk 0.08fF
C1067 w_4785_768# a_4790_815# 0.07fF
C1068 w_3439_778# a_3445_784# 0.15fF
C1069 vdd s2_in 0.01fF
C1070 gnd a_3908_463# 0.24fF
C1071 c4_out vdd 0.48fF
C1072 w_3905_642# a_3896_680# 0.06fF
C1073 w_4072_635# a_4078_672# 0.18fF
C1074 b3_out a_3615_715# 0.12fF
C1075 a_4403_485# a_4425_401# 0.23fF
C1076 w_3882_768# a_3888_774# 0.18fF
C1077 vdd a_3902_291# 0.46fF
C1078 gnd a_3949_510# 0.62fF
C1079 w_3439_615# b2_out 0.08fF
C1080 w_3040_624# a_3045_671# 0.07fF
C1081 w_3232_626# a_3237_673# 0.07fF
C1082 w_4785_313# clk 0.36fF
C1083 a_4400_429# a_4456_436# 0.41fF
C1084 clk w_4785_901# 0.08fF
C1085 a3_out a_3448_840# 0.06fF
C1086 a_3050_881# a_3116_847# 0.41fF
C1087 vdd a_3468_411# 0.82fF
C1088 gnd c2 0.29fF
C1089 a_3896_680# g1 0.06fF
C1090 w_4072_635# a_4078_656# 0.01fF
C1091 w_3905_642# a_3911_648# 0.06fF
C1092 clk w_3237_789# 0.08fF
C1093 a1_out a_3465_363# 0.12fF
C1094 w_4453_250# a_4400_284# 0.06fF
C1095 w_4548_281# s1_in 0.10fF
C1096 vdd a_3465_363# 1.04fF
C1097 a_4078_672# a_4078_664# 1.65fF
C1098 w_3227_130# clk 0.08fF
C1099 w_4785_266# a_4777_276# 0.08fF
C1100 gnd a_3468_419# 1.02fF
C1101 w_3227_84# clk 0.08fF
C1102 vdd a_3027_138# 0.09fF
C1103 w_3035_82# a_3041_95# 0.01fF
C1104 p2 a_3896_680# 0.06fF
C1105 w_3229_213# a_3232_224# 0.06fF
C1106 w_3037_211# a_3040_222# 0.06fF
C1107 vdd a_3932_328# 0.03fF
C1108 gnd a_3027_398# 0.05fF
C1109 a_4078_664# a_4078_656# 1.65fF
C1110 clk a1_out 0.09fF
C1111 a_4889_52# Gnd 0.01fF
C1112 a_4777_49# Gnd 0.72fF
C1113 a_4777_96# Gnd 0.77fF
C1114 a_3688_97# Gnd 0.01fF
C1115 b0_in Gnd 0.20fF
C1116 a0_in Gnd 0.20fF
C1117 a_4856_99# Gnd 0.01fF
C1118 a_3632_90# Gnd 0.35fF
C1119 a_4790_133# Gnd 0.26fF
C1120 a_3331_143# Gnd 0.01fF
C1121 a_3219_140# Gnd 0.72fF
C1122 a_3139_141# Gnd 0.01fF
C1123 a_3027_138# Gnd 0.72fF
C1124 a_3487_131# Gnd 0.69fF
C1125 a_3518_166# Gnd 0.01fF
C1126 a_4954_141# Gnd 0.07fF
C1127 p0 Gnd 4.55fF
C1128 a_3462_159# Gnd 0.27fF
C1129 a_3219_187# Gnd 0.77fF
C1130 a_3027_185# Gnd 0.77fF
C1131 a_3106_188# Gnd 0.01fF
C1132 a_3298_190# Gnd 0.01fF
C1133 s0_out Gnd 0.61fF
C1134 a_3465_215# Gnd 0.53fF
C1135 a_3040_222# Gnd 0.26fF
C1136 a_3232_224# Gnd 0.26fF
C1137 b0_out Gnd 2.33fF
C1138 a0_out Gnd 5.11fF
C1139 a_4889_279# Gnd 0.01fF
C1140 a_4777_276# Gnd 0.72fF
C1141 a_4425_256# Gnd 0.69fF
C1142 a_4456_291# Gnd 0.01fF
C1143 s1_in Gnd 1.15fF
C1144 a_4400_284# Gnd 0.27fF
C1145 a_3691_301# Gnd 0.01fF
C1146 a_3635_294# Gnd 0.35fF
C1147 b1_in Gnd 0.20fF
C1148 a1_in Gnd 0.20fF
C1149 a_4777_323# Gnd 0.77fF
C1150 a_4856_326# Gnd 0.01fF
C1151 a_3932_328# Gnd 0.01fF
C1152 a_3876_321# Gnd 0.35fF
C1153 a_4403_340# Gnd 0.53fF
C1154 a_4790_360# Gnd 0.26fF
C1155 a_3331_356# Gnd 0.01fF
C1156 a_3219_353# Gnd 0.72fF
C1157 a_3139_354# Gnd 0.01fF
C1158 a_3027_351# Gnd 0.72fF
C1159 a_3490_335# Gnd 0.69fF
C1160 a_3521_370# Gnd 0.01fF
C1161 a_3465_363# Gnd 0.27fF
C1162 a_4951_372# Gnd 0.07fF
C1163 a_3219_400# Gnd 0.77fF
C1164 a_3027_398# Gnd 0.77fF
C1165 a_3106_401# Gnd 0.01fF
C1166 a_3937_417# Gnd 0.01fF
C1167 a_3298_403# Gnd 0.01fF
C1168 a_4425_401# Gnd 0.69fF
C1169 a_4456_436# Gnd 0.01fF
C1170 a_3468_419# Gnd 0.53fF
C1171 a_3881_410# Gnd 0.35fF
C1172 s1_out Gnd 0.60fF
C1173 a_3902_291# Gnd 1.32fF
C1174 a_3040_435# Gnd 0.26fF
C1175 a_3232_437# Gnd 0.26fF
C1176 a_4400_429# Gnd 0.27fF
C1177 b1_out Gnd 2.31fF
C1178 a1_out Gnd 5.17fF
C1179 s2_in Gnd 0.88fF
C1180 a_4130_444# Gnd 0.30fF
C1181 c2 Gnd 1.30fF
C1182 a_4403_485# Gnd 0.53fF
C1183 a_4889_508# Gnd 0.01fF
C1184 a_4777_505# Gnd 0.72fF
C1185 a_3949_502# Gnd 0.01fF
C1186 a_3949_510# Gnd 0.01fF
C1187 a_3893_495# Gnd 0.33fF
C1188 a_3668_518# Gnd 0.01fF
C1189 a_3612_511# Gnd 0.35fF
C1190 a_3907_380# Gnd 1.30fF
C1191 a_4777_552# Gnd 0.77fF
C1192 a_3908_463# Gnd 1.05fF
C1193 b2_in Gnd 0.20fF
C1194 a2_in Gnd 0.20fF
C1195 a_4856_555# Gnd 0.01fF
C1196 a_4418_533# Gnd 0.69fF
C1197 a_4449_568# Gnd 0.01fF
C1198 a_4393_561# Gnd 0.27fF
C1199 a_4111_555# Gnd 0.35fF
C1200 a_4790_589# Gnd 0.26fF
C1201 a_3467_552# Gnd 0.69fF
C1202 a_3498_587# Gnd 0.01fF
C1203 a_3442_580# Gnd 0.27fF
C1204 a_3336_592# Gnd 0.01fF
C1205 a_3224_589# Gnd 0.72fF
C1206 a_3144_590# Gnd 0.01fF
C1207 a_3032_587# Gnd 0.72fF
C1208 c3 Gnd 1.13fF
C1209 a_3938_612# Gnd 0.01fF
C1210 g2 Gnd 5.49fF
C1211 a_4396_617# Gnd 0.53fF
C1212 a_3882_605# Gnd 0.39fF
C1213 a_4954_601# Gnd 0.07fF
C1214 a_3445_636# Gnd 0.53fF
C1215 a_3224_636# Gnd 0.77fF
C1216 a_3032_634# Gnd 0.77fF
C1217 a_3111_637# Gnd 0.01fF
C1218 a_3303_639# Gnd 0.01fF
C1219 a_3910_565# Gnd 0.93fF
C1220 a_3911_648# Gnd 0.67fF
C1221 s2_out Gnd 0.60fF
C1222 a_3045_671# Gnd 0.26fF
C1223 a_3237_673# Gnd 0.26fF
C1224 b2_out Gnd 2.29fF
C1225 a2_out Gnd 5.10fF
C1226 s3_in Gnd 1.00fF
C1227 a_3952_687# Gnd 0.01fF
C1228 g1 Gnd 8.65fF
C1229 g3 Gnd 8.15fF
C1230 a_3952_695# Gnd 0.01fF
C1231 a_3896_680# Gnd 0.33fF
C1232 a_4078_672# Gnd 0.36fF
C1233 a_3671_722# Gnd 0.01fF
C1234 a_4889_734# Gnd 0.01fF
C1235 a_4777_731# Gnd 0.72fF
C1236 a_3615_715# Gnd 0.35fF
C1237 a_3912_741# Gnd 0.80fF
C1238 b3_in Gnd 0.20fF
C1239 a3_in Gnd 0.28fF
C1240 a_4777_778# Gnd 0.77fF
C1241 a_4856_781# Gnd 0.01fF
C1242 a_3944_781# Gnd 0.01fF
C1243 g0 Gnd 12.48fF
C1244 a_3944_789# Gnd 0.01fF
C1245 p1 Gnd 10.87fF
C1246 a_3944_797# Gnd 0.01fF
C1247 p2 Gnd 12.34fF
C1248 a_3470_756# Gnd 0.69fF
C1249 a_3501_791# Gnd 0.01fF
C1250 a_3888_774# Gnd 0.41fF
C1251 p3 Gnd 9.12fF
C1252 a_3445_784# Gnd 0.27fF
C1253 a_3341_802# Gnd 0.01fF
C1254 a_3229_799# Gnd 0.72fF
C1255 a_3149_800# Gnd 0.01fF
C1256 a_3037_797# Gnd 0.72fF
C1257 a_4790_815# Gnd 0.26fF
C1258 a_3448_840# Gnd 0.53fF
C1259 a_3229_846# Gnd 0.77fF
C1260 a_3037_844# Gnd 0.77fF
C1261 a_3116_847# Gnd 0.01fF
C1262 a_3308_849# Gnd 0.01fF
C1263 a_4955_825# Gnd 0.07fF
C1264 a_3050_881# Gnd 0.26fF
C1265 a_3242_883# Gnd 0.26fF
C1266 b3_out Gnd 2.30fF
C1267 a3_out Gnd 5.11fF
C1268 s3_out Gnd 0.60fF
C1269 c4 Gnd 2.66fF
C1270 a_4889_960# Gnd 0.01fF
C1271 a_4777_957# Gnd 0.72fF
C1272 a_4777_1004# Gnd 0.77fF
C1273 a_4856_1007# Gnd 0.01fF
C1274 clk Gnd 35.18fF
C1275 a_4790_1041# Gnd 0.26fF
C1276 gnd Gnd 115.45fF
C1277 a_4955_1052# Gnd 0.07fF
C1278 vdd Gnd 79.82fF
C1279 c4_out Gnd 0.60fF
C1280 w_4785_n7# Gnd 2.96fF
C1281 w_4785_39# Gnd 2.96fF
C1282 w_3652_54# Gnd 1.25fF
C1283 w_4785_86# Gnd 1.49fF
C1284 w_3626_84# Gnd 1.67fF
C1285 w_3227_84# Gnd 2.96fF
C1286 w_3035_82# Gnd 2.96fF
C1287 w_4787_122# Gnd 1.25fF
C1288 w_3515_125# Gnd 1.25fF
C1289 w_4941_169# Gnd 1.25fF
C1290 w_3610_156# Gnd 2.96fF
C1291 w_3456_153# Gnd 1.67fF
C1292 w_3227_130# Gnd 2.96fF
C1293 w_3035_128# Gnd 2.96fF
C1294 w_4785_220# Gnd 2.96fF
C1295 w_3459_194# Gnd 2.96fF
C1296 w_3227_177# Gnd 1.49fF
C1297 w_3035_175# Gnd 1.49fF
C1298 w_3229_213# Gnd 1.25fF
C1299 w_3037_211# Gnd 1.25fF
C1300 w_4785_266# Gnd 2.96fF
C1301 w_4453_250# Gnd 1.25fF
C1302 w_4548_281# Gnd 2.96fF
C1303 w_4394_278# Gnd 1.67fF
C1304 w_3655_258# Gnd 1.25fF
C1305 w_3896_285# Gnd 1.25fF
C1306 w_4785_313# Gnd 1.49fF
C1307 w_4787_349# Gnd 1.25fF
C1308 w_4397_319# Gnd 2.96fF
C1309 w_3870_315# Gnd 1.67fF
C1310 w_3629_288# Gnd 1.67fF
C1311 w_3227_297# Gnd 2.96fF
C1312 w_3035_295# Gnd 2.96fF
C1313 w_3518_329# Gnd 1.25fF
C1314 w_4938_400# Gnd 1.25fF
C1315 w_4453_395# Gnd 1.25fF
C1316 w_3901_374# Gnd 1.25fF
C1317 w_3613_360# Gnd 2.96fF
C1318 w_3459_357# Gnd 1.67fF
C1319 w_3227_343# Gnd 2.96fF
C1320 w_3035_341# Gnd 2.96fF
C1321 w_4785_449# Gnd 2.96fF
C1322 w_4548_426# Gnd 2.96fF
C1323 w_4394_423# Gnd 1.67fF
C1324 w_4124_423# Gnd 2.96fF
C1325 w_3875_404# Gnd 1.67fF
C1326 w_3462_398# Gnd 2.96fF
C1327 w_3227_390# Gnd 1.49fF
C1328 w_3035_388# Gnd 1.49fF
C1329 w_3229_426# Gnd 1.25fF
C1330 w_3037_424# Gnd 1.25fF
C1331 w_4785_495# Gnd 2.96fF
C1332 w_4397_464# Gnd 2.96fF
C1333 w_4142_463# Gnd 1.25fF
C1334 w_3902_457# Gnd 1.25fF
C1335 w_4785_542# Gnd 1.49fF
C1336 w_4446_527# Gnd 1.25fF
C1337 w_4787_578# Gnd 1.25fF
C1338 w_4541_558# Gnd 2.96fF
C1339 w_4387_555# Gnd 1.67fF
C1340 w_4105_526# Gnd 5.30fF
C1341 w_3887_489# Gnd 2.09fF
C1342 w_3632_475# Gnd 1.25fF
C1343 w_3606_505# Gnd 1.67fF
C1344 w_4165_572# Gnd 1.25fF
C1345 w_3904_559# Gnd 1.25fF
C1346 w_3495_546# Gnd 1.25fF
C1347 w_3232_533# Gnd 2.96fF
C1348 w_3040_531# Gnd 2.96fF
C1349 w_4390_596# Gnd 2.96fF
C1350 w_4941_629# Gnd 1.25fF
C1351 w_3876_599# Gnd 1.67fF
C1352 w_3590_577# Gnd 2.96fF
C1353 w_3436_574# Gnd 1.67fF
C1354 w_3232_579# Gnd 2.96fF
C1355 w_3040_577# Gnd 2.96fF
C1356 w_4785_675# Gnd 2.96fF
C1357 w_4072_635# Gnd 8.29fF
C1358 w_3905_642# Gnd 1.25fF
C1359 w_3439_615# Gnd 2.96fF
C1360 w_3232_626# Gnd 1.49fF
C1361 w_3040_624# Gnd 1.49fF
C1362 w_4174_694# Gnd 1.25fF
C1363 w_3890_674# Gnd 2.09fF
C1364 w_3635_679# Gnd 1.25fF
C1365 w_3234_662# Gnd 1.25fF
C1366 w_3042_660# Gnd 1.25fF
C1367 w_4785_721# Gnd 2.96fF
C1368 w_3906_735# Gnd 1.25fF
C1369 w_3609_709# Gnd 1.67fF
C1370 w_4785_768# Gnd 1.49fF
C1371 w_4787_804# Gnd 1.25fF
C1372 w_3882_768# Gnd 2.51fF
C1373 w_3498_750# Gnd 1.25fF
C1374 w_3237_743# Gnd 2.96fF
C1375 w_3045_741# Gnd 2.96fF
C1376 w_3593_781# Gnd 2.96fF
C1377 w_3439_778# Gnd 1.67fF
C1378 w_3442_819# Gnd 2.96fF
C1379 w_3237_789# Gnd 2.96fF
C1380 w_3045_787# Gnd 2.96fF
C1381 w_4942_853# Gnd 1.25fF
C1382 w_3237_836# Gnd 1.49fF
C1383 w_3045_834# Gnd 1.49fF
C1384 w_3239_872# Gnd 1.25fF
C1385 w_3047_870# Gnd 1.25fF
C1386 w_4785_901# Gnd 2.96fF
C1387 w_4785_947# Gnd 2.96fF
C1388 w_4785_994# Gnd 1.49fF
C1389 w_4787_1030# Gnd 1.25fF
C1390 w_4942_1080# Gnd 1.25fF

* Analysis commands
.tran 0.1n 10n

.measure tran delay_dff_in
+TRIG v(clk) VAL=0.9 RISE=1
+TARG v(b3_out) VAL=0.9 RISE=1

.measure tran delay_outputff
+TRIG v(clk) VAL=0.9 RISE=2
+TARG v(s3_out) VAL=0.9 RISE=1

.measure tran delay_cla_a0out__s3
+TRIG v(a0_out) VAL=0.9 RISE=1
+TARG v(s3_in) VAL=0.9 RISE=1

* Control commands
.control
set color0=black
set color1=white
set xbrushwidth=2
run

* Plot results
set curplottitle=Somish_singh_nol-2024122003-question-9-part-magic
plot a0_in a1_in+4 a2_in+8 a3_in+12 b0_in+2 b1_in+6 b2_in+10 b3_in+14 clk+16

* Plot results
set curplottitle=Somish_singh_nol-2024122003-question-9-part-magic  
plot a0_out a1_out+4 a2_out+8 a3_out+12 b0_out+2 b1_out+6 b2_out+10 b3_out+14 clk+16

set curplottitle=Somish_singh_nol-2024122003-question-9-part-magic  
plot s0_out s1_out+2 s2_out+4 s3_out+6 c4_out+8 clk+10

set curplottitle=Somish_singh_nol-2024122003-question-9-part-magic  
plot p0 s1_in+2 s2_in+4 s3_in+6 c4+8 clk+10

set curplottitle=Somish_singh_nol-2024122003-question-9-part-magic  
plot p0 p1+2 p2+4 p3+6 clk+8

set curplottitle=Somish_singh_nol-2024122003-question-9-part-magic  
plot g0 g1+2 g2+4 g3+6 clk+8

.endc

.end
