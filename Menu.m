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

%Seth did this. 
%create prompts 1-20 for question UI on menu board. Stores
%into a vector

prompts = {
    'Enter Question 1 Prompt: ', 'Enter Question 1 Answer: ', 'Enter Question 2 Prompt: ', ...
    'Enter Question 2 Answer: ', 'Enter Question 3 Prompt: ', 'Enter Question 3 Answer: ', ...
    'Enter Question 4 Prompt: ', 'Enter Question 4 Answer: ', 'Enter Question 5 Prompt: ', ...
    'Enter Question 5 Answer: ', 'Enter Question 6 Prompt: ', 'Enter Question 6 Answer: ', ...
    'Enter Question 7 Prompt: ', 'Enter Question 7 Answer: ', 'Enter Question 8 Prompt: ', ...
    'Enter Question 8 Answer: ', 'Enter Question 9 Prompt: ', 'Enter Question 9 Answer: ', ...
    'Enter Question 10 Prompt: ', 'Enter Question 10 Answer: '
};

% Ask how many flashcards to use and save two responses for each one.
questionCount = input('How many questions? Enter a whole number from 1 to 10: ');
responses = cell(1, 2 * questionCount);

%draw scene FIRST so welcome text and prompts show up on window
drawScene(menuScene, Board)
text(100, 300, 'Welcome to FLASH FIGHT!', 'Color', 'w', 'FontSize', 14);
text(100, 400, 'Enter your flashcard questions and answers below', 'Color', 'w', 'FontSize', 12);

% Show and gather info for one prompt at a time
for promptNumber = 1:2 * questionCount
    promptText = text(100, 520, prompts{promptNumber}, 'Color', 'y', 'FontSize', 14); %create prompt display
    typedText = ''; %create empty spot for input
    entryText = text(100, 620, typedText, 'Color', 'w', 'FontSize', 14, ...
        'Interpreter', 'none');
    %interpreter, none makes it so inputs for ^ or _ don't have impact on
    %code
    done = false;

    %read key entries until the player presses enter or backspace.
    while done == false
        [key, typedCharacter] = getKeyboardInput(menuScene);

        if key == "return"
            done = true;
        elseif key == "backspace"
            numberOfCharacters = length(typedText); %define that #of characters 
            %the length of the prompt typed
            if numberOfCharacters > 0
                typedText = typedText(1:numberOfCharacters - 1); %backspace function. %ofChrtrs msut be more than 0
            end
        else
            typedText = [typedText typedCharacter]; %redefine answer and input
        end

        %refreshes scene with input displayed for each keystroke
        delete(entryText)
        entryText = text(100, 620, typedText, 'Color', 'w', 'FontSize', 14, ...
            'Interpreter', 'none');
    end

    %save the entry
    responses{promptNumber} = typedText;
    delete(promptText)
    delete(entryText)
end

% Jason did this part.
% put start battle text and sprite in row 9, column 7 so its centered once
% prompt box is cleared
%button for battle start
Board(9, 7) = 702;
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

