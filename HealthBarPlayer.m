%Hey folks 
%beer beer beer
%Hey folks 

%this function runs the players health, then displays the appropriate # of
%hearts in the scene. 

playerHealth = 3;
answer = 1;
correctAnswer = 2;

function playerHealthupdate = playerHealthBar(playerHealth)

if answer ~= correctAnswer
    playerHealth = playerHealth - (3/10);
    if playerHealth >= 8.75 && playerHealth <= 9
        %sprite disp will show 9 hearts
    elseif playerHealth >= 8.25 && playerHealth < 8.75
        %sprite disp will show 8.5 hearts
    elseif playerHealth >= 7.75 && playerHealth < 8.25
        %sprite disp will show 8 hearts
    elseif playerHealth >= 7.25 && playerHealth < 7.75
        %sprite disp will show 7.5 hearts
    elseif playerHealth >= 6.75 && playerHealth < 7.25
        %sprite disp will show 7 hearts
    elseif playerHealth >= 6.25 && playerHealth < 6.75
        %sprite disp will show 6.5 hearts
    elseif playerHealth >= 5.75 && playerHealth < 6.25
        %sprite disp will show 6 hearts
    elseif playerHealth >= 5.25 && playerHealth < 5.75
        %sprite disp will show 5.5 hearts
    elseif playerHealth >= 4.75 && playerHealth < 5.25
        %sprite disp will show 5 hearts
    elseif playerHealth >= 4.25 && playerHealth < 4.75
        %sprite disp will show 4.5 hearts
    elseif playerHealth >= 3.75 && playerHealth < 4.25
        %sprite disp will show 4 hearts
    elseif playerHealth >= 3.25 && playerHealth < 3.75
        %sprite disp will show 3.5 hearts
    elseif playerHealth >= 2.75 && playerHealth < 3.25
        %sprite disp will show 3 hearts
    elseif playerHealth >= 2.25 && playerHealth < 2.75
        %sprite disp will show 2.5 hearts
    elseif playerHealth >= 1.75 && playerHealth < 2.25
        %sprite disp will show 2 hearts
    elseif playerHealth >= 1.25 && playerHealth < 1.75
        %sprite disp will show 1.5 hearts
    elseif playerHealth >= 0.75 && playerHealth < 1.25
        %sprite disp will show 1 hearts
    elseif playerHealth > 0 && playerHealth < 0.75
        %sprite disp will show .5 hearts
    else
        %sprite disp will show 0 hearts
    end
    if playerHealth <= 0 
        gameOver
    end
end

end

disp(playerHealthupdate)