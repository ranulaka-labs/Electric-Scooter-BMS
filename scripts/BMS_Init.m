% Current profile for hybrid SOC testing
ScooterBatteryLibrary_V2_param;
I_profile = [
      0    0;
    180  -10;
    300  -10
];

% Temperature profile
T_profile = [
      0   35;
    300   35
];

% SOC derating test profile
SOC_test = [
      0   80;
      5   25;
     10   20;
     15   15;
     20   10;
     25    8;
     30    6;
     35    5;
     40    3;
     45    3;
    300    3
];

% SOC lookup table values
SOC_bp = [0 10 20 30 40 50 60 70 80 90 100];

% OCV lookup table breakpoints
OCV_data = [3.00 3.36 3.49 3.57 3.64 ...
            3.71 3.78 3.87 3.98 4.09 4.20];
I_capacity_test = [
       0   10;
    2160    0;
    2200    0
];
V_SOC_TEST = [
       0    53.17;
     130    52.50;
     670    50.80;
    1210    49.10;
    1750    47.40;
    2290    46.41;
    2500    46.41
];
% Signed pack current for automatic SOH testing
I_SOC_TEST = [
       0    0;
     130  -10;
    2290    0;
    2500    0
];
Reset_Cycle_test = [
     0   0;
    25   1;
    26   0;
    40   0
];
I_abort_test = [
      0     0;
    130   -10;
    200     5;
    250     0;
    400     0
];
I_drive_test = [
      0    0;
    200   10;
    600    0;
    800   10;
   1200    0;
   1400    0
];
% Calibrated OCV lookup table
SOC_bp = Scooter_13S3P.SOCBreakpointsCell * 100;

OCV_data = Scooter_13S3P.OpenCircuitVoltageThermalCell(:,5)';
I_derating_test = [
     0   0;
     2  30;
    25  30
];
I_derating_test = [
     0   0;
     2  30;
    25  30
];