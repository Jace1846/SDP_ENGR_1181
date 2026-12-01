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









%---------------Button for the battle to start do not touch!!!!!!

% Put the Start Battle sprite in row 7, column 7.
Board(7, 7) = correct_sprite;
drawScene(menuScene, Board)
text(520, 440, 'Start Battle', 'Color', 'w', 'FontSize', 16, ...
    'HorizontalAlignment', 'center');

startBattle = false;

% Keep asking for clicks until the player clicks Start Battle.
try
    while startBattle == false
        [row, col, button] = getMouseInput(menuScene);
        if button == 1
            if row == 7 && col == 7
                startBattle = true;
            end
        end
    end
catch clickError
    % getMouseInput stops if the player closes the window.
    if ishandle(menuScene.my_figure)
        rethrow(clickError)
    end
end

% Close the menu before Main opens the battle.
if startBattle
    close(menuScene.my_figure)
end
