1. Total Colleges : SELECT COUNT(DISTINCT COLLEGE_NAME) AS TOTAL_COLLEGES
                    FROM MCA_CAP;


2. Average Cutoff : SELECT ROUND(AVG(CUTOFF_PERCENTILE),2) AS AVG_CUTOFF
                    FROM MCA_CAP;


3. Top 5 Colleges : SELECT COLLEGE_NAME,ROUND(AVG(CUTOFF_PERCENTILE),2) AS AVG_CUTOFF
                    FROM MCA_CAP
                    GROUP BY COLLEGE_NAME
                    ORDER BY AVG_CUTOFF DESC
                    FETCH FIRST 5 ROWS ONLY;


4. Cheapest Colleges : SELECT COLLEGE_NAME, MIN(ANNUAL_FEES) AS FEES
                       FROM MCA_CAP
                       GROUP BY COLLEGE_NAME
                       ORDER BY FEES;


5. Highest Fees Colleges : SELECT COLLEGE_NAME, MAX(ANNUAL_FEES) AS FEES
                           FROM MCA_CAP
                           GROUP BY COLLEGE_NAME
                           ORDER BY FEES DESC;


6. City Wise Colleges : SELECT CITY, COUNT(DISTINCT COLLEGE_NAME) AS TOTAL_COLLEGES
                        FROM MCA_CAP
                        GROUP BY CITY;


7. OBC Colleges Under 80 Percentile : SELECT COLLEGE_NAME, CUTOFF_PERCENTILE
                                      FROM MCA_CAP
                                      WHERE CATEGORY='OBC'
                                      AND CUTOFF_PERCENTILE <=80
                                      ORDER BY CUTOFF_PERCENTILE DESC;


8. Tier Wise Distribution : SELECT COLLEGE_TIER, COUNT(*) AS TOTAL
                            FROM MCA_CAP
                            GROUP BY COLLEGE_TIER;


9. Fee Category Distribution : SELECT FEES_CATEGORY, COUNT(*) AS TOTAL
                               FROM MCA_CAP
                               GROUP BY FEES_CATEGORY;


10. Admission Chance Distribution : SELECT ADMISSION_CHANCE, COUNT(*) AS TOTAL
                                    FROM MCA_CAP
                                    GROUP BY ADMISSION_CHANCE;


11. Seat Analysis : SELECT COLLEGE_NAME, SUM(SEATS) AS TOTAL_SEATS
                    FROM MCA_CAP
                    GROUP BY COLLEGE_NAME
                    ORDER BY TOTAL_SEATS DESC;


12. Best Overall Colleges : SELECT COLLEGE_NAME, ROUND(AVG(COLLEGE_SCORE),2) AS SCORE
                            FROM MCA_CAP
                            GROUP BY COLLEGE_NAME
                            ORDER BY SCORE DESC;\


13. Using Window Functions : SELECL COLLEGE_NAME, ROUND(AVG(COLLEGE_SCORE),2) AS SCORE,
                             RANK() OVER(ORDER BY AVG(COLLEGE_SCORE) DESC) AS COLLEGE_RANK
                             FROM MCA_CAP
                             GROUP BY COLLEGE_NAME;