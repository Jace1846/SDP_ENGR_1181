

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

wonScene = simpleGameEngine('Sprite/retro_pack.png', 16,16,5);

Board = [555,555,555,555,555,555,555,555,555,555,555,555,555,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,820,1023,1013,1019,1,1,1021,1013,1012,820,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,555,555,555,555,555,555,555,555,555,555,555,555,555];

drawScene(wonScene, Board)
% Show the hint when the board redraws with the buttons.
testingHint = text(560.5, 855.5, 'if you are testing see what happens if you lose ; )', ...
    'Color', 'w', 'FontSize', 12, 'HorizontalAlignment', 'center', 'Visible', 'off');
addlistener(wonScene.my_image, 'CData', 'PostSet', @(~, ~) set(testingHint, 'Visible', 'on'));

% Play the victory sound once.
[winSound, winSampleRate] = audioread('Sounds/8bit_Happy_Victory.wav');
winAudio = audioplayer(winSound, winSampleRate);
play(winAudio);
