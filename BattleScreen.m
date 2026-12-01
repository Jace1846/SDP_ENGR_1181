function BattleScreen(questions, answers)
% Use these sample cards until the menu sends its own cards.
if nargin == 0
    questions = ["7 x 8?", "6 x 4?", "9 + 5?", "15 - 8?", "12 / 3?", ...
                 "3 x 5?", "21 / 7?", "18 - 7?", "8 + 9?", "4 x 9?"];
    answers = ["56", "24", "14", "7", "4", "15", "3", "11", "17", "36"];
end

% The battle needs ten questions and ten answers.
if length(questions) ~= 10 || length(answers) ~= 10
    error('Enter 10 questions and 10 answers.')
end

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

% The first question goes with the first answer, and so on.
% These three lines of text change for each card.
questionText = text(650, 920, '', 'Color', 'w', 'FontSize', 14);
answerText = text(650, 1000, '', 'Color', 'y', 'FontSize', 14);
resultText = text(110, 760, '', 'Color', 'w', 'FontSize', 14);

for card = 1:10
    questionText.String = questions(card);
    answerText.String = '';
    resultText.String = '';
    answer = '';
    done = false;

    % Read one key at a time, just like the first one-card version.
    while done == false
        key = getKeyboardInput(fightScene);

        if key == "return"
            done = true;
        elseif length(key) == 1
            answer = [answer key];
        end

        answerText.String = answer;
    end

    % Check the answer before showing the next card.
    if answer == answers(card)
        resultText.String = 'You are right!';
        resultText.Color = 'g';
    else
        resultText.String = "Correct answer: " + answers(card);
        resultText.Color = 'r';
    end
    pause(2)
end
end
