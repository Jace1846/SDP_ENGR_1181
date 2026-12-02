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


prompt1 = ("Enter Question 1 Prompt: ");
prompt2 = ("Enter Question 1 Answer: ");
prompt3 = ("Enter Question 2 Prompt: ");
prompt4 = ("Enter Question 2 Answer: ");
prompt5 = ("Enter Question 3 Prompt: ");
prompt6 = ("Enter Question 3 Answer: ");
prompt7 = ("Enter Question 4 Prompt: ");
prompt8 = ("Enter Question 4 Answer: ");
prompt9 = ("Enter Question 5 Prompt: ");
prompt10 = ("Enter Question 5 Answer: ");
prompt11 = ("Enter Question 6 Prompt: ");
prompt12 = ("Enter Question 6 Answer: ");
prompt13 = ("Enter Question 7 Prompt: ");
prompt14 = ("Enter Question 7 Answer: ");
prompt15 = ("Enter Question 8 Prompt: ");
prompt16 = ("Enter Question 8 Answer: ");
prompt17 = ("Enter Question 9 Prompt: ");
prompt18 = ("Enter Question 9 Answer: ");
prompt19 = ("Enter Question 10 Prompt: ");
prompt20 = ("Enter Question 10 Answer: ");
quest1 = input(prompt1, 's');
ans1 = input(prompt2, 's');
quest2 = input(prompt3, 's');
ans2 = input(prompt4, 's');
quest3 = input(prompt5, 's');
ans3 = input(prompt6, 's');
quest4 = input(prompt7, 's');
ans4 = input(prompt8, 's');
quest5 = input(prompt9, 's');
ans5 = input(prompt10, 's');
quest6 = input(prompt11, 's');
ans6 = input(prompt12, 's');
quest7 = input(prompt13, 's');
ans7 = input(prompt14, 's');
quest8 = input(prompt15, 's');
ans8 = input(prompt16, 's');
quest9 = input(prompt17, 's');
ans9 = input(prompt18, 's');
quest10 = input(prompt19, 's');
ans10 = input(prompt20, 's');




%---------------Button for the battle to start do not touch!!!!!!

% Put the Start Battle sprite in row 3, column 12.
Board(3, 12) = correct_sprite;
drawScene(menuScene, Board)

text(780, 100, 'Start Battle', 'Color', 'w', 'FontSize', 16);
text(100, 300, 'Welcome to FLASH FIGHT!', 'Color', 'w', 'FontSize', 12);
text(100, 400, 'Enter your flashcard questions and answers below', 'Color', 'w', 'FontSize', 12);

startBattle = false;

% Keep asking for clicks we click Start Battle.
while startBattle == false
    [row, col, button] = getMouseInput(menuScene);
    if button == 1
        if row == 3 && col == 12
            startBattle = true;
        end
    end
end

