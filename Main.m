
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


Board(10, 4) = 702;
drawScene(activeScene, Board);
text(300, 650, 'Play Again', 'Color', 'w', 'FontSize', 16, 'HorizontalAlignment', 'center');


nextBattle = false;
while ~nextBattle
    [row, col, button] = getMouseInput(activeScene);
    if button == 1 && row == 10 && col == 4
        nextBattle = true;
    end
end

run Main.m

end
