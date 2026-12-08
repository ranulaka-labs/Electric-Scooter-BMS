
%% ELECTRIC SCOOTER BMS
% Phase 1 - System Requirements
% Reference cell: Molicel INR-18650-P28A
% Current convention: positive = discharge
%                     negative = charge

clearvars;
clc;

%% 1. Cell Parameters - Datasheet Values

cellParam.model = 'Molicel P45B';

cellParam.Vnom = 3.6;       % V
cellParam.Vmax = 4.2;       % V
cellParam.Vmin = 2.5;       % V
cellParam.Q_Ah = 4.5;       % Ah, typical

cellParam.IdisMax = 45;     % A, maximum
cellParam.IchgStd = 4.5;    % A

cellParam.mass = 0.069;     % kg, typical
cellParam.diameter = 0.0216;% m, maximum
cellParam.height = 0.0702;  % m, maximum

% Datasheet pulse resistance
% Not yet identified as ECM R0
cellParam.Rdc = 0.015;      % Ohm

%% 2. Battery Pack Configuration

pack.Ns = 13;
pack.Np = 3;

pack.Ncells = pack.Ns * pack.Np;

pack.Vnom = pack.Ns * cellParam.Vnom;
pack.Vmax = pack.Ns * cellParam.Vmax;
pack.VminData = pack.Ns * cellParam.Vmin;

pack.Q_Ah = pack.Np * cellParam.Q_Ah;
pack.E_Wh = pack.Vnom * pack.Q_Ah;

pack.cellMass = pack.Ncells * cellParam.mass;

%% 3. BMS Design Limits - Assumptions

bms.V_OV = 4.20;          % V per group
bms.V_UV = 3.00;          % V per group

bms.V_OV_warning = 4.15;  % V
bms.V_UV_warning = 3.20;  % V

bms.IdisContinuous = 20;  % A
bms.IdisPeak = 35;        % A
bms.peakDuration = 10;    % s

bms.IchgMax = 3;          % A external charger
bms.IregenMax = 5;        % A

bms.TchgMin = 5;          % degC
bms.TchgMax = 45;         % degC

bms.TdisMin = -10;        % degC
bms.TdisMax = 55;         % degC
bms.Tderating = 40;       % degC

bms.SOCmin = 0.10;
bms.SOCmax = 0.95;

pack.VminOperating = pack.Ns * bms.V_UV;

%% 4. Initial Simulation Conditions

simParam.SOC0 = 0.80;
simParam.Tamb = 25;        % degC
simParam.Tcell0 = 25;      % degC

% Preliminary supervisory sample time
simParam.TsBMS = 0.01;     % s

%% 5. Scooter Parameters - Assumptions

scooter.PmotorContinuous = 500;  % W
scooter.PmotorPeak = 1000;       % W
scooter.efficiency = 0.85;
scooter.Paux = 10;               % W

scooter.mass = 20;               % kg
scooter.riderMass = 75;          % kg
scooter.totalMass = scooter.mass ...
                 + scooter.riderMass;

scooter.maxSpeed = 30 / 3.6;     % m/s

%% 6. Engineering Calculations

Pcont = scooter.PmotorContinuous ...
      / scooter.efficiency + scooter.Paux;

Ppeak = scooter.PmotorPeak ...
      / scooter.efficiency + scooter.Paux;

Icont_nom = Pcont / pack.Vnom;
Ipeak_nom = Ppeak / pack.Vnom;

Icont_low = Pcont / pack.VminOperating;
Ipeak_low = Ppeak / pack.VminOperating;

Eusable = pack.E_Wh * ...
          (bms.SOCmax - bms.SOCmin);

energyConsumption = 18;          % Wh/km
range_km = Eusable / energyConsumption;

%% 7. Display Results

fprintf('\n===== BATTERY PACK SUMMARY =====\n');

fprintf('Total cells: %d\n', pack.Ncells);
fprintf('Nominal voltage: %.2f V\n', pack.Vnom);
fprintf('Maximum voltage: %.2f V\n', pack.Vmax);

fprintf('Minimum operating voltage: %.2f V\n', ...
        pack.VminOperating);

fprintf('Pack capacity: %.2f Ah\n', pack.Q_Ah);
fprintf('Nominal energy: %.2f Wh\n', pack.E_Wh);
fprintf('Usable energy estimate: %.2f Wh\n', Eusable);

fprintf('Cell-only pack mass: %.2f kg\n', pack.cellMass);

fprintf('Continuous current: %.2f A\n', Icont_nom);
fprintf('Peak current: %.2f A\n', Ipeak_nom);

fprintf('Continuous current at low voltage: %.2f A\n', ...
        Icont_low);

fprintf('Peak current at low voltage: %.2f A\n', ...
        Ipeak_low);

fprintf('Estimated range: %.2f km\n', range_km);

%% 8. Basic Requirements Checks

assert(pack.Ncells == 65, ...
       'Incorrect battery topology.');

assert(Icont_low <= bms.IdisContinuous, ...
       'Continuous current requirement not satisfied.');

assert(Ipeak_low <= bms.IdisPeak, ...
       'Peak current requirement not satisfied.');

assert(bms.V_UV >= cellParam.Vmin, ...
       'Undervoltage threshold too low.');

assert(bms.V_OV <= cellParam.Vmax, ...
       'Overvoltage threshold too high.');

disp('Initial analytical requirements checks passed.');