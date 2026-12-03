%Hey folks 
%beer beer beer
%Hey folks 

%this function runs the players health, then displays the appropriate # of
%hearts in the scene. 

playerHealth = 3;
answer = 1;
correctAnswer = 2;



if answer ~= correctAnswer
    playerHealth = playerHealth - (3/10);
    if playerHealth >= 2.51 && playerHealth <= 3
        fightScene(2,3) = 731;
        fightScene(2,4) = 731;
        fightScene(2,5) = 731;
    elseif playerHealth >= 2.01 && playerHealth < 2.51
        fightScene(2,3) = 731;
        fightScene(2,4) = 731;
        fightScene(2,5) = 730;
    elseif playerHealth >= 1.51 && playerHealth < 2.01
        fightScene(2,3) = 731;
        fightScene(2,4) = 731;
        fightScene(2,5) = 729;
    elseif playerHealth >= 1.01 && playerHealth < 1.51
        fightScene(2,3) = 731;
        fightScene(2,4) = 730;
        fightScene(2,5) = 729;
    elseif playerHealth >= 0.51 && playerHealth < 1.01
        fightScene(2,3) = 731;
        fightScene(2,4) = 729;
        fightScene(2,5) = 729;
    elseif playerHealth >= 0.01 && playerHealth < 0.51
        fightScene(2,3) = 730;
        fightScene(2,4) = 729;
        fightScene(2,5) = 729;
    elseif playerHealth <= 0
        fightScene(2,3) = 729;
        fightScene(2,4) = 729;
        fightScene(2,5) = 729;
    end
    if playerHealth <= 0 
        gameOver
    end
end



