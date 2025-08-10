function signal_waveform_generator()

    %  Main figure window
    f = figure('Name', 'Signal Waveform Generator', 'NumberTitle', 'off', ...
               'Position', [100, 100, 600, 400]);

    % Axes for plotting the waveform
    hAxes = axes('Parent', f, 'Position', [0.1, 0.4, 0.8, 0.55]);

    % UI elements
    uicontrol('Style', 'text', 'String', 'Frequency (Hz)', 'Position', [50, 280, 100, 20]);
    freq_edit = uicontrol('Style', 'edit', 'String', '100', 'Position', [150, 280, 100, 20]);

    uicontrol('Style', 'text', 'String', 'Amplitude', 'Position', [50, 250, 100, 20]);
    amp_edit = uicontrol('Style', 'edit', 'String', '1', 'Position', [150, 250, 100, 20]);

    uicontrol('Style', 'text', 'String', 'Phase (Radians)', 'Position', [50, 220, 100, 20]);
    phase_edit = uicontrol('Style', 'edit', 'String', '0', 'Position', [150, 220, 100, 20]);

    uicontrol('Style', 'text', 'String', 'Waveform Type', 'Position', [50, 190, 100, 20]);
    waveform_menu = uicontrol('Style', 'popupmenu', 'String', {'Sine','Cosine', 'Square', 'Triangle'}, ...
                              'Position', [150, 190, 100, 20]);

    % Button to update plot
    update_button = uicontrol('Style', 'pushbutton', 'String', 'Update Waveform', ...
                              'Position', [50, 140, 200, 40], 'Callback', @update_plot);

    % Callback function for updating plot
    function update_plot(~, ~)
        % Taking the values from the UI controls
        freq = str2double(get(freq_edit, 'String'));
        amp = str2double(get(amp_edit, 'String'));
        phase = str2double(get(phase_edit, 'String'));
        waveform_type = get(waveform_menu, 'Value');  % value(index)

        % Conditions for valid input values
        % For freqency
        if isempty(freq) || freq <= 0
            disp('Invalid frequency value. Using default 100 Hz.');
            freq = 100;  % Default frequency if invalid
        end
        % For amplitude
        if isempty(amp) || amp <= 0
            disp('Invalid amplitude value. Using default 1.');
            amp = 1;  % Default amplitude if invalid
        end
        % For phase
        if isempty(phase)  % Phase (optional), default to 0
            phase = 0;
        end

        % Condition to check the waveform_type index is valid or not (1 to 4)
        if waveform_type < 1 || waveform_type > 4
            disp('Invalid selection. Defaulting to Sine wave.');
            waveform_type = 1;  % Default to Sine if the index is invalid
        end

        % Time vector (1 second of data with 1000 samples)
        t = linspace(0, 1, 1000);

        % Generation of the waveform based on selected type
        switch waveform_type
            case 1  % Sine
                y = amp * sin(2 * pi * freq * t + phase);  % Apply phase shift to sine wave
            case 2 % Cosine
                y = amp * cos(2 * pi * freq * t + phase);  % Apply phase shift to cosine wave
            case 3  % Square
                y = amp * square(2 * pi * freq * t + phase);  % Apply phase shift to square wave
            case 4  % Triangle
                phase = mod(phase, 2*pi);  % To ensure phase is between -2*pi to 2*pi?
                y = amp * sawtooth(2 * pi * freq * t + phase, 0.5);  % Apply phase shift to triangle wave
            otherwise
                % Default case
                y = zeros(size(t));
        end

        % Condition of y containing valid data (no NaN or Inf values)
        if any(isnan(y)) || any(isinf(y))
            disp('Warning: Generated waveform contains NaN or Inf values.');
            y = zeros(size(t));  % Set to zero if NaN/Inf values are encounterd
        else
            disp('Waveform generated successfully.');
        end

        % Evaluating waveform name using the correct index (index should be valid)
        waveform_options = get(waveform_menu, 'String');
        waveform_name = waveform_options{waveform_type};  % Using waveform_options here

        % Plotting the waveform in the specified axes
        plot(hAxes, t, y);
        xlabel(hAxes, 'Time (s)');
        ylabel(hAxes, 'Amplitude');
        title(hAxes, sprintf('Waveform: %s', waveform_name));  % Using waveform_name here
        grid(hAxes, 'on');

        % Checking if the axes are visible & the plot is within bounds(if data is valid)
        if ~any(isnan(y)) && ~any(isinf(y))
            axis(hAxes, [0 1 min(y)-1 max(y)+1]);  % Setting axis limits to check the plot is visible
        end
    end

end