clc
clear

% lets go 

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

menuScene = simpleGameEngine('Sprite/retro_pack.png', 16,16,5);

Board = [1,1,1,1,1,1,1,1,1,1,1,1,1,1;
    1,1,1,1,1,1,1,1,1,1,1,1,1,1;
    1,1,1,1,1,1,1,1,1,1,1,1,1,1;
1,1,1,1,1,1,1,1,1,1,1,1,1,1;    
1,1,1,1,1,1,1,1,1,1,1,1,1,1;
1,1,1,1,1,1,1,1,1,1,1,1,1,1;    
1,1,1,1,1,1,1,1,1,1,1,1,1,1;    
1,1,1,1,1,1,1,1,1,1,1,1,1,1;
1,1,1,1,1,1,1,1,1,1,1,1,1,1;
1,1,1,1,1,1,1,1,1,1,1,1,1,1;
1,1,1,1,1,1,1,1,1,1,1,1,1,1;
1,1,1,1,1,1,1,1,1,1,1,1,1,1;
1,1,1,1,1,1,1,1,1,1,1,1,1,1;
1,1,1,1,1,1,1,1,1,1,1,1,1,1;];

prompts = {
    'Enter Question 1 Prompt: ', 'Enter Question 1 Answer: ', ...
    'Enter Question 2 Prompt: ', 'Enter Question 2 Answer: ', ...
    'Enter Question 3 Prompt: ', 'Enter Question 3 Answer: ', ...
    'Enter Question 4 Prompt: ', 'Enter Question 4 Answer: ', ...
    'Enter Question 5 Prompt: ', 'Enter Question 5 Answer: ', ...
    'Enter Question 6 Prompt: ', 'Enter Question 6 Answer: ', ...
    'Enter Question 7 Prompt: ', 'Enter Question 7 Answer: ', ...
    'Enter Question 8 Prompt: ', 'Enter Question 8 Answer: ', ...
    'Enter Question 9 Prompt: ', 'Enter Question 9 Answer: ', ...
    'Enter Question 10 Prompt: ', 'Enter Question 10 Answer: '
};

responses = cell(1, 20);

% Draw the scene FIRST so the welcome text and prompts show up inside the window
drawScene(menuScene, Board)
text(100, 300, 'Welcome to FLASH FIGHT!', 'Color', 'w', 'FontSize', 14);
text(100, 400, 'Enter your flashcard questions and answers below', 'Color', 'w', 'FontSize', 12);

% Text object on the scene that updates with each prompt
promptText = text(100, 520, '', 'Color', 'y', 'FontSize', 14);

% On-screen text box embedded directly in the game figure (press Enter to submit)
inputBox = uicontrol(menuScene.my_figure, ...
    'Style', 'edit', ...
    'Units', 'normalized', ...
    'Position', [0.15, 0.35, 0.70, 0.06], ...
    'FontSize', 12, ...
    'HorizontalAlignment', 'left', ...
    'Callback', @(src, ~) uiresume(menuScene.my_figure));

for i = 1:20
    set(promptText, 'String', prompts{i});
    set(inputBox, 'String', '');
    uicontrol(inputBox);             % Focus cursor inside the on-screen box
    uiwait(menuScene.my_figure);     % Pause until the user presses Enter
    responses{i} = get(inputBox, 'String');
end

% Remove the text box once all 20 entries are done
delete(inputBox);

% Map back to your original variables
quest1  = responses{1};  ans1  = responses{2};
quest2  = responses{3};  ans2  = responses{4};
quest3  = responses{5};  ans3  = responses{6};
quest4  = responses{7};  ans4  = responses{8};
quest5  = responses{9};  ans5  = responses{10};
quest6  = responses{11}; ans6  = responses{12};
quest7  = responses{13}; ans7  = responses{14};
quest8  = responses{15}; ans8  = responses{16};
quest9  = responses{17}; ans9  = responses{18};
quest10 = responses{19}; ans10 = responses{20};

%---------------Button for the battle to start do not touch!!!!!!

% Put the Start Battle sprite in row 3, column 12.
Board(3, 12) = correct_sprite;
drawScene(menuScene, Board)

text(780, 100, 'Start Battle', 'Color', 'w', 'FontSize', 16);
text(100, 300, 'Welcome to FLASH FIGHT!', 'Color', 'w', 'FontSize', 12);
text(100, 400, 'All flashcards entered! Click Start Battle.', 'Color', 'w', 'FontSize', 12);

startBattle = false;

% Keep asking for clicks until we click Start Battle.
while startBattle == false
    [row, col, button] = getMouseInput(menuScene);
    if button == 1
        if row == 3 && col == 12
            startBattle = true;
        end
    end
end