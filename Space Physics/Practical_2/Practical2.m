load('20020509_data.mat')

% first, use the example data
% 3.1
BX_example = [-13.6, -14.8, -13.4, -14.0, -7.1 , -0.9 , -10.0, -6.1 , 1.2  , -3.4 , -0.9 , -1.0 , 11.0 , 19.1 , 24.9 , 29.2];

BY_example = [-24.7, -24.9, -17.2, -25.0, -4.5 , -5.0 , -0.4 , -4.8 ,  1.6 , -3.9 ,  1.2 , -1.5 ,  13.2,  34.4,  50.1,  47.1];

BZ_example = [54.6, 58.7, 62.4, 43.8, 33.5, 44.4, 44.6, 21.1, 21.0, 4.1, 5.0, 12.3, 29.7, 20.1, 1.9, -10.6];

B_example = [BX_example(:), BY_example(:), BZ_example(:)];

% Now, to create matrix M
M_example = zeros(3, 3);

for i = 1:3
    for j = 1:3
        M_example(i, j) = mean(B_example(:, i) .* B_example(:, j)) - mean(B_example(:, i)) * mean (B_example(:, j));
    end
end

[V,D] = eig(M_example); 

% below we have the actual values we're looking for in that exercise

[v, d] = eigs(M_example,1,'smallestabs');


% 3.2

matlab_time_correct = datetime(matlab_time, 'ConvertFrom', 'datenum');

number_density = timetable(matlab_time_correct(:), n_H(:));
stackedplot(number_density);
parerel_velocity = timetable(matlab_time_correct(:), vpar_H(:));
stackedplot(parerel_velocity);