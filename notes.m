%finally got the menu to commit. starting work now, 8:40pm 11/30

%so I've made a blank board, but I need to do more research tomorrow to be
%able to add text and buttons. As well, I am searching for health bar
%sprites but the searching seems bleak. I have at least one working theory
%on how to make it work, which shouldn't be too complicated. I should be
%able to get everything done tomorrow with little resistance. 

%fix menu - DONE!
%health sprite - DONE!
%player sprite anims
%enemy sprite anims
%input healthbar - DONE!
%win and lose screens - DONE!
%sprite replacements - DONE!




if answer == answers(card)
    enemyHealth = enemyHealth - 0.3;
    if enemyHealth >= 2.51 && enemyHealth <= 3
        Board(2,10) = 731;
        Board(2,11) = 731;
        Board(2,12) = 731;
    elseif enemyHealth >= 2.01 && enemyHealth < 2.51
        Board(2,10) = 731;
        Board(2,11) = 731;
        Board(2,12) = 730;
    elseif enemyHealth >= 1.51 && enemyHealth < 2.01
        Board(2,10) = 731;
        Board(2,11) = 731;
        Board(2,12) = 729;
    elseif enemyHealth >= 1.01 && enemyHealth < 1.51
        Board(2,10) = 731;
        Board(2,11) = 730;
        Board(2,12) = 729;
    elseif enemyHealth >= 0.51 && enemyHealth < 1.01
        Board(2,10) = 731;
        Board(2,11) = 729;
        Board(2,12) = 729;
    elseif enemyHealth >= 0.01 && enemyHealth < 0.51
        Board(2,10) = 730;
        Board(2,11) = 729;
        Board(2,12) = 729;
    elseif enemyHealth <= 0
        Board(2,10) = 729;
        Board(2,11) = 729;
        Board(2,12) = 729;
    end
    drawScene(fightScene, Board)
end