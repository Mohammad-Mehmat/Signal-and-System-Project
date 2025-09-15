clc; clear;

% Parameters
fs = 0;                    
duration = 4;              
f_mod = 100;               
voiceRecorded = false;

while true
    fprintf('\n Choose an action:\n');
    fprintf('1.  Record Voice\n');
    fprintf('2.  Apply Robotic Voice Effect\n');
    fprintf('3.  Apply Tiny Voice Effect\n');
    fprintf('4.  Apply Heavy Voice Effect\n');
    fprintf('5.  Apply Echo Effect\n');
    fprintf('6.  Exit\n');

    choice = input(' Enter choice (1-6): ');

    switch choice
        case 1
            [x, fs] = audioread("inputVoice.wav");
            voiceRecorded = true;

        case 2
            if voiceRecorded
                roboticVoice = Robotic_voice(x, fs, f_mod);
                roboticVoice = real(roboticVoice);
                roboticVoice = double(roboticVoice);
                sound(roboticVoice, fs)
                audiowrite('robot_voice.wav', roboticVoice, fs);
                fprintf(' Robotic voice saved as "robot_voice.wav"\n');
            else
                warning(' Please record voice first (Option 1).');
            end

        case 3
            if voiceRecorded
                tinyVoice = Tiny_voice(x);
                sound(tinyVoice, fs);
                audiowrite('tiny_voice.wav', tinyVoice, fs);
                fprintf(' Tiny voice saved as "tiny_voice.wav"\n');
            else
                warning(' Please record voice first (Option 1).');
            end

        case 4
            if voiceRecorded
                heavyVoice = Heavy_voice(x);
                sound(heavyVoice, fs);
                audiowrite('heavy_voice.wav', heavyVoice, fs);
                fprintf(' Heavy voice saved as "heavy_voice.wav"\n');
            else
                warning(' Please record voice first (Option 1).');
            end

        case 5
            if voiceRecorded
                echoVoice = Echo_voice(x, fs);
                sound(echoVoice, fs);
                audiowrite('echo_voice.wav', echoVoice, fs);
                fprintf(' Echo voice saved as "echo_voice.wav"\n');
            else
                warning(' Please record voice first (Option 1).');
            end

        case 6
            fprintf(' Exiting program...\n');
            break;

        otherwise
            warning(' Invalid choice! Please select 1-6.');
    end
end
