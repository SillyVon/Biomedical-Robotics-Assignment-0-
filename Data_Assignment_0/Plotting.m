%parameters 

fs1= 2000;
dt1= 1/fs1;

fs2= 166;
dt2= 1/fs2;

fs3=250;
dt3= 1/fs3;

%Load Data Data1
data1 = load('data1.mat');
data1 = data1.data1;  % Assuming the loaded variable name is 'data1'

%Load Data Data2
data2 = load("data2.mat");
data2 = data2.data2;
%Seperate the rows into X and Y
y1 = data2(1, :); % First row as first signal 
y2 = data2(2, :); % Second row as second signal   

%Load Data Data3
data3 =load("data3.mat");
data3 = data3.data3;

%Generate a time vector for data1
t1= (0:length(data1)-1)*dt1; % time vector from 0 to (n-1)*dt,N number of samples

%Generate a time vector for data2
t2= (0:length(data2)-1)*dt2; % time vector from 0 to (n-1)*dt,N number of samples

%Generate a time vector for data3 
t3= (0:length(data3)-1)*dt3; % time vector from 0 to (n-1)*dt,N number of samples

%Plot for data1 
figure;
plot(t1, data1);
xlabel('Time (seconds)');
ylabel('Data value');
title('Data1  with Time Axis');
grid on; 

%Plot for data2 
figure; 
plot (t2, y1,'b','DisplayName', 'Signal 1'); %plot signal 1
hold on;
plot (t2, y2,'r','DisplayName', 'Signal 2'); %plot signal 2
hold off;
xlabel('Time (seconds)');
ylabel('Data value');
title('Data2  with Time Axis');
legend show;
grid on; 

%Plot for data3
figure;
plot(t3,data3);
xlabel('Time (seconds)');
ylabel('Data value');
title('Data3  with Time Axis');
grid on; 