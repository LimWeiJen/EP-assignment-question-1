% plot_all.m
clear; clc; close all;

%% 1. Beta vs IC
fig1 = figure('Name', 'Beta vs IC', 'Visible', 'off', 'Color', 'w');
dataA = parse_blocks('../A - BetavsIcPlot.txt');
dataB = parse_blocks('../B - BetavsIcPlot.txt');
semilogx(dataA(1).data(:,1), dataA(1).data(:,2), 'b-', 'LineWidth', 2); hold on;
semilogx(dataB(1).data(:,1), dataB(1).data(:,2), 'r--', 'LineWidth', 2);
xlabel('I_C (A)'); ylabel('\beta'); title('Current Gain (\beta) vs I_C');
legend('Transistor A', 'Transistor B', 'Location', 'best');
grid on;
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.5 0.5 0.5], 'GridAlpha', 0.5);
set(findall(gcf, 'Type', 'text'), 'Color', 'k');
saveas(fig1, '../Combined - Beta vs IC Plot.png');

%% 2. Common Emitter Output Characteristics
fig2 = figure('Name', 'Common Emitter Output Characteristics', 'Visible', 'off', 'Color', 'w');
dataA = parse_blocks('../A - CommonEmitterOutputCharacteristics.txt');
dataB = parse_blocks('../B - CommonEmitterOutputCharacteristics.txt');
handles = [];
labels = {};
colors = lines(length(dataA));
for i = 1:length(dataA)
    p = plot(dataA(i).data(:,1), dataA(i).data(:,2), 'Color', colors(i,:), 'LineStyle', '-', 'LineWidth', 1.5);
    handles = [handles, p];
    labels{end+1} = ['A: ' strrep(dataA(i).name, '  ', ' ')];
    hold on;
end
for i = 1:length(dataB)
    p = plot(dataB(i).data(:,1), dataB(i).data(:,2), 'Color', colors(i,:), 'LineStyle', '--', 'LineWidth', 1.5);
    handles = [handles, p];
    labels{end+1} = ['B: ' strrep(dataB(i).name, '  ', ' ')];
end
xlabel('V_{CE} (V)'); ylabel('I_C (A)'); title('Common Emitter Output Characteristics');
legend(handles, labels, 'Location', 'best');
grid on;
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.5 0.5 0.5], 'GridAlpha', 0.5);
set(findall(gcf, 'Type', 'text'), 'Color', 'k');
saveas(fig2, '../Combined - Common Emitter Output Characteristics.png');

%% 3. Gummel Plot
fig3 = figure('Name', 'Gummel Plot', 'Visible', 'off', 'Color', 'w');
dataA = parse_blocks('../A - GummelPlot.txt');
dataB = parse_blocks('../B - GummelPlot.txt');
h1 = semilogy(dataA(1).data(:,1), abs(dataA(1).data(:,2)), 'b--', 'LineWidth', 2); hold on;
h2 = semilogy(dataA(2).data(:,1), abs(dataA(2).data(:,2)), 'b-', 'LineWidth', 2);
h3 = semilogy(dataB(1).data(:,1), abs(dataB(1).data(:,2)), 'r--', 'LineWidth', 2);
h4 = semilogy(dataB(2).data(:,1), abs(dataB(2).data(:,2)), 'r-', 'LineWidth', 2);
xlabel('V_{BE} (V)'); ylabel('Current (A)'); title('Gummel Plot');
legend([h1, h2, h3, h4], 'A - I_B', 'A - I_C', 'B - I_B', 'B - I_C', 'Location', 'best');
grid on;
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.5 0.5 0.5], 'GridAlpha', 0.5);
set(findall(gcf, 'Type', 'text'), 'Color', 'k');
saveas(fig3, '../Combined - Gummel Plot.png');

%% 4. Electron and Hole Density
fig4 = figure('Name', 'Electron and Hole Density', 'Visible', 'off', 'Color', 'w');
dataA = parse_blocks('../A - ElectrondensityandHoledensityatfinalbias.txt');
dataB = parse_blocks('../B - ElectrondensityandHoledensityatfinalbias.txt');
h1 = semilogy(dataA(1).data(:,1), abs(dataA(1).data(:,2)), 'b-', 'LineWidth', 2); hold on;
h2 = semilogy(dataA(2).data(:,1), abs(dataA(2).data(:,2)), 'b--', 'LineWidth', 2);
h3 = semilogy(dataB(1).data(:,1), abs(dataB(1).data(:,2)), 'r-', 'LineWidth', 2);
h4 = semilogy(dataB(2).data(:,1), abs(dataB(2).data(:,2)), 'r--', 'LineWidth', 2);
xlabel('Position (\mu m)'); ylabel('Density (cm^{-3})'); title('Electron and Hole Density');
legend([h1, h2, h3, h4], 'A - Electron (n)', 'A - Hole (p)', 'B - Electron (n)', 'B - Hole (p)', 'Location', 'best');
grid on;
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.5 0.5 0.5], 'GridAlpha', 0.5);
set(findall(gcf, 'Type', 'text'), 'Color', 'k');
saveas(fig4, '../Combined - Electron and Hole Density.png');

%% 5. Recombination Rate
fig5 = figure('Name', 'Recombination Rate', 'Visible', 'off', 'Color', 'w');
dataA = parse_blocks('../A - RecombinationRateatfinalbias.txt');
dataB = parse_blocks('../B - RecombinationRateatfinalbias.txt');
plot(dataA(1).data(:,1), dataA(1).data(:,2), 'b-', 'LineWidth', 2); hold on;
plot(dataB(1).data(:,1), dataB(1).data(:,2), 'r--', 'LineWidth', 2);
xlabel('Position (\mu m)'); ylabel('Recombination Rate (cm^{-3}s^{-1})'); title('Recombination Rate');
legend('Transistor A', 'Transistor B', 'Location', 'best');
grid on;
set(gca, 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'GridColor', [0.5 0.5 0.5], 'GridAlpha', 0.5);
set(findall(gcf, 'Type', 'text'), 'Color', 'k');
saveas(fig5, '../Combined - Recombination Rate.png');

disp('All plots generated and saved successfully.');

%% Helper function
function blocks = parse_blocks(filename)
    fid = fopen(filename, 'r');
    if fid == -1
        error('Cannot open file %s', filename);
    end
    blocks = struct('name', {}, 'data', {});
    idx = 0;
    while ~feof(fid)
        line = strtrim(fgetl(fid));
        if startsWith(line, '-----')
            line2 = strtrim(fgetl(fid));
            fgetl(fid); % skip next -----
            fgetl(fid); % skip headers
            idx = idx + 1;
            blocks(idx).name = line2;
            blocks(idx).data = [];
        elseif contains(line, ',')
            parts = strsplit(line, ',');
            if length(parts) >= 2
                val1 = str2double(parts{1});
                val2 = str2double(parts{2});
                if ~isnan(val1) && ~isnan(val2)
                    blocks(idx).data = [blocks(idx).data; val1, val2];
                end
            end
        end
    end
    fclose(fid);
end
