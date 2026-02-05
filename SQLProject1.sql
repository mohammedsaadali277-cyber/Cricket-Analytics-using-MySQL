--  Cricket Analytics using MySQL – T20 World Cup 2024 Match Insights


-- 1. Display all match details.

SELECT * FROM t20wc;


-- 2. List all unique venues.

SELECT DISTINCT VENUE FROM t20wc
GROUP BY VENUE;


-- 3. Count total no.of matches.

SELECT COUNT(`Match No.`) AS `No.of Matches` FROM t20wc;


-- 4. Find total matches won by each team. 

SELECT Winners, 
       COUNT(*) AS Total_wins
FROM t20wc
GROUP BY Winners
ORDER BY Total_wins DESC;


-- 5. Find matches where toss winners also won the match. 

SELECT `Match No.`, Date, `1st Team`, `2nd Team`, `Toss Winning`, Winners FROM t20wc
WHERE `Toss Winning` = Winners;


-- 6. List top 5 highest first innings score.

SELECT `First Innings Score` FROM t20wc
ORDER BY `First Innings Score` DESC
LIMIT 5;


-- 7. Count matches by stage. (Group, Semi, Final)

SELECT Stage, COUNT(*) AS MATCHES_PLAYED FROM t20wc
GROUP BY Stage
ORDER BY MATCHES_PLAYED DESC;


-- 8. Find average winning margin. 

SELECT AVG(`Winning Margin`) AS AVERAGE_WINNING_MARGIN FROM t20wc;


-- 9. List all matches with player of the match. 

SELECT `Player Of The Match` FROM t20wc;


-- 10. Show top scorers and their highest scores.

SELECT `Top Scorer`, `Highest Score` FROM t20wc
ORDER BY `Highest Score` DESC
limit 10;


-- 11. Count the matches abandoned due to rain. 

SELECT * FROM t20wc
WHERE Method = 'DLS';