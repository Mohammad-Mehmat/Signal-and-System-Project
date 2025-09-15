function x = Record_voice()
    recObj = audiorecorder(fs, 16, 1);  
    fprintf('\n🎙️ Speak clearly for %d seconds...\n', duration);
    pause(1); fprintf('Recording in: 3... '); pause(1);
    fprintf('2... '); pause(1); fprintf('1...\n Recording now!\n');
    
    recordblocking(recObj, duration);
    
    x = getaudiodata(recObj);
    x = x(:); 
    fprintf(' Recording complete! %d samples captured.\n', length(x));
end
