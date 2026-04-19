% résolution par la méthode des moindres carrés.
% le system MX=H ayant bien plus d'équations que d'inconnues
% on va chercher à minimiser l'erreur e = H-AX commise en résolvant
% le systeme (M'M)X = M'H

function [ res,Z0 ] = coeff_moindres_carres(M, H)
global row_coef ;

	X = linsolve(M'*M,M'*H);

	Z0=X(1);	
	x_i = X(2:(row_coef+1));% de 1 a 37)
	y_i = X(row_coef+2:size(X,1)); % les 37 dernières valeurs de X

	res = solve_Ai_gi(x_i,y_i);
end

