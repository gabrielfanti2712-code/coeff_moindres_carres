%------------------------------------------------------------------------
%
% Programme de calcul des coefficients des harmoniques de prediction des
% marées a l'ile d'Yeu  - année de reference des marées 2012
% mars 2016 - TB Applications integrées - M. Batton-Hubert - Ph. Jaillon
%
%------------------------------------------------------------------------
% Le programme utilise deux fichiers externes
% - votre fichier des données issues du filtrage des relevés expérimentaux
% - le fichier des coefficients astronomiques pour l'année de réference
%------------------------------------------------------------------------

	clear all;
	global row_coef ;

%----------------------------------------------------------------------
	fileToRead = 'ye.txt';
%                     ^^^^^^ <- nom de votre fichier de données
%   Format: date \t hauteur \t température \t pression
%	    Par défaut la date est au format dd/mm/yyyy HH:MM:SS
%-----------------------------------------------------------------------

	% données d'entrée pour le calcul des 37 coefficients
	YE=importdata(fileToRead,'\t');
	[nc,cl]= size(YE.data);
	% recuperation de la hauteur d'eau
	H = YE.data(1:nc,1);

	% lecture des  coefficients 2012: w, f, (v0+v)
	data_col = importdata('coef.txt');
	% Format : NAME w f vo+u
	M_coeff =  data_col.data;
	[row_coef,dummy]=size(M_coeff);

	% assemblage des matrices de M(t) et H(t)
	%-----------------------------------------
	M=zeros(nc,75);

	omega_i = M_coeff(:,1); %vecteur de w
	f_i     = M_coeff(:,2); %vecteur de f
	v0_u    = M_coeff(:,3); %vecteur de v0+u

	% pour etre comparable avec excel, on fixe l'origine des temps au 1/1/1900
	% attention, pour excel, le 1/1/1900 vaut 1 !!!!
	t0 = datenum('01/01/1900 00:00:00','dd/mm/yyyy HH:MM:SS');
	% le temps est exprimé en heures, datenum est en jours
	t  = (datenum(YE.textdata,'dd/mm/yyyy HH:MM:SS') - t0 + 1)*24;

	for i=1:nc
		val = ((omega_i .* t(i)) + v0_u ) .* (pi / 180.);
		ai_t = f_i .* cos( val ) ;
		bi_t = f_i .* sin( val ) ;

	% la matrice M contient tous les termes pour l'identification des X
	% variables ( 2 fois le nombre d'harmoniques + 1)
		M(i,:) = [1,ai_t',bi_t'];
	end

	% résolution par la méthode des moindres carrés
	[tide, Z0] = coeff_moindres_carres(M, H);
	Z0, tide(1:4,:)
	csvwrite('ye_tide.csv',[[Z0,0];tide]);

