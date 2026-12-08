# Running the NCO RFNoC Models

## 1. Initialize MATLAB Variables

Before running any of the following Simulink models:

- `nco_rfnoc.slx`
- `nco_rfnoc_usrp.slx`
- `nco_rfnoc_usrp_mimo.slx`

Enter the following commands in the MATLAB Command Window:

```matlab
Fs = 200000000;
Ts = 5.0000e-09;
N = 16;
Fo = 10000000;
phIncr = round(2^N * Fo * Ts);
ph = pi/4;
phOff = round((2^N * ph) / (2*pi));
```

## 2. Generate the NR Signal for the Rate Converter Model

Before running `RateConverter_184p32_to_122p88.slx`, also execute the following script in the MATLAB Command Window:

```matlab
genereteNR_184p32
```

