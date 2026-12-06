lostScene = simpleGameEngine('Sprite/retro_pack.png', 16, 16, 5);

Board = [555,555,555,555,555,555,555,555,555,555,555,555,555,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,759,1,1023,1013,1019,1,983,988,984,983,1,759,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,1,1,1,1,1,1,1,1,1,1,1,1,555;
    555,555,555,555,555,555,555,555,555,555,555,555,555,555];

drawScene(lostScene, Board)
% Show the hint when the board redraws with the buttons.
testingHint = text(560.5, 855.5, 'if you are testing see what happens if you win ; )', ...
    'Color', 'w', 'FontSize', 12, 'HorizontalAlignment', 'center', 'Visible', 'off');
addlistener(lostScene.my_image, 'CData', 'PostSet', @(~, ~) set(testingHint, 'Visible', 'on'));

% Play the loss sound once.
[lossSound, lossSampleRate] = audioread('Sounds/Taco_Bell_Bong_Boosted_Extended.wav');
lossAudio = audioplayer(lossSound, lossSampleRate);
play(lossAudio);
