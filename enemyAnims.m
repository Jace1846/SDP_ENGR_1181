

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