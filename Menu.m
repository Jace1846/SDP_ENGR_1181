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

%create prompts 1-20 for question UI on menu board

prompts = {
    'Enter Question 1 Prompt: ', 'Enter Question 1 Answer: ', 'Enter Question 2 Prompt: ', ...
    'Enter Question 2 Answer: ', 'Enter Question 3 Prompt: ', 'Enter Question 3 Answer: ', ...
    'Enter Question 4 Prompt: ', 'Enter Question 4 Answer: ', 'Enter Question 5 Prompt: ', ...
    'Enter Question 5 Answer: ', 'Enter Question 6 Prompt: ', 'Enter Question 6 Answer: ', ...
    'Enter Question 7 Prompt: ', 'Enter Question 7 Answer: ', 'Enter Question 8 Prompt: ', ...
    'Enter Question 8 Answer: ', 'Enter Question 9 Prompt: ', 'Enter Question 9 Answer: ', ...
    'Enter Question 10 Prompt: ', 'Enter Question 10 Answer: '
};
%responses will be answers to prompts, have location in this
responses = cell(1, 20);

%draw scene FIRST so welcome text and prompts show up inside window
drawScene(menuScene, Board)
text(100, 300, 'Welcome to FLASH FIGHT!', 'Color', 'w', 'FontSize', 14);
text(100, 400, 'Enter your flashcard questions and answers below', 'Color', 'w', 'FontSize', 12);

%textbox object in the scene that updates with each input
promptText = text(100, 520, '', 'Color', 'y', 'FontSize', 14);

entryText = text(100, 620, '', 'Color', 'w', 'FontSize', 14, ...
    'Interpreter', 'none');

% Go through the prompts one at a time.
for promptNumber = 1:numel(prompts)
    promptText.String = prompts{promptNumber};
    typedText = '';
    entryText.String = typedText;

    % Keep reading keys until the player presses Enter.
    while true
        [key, typedCharacter] = getKeyboardInput(menuScene);

        if strcmp(key, 'return')
            break
        elseif strcmp(key, 'backspace')
            if ~isempty(typedText)
                typedText(end) = []; % Remove the last character.
            end
        elseif ~isempty(typedCharacter) && ~any(isstrprop(typedCharacter, 'cntrl'))
            % Add typed text, including spaces and punctuation.
            typedText = [typedText typedCharacter];
        end

        entryText.String = typedText;
    end

    responses{promptNumber} = typedText;
end

delete(entryText);
delete(promptText);

%---------------Button for the battle to start do not touch!!!!!!

% put start battle text and sprite in row 7, column 7 so its out of way for
% input


Board(9, 7) = correct_sprite;
drawScene(menuScene, Board)

text(400, 550, 'Start Battle', 'Color', 'w', 'FontSize', 16);


startBattle = false;

% Keep asking for clicks until we click Start Battle.
while startBattle == false
    [row, col, button] = getMouseInput(menuScene);
    if button == 1
        if row == 9 && col == 7
            startBattle = true;
        end
    end
end