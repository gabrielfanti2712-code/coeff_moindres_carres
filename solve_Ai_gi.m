% solve system  Ai * cos(gi) = xi
%               Ai * sin(gi) = yi

function res = solve_Ai_gi( xi, yi)
	Ai= sqrt(xi .* xi + yi .* yi);
	gi = 90.-(atan2(xi,yi).*(180/pi));
	res = [Ai , gi];
end
