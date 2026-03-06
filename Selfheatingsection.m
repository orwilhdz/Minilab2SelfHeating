clc; clear; close all;
fprintf(' SELF-HEATING ANALYSIS \n')
%% Experimental data
media = {'Ice Bath','Ambient Air','Boiling Water'};
% PRT resistance values
R_low = [100.86, 111.66, 138.26]; % low current
R_high = [104.61, 112.5, 140.95]; % high current
% Reference temperatures
T_ref_low = [1.225, 23.31, 98.87];
T_ref_high = [0.671, 12.886, 99.26];
% average reference temperature
T_ref = mean([T_ref_low; T_ref_high]);
%% Convert resistance to temperature
% PT100 linear model
T_low = (R_low - 102.61) / 0.364;
T_high = (R_high - 102.61) / 0.364;
%% Self-heating difference
R_diff = R_high - R_low;
T_diff = T_high - T_low;
fprintf('Resistance Difference (High - Low):\n')
disp(R_diff)
fprintf('Temperature Difference (High - Low):\n')
disp(T_diff)
%% -------- Plot 1: Resistance comparison --------
figure('Position',[100 100 900 600])
plot(T_ref, R_low, 'bo-', 'LineWidth',2, 'MarkerSize',8, ...
'DisplayName','Low Current');
hold on
plot(T_ref, R_high, 'rs-', 'LineWidth',2, 'MarkerSize',8, ...
'DisplayName','High Current');
% Add labels for media
for i = 1:3
text(T_ref(i)+1, R_high(i)+0.5, media{i}, ...
'FontWeight','bold','FontSize',10)
end
grid on
xlabel('Reference Temperature [°C]','FontSize',12,'FontWeight','bold')
ylabel('PRT Resistance [Ω]','FontSize',12,'FontWeight','bold')
title('PRT Resistance vs Reference Temperature (Low vs High Current)', ...
'FontSize',14,'FontWeight','bold')
legend('Location','northwest')
set(gca,'FontSize',12)
%% -------- Plot 2: Temperature comparison --------
figure('Position',[100 100 900 600])
% Reference line
plot([0 110],[0 110],'k--','LineWidth',1.5,'DisplayName','Reference Temperature')
hold on
plot(T_ref, T_low, 'bo-', 'LineWidth',2,'MarkerSize',8, ...
'DisplayName','Low Current')
plot(T_ref, T_high, 'rs-', 'LineWidth',2,'MarkerSize',8, ...
'DisplayName','High Current')
% labels for media
for i = 1:3
text(T_ref(i)+1, T_high(i)+1, media{i}, ...
'FontWeight','bold','FontSize',10)
end
grid on
xlabel('Reference Temperature [°C]','FontSize',12,'FontWeight','bold')
ylabel('PRT Measured Temperature [°C]','FontSize',12,'FontWeight','bold')
title('Self-Heating Effect: PRT Temperature vs Reference Temperature', ...
'FontSize',14,'FontWeight','bold')
legend('Location','northwest')
set(gca,'FontSize',12)
