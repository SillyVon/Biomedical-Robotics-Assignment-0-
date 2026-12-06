# Biomedical Robotics: Signal Loading and Plotting (Assignment 0)

A short MATLAB script that loads three recorded biomedical signals from `.mat` files, builds a time axis for each one from its sampling frequency, and plots them. It was the first assignment of the Biomedical Robotics course.

<!-- Add the three figures here. In MATLAB, after running the script:
exportgraphics(figure(1), 'docs/data1.png')
exportgraphics(figure(2), 'docs/data2.png')
exportgraphics(figure(3), 'docs/data3.png')
Then include them with: ![Data 1](docs/data1.png)
-->

## What it does

1. Defines the sampling frequency of each recording and the corresponding sampling period
2. Loads the three data files
3. Separates the two channels of `data2` into two signals
4. Builds a time vector in seconds for each recording: `t = (0:N-1) / fs`
5. Plots each recording against time, with axis labels, a title and a grid

## The data

| File | Sampling frequency | Samples | Duration | Channels |
|---|---|---|---|---|
| `data1.mat` | 2000 Hz | 209,800 | about 105 s | 1 |
| `data2.mat` | 166 Hz | 8,006 | about 48 s | 2 (plotted in the same figure, blue and red) |
| `data3.mat` | 250 Hz | 25,000 | 100 s | 1 |

<!-- Optional: add a line saying what each signal is, for example which sensor recorded it. -->

The recordings have different sampling frequencies, so each one gets its own time axis, and the three plots are not drawn on a common time scale.

## Run it

You need MATLAB. Open `Plotting.m`, make sure the repo folder is the current folder, and press **Run**. The script opens three figures, one per data file.

## Folder structure

```
biomedical-robotics-assignment-0/
├── Plotting.m
├── data/
│   ├── data1.mat
│   ├── data2.mat
│   └── data3.mat
└── README.md
```

## project goals 

- Loading `.mat` files into MATLAB and reading out the variables stored in them
- Building a correct time axis from the sampling frequency and the number of samples
- Plotting and labelling signals so that they can be interpreted
