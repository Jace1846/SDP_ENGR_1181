

if answer ~= answers(card)
    coords = [5,9; 6,8; 7,7; 8,6; 8,5];
    origSprites = zeros(size(coords, 1), 1);

    for k = 1:size(coords, 1)
        origSprites(k) = Board(coords(k,1), coords(k,2));
    end

    for k = 1:size(coords, 1)
        Board(coords(k,1), coords(k,2)) = 383;
        drawScene(fightScene, Board);
        pause(0.1);
    end

    pause(0.1);

    for k = 1:size(coords, 1)
        Board(coords(k,1), coords(k,2)) = origSprites(k);
    end
    drawScene(fightScene, Board);
end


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