
% Jason Did this. Stores every response and question into separate vectors.
% based on their position in the original vector.

questions = string(responses(1:2:end)); 
answers = string(responses(2:2:end));

% Seth Did this. Drawing the layout
blank_sprite   = 1;
wall_sprite    = 555;
player_sprite  = 243;
goal_sprite    = 831;
answer_tile    = 856;
A_sprite       = 980;
B_sprite       = 981;
C_sprite       = 982;
correct_sprite = 978;
wrong_sprite   = 590;
full_heart = 731;
half_heart = 730;
zero_heart = 729;

fightScene = menuScene;

Board = [555, 555,555,555,555,555,555,555,555,555,555,555,555,555;
    555,417,731,731,731,417,417,417,417,731,731,731,417,555;
    555,417,417,417,417,417,417,417,417,417,417,417,417,555;
    555,417,433,1,1,1,1,1,1,1,1,435,417,555;
    555,433,1,1,1,1,1,1,1,282,282,1,435,555;
    555,1,1,1,1,1,1,1,1,282,282,1,1,555;
    555,1,1,1,1,1,1,1,1,372,372,1,1,555;
    555,1,1,314,1,1,1,1,372,372,372,372,1,555;
    555,34,372,372,1,1,1,372,372,372,372,372,34,555;
    555,372,372,372,372,372,372,372,372,372,372,372,372,555;
    555,555,555,555,555,555,555,555,555,555,555,555,555,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,555,555,555,555,555,555,555,555,555,555,555,555,555];
Board(12:13, 9:12) = 1;
drawScene(fightScene, Board)

playerHealth = 3; %defining starting health for player and enemy
enemyHealth = 3;



%----fight logic------

%Jason did this. Marks the card in the loop and creates a condition counter
% Play background music while the player answers questions.

[music, sampleRate] = audioread('Sounds/newbattle.wav');
battleMusic = audioplayer(music, sampleRate);
play(battleMusic);

[enemyAttackSound, enemyAttackRate] = audioread('Sounds/Rapid_Plasma_Burst.wav');
enemyAttackAudio = audioplayer(enemyAttackSound, enemyAttackRate);

[playerAttackSound, playerAttackRate] = audioread('Sounds/frying-pan-smack.wav');
playerAttackAudio = audioplayer(playerAttackSound, playerAttackRate);

card = 1;
while card <= questionCount
    questionText = text(560.5, 920.5, questions(card), 'HorizontalAlignment', 'center', 'Color', 'w', 'FontSize', 14);
    answerText = text(560.5, 1000.5, '', 'HorizontalAlignment', 'center', 'Color', 'y', 'FontSize', 14, 'Interpreter', 'none');
    answer = '';
    done = false;

    % Jason Did this. Read keys until the player presses Enter.
    while done == false
        [key, typedCharacter] = getKeyboardInput(fightScene);

        if key == "return"
            done = true;
        elseif key == "backspace"
            numberOfCharacters = length(answer);
            if numberOfCharacters > 0
                answer = answer(1:numberOfCharacters - 1);
            end
        else
            answer = [answer typedCharacter];
        end

        answerText.String = answer;
    end

    % Jason did this. Shows the result in green or red.
    if answer == answers(card)
        resultText = text(560.5, 280.5, 'You are right!', 'HorizontalAlignment', 'center', 'Color', 'g', 'FontSize', 14);
        
    else
        resultText = text(560.5, 280.5, "Correct answer: " + answers(card), 'HorizontalAlignment', 'center', ...
            'Color', 'r', 'FontSize', 14);
    end

    %Seth did this. Player health math and logic
    if answer ~= answers(card)
        playerHealth = (playerHealth - (3/questionCount));
        if playerHealth >= 2.51 && playerHealth <= 3
            Board(2,3) = 731;
            Board(2,4) = 731;
            Board(2,5) = 731;
        elseif playerHealth >= 2.01 && playerHealth < 2.51
            Board(2,3) = 731;
            Board(2,4) = 731;
            Board(2,5) = 730;
        elseif playerHealth >= 1.51 && playerHealth < 2.01
            Board(2,3) = 731;
            Board(2,4) = 731;
            Board(2,5) = 729;
        elseif playerHealth >= 1.01 && playerHealth < 1.51
            Board(2,3) = 731;
            Board(2,4) = 730;
            Board(2,5) = 729;
        elseif playerHealth >= 0.51 && playerHealth < 1.01
            Board(2,3) = 731;
            Board(2,4) = 729;
            Board(2,5) = 729;
        elseif playerHealth >= 0.01 && playerHealth < 0.51
            Board(2,3) = 730;
            Board(2,4) = 729;
            Board(2,5) = 729;
        elseif playerHealth <= 0
            Board(2,3) = 729;
            Board(2,4) = 729;
            Board(2,5) = 729;
        end
        pause(1.0);
    end
    if answer ~= answers(card)
        coords = [5,9; 6,8; 7,7; 8,6; 8,5];
        origSprites = zeros(size(coords, 1), 1);

        for k = 1:size(coords, 1)
            origSprites(k) = Board(coords(k,1), coords(k,2));
        end

        play(enemyAttackAudio);
        for k = 1:size(coords, 1)
            Board(coords(k,1), coords(k,2)) = 383;
            drawScene(fightScene, Board);
            pause(0.1);
        end

        pause(0.1);

        for k = 1:size(coords, 1)
            Board(coords(k,1), coords(k,2)) = origSprites(k);
        end
        drawScene(fightScene, Board);
    end
        if answer == answers(card)
            % Move the player up and to the right toward the enemy.
            Board(8,4) = 1;
            Board(7,5) = 314;
            drawScene(fightScene, Board)
            pause(0.12);

            Board(7,5) = 1;
            Board(6,7) = 314;
            drawScene(fightScene, Board)
            pause(0.12);

            Board(6,7) = 1;
            Board(6,9) = 314;
            drawScene(fightScene, Board)
            play(playerAttackAudio);
            pause(0.2);

            % Put the player back before drawing the updated hearts.
            Board(6,9) = 1;
            Board(8,4) = 314;

            enemyHealth = (enemyHealth - (3/questionCount));
            if enemyHealth >= 2.51 && enemyHealth <= 3
                Board(2,10) = 731;
                Board(2,11) = 731;
                Board(2,12) = 731;
            elseif enemyHealth >= 2.01 && enemyHealth < 2.51
                Board(2,10) = 731;
                Board(2,11) = 731;
                Board(2,12) = 730;
            elseif enemyHealth >= 1.51 && enemyHealth < 2.01
                Board(2,10) = 731;
                Board(2,11) = 731;
                Board(2,12) = 729;
            elseif enemyHealth >= 1.01 && enemyHealth < 1.51
                Board(2,10) = 731;
                Board(2,11) = 730;
                Board(2,12) = 729;
            elseif enemyHealth >= 0.51 && enemyHealth < 1.01
                Board(2,10) = 731;
                Board(2,11) = 729;
                Board(2,12) = 729;
            elseif enemyHealth > 0.01 && enemyHealth < 0.51
                Board(2,10) = 730;
                Board(2,11) = 729;
                Board(2,12) = 729;
            elseif enemyHealth <= 0.01
                Board(2,10) = 729;
                Board(2,11) = 729;
                Board(2,12) = 729;
            end
            drawScene(fightScene, Board)
        end
        drawScene(fightScene, Board)
    pause(0.5);

    % Jason did this Erase visible card's text before drawing the next card.
    if card < questionCount
        delete(questionText)
        delete(answerText)
        delete(resultText)
    end

    card = card + 1;

    
end

stop(enemyAttackAudio);
stop(playerAttackAudio);
stop(battleMusic);
