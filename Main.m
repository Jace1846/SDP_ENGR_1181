clc
clear


Menu
BattleScreen

%Jason made this
%compares health of characters when questions end, chooses end screen
%accordingly

while true

if playerHealth > enemyHealth
    youWin
    activeScene = wonScene;
else
    YouLost
    activeScene = lostScene;
end

pause(3)

Board(10, 4) = 702;
Board(10,10) = 702;
drawScene(activeScene, Board);
text(300, 650, 'Play Again', 'Color', 'w', 'FontSize', 16, 'HorizontalAlignment', 'center');
text(750, 650, 'Quit', 'Color', 'w', 'FontSize', 16, 'HorizontalAlignment', 'center');


nextBattle = false;
quit = false;

while ~nextBattle && ~quit
    [row, col, button] = getMouseInput(activeScene);
    if button == 1 && row == 10 && col == 4
        nextBattle = true;
    elseif button == 1 && row == 10 && col == 10
        quit = true;
    end
    if quit == true
        close all;
        return
    end
end

run Main.m

end
