clc
clear

Menu
BattleScreen

close(fightScene.my_figure)
if playerHealth > enemyHealth
    YouWin
else
    YouLost
end
