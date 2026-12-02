options obs=100; /* cap input rows for the captured run */

/* sample ratings.csv (columns as read by the script), sorted by user_id */
filename rcsv "ratings.csv";
data _null_;
	file rcsv;
	put "VAR1,user_id,movie,rating";
	array m{6} $20 _temporary_ ("toy+story_1995" "toy+story_2_1999" "heat_1995" "casino_1995" "fargo_1996" "jumanji_1995");
	n=0;
	do u=1 to 8;
		k=mod(u,4)+2;
		do j=1 to k;
			n+1;
			r=mod(u*j+j,5)+1;
			line=catx(",",n,u,quote(strip(m{mod(u+j,6)+1})),r);
			put line;
		end;
	end;
run;
