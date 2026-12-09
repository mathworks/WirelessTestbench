sampleRate = 184.32e6;
channelBandwidthMHz = 100;
subcarrierSpacingKHz = 30;
numSubframes = 1;
cfg = nrDLCarrierConfig('FR1', channelBandwidthMHz, subcarrierSpacingKHz);
cfg.SampleRate = sampleRate;
cfg.NumSubframes = numSubframes;

if ~isempty(cfg.PDSCH)
    cfg.PDSCH{1}.Modulation = '256QAM';
end

[waveform, waveInfo] = nrWaveformGenerator(cfg);
waveform = waveform(:);
waveform = waveform ./ max(abs(waveform));

numericType = numerictype(1, 16, 14);
fimathSpec = fimath( ...
    'RoundingMethod', 'Nearest', ...
    'OverflowAction', 'Saturate', ...
    'ProductMode', 'FullPrecision', ...
    'SumMode', 'FullPrecision');

nrSignal = fi(waveform, numericType, fimathSpec);


%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":5.4}
%---
