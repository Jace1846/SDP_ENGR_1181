questions = string(responses(1:2:end));
answers = string(responses(2:2:end));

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

fightScene = simpleGameEngine('Sprite/retro_pack.png', 16,16,5);

Board = [555, 555,555,555,555,555,555,555,555,555,555,555,555,555;
    555,417,731,731,731,417,417,417,417,731,731,731,417,555;
    555,417,417,417,417,417,417,417,417,417,417,417,417,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,282,282,1,1,555;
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

playerHealth=3;

%----fight logic------

card = 1;
while card <= 10
    questionText = text(560.5, 920.5, questions(card), 'HorizontalAlignment', 'center', 'Color', 'w', 'FontSize', 14);
    answerText = text(560.5, 1000.5, '', 'HorizontalAlignment', 'center', 'Color', 'y', 'FontSize', 14);
    answer = '';
    done = false;

    % Read keys until the player presses Enter.
    while done == false
        key = getKeyboardInput(fightScene);

        if key == "return"
            done = true;
        elseif length(key) == 1
            answer = [answer key];

            % Erase the old answer text and draw it again with the new letter.
            delete(answerText)
            answerText = text(560.5, 1000.5, answer, 'HorizontalAlignment', 'center', 'Color', 'y', 'FontSize', 14);
        end
    end

    % Show the result in green or red.
    if answer == answers(card)
        resultText = text(560.5, 280.5, 'You are right!', 'HorizontalAlignment', 'center', 'Color', 'g', 'FontSize', 14);
        
    else
        resultText = text(560.5, 280.5, "Correct answer: " + answers(card), 'HorizontalAlignment', 'center', ...
            'Color', 'r', 'FontSize', 14);
    end

    if answer ~= answers(card)
        playerHealth = playerHealth - 0.3;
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
        drawScene(fightScene, Board)
    end
    pause(2)
    % Erase this card's text before drawing the next card.
    if card < 10
        delete(questionText)
        delete(answerText)
        delete(resultText)
    end

    card = card + 1;

    
end


