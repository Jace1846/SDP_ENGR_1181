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

Board = [555,555,555,555,555,555,555,555,555,555,555,555,555,555;
    555,417,433,1,1,1,1,1,1,1,1,435,417,555;
    555,433,1,1,1,1,1,1,1,1,1,1,435,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,555,555,555,555,555,555,555,555,555,555,555,555,555];

%Seth did this. 
% Ask for the question count, then each question and answer.

prompts = {
    'How many questions (1-10)?', ...
    'Enter Question 1 Prompt: ', 'Enter Question 1 Answer: ', 'Enter Question 2 Prompt: ', ...
    'Enter Question 2 Answer: ', 'Enter Question 3 Prompt: ', 'Enter Question 3 Answer: ', ...
    'Enter Question 4 Prompt: ', 'Enter Question 4 Answer: ', 'Enter Question 5 Prompt: ', ...
    'Enter Question 5 Answer: ', 'Enter Question 6 Prompt: ', 'Enter Question 6 Answer: ', ...
    'Enter Question 7 Prompt: ', 'Enter Question 7 Answer: ', 'Enter Question 8 Prompt: ', ...
    'Enter Question 8 Answer: ', 'Enter Question 9 Prompt: ', 'Enter Question 9 Answer: ', ...
    'Enter Question 10 Prompt: ', 'Enter Question 10 Answer: '
};

% The first prompt asks for the number of questions.
questionChoices = ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10"];
questionCount = 0;
promptNumber = 1;

%draw scene FIRST so welcome text and prompts show up on window
drawScene(menuScene, Board)

% Play 8-Bit Curious Theme by emanresU during the menu.
[menuTrack, menuSampleRate] = audioread('Sounds/curious_theme.wav');
menuMusic = audioplayer(menuTrack, menuSampleRate);
play(menuMusic);

welcomeText = text(560.5, 300, 'Welcome to FLASH FIGHT!', 'HorizontalAlignment', 'center', 'Color', 'w', 'FontSize', 14);
instructionsText = text(560.5, 400, 'Type your response and press Enter', 'HorizontalAlignment', 'center', 'Color', 'w', 'FontSize', 12);

% Show and gather info for one prompt at a time
while promptNumber <= 1 + 2 * questionCount
    promptText = text(560.5, 520, prompts{promptNumber}, 'HorizontalAlignment', 'center', 'Color', 'y', 'FontSize', 14);
    typedText = ''; %create empty spot for input
    entryText = text(560.5, 600, typedText, 'HorizontalAlignment', 'center', 'Color', 'w', 'FontSize', 14, ...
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
        entryText = text(560.5, 600, typedText, 'HorizontalAlignment', 'center', 'Color', 'w', 'FontSize', 14, ...
            'Interpreter', 'none');
    end

    if promptNumber == 1
        % Match the typed number to one of the ten choices.
        for number = 1:10
            if typedText == questionChoices(number)
                questionCount = number;
                responses = cell(1, 2 * questionCount);
                promptNumber = 2;
                break
            end
        end
    else
        % The first prompt was the count, so responses start one slot later.
        responses{promptNumber - 1} = typedText;
        promptNumber = promptNumber + 1;
    end
    delete(promptText)
    delete(entryText)
end

% Jason did this part.
% put start battle text and sprite in row 9, column 7 so its centered once
% prompt box is cleared
%button for battle start
Board(9, 7) = 702;
drawScene(menuScene, Board)

startText = text(520.5, 600, 'Start Battle', 'HorizontalAlignment', 'center', 'Color', 'w', 'FontSize', 16);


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

stop(menuMusic);

% Remove the menu labels before the battle starts.
delete(welcomeText)
delete(instructionsText)
delete(startText)
