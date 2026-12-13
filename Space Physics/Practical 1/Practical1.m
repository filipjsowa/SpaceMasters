load('ACEdata_all.mat')
load('sunspots_month.mat')

function plot_velocity(time, data, title_text)
    nexttile;
    mask = data ~= -9999.9;
    timestamps = datetime(time, 'ConvertFrom', 'datenum');
    histogram( data(mask), 'DisplayName', 'Velocity')
    xlabel("Time");
    ylabel("Velocity (km/s)");
    title(title_text);
    grid on
    hold on
    xline(mean(data(mask)), 'b--', 'LineWidth', 1.2, 'DisplayName', sprintf('Mean = %.2f', mean(data(mask))));
    xline(median(data(mask)), 'r-.', 'LineWidth', 1.2, 'DisplayName', sprintf('Median = %.2f', median(data(mask))));
    hold off
    legend show
end

tiledlayout(2,2, 'TileSpacing','compact', 'Padding','compact')

ACE_vx_gse_clean = ACE_vx_gse(ACE_vx_gse ~= -9999.9); 
ACE_vy_gse_clean = ACE_vy_gse(ACE_vy_gse ~= -9999.9); 
ACE_vz_gse_clean = ACE_vz_gse(ACE_vz_gse ~= -9999.9); 

ACE_v_gse = sqrt(ACE_vx_gse_clean.^2 + ACE_vy_gse_clean.^2 + ACE_vz_gse_clean.^2 );

plot_velocity(ACE_mattime, ACE_v_gse, "Velocity total");
plot_velocity(ACE_mattime, ACE_vx_gse, "Velocity X component");
plot_velocity(ACE_mattime, ACE_vy_gse, "Velocity Y component");
plot_velocity(ACE_mattime, ACE_vz_gse, "Velocity Z component");


% Now, for the different plots

% figure
