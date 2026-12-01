% The first answer goes with the first question, and so on.
questions = ["7 x 8?", "6 x 4?", "9 + 5?", "15 - 8?", "12 / 3?", ...
             "3 x 5?", "21 / 7?", "18 - 7?", "8 + 9?", "4 x 9?"];
answers = ["56", "24", "14", "7", "4", "15", "3", "11", "17", "36"];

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

fightScene = simpleGameEngine('Sprite/retro_pack.png', 16,16,5);

Board = [555, 555,555,555,555,555,555,555,555,555,555,555,555,555;
    555,980,980,980,1,1,590,590,1,1,981,981,981,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,831,831,1,1,555;
    555,1,1,1,1,1,1,1,1,831,831,1,1,555;
    555,1,1,1,1,1,1,1,1,831,831,1,1,555;
    555,1,1,1,1,1,1,1,1,831,831,1,1,555;
    555,1,1,1,1,1,1,1,1,831,831,1,1,555;
    555,1,1,243,243,1,1,1,1,1,1,1,1,555;
    555,1,1,243,243,1,1,1,1,1,1,1,1,555;
    555,1,1,243,243,1,1,982,982,982,982,982,982,555;
    555,1,1,243,243,1,1,982,856,856,856,856,982,555;
    555,1,1,243,243,1,1,982,856,856,856,856,982,555;
    555,555,555,555,555,555,555,555,555,555,555,555,555,555];





Board(12:13, 9:12) = 1;
drawScene(fightScene, Board)


%----fight logic------

card = 1;
while card <= 10
    questionText = text(650, 920, questions(card), 'Color', 'w', 'FontSize', 14);
    answerText = text(650, 1000, '', 'Color', 'y', 'FontSize', 14);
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
            answerText = text(650, 1000, answer, 'Color', 'y', 'FontSize', 14);
        end
    end

    % Show the result in green or red.
    if answer == answers(card)
        resultText = text(110, 760, 'You are right!', 'Color', 'g', 'FontSize', 14);
    else
        resultText = text(110, 760, "Correct answer: " + answers(card), ...
            'Color', 'r', 'FontSize', 14);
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
