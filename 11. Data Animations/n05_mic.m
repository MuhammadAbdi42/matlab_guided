% This is the exercise for '5. Real-time Audio Spectrum from Mic'

%% CONSTATNTS
RESOLUTION = 0.25; % (0-1]
BITS = 8; % 8, 16, 24
CHANNELS = 1; % Mono (1), Stereo (2)

%% Set up audio recorder
default_fs = 44100;
fs = default_fs * RESOLUTION;

audio_rec = audiorecorder(fs, BITS, CHANNELS);

%% Initialize axis and data
time_vector = 0:1/fs:1-1/fs;

samples = length(time_vector);
freq_vector = linspace(0,fs,samples);

%% Plot
figure(1), clf

subplot(211)
timeh = plot(time_vector, zeros(1,fs));
set(gca, 'YLim', [-1 1]*1.1);
xlabel("Time (s)"); ylabel("Amplitude")
title("Time Domain")

subplot(212)
freqh = plot(freq_vector, zeros(1,fs));
set(gca, 'XLim', [0 1000], 'YLim', [0 5]*1e-5);
xlabel("Frequency (Hz)"); ylabel("Amplitude")
title("Frequency Domain")


%% Update plot
record(audio_rec)
pause(1.1)

while true
    audio_data = getaudiodata(audio_rec);
    audio_data = audio_data(end-fs+1:end);

    set(timeh,'YData',audio_data);
    set(freqh,"YData",abs(fft(audio_data)/samples).^2);

    pause(0.1)
end

stop(audio_rec)