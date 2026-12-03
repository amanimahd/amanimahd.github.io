% Exemple pédagogique assisté par IA — image synthétique.
% MATLAB : seuillage sans fichier externe.
image = uint8([20 50 90; 100 150 200; 30 180 255]);
binaire = image > 100;
subplot(1,2,1); imagesc(image); axis image; title('Image initiale');
subplot(1,2,2); imagesc(binaire); axis image; title('Seuillage');
colormap(gray);
