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

startRow = 7;
startCol = 7;
Board(startRow, startCol) = correct_sprite;
drawScene(menuScene, Board)








menuFigure = menuScene.my_figure;
tileSize = menuScene.sprite_width * menuScene.zoom;
text((startCol - 0.5) * tileSize, (startRow - 1.5) * tileSize, ...
    'Start Battle', 'HorizontalAlignment', 'center', 'Color', 'w', 'FontSize', 16);

startBattle = false;
while isgraphics(menuFigure, 'figure') && ~startBattle
    try
        [row, col, button] = getMouseInput(menuScene);
    catch mouseError
        % Closing the figure interrupts getMouseInput.
        if isgraphics(menuFigure, 'figure')
            rethrow(mouseError)
        end
        break
    end

    startBattle = isequal(button, 1) && ...
        isequal(row, startRow) && isequal(col, startCol);
end

if startBattle
    close(menuFigure)
end
