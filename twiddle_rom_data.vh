// ML-KEM NTT Twiddle Factors (bit-reversed order, FIPS 203)
// zetas[i] = 17^BitRev7(i) mod 3329
// q = 3329, zeta = 17

    7'd  0: twiddle = 12'd1; // zeta^BitRev7(0) = 1
    7'd  1: twiddle = 12'd1729; // zeta^BitRev7(1) = 1729
    7'd  2: twiddle = 12'd2580; // zeta^BitRev7(2) = 2580
    7'd  3: twiddle = 12'd3289; // zeta^BitRev7(3) = 3289
    7'd  4: twiddle = 12'd2642; // zeta^BitRev7(4) = 2642
    7'd  5: twiddle = 12'd630; // zeta^BitRev7(5) = 630
    7'd  6: twiddle = 12'd1897; // zeta^BitRev7(6) = 1897
    7'd  7: twiddle = 12'd848; // zeta^BitRev7(7) = 848
    7'd  8: twiddle = 12'd1062; // zeta^BitRev7(8) = 1062
    7'd  9: twiddle = 12'd1919; // zeta^BitRev7(9) = 1919
    7'd 10: twiddle = 12'd193; // zeta^BitRev7(10) = 193
    7'd 11: twiddle = 12'd797; // zeta^BitRev7(11) = 797
    7'd 12: twiddle = 12'd2786; // zeta^BitRev7(12) = 2786
    7'd 13: twiddle = 12'd3260; // zeta^BitRev7(13) = 3260
    7'd 14: twiddle = 12'd569; // zeta^BitRev7(14) = 569
    7'd 15: twiddle = 12'd1746; // zeta^BitRev7(15) = 1746
    7'd 16: twiddle = 12'd296; // zeta^BitRev7(16) = 296
    7'd 17: twiddle = 12'd2447; // zeta^BitRev7(17) = 2447
    7'd 18: twiddle = 12'd1339; // zeta^BitRev7(18) = 1339
    7'd 19: twiddle = 12'd1476; // zeta^BitRev7(19) = 1476
    7'd 20: twiddle = 12'd3046; // zeta^BitRev7(20) = 3046
    7'd 21: twiddle = 12'd56; // zeta^BitRev7(21) = 56
    7'd 22: twiddle = 12'd2240; // zeta^BitRev7(22) = 2240
    7'd 23: twiddle = 12'd1333; // zeta^BitRev7(23) = 1333
    7'd 24: twiddle = 12'd1426; // zeta^BitRev7(24) = 1426
    7'd 25: twiddle = 12'd2094; // zeta^BitRev7(25) = 2094
    7'd 26: twiddle = 12'd535; // zeta^BitRev7(26) = 535
    7'd 27: twiddle = 12'd2882; // zeta^BitRev7(27) = 2882
    7'd 28: twiddle = 12'd2393; // zeta^BitRev7(28) = 2393
    7'd 29: twiddle = 12'd2879; // zeta^BitRev7(29) = 2879
    7'd 30: twiddle = 12'd1974; // zeta^BitRev7(30) = 1974
    7'd 31: twiddle = 12'd821; // zeta^BitRev7(31) = 821
    7'd 32: twiddle = 12'd289; // zeta^BitRev7(32) = 289
    7'd 33: twiddle = 12'd331; // zeta^BitRev7(33) = 331
    7'd 34: twiddle = 12'd3253; // zeta^BitRev7(34) = 3253
    7'd 35: twiddle = 12'd1756; // zeta^BitRev7(35) = 1756
    7'd 36: twiddle = 12'd1197; // zeta^BitRev7(36) = 1197
    7'd 37: twiddle = 12'd2304; // zeta^BitRev7(37) = 2304
    7'd 38: twiddle = 12'd2277; // zeta^BitRev7(38) = 2277
    7'd 39: twiddle = 12'd2055; // zeta^BitRev7(39) = 2055
    7'd 40: twiddle = 12'd650; // zeta^BitRev7(40) = 650
    7'd 41: twiddle = 12'd1977; // zeta^BitRev7(41) = 1977
    7'd 42: twiddle = 12'd2513; // zeta^BitRev7(42) = 2513
    7'd 43: twiddle = 12'd632; // zeta^BitRev7(43) = 632
    7'd 44: twiddle = 12'd2865; // zeta^BitRev7(44) = 2865
    7'd 45: twiddle = 12'd33; // zeta^BitRev7(45) = 33
    7'd 46: twiddle = 12'd1320; // zeta^BitRev7(46) = 1320
    7'd 47: twiddle = 12'd1915; // zeta^BitRev7(47) = 1915
    7'd 48: twiddle = 12'd2319; // zeta^BitRev7(48) = 2319
    7'd 49: twiddle = 12'd1435; // zeta^BitRev7(49) = 1435
    7'd 50: twiddle = 12'd807; // zeta^BitRev7(50) = 807
    7'd 51: twiddle = 12'd452; // zeta^BitRev7(51) = 452
    7'd 52: twiddle = 12'd1438; // zeta^BitRev7(52) = 1438
    7'd 53: twiddle = 12'd2868; // zeta^BitRev7(53) = 2868
    7'd 54: twiddle = 12'd1534; // zeta^BitRev7(54) = 1534
    7'd 55: twiddle = 12'd2402; // zeta^BitRev7(55) = 2402
    7'd 56: twiddle = 12'd2647; // zeta^BitRev7(56) = 2647
    7'd 57: twiddle = 12'd2617; // zeta^BitRev7(57) = 2617
    7'd 58: twiddle = 12'd1481; // zeta^BitRev7(58) = 1481
    7'd 59: twiddle = 12'd648; // zeta^BitRev7(59) = 648
    7'd 60: twiddle = 12'd2474; // zeta^BitRev7(60) = 2474
    7'd 61: twiddle = 12'd3110; // zeta^BitRev7(61) = 3110
    7'd 62: twiddle = 12'd1227; // zeta^BitRev7(62) = 1227
    7'd 63: twiddle = 12'd910; // zeta^BitRev7(63) = 910
    7'd 64: twiddle = 12'd17; // zeta^BitRev7(64) = 17
    7'd 65: twiddle = 12'd2761; // zeta^BitRev7(65) = 2761
    7'd 66: twiddle = 12'd583; // zeta^BitRev7(66) = 583
    7'd 67: twiddle = 12'd2649; // zeta^BitRev7(67) = 2649
    7'd 68: twiddle = 12'd1637; // zeta^BitRev7(68) = 1637
    7'd 69: twiddle = 12'd723; // zeta^BitRev7(69) = 723
    7'd 70: twiddle = 12'd2288; // zeta^BitRev7(70) = 2288
    7'd 71: twiddle = 12'd1100; // zeta^BitRev7(71) = 1100
    7'd 72: twiddle = 12'd1409; // zeta^BitRev7(72) = 1409
    7'd 73: twiddle = 12'd2662; // zeta^BitRev7(73) = 2662
    7'd 74: twiddle = 12'd3281; // zeta^BitRev7(74) = 3281
    7'd 75: twiddle = 12'd233; // zeta^BitRev7(75) = 233
    7'd 76: twiddle = 12'd756; // zeta^BitRev7(76) = 756
    7'd 77: twiddle = 12'd2156; // zeta^BitRev7(77) = 2156
    7'd 78: twiddle = 12'd3015; // zeta^BitRev7(78) = 3015
    7'd 79: twiddle = 12'd3050; // zeta^BitRev7(79) = 3050
    7'd 80: twiddle = 12'd1703; // zeta^BitRev7(80) = 1703
    7'd 81: twiddle = 12'd1651; // zeta^BitRev7(81) = 1651
    7'd 82: twiddle = 12'd2789; // zeta^BitRev7(82) = 2789
    7'd 83: twiddle = 12'd1789; // zeta^BitRev7(83) = 1789
    7'd 84: twiddle = 12'd1847; // zeta^BitRev7(84) = 1847
    7'd 85: twiddle = 12'd952; // zeta^BitRev7(85) = 952
    7'd 86: twiddle = 12'd1461; // zeta^BitRev7(86) = 1461
    7'd 87: twiddle = 12'd2687; // zeta^BitRev7(87) = 2687
    7'd 88: twiddle = 12'd939; // zeta^BitRev7(88) = 939
    7'd 89: twiddle = 12'd2308; // zeta^BitRev7(89) = 2308
    7'd 90: twiddle = 12'd2437; // zeta^BitRev7(90) = 2437
    7'd 91: twiddle = 12'd2388; // zeta^BitRev7(91) = 2388
    7'd 92: twiddle = 12'd733; // zeta^BitRev7(92) = 733
    7'd 93: twiddle = 12'd2337; // zeta^BitRev7(93) = 2337
    7'd 94: twiddle = 12'd268; // zeta^BitRev7(94) = 268
    7'd 95: twiddle = 12'd641; // zeta^BitRev7(95) = 641
    7'd 96: twiddle = 12'd1584; // zeta^BitRev7(96) = 1584
    7'd 97: twiddle = 12'd2298; // zeta^BitRev7(97) = 2298
    7'd 98: twiddle = 12'd2037; // zeta^BitRev7(98) = 2037
    7'd 99: twiddle = 12'd3220; // zeta^BitRev7(99) = 3220
    7'd100: twiddle = 12'd375; // zeta^BitRev7(100) = 375
    7'd101: twiddle = 12'd2549; // zeta^BitRev7(101) = 2549
    7'd102: twiddle = 12'd2090; // zeta^BitRev7(102) = 2090
    7'd103: twiddle = 12'd1645; // zeta^BitRev7(103) = 1645
    7'd104: twiddle = 12'd1063; // zeta^BitRev7(104) = 1063
    7'd105: twiddle = 12'd319; // zeta^BitRev7(105) = 319
    7'd106: twiddle = 12'd2773; // zeta^BitRev7(106) = 2773
    7'd107: twiddle = 12'd757; // zeta^BitRev7(107) = 757
    7'd108: twiddle = 12'd2099; // zeta^BitRev7(108) = 2099
    7'd109: twiddle = 12'd561; // zeta^BitRev7(109) = 561
    7'd110: twiddle = 12'd2466; // zeta^BitRev7(110) = 2466
    7'd111: twiddle = 12'd2594; // zeta^BitRev7(111) = 2594
    7'd112: twiddle = 12'd2804; // zeta^BitRev7(112) = 2804
    7'd113: twiddle = 12'd1092; // zeta^BitRev7(113) = 1092
    7'd114: twiddle = 12'd403; // zeta^BitRev7(114) = 403
    7'd115: twiddle = 12'd1026; // zeta^BitRev7(115) = 1026
    7'd116: twiddle = 12'd1143; // zeta^BitRev7(116) = 1143
    7'd117: twiddle = 12'd2150; // zeta^BitRev7(117) = 2150
    7'd118: twiddle = 12'd2775; // zeta^BitRev7(118) = 2775
    7'd119: twiddle = 12'd886; // zeta^BitRev7(119) = 886
    7'd120: twiddle = 12'd1722; // zeta^BitRev7(120) = 1722
    7'd121: twiddle = 12'd1212; // zeta^BitRev7(121) = 1212
    7'd122: twiddle = 12'd1874; // zeta^BitRev7(122) = 1874
    7'd123: twiddle = 12'd1029; // zeta^BitRev7(123) = 1029
    7'd124: twiddle = 12'd2110; // zeta^BitRev7(124) = 2110
    7'd125: twiddle = 12'd2935; // zeta^BitRev7(125) = 2935
    7'd126: twiddle = 12'd885; // zeta^BitRev7(126) = 885
    7'd127: twiddle = 12'd2154; // zeta^BitRev7(127) = 2154
