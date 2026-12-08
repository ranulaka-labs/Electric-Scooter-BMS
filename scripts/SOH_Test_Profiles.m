% Reconstructed independent SOH test inputs from development conversation.
% From Workspace: sample time 0.1 s, interpolation OFF, hold final value.
% Solver: fixed-step discrete 0.1 s. Artificial 40 A input is NOT a physical pack command.
Rest_test=[0 1;2 0;362 1;370 0;658 1;670 1];
SOC_test=[0 90;362 50;658 10;670 10];
I_discharge_test=[0 0;2 40;362 0;370 40;658 0;670 0];
Abort_test=[0 0;450 1;460 0;670 0];
% Normal repeated test: controller abort input = Constant 0.
% Interrupted test: controller abort input = Abort_test.
% Stop time 670 s. Capacity validation charging input = Constant 0.
% Expected final capacity: 8 Ah normal, 10 Ah interrupted.
