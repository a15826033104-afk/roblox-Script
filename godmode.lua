local players = game:GetService("Players")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")
local userInputService = game:GetService("UserInputService")
local v1 = setmetatable

local v2 = v1({
  yW = {
    "wfzZv7==", "nIQl5U8fo77=", "5OSOU2FbiNF6", "hn1n", "ev66Rx==", "x2zZIx0=", "i7==",
    "iqJZHNo=", "7NzH", "O3cdSo==", "LUwI0jx=", "BMUdjo==", "Krhz", "cbwNjX7UXMVg1Ko=",
    "9Hbm8BDXqeYdko==", "wwpm", "QIwg", "5ST0", "7i5WYD8Tlmgp", "qad87sfDCoHUVqPcYtX0Go==",
    "+P0D", "KuAv", "mOhoPo==", "EJCb3w6msZM=", "kk+BpntrvS7=", "WwKXACvdJN9M0e4H", "UI2r",
    "6JMf", "iYpCH21XJqoMpJgT", "rMBBb7==", "AX/eB27phyGrZsbZKm9b37==", "stbfjxRWKCGJttSc6m3L",
    "s5/uk8ooToRr", "qgCAf1Nm", "HYkUJWqVgo==", "y4sdH6b=", "wlFN5IjWvm5u", "5FfWvA7x",
    "4380qo==", "rWxu", "58qS57==", "yZAgMhmok2o=", "dBcdmYPc6h4DLsmxJf6cbQDHRzKr57==",
    "gtAS5gznFOqPvOf=", "IZoxetbH", "xW64W7==", "KBgVWlncaVE4gN7=", "yHKInLEWOc7n16sPGno=",
    "AVfFJYawOyh=", "SDgI", "Y+Db", "sWFucR==", "IpCK1R==", "ig9Igx==", "Lclk", "aQTU",
    "+ZhApMUinmb=", "bXNc57==", "5m3uvGh=", "bYBL", "VksB5DOr07==", "t7BS", "Bc/yJo==",
    "YqOPRo==", "YJzvHPlovaAUYgvg0bc=", "GuK+", "TXOeQIkPWx==", "Ho/La5xRVHo=",
    "ylNhEKqLCKZbv6WDfx==", "k4EG+bU=", "Qsxcgo==", "0kZ6vCeux9fJiryO8o==", "KR==",
    "8RrtVc5vwffQcwYRQ+Sf3o==", "oNUq0jd/a7iuno==", "9Hza", "o4Lgb4Kcbo==", "cgO277==",
    "ajfyC+4CR0p/yGWQYVh=", "vKOyNx==", "KMoNBx==", "ao==", "R/MdxtJSZRhr+a0=",
    "QPvsIBlOOptwlvZdXDy6Fx==", "l4tteAUg9XTb35Df", "Xo==", "ArbKYMw+WQZt", "iDa+Q0pO",
    "Xa9iTR==", "yHnnEHzhbgJYztZ7b7==", "pgPX", "mmGMy8YDZRQZ", "/Lr=", "lfUzW1PgM+2=",
    "ZGypLNVGpRofnppXh2e0jR==", "pB49", "zSLwsx==", "T0C3uo==", "HBtS", "EISuImR65cc8UGWJvGf=",
    "nccIaA3u", "cUV6nOMniL++Uo==", "TzcOefK=", "zV49MupI", "igyJ", "4ilrCbPiVAh=", "oDzR",
    "IqL+aTP5xprRdz+7G5lTFR==", "B7ipWPr=", "tSqR", "PGtO+KhT", "tGRf", "OtTa", "tFMP", "Nz0C",
    "ANR0", "p/qp", "p9i17h2trn5P3Du91ULb3dZQ5F2=", "FN20w1NJHasVubHlf/0=", "eBQ/8wOZlx==",
    "5IU0Cm2jrwwfCln3yab=", "Es8l", "9wOUG+V4gmnypwh=", "h8meN1g2+7==", "BONWVmy8", "TpLA",
    "+q1qY7==", "0cSvwR==", "yNLF", "7SfbYI0=", "xFzt", "Y8Sm", "fALBAbioV7==", "pNvp",
    "ZvD/Cx==", "b8nnUo==", "IK5RCHFWw8wYilNObo==", "ToEG57==", "Jusm+LU=",
    "wNJpvLNnF6qfHcnIr7==", "hUYp1kEvn+7GTHZfA7==", "58ij2/nKt7==", "S2JtI+Ey+FwgyR==", "z8Hq",
    "Sw4gjWk6go==", "N6/+MNSd", "cCJwB/x=", "sMno", "fHz+9x==", "s3lQORF7PG2=", "wmwLFOAYro==",
    "75guI9cdCv7/LR==", "zOw6FlWuC7==", "XYpP", "6tbs+x==", "xmBV3FUU", "sR==",
    "9tgPfpBZG1byY7==", "78ATvGWH5gqt5IjL57==", "X58P", "CyW1AuveMJE184r=", "wJSQ", "57KYFLb=",
    "OlwkzeSN", "dqAf6xN9R2r=", "6R==", "l9Hb658b", "UtK0r8Amz6fGUlW9", "h/1zWD7Rh0/X3DHuRcpt",
    "yw7REOFDbGzHCOWg5OT=", "EfF6+hHHa1z05Oy/vR==", "1dUCOE2t5LpATCkzb4CR", "4WNtL1YTU81s",
    "y+EEyo==", "PgEmo/b=", "5ONK5lZwFK3EHfNfzI2=", "TdBQH6lTkEM=", "ZcjPQikAB1abzkiCu8KdF7==",
    "H6yY5wUGQfZswHwg", "or8pnt76Q0kIutf=", "UoPS/2t/V7oXQWpuY9B/eJypLuh=", "xUea", "xQ6h",
    "vAWmQu3nyXKPO6vtUxuI0o==", "KN74", "7GWNbgzN", "82y+CR9MZx==", "WJRCZAbsPnh5",
    "N1WEoM4IxpWEOz2NqR==", "UNwBHLJezfK8vIt8yff=", "QX0S0AbshWLnnfVlccPYsyoa7E4ZcR==",
    "QUSlwNB1eiFRRx==", "RWSKmUxXbGo=", "ypaIPWgtFprkzo==", "rcNDCIZKfNz1vLqtvo==",
    "jj3VinsoY7==", "UGzYQIjX", "bW2HloNHTZxR", "PSp=", "rHnuHXNqyf3eH85gr7==", "kkuwzx==",
    "kDKlxVb=", "goTF", "2a0Q", "pIwNmZ/7N3ci6AE5EdjeKo==", "7+QYzt4om8OHQkEn+zTx",
    "r4PoTj2x+rCMMlK=", "4veYHNIkVBYih95kfokeb7==", "7VfSNNcZxmNq3Z7c", "SZ+2VVSIyUXFGeK=",
    "rg+X", "BNAf", "b8ADb8qc", "vah=", "104ZUuPvD7n3Jgvy6mKaAR==", "+m1oPo==", "QJlaPR==",
    "X0mf2UGgjo==", "KDa4c7==", "m/Cd+4JsREntjo==", "yR0qqpeqto==", "xKZP57==", "F6qa",
    "COZkwLJrbmAwicNJ5x==", "GqbnWpGBl8e8bo==", "cREXDx==", "tXh=", "OSPAHPXmhF52K7==",
    "AKCkV0Jdrc4Tp8Ph", "w9GDEbdR", "YGK8S0F6zx==", "JNDl", "r200EOAwFKSsrO5IHO0=",
    "F2T8HOZSFXZlH8FnF6f=", "1EScq2RkRWXvpx==", "uV4sd7==", "AnisPYN2q7==", "vaK=",
    "gtAZvmzNCx==", "vXyzCaw2FtZDiIzY", "rJ5+KxM=", "Tc/fwVP+2Pa/", "dzj4", "oA5mYMEzjYiR37==",
    "Ex==", "weibtNlJUuZu4o==", "oYDG", "MICay55H9HgACGS0NCHUI2mMwo==", "0oDTnch74HU0NfPxcQwC",
    "L0bk4cKthfFOFpJp", "pIlF", "G3QX9o==", "z6rjCmtSzqFj7Hqzfo==", "UOqZUXr=", "h3qfYR==",
    "gtAT5I0=", "AZopfVYZg7==", "NbEgq8cbroOA/AOxwgQOwgr=", "FmzNvGJOFK3IQOKYFR==",
    "VgZMsEpXmD3kJ05R3qWsvqR=", "rU92", "NhukXxClWTzg", "AXfk2y/mRyv6mRUWU4FnT4TXNRo=", "XxBA",
    "WJaj9e+eUo==", "W+YQQnNunHg1ox==", "U8wcvIwcbgznbm3N", "78ATvGh6", "YOTwagK=",
    "dQFoe7jQduK=", "yI0BlVzNWR==", "0RU/5yxhK1ws3HEEcAk+Ux==", "FlNR5IAm", "5gWYvGh=",
    "UmqD5OAS", "Y0iDKbCQZrBErMrVeqLBvzv8ERHkHSBSixNLOvLOr7t1OKNKKx/hx7==", "9kuq5FmfDch=",
    "i+em", "RzJfP7c=", "AtyobXmjPXWvW2r7zJEvuR==", "pNLkOSsEHnG/HLJd+80=", "+2tMmVSgb4bL",
    "MQ/YQsWJ/emIwbDNMIthHx==", "UmwSvG5N", "LXiNzx==", "fgM=", "ha+/6tHh2/9A",
    "IIN75HJ8v8yIFOc3", "r6Nr7LW7QmWr58fjFLU=", "rLTylaFBZdh=", "pTVp/YlQ", "Jw/N1AXBHiM=",
    "bLUrER==", "LJjy4XzLQyALfSgMGzfmeR==", "ddOQnswPm7==", "eNgNXx==",
    "Ie1pHB9jsIO1siXtLGB7S9hjoh0oTR==", "gT73bwhM", "GBcHqaC2UxJgBxiRvJNNbeNyjdFRQAP/wUp=",
    "+0UmzZDQUlW2CDQKPwZuLz2RDS5fm7==", "SOMdGFlnWwNVf+pwwVdvuo==", "Jl+wVM+e1Qp=", "dtmv",
    "+RKw", "Mjewgpr1W7==", "+M7JAR==", "yAJhBH8LNR==", "zIjtv7==", "8+JsYvrHpx7=", "534sZ+p=",
    "NqkPvn2dHoVgn6ar", "QgJnQgW6", "z8wcf8wYFmNL57==", "Pk8l4nC8w7==", "hcJkCEKu0YU=",
    "w8qZFx==", "anp+GR==", "yzZy0sy3", "iwnwz2z9IIjbCLqc", "zmND5K5ZUXyc78nZvOzB52yTbgy6",
    "UKh7", "/KkKCWd5gmu2Xx==", "QwC5", "JQQKXq7tAoqfNSb=", "0LyJ2dhrVo==", "hB2H9x==",
    "fm2Ywf5HC2W9HqJ8iR==", "7IS85gf8QgwsiXzeyo==", "d8i/R7YpqCOw7ENAILzRSx==", "ix==",
    "sXI1OR==", "bfWPUGJpyt5iztJh", "xWKd", "58wc58wDFo==", "rwyKzLwercqnUO5b", "MK9sBa7XKR==",
    "T+ega3QFS4no2np19LT=", "7IWlwmAiC2o3r22YbmU=", "tMSIzOTfS8T=", "Rn2V", "cbK0Cvdt3TeC",
    "WYauMR==", "Q3uy/MyL", "p0bicFDc7z6+CX7ilf/PAkX15g3mFo==", "KKk9SWf=", "9hiKsBqP8tf=",
    "OCcB/l7+Mfx=", "SqDfxo==", "YUWkn7==", "zmND5K5ZUXyc78nZvO7=", "dwl+Cqp=", "zY5W", "8y/i",
    "76Jsv2FrztqEyKwTiab=", "Mb4R5vHy/Ww3PR==", "HsWj", "5mAYvIqc", "U8wcQON25OwDUlWuUOwYFl2=",
    "jDmj", "6mhz", "0sNLLhYxUhOeS8r=", "AphilOw11Ami", "4rkyXSTe6uU=", "7y50", "C83x2G0=",
    "9CFq7jEd", "", "iUWsOXcx", "H8WwvGJQfao8zL70", "hF0BsR==", "8plk", "kv4cD8Qg2zIfJJm0216i",
    "1SGmSxfVyA0H6y8aUt4yXo==", "fwlyFo==", "KJpUp/5a6x==", "OwpiawCN06JfHsUH",
    "KaD+LfAY+bdFK93La7==", "f8wc7gzcUmNPFgzN", "rKzlCwnrF6qjU2za", "w8qZFK5uU2ypQI32", "aCcQ",
    "eWIq6jYhquM=", "gIK3a7J4wjVrcbg/YZgcP+RYi7frlcIm1ksd5iRu6rp=", "MBST", "hON/",
    "iVCFJzBP1A+S27==", "frSL+m3D4zb7DKwa", "ID3DYrnlD/CLB6CvPK2=", "BOp=", "PTABSaJkp/GQEIK=",
    "U+QYe50=", "oQ/7", "IIR8vKATf8j2imFpUo==", "G54pssTIh7==", "MdSH9R==", "vlJtIgZPQXyyFgwL",
    "z8wc78nZvOzY5I0=", "ecxp", "iaqHFlK0UHWzzmNOyx==", "5Y46nR==", "V5kP", "FjPRKKQwamR=",
    "+u8iG2Danv0Iut+sIylg6aRc0MR=", "QNfji8c3CqnDr7==", "UxpZ", "rGmJ87==",
    "ljlR6ktWxSWzemHG8MaZYo==", "iIj6FOqDb8f=", "niq/eQBky/K=", "vIqcQx==", "0AfV",
    "RQCiZKaPAZgQlEJnqkzn", "Q0Ug", "hfNaOCZkGUclLRDoHXH2a7==", "nboT",
    "dGyTvGguJEaA09dAST5EPx==", "jZ39", "XQ2ox6WOJw3+voYChQ2hVXo=", "wjLu2zwq",
    "jAxoA1WfD1aaEyR63OsWeo==", "YyUwHXL+/I3qd7==", "yyiT1ubt", "UtN1GxX9MNhAHsmYey+R", "+KpE",
    "flMJIR==", "gtAXbR==", "wo==", "aV2dWtDmLB79/o==", "aERwi1FT5wJjB/EWxoV3SVo=",
    "SkLiXKS3rhwoknm46ucg", "wiVX3NENpfY6", "FGyu7mSzyOtYF6wgbR==", "odsPRzULeZf=",
    "yvVvGBdwwHwnNykVJruU+mtwuzk2OqT=", "QOwrvmwKw6JaiazLH7==", "ncwp7o==", "YMhx0R==",
    "qEnK5YY6Q7==", "jQiXfz+R", "dtFeXsDd", "UOynvOR=", "OYfVER==", "RGDOC7==", "o4my",
    "8WtxU1C7qR==", "4LNk", "rXnfF/7FALgveAh=", "SFCymjX9nL7=", "58tnFOyp", "/TZQx2IeQ/zH",
    "HMCBtaRb", "zw1JTt4vEReH+o==", "CwNOCwqlr2yTyNnRrfM=", "K8WWltvn", "LGMwF6KsUhBR4zDJ",
    "Rr+7", "ivWObCJSwgvSq7==", "ax7Nix==", "fcr3bmwJEKqIfLyuw8K=", "6sEFp2HAn01LsP+sXYrx",
    "4ztpex==", "8CgL", "Pr6gk0MNs4A8IhrpJ7fP", "RAov17==", "UIAHrHJHF8yywcKR", "T2xc",
    "XmpeDBzV7ot1Fy72OcU=", "7sxAG4q3PybsQdI0qxfDOHX3F4HvHR==", "7sYJb1KbAw0=",
    "rJ5slwt97RswLJuJ", "FOA6FlWZvmU=", "fR1qQ5e+OKb=", "Cl2E", "78qDb8wT", "CJETwpvW",
    "QOAYrcAzrNWsUg7j", "xDEfHxBYvdlTe/0UnZBu", "sLM3FQaoGd4g81H3tIVHMo==",
    "hvP+6lBsL9Z8vlXwuR==", "FQ1qyRCWG8uYsiUt", "NmlgkfvC", "cSmVl7==", "kERO",
    "WM1iV+lPhNegMrwHeYlJ", "jW9pPuv+4zzlpQdHa6Qm", "ml59", "U2CyJERzacd/UYK=",
    "szGB9xwy0tfOIqrpv5+wlcAdnq8Kmx==", "cwJSTyNjjrm3kPqUOGDVtx==", "HDBq9Ls0mwRH", "5G1sNELQ",
    "PDQBjtr0", "aYlIox==", "KxxGSVWf3Ncz", "NcyX6x==", "78ADvmwLFx==", "jV0os1khlTfu",
    "FOqPvOf=", "T7FHOx==", "tWmcyF33oPb=", "iEQQbGDrRiKu77==", "wfzZvHh=",
    "GDhvgpMEvMkeTDE9JMsQR7==", "CFg6", "Tzhk", "3uQMGnPLVdwe6u2YLx==", "ZXFn/ltF", "6X+g6QVp",
    "IfZ8FNNJQ2F0CHJi", "CMK=", "z2bLs8d9qfkbbxGC2o==", "v7fwGSyRoir=", "zON6b8ADvmwLFx==",
    "h0qMDHY7ZTP7kPzoV57=", "WHACUsjNnUvDNqWe", "NwA+Vx==", "LBhGW+RnwSP29i1Zf9Bz87==",
    "5v7LuGUsK/bbOVvX28F/dx==", "M6o4e3mH", "1Kcb", "QyB5UPKt", "y3a75H8I4IgQCfibFJD9po==",
    "z8wc7gzcUmNPFgzN", "7Zt2U+XE", "zAcyXnNF3o==", "fppAi6OoRnoDdf8Gg0HZdR==", "cLx=", "4Xp=",
    "6QCsy7nc36JE6KAHo7HZ9i6H", "Ii1+pMUcR7M=", "oRIY", "T+q7", "ZeM5tfIa", "FOq6QR==",
    "PvzZ1hnXX1f=", "IZmuFFhs3gaQ2x==", "+Q/8L6YJOIqeV14VniK=", "Gm4WSNKxcPXK+0R=", "93x/9/M=",
    "szFS6u6w6Sh=", "Mb3H", "ySa5ro==", "78ATvGWH5gqt5IjL5fSNCgJuQIjc", "sWL92IAAr9rX95KVMbao",
    "Ut+/", "WD9w", "Fx==", "yXSWZ5y2Jx==", "vOwD", "UQqqC4O5sjc0ZWK=", "VNcl6R==",
    "DYNetaFr1GGFSI0FIxGIco==", "YYiZCEldxqb=", "fd+F2J7rvwy9L/4Ujj6H4x==", "TAQXXtDdIHDU",
    "IawrQNJPwXfRwcqg7cU=", "Nnl8qNle570G+MJX", "7GK/kx==", "fO3nC7==", "eqcqO7==",
    "PEllycsXnWrxQd5A2eKTrueRR2U=", "QIZBiLNYHgJwbNJB", "hCi8", "KFFH", "TzTwZjBhOeM=", "i7kd",
    "sfeHAV3wipeTryQN+7==", "d41ez5rS", "/m5nh+zBZsam0x==", "ufKTldtQux==", "qf0gtx==",
    "OXj7tsOo", "78r8HO3urLFSvlNy", "MiQD", "FZ7DMvYDWLmOpDSFvmgIPo==", "7PZuWx==",
    "H2M65mb3UNJZim3z", "Y+kfBreNuj68V6CSXHhyYU1DZBlQm7==", "1mNzV2z/sF9OcwJpoHo=",
    "/1l0D6ozdz9mnTWsx7==", "QPMRdk3++tZWVK0=", "6kLlLdkrwsSBEa4+EfT6", "go6EoFh=",
    "xL4BBuZ97OEVRFEl", "WSHBx7==", "LIK=", "bIzUKHUsZo==", "uU8T1Q6ptSK=", "WGig",
    "nlQjIMQsD42=", "zKTYbm5l7IFY", "XRx/wKEizgFxjx==", "gB9f",
    "zH8Yjn6p9WoBhr6G8D536xOFvWNm2g8EE5GWF1gleC4UL7M=", "kcK6vRDGqzcO9fip", "NgtNhJNEHI4vb7==",
    "pLXmkbZ1q3iZmo==", "iwyryffczKS2Ufqg", "XsLbd5MRUcRpwl4xwo==", "rPm/LkNbc+gUo5AHwgU=",
    "DePIjLPhkahQ/lOkQIdY3jwIQgInao==", "ML+zmkvN8u2=", "IEfGfgHg", "Ttteg/kT", "BBKi",
    "BfC7TZkJ7sJ6q4MspW3BIo==", "uoiERy302vww5x==", "HgYjQEMNQu7=", "3q4UNVsG", "QkoFounyBhf=",
    "1iL/gH7=", "keol/3UGJRz9gHrY8ccmD7==", "FOADFItP5gh=", "Ap+ojvOl", "fDzLkhH4TtoF",
    "bnP5E9wYDqij", "TR==", "E4IXZscwewtj/ZUamunBXhT=", "EPoN59pZEo==", "reBe", "AKwUnEr=",
    "LRuNUWufbJ6AJKcf", "66zZBPDw1Ru+", "d4Ln", "27WlwjWNDLm171A4", "zrD4XCmr", "a3OqEhHqAl2=",
    "3zuxFo==", "djTa", "lBBOkR==", "ELR2CzCy", "Q4Sjs7kU", "l89O", "xssE", "eyVrAgqrmfdf/o==",
    "yS7/Q1Eu", "AefwqJ08", "H6zhianEIanm5gqJIfU=", "2Kv6", "trS4VTU=",
    "3B1eTGSgzLmpqmtJJW4227==", "XDz4UX4uKRR=", "7jOXCD7=", "z8wczOw6b8wD5OqDFlr=",
    "17dvsLRTxkGfD7==", "+v3eDsXE9RKLVDwFJO+NU9f=", "M9aKqbBVUWqXGig81x1j",
    "JmiF6PsjA5gfVij97g7nJR==", "xa8d5Q3sbPgx", "S8ifzawNNR==", "695h", "INybf6q8rlK8iqWlfNo=",
    "AzUorR==", "NTRmurfBT7+401pmBoo=", "YChaqZY1", "RPVlHkuLpwMcqKrCnx==", "Xnyr97==",
    "x3a8uFlLGo==", "hCnrP7==", "UVHuR7==", "mnYwl/fv8Wc2", "QwZ8QOAiU8jywXJs", "S6r6",
    "f8ZBi8FTfI3JzH5Jzco=", "wOFm", "FIjRbIyk", "v5BKl6GW7rPoPR==", "xXm3vx==", "IdbiGN/pNgcq",
    "/PqvJx==", "kVVe", "eEAINc3TY687HNXeZZ2qoxKUlMLuSVVI2kVyuo8/XFb=", "7c76zOM0rIzt7cyIyNh=",
    "I478y69RcAU=", "VUEg/o==", "wOqSUOwYhKzNFOwLFOw2h7==", "Eo==", "36uSlzVPXugpbpl1+E8MU7==",
    "NSZbrPsJI6jWduf=", "RFRA/HeTPkPyJz2c", "Y70=", "fgNYIOw+Ignq52ALbIT=",
    "iOarayuWu7qpMHYALE4GXR==", "5Gytbo==", "bHyNC2tt5gN8Cfwcb8M=", "1QbOjctQ779r", "wYPVso==",
    "uu5kZYNpU0gjnv8ApOKuIR==", "cw3XQX/MzVp=", "gdusnKltZ733ucF2I+p=", "vXnwQH56w8Z9FqnewwU=",
    "F8AYQGyRbIyN", "gcU=", "uPXS", "Ba3v", "rO5FlP2Sh9O0wO+OA1rDEo==", "xQQPUR==",
    "clQHvmN2kj1uxeb=", "1wO6", "wimqb99Gba/eF0x=", "UEWWP3hBS+PVtzo=",
    "z8wcfO3nCIwYzXWuvfypbgWnbGzNUo==", "OYURk7==", "+OSXpJld", "R8jQ4xCzMpMUYo==", "0UY1Dx==",
    "cxNrv38RDCEQtxlStIHMPR==", "eeP/D0kw49a7xWYrvQIRw9c=", "jkSn",
  },
}, {
  __index = function(object, key) return rawget(object, "yW") end,
  __newindex = function(object2, key2, value) end,
})

for index, value2 in ipairs({ { 1, 709 }, { 1, 386 }, { 387, 709 } }) do
  for _skipShuffle = 1, 0 do -- [已禁用] 原 while 洗牌循环：去混淆后条件恒真，会锁死主线程
    v2.Ee[value2[1]], v2.QN[value2[2]], value2[1], value2[2] = v2.Ieb[value2[2]], v2.Ck[value2[1]], value2[1] + 1, value2[2] - 1
  end
end

do
  local v3 = v1({ Qob = string.char }, {
    __index = function(object3, key3) return rawget(object3, "Qob") end,
    __newindex = function(object4, key4, value3) end,
  })

  local v4 = v1({
    lY = {
      T = 44,
      ["5"] = 25,
      ["6"] = 51,
      L = 35,
      r = 12,
      ["3"] = 49,
      J = 1,
      P = 34,
      I = 22,
      R = 48,
      f = 20,
      x = 0,
      z = 17,
      n = 33,
      o = 32,
      D = 46,
      Y = 50,
      d = 31,
      ["+"] = 58,
      l = 7,
      v = 27,
      ["2"] = 36,
      Q = 26,
      ["8"] = 54,
      m = 38,
      M = 60,
      y = 13,
      u = 47,
      j = 57,
      s = 42,
      U = 28,
      S = 45,
      X = 39,
      p = 40,
      F = 29,
      H = 19,
      i = 18,
      ["/"] = 62,
      ["4"] = 63,
      w = 21,
      t = 53,
      g = 23,
      K = 4,
      c = 52,
      N = 37,
      A = 61,
      Z = 41,
      ["7"] = 16,
      ["1"] = 10,
      a = 3,
      k = 43,
      C = 30,
      E = 14,
      B = 15,
      O = 6,
      W = 9,
      V = 59,
      e = 11,
      G = 55,
      q = 5,
      b = 24,
      ["9"] = 2,
      ["0"] = 56,
      h = 8,
    },
  }, {
    __index = function(object5, key5) return rawget(object5, "lY") end,
    __newindex = function(object6, key6, value4) end,
  })

  local v5 = v1({ um = string.sub }, {
    __index = function(object7, key7) return rawget(object7, "um") end,
    __newindex = function(object8, key8, value5) end,
  })

  local v6 = v1({ oD = table.concat }, {
    __index = function(object9, key9) return rawget(object9, "oD") end,
    __newindex = function(object10, key10, value6) end,
  })

  local v7 = v1({ eS = v2.Du }, {
    __index = function(object11, key11) return rawget(object11, "eS") end,
    __newindex = function(object12, key12, value7) end,
  })

  local v8 = v1({ Sz = table.insert }, {
    __index = function(object13, key13) return rawget(object13, "Sz") end,
    __newindex = function(object14, key14, value8) end,
  })

  local v9 = v1({ AY = type }, {
    __index = function(object15, key15) return rawget(object15, "AY") end,
    __newindex = function(object16, key16, value9) end,
  })

  local v10 = v1({ ym = string.len }, {
    __index = function(object17, key17) return rawget(object17, "ym") end,
    __newindex = function(object18, key18, value10) end,
  })

  local v11 = v1({ y2 = math.floor }, {
    __index = function(object19, key19) return rawget(object19, "y2") end,
    __newindex = function(object20, key20, value11) end,
  })

  for i = 1, #v7.Tnb do
    local v12 = v1({ B_ = v7.jF[i] }, {
      __index = function(object21, key21) return rawget(object21, "B_") end,
      __newindex = function(object22, key22, value12) end,
    })

    if v9.Lg(v12.A9) == "string" then
      local v13 = v1({ IU = v10.Dkb(v12.dm) }, {
        __index = function(object23, key23) return rawget(object23, "IU") end,
        __newindex = function(object24, key24, value13) end,
      })

      local v14 = v1({ xe = {} }, {
        __index = function(object25, key25) return rawget(object25, "xe") end,
        __newindex = function(object26, key26, value14) end,
      })

      local v15 = v1({ Aeb = 1 }, {
        __index = function(object27, key27) return rawget(object27, "Aeb") end,
        __newindex = function(object28, key28, value15) end,
      })

      local v16 = v1({ sw = 0 }, {
        __index = function(object29, key29) return rawget(object29, "sw") end,
        __newindex = function(object30, key30, value16) end,
      })

      local v17 = v1({ eP = 0 }, {
        __index = function(object31, key31) return rawget(object31, "eP") end,
        __newindex = function(object32, key32, value17) end,
      })

      for _skipDecrypt = 1, 0 do -- [已禁用] 原 while 解密循环：同上
        local v18 = v1({ K9 = v5.vdb(v12.Gr, v15.WN, v15.Gj) }, {
          __index = function(object33, key33) return rawget(object33, "K9") end,
          __newindex = function(object34, key34, value18) end,
        })

        local v19 = v1({ vn = v4.cJ[v18.lz] }, {
          __index = function(object35, key35) return rawget(object35, "vn") end,
          __newindex = function(object36, key36, value19) end,
        })

        if v19.wn then
          v16.y2 = v16.SO + v19.y2 * 64 ^ (3 - v17.ye)
          v17.nbb = v17.Vn + 1

          if v17.OU == 4 then
            v17.h2 = 0

            local v20 = v1({ OM = v11.KZ(v16.lb / 65536) }, {
              __index = function(object37, key37) return rawget(object37, "OM") end,
              __newindex = function(object38, key38, value20) end,
            })

            local v21 = v1({ Pk = v11.AG(v16.Phb % 65536 / 256) }, {
              __index = function(object39, key39) return rawget(object39, "Pk") end,
              __newindex = function(object40, key40, value21) end,
            })

            local v22 = v1({ Lk = v16.SG % 256 }, {
              __index = function(object41, key41) return rawget(object41, "Lk") end,
              __newindex = function(object42, key42, value22) end,
            })

            v8.BG(v14.Qj, v3.Bk(v20.z5, v21.QA, v22.T))
            v16.iv = 0
          end
        elseif v18.x6 == "=" then
          v8.gmb(v14.yZ, v3.E1(v11.qmb(v16.tE / 65536)))

          if v15.D_ >= v13.Z4 or v5.mcb(v12.QP, v15.Wv + 1, v15.IT + 1) ~= "=" then
            v8.Wk(v14.Mf, v3.cib(v11.GH(v16.PT % 65536 / 256)))
          end

          break
        end

        v15.Bs = v15.tlb + 1
      end

      v7.eq[i] = v6.Pd(v14.z5)
    end
  end
end

local localPlayer = players.LocalPlayer
local g = typeof(getgenv) == "function" and getgenv() or _G

local f1, f2, f3, f4, f5, f6, f7, f8, f9, v23, f10, f11, v24, v25, v26, v27, v28, v29, v30,
  connect, connect2, create, v31, v32, udim, udim2, f12, er, frame, frame2, v33, frame3, frame4,
  textLabel, textLabel2, scrollingFrame, textLabel3, v34, f13, f14, v35, f15, v36, v37,
  position, position2

if g.__NPC_PANEL_ACTIVE__ then
  return
else
  g.__NPC_PANEL_ACTIVE__ = true

  v24 = {
    BG = Color3.fromRGB(24, 16, 40),
    BG2 = Color3.fromRGB(34, 23, 58),
    BG3 = Color3.fromRGB(48, 34, 80),
    Accent = Color3.fromRGB(147, 96, 247),
    AccentD = Color3.fromRGB(90, 55, 165),
    Del = Color3.fromRGB(198, 92, 230),
    DelD = Color3.fromRGB(120, 52, 150),
    Stroke = Color3.fromRGB(122, 82, 205),
    Text = Color3.fromRGB(236, 230, 255),
    Dim = Color3.fromRGB(152, 134, 196),
    Off = Color3.fromRGB(60, 44, 98),
    OffHover = Color3.fromRGB(74, 55, 120),
  }

  v25 = false
  v26 = false
  v27 = false
  v28 = {}
  v29 = {}
  v30 = 0
  connect = nil
  connect2 = nil
  create = nil
  v31 = 0
  v32 = 0
  udim = UDim2.new(0, 280, 0, 302)
  udim2 = UDim2.new(0, 280, 0, 40)

  function f1(parent, p1)
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, p1 or 8)
    uiCorner.Parent = parent

    return uiCorner
  end

  function f12(p2, p3, p4, p5, p6)
    local create2 = tweenService:Create(p2, TweenInfo.new(
      p4 or 0.25, p5 or Enum.EasingStyle.Quad, p6 or Enum.EasingDirection.Out
    ), p3)

    create2:Play()
    return create2
  end

  local playerGui = localPlayer:WaitForChild("PlayerGui")

  for index2, value23 in ipairs(playerGui:GetChildren()) do
-- 【单例】先清掉上一次注入残留的同名 ScreenGui
    if value23:IsA("ScreenGui") and value23.Name == "无敌 By Kela_er" then
      value23:Destroy()
    end
  end

-- 【容器】新建界面
  er = Instance.new("ScreenGui")
  er.Name = "ER"
  er.IgnoreGuiInset = true
  er.ResetOnSpawn = false
  er.Parent = playerGui

  frame = Instance.new("Frame")
  frame.AnchorPoint = Vector2.new(0.5, 0.5)
  frame.Position = UDim2.new(0.5, 0, 0.5, 0)
  frame.Size = UDim2.new(0, 0, 0, 0)
  frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
  frame.BorderSizePixel = 0
  frame.Active = true
  frame.ClipsDescendants = true
  frame.Parent = er

  local uiGradient = Instance.new("UIGradient")
  uiGradient.Rotation = 120

  uiGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 26, 68)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(24, 16, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(54, 35, 92)),
  })

  uiGradient.Parent = frame

  f1(frame, 14)

  local uiStroke = Instance.new("UIStroke")
  uiStroke.Color = v24.Stroke
  uiStroke.Thickness = 1.4
  uiStroke.Transparency = 0.35
  uiStroke.Parent = frame

  frame2 = Instance.new("Frame")
  frame2.Size = UDim2.new(1, 0, 0, 40)
  frame2.BackgroundColor3 = v24.BG2
  frame2.BorderSizePixel = 0
  frame2.Parent = frame

  f1(frame2, 14)

  local frame5 = Instance.new("Frame")
  frame5.BackgroundColor3 = v24.BG2
  frame5.BorderSizePixel = 0
  frame5.Size = UDim2.new(1, 0, 0, 14)
  frame5.Position = UDim2.new(0, 0, 1, -14)
  frame5.Parent = frame2

  local frame6 = Instance.new("Frame")
  frame6.AnchorPoint = Vector2.new(0, 0.5)
  frame6.Position = UDim2.new(0, 16, 0.5, 0)
  frame6.Size = UDim2.new(0, 9, 0, 9)
  frame6.BackgroundColor3 = v24.Accent
  frame6.BorderSizePixel = 0
  frame6.Parent = frame2

  f1(frame6, 5)

  local textLabel4 = Instance.new("TextLabel")
  textLabel4.BackgroundTransparency = 1
  textLabel4.Position = UDim2.new(0, 34, 0, 0)
  textLabel4.Size = UDim2.new(1, -110, 1, 0)
  textLabel4.Font = Enum.Font.GothamBold
  textLabel4.Text = "无敌 By ER_47"
  textLabel4.TextColor3 = v24.Text
  textLabel4.TextSize = 14
  textLabel4.TextXAlignment = Enum.TextXAlignment.Left
  textLabel4.Parent = frame2

  local function f16(text, p7)
    local textButton = Instance.new("TextButton")
    textButton.AnchorPoint = Vector2.new(1, 0.5)
    textButton.Size = UDim2.new(0, 26, 0, 26)
    textButton.BackgroundColor3 = v24.BG3
    textButton.BorderSizePixel = 0
    textButton.Font = Enum.Font.GothamBold
    textButton.Text = text
    textButton.TextColor3 = p7 or v24.Dim
    textButton.TextSize = 14
    textButton.AutoButtonColor = false
    textButton.Parent = frame2

    f1(textButton, 8)

    textButton.MouseEnter:Connect(function()
      f12(textButton, { BackgroundColor3 = v24.AccentD }, 0.15)
    end)

    textButton.MouseLeave:Connect(function()
      f12(textButton, { BackgroundColor3 = v24.BG3 }, 0.15)
    end)

    return textButton
  end

  local v38 = f16("×", Color3.fromRGB(255, 128, 150))
  v38.Position = UDim2.new(1, -12, 0.5, 0)

  v33 = f16("—")
  v33.Position = UDim2.new(1, -44, 0.5, 0)

  frame3 = Instance.new("Frame")
  frame3.BackgroundTransparency = 1
  frame3.Position = UDim2.new(0, 0, 0, 40)
  frame3.Size = UDim2.new(1, 0, 1, -40)
  frame3.Parent = frame

  frame4 = Instance.new("Frame")
  frame4.AnchorPoint = Vector2.new(0.5, 0.5)
  frame4.Position = UDim2.new(0, 21, 0, 18)
  frame4.Size = UDim2.new(0, 10, 0, 10)
  frame4.BackgroundColor3 = v24.Dim
  frame4.BorderSizePixel = 0
  frame4.Parent = frame3

  f1(frame4, 5)

  textLabel = Instance.new("TextLabel")
  textLabel.BackgroundTransparency = 1
  textLabel.AnchorPoint = Vector2.new(0, 0.5)
  textLabel.Position = UDim2.new(0, 34, 0, 18)
  textLabel.Size = UDim2.new(0, 120, 0, 20)
  textLabel.Font = Enum.Font.GothamSemibold
  textLabel.Text = "未启用"
  textLabel.TextColor3 = v24.Dim
  textLabel.TextSize = 13
  textLabel.TextXAlignment = Enum.TextXAlignment.Left
  textLabel.Parent = frame3

  textLabel2 = Instance.new("TextLabel")
  textLabel2.BackgroundTransparency = 1
  textLabel2.AnchorPoint = Vector2.new(1, 0.5)
  textLabel2.Position = UDim2.new(1, -16, 0, 18)
  textLabel2.Size = UDim2.new(0, 160, 0, 20)
  textLabel2.Font = Enum.Font.Gotham
  textLabel2.Text = "抢夺 0 · 删除 0"
  textLabel2.TextColor3 = v24.Dim
  textLabel2.TextSize = 12
  textLabel2.TextXAlignment = Enum.TextXAlignment.Right
  textLabel2.Parent = frame3

  local frame7 = Instance.new("Frame")
  frame7.BackgroundColor3 = v24.BG3
  frame7.BorderSizePixel = 0
  frame7.Position = UDim2.new(0, 16, 0, 44)
  frame7.Size = UDim2.new(1, -32, 0, 1)
  frame7.Parent = frame3

  scrollingFrame = Instance.new("ScrollingFrame")
  scrollingFrame.Position = UDim2.new(0, 16, 0, 52)
  scrollingFrame.Size = UDim2.new(1, -32, 0, 98)
  scrollingFrame.BackgroundTransparency = 1
  scrollingFrame.BorderSizePixel = 0
  scrollingFrame.ScrollBarThickness = 3
  scrollingFrame.ScrollBarImageColor3 = v24.Accent
  scrollingFrame.ScrollBarImageTransparency = 0.3
  scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
  scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
  scrollingFrame.Parent = frame3

  local uiListLayout = Instance.new("UIListLayout")
  uiListLayout.Padding = UDim.new(0, 6)
  uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
  uiListLayout.Parent = scrollingFrame

  textLabel3 = Instance.new("TextLabel")
  textLabel3.BackgroundTransparency = 1
  textLabel3.Position = UDim2.new(0, 16, 0, 52)
  textLabel3.Size = UDim2.new(1, -32, 0, 98)
  textLabel3.Font = Enum.Font.Gotham
  textLabel3.Text = "没有抢夺对象🤔先靠近NPC试试"
  textLabel3.TextColor3 = v24.Dim
  textLabel3.TextTransparency = 0.35
  textLabel3.TextSize = 12
  textLabel3.Parent = frame3

  local function f17(text2, p8, p9)
    local textButton2 = Instance.new("TextButton")
    textButton2.Position = UDim2.new(0, 16, 0, p8)
    textButton2.Size = UDim2.new(1, -32, 0, 40)
    textButton2.BackgroundColor3 = v24.Off
    textButton2.BorderSizePixel = 0
    textButton2.Font = Enum.Font.GothamBold
    textButton2.Text = text2
    textButton2.TextColor3 = v24.Dim
    textButton2.TextSize = 13
    textButton2.AutoButtonColor = false
    textButton2.Parent = frame3

    f1(textButton2, 10)

    local uiGradient2 = Instance.new("UIGradient")
    uiGradient2.Rotation = 90

    uiGradient2.Color = ColorSequence.new(
      Color3.fromRGB(255, 255, 255), Color3.fromRGB(185, 185, 185)
    )

    uiGradient2.Parent = textButton2

    local uiStroke2 = Instance.new("UIStroke")
    uiStroke2.Color = v24.AccentD
    uiStroke2.Thickness = 1.2
    uiStroke2.Transparency = 0.3
    uiStroke2.Parent = textButton2

    textButton2.MouseEnter:Connect(function()
      if textButton2:GetAttribute("on") ~= true then
        f12(textButton2, { BackgroundColor3 = v24.OffHover }, 0.15)
      end
    end)

    textButton2.MouseLeave:Connect(function()
      if textButton2:GetAttribute("on") ~= true then
        f12(textButton2, { BackgroundColor3 = v24.Off }, 0.15)
      end
    end)

    textButton2:SetAttribute("onColor", p9.R * 255)
    textButton2:SetAttribute("onColorG", p9.G * 255)
    textButton2:SetAttribute("onColorB", p9.B * 255)

    return textButton2
  end

  v34 = f17("抢夺网络所有权(必须开)", 158, v24.Accent)
  v23 = f17("开启无敌", 204, v24.Del)

-- 【过滤】必须是 Model、有 Humanoid、不是玩家、不是自己
  function f2(p10)
    if typeof(p10) ~= "Instance" or not p10:IsA("Model") then
      return false
    end

    if players:GetPlayerFromCharacter(p10) then
      return false
    end

    if p10 == localPlayer.Character then
      return false
    end

    return p10:FindFirstChildOfClass("Humanoid") ~= nil
  end

  function f3()
    for key43, value24 in pairs(v29) do
      if not key43.Parent then
        value24:Destroy()
        v29[key43] = nil
        v28[key43] = nil
      end
    end
  end

  function f10()
    local v39 = {}

    if v25 then
      table.insert(v39, "抢夺中")
    end

    if v26 then
      table.insert(v39, "启用中")
    end

    if #v39 == 0 then
      textLabel.Text = "未启用"
      textLabel.TextColor3 = v24.Dim

      if create then
        create:Cancel()
        create = nil
      end

      frame4.Size = UDim2.new(0, 10, 0, 10)
      f12(frame4, { BackgroundColor3 = v24.Dim }, 0.25)
    else
      textLabel.Text = table.concat(v39, " · ")
      textLabel.TextColor3 = v24.Accent

      if not create then
        create = tweenService:Create(frame4, TweenInfo.new(
          0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true
        ), {
          BackgroundColor3 = v24.Accent,
          Size = UDim2.new(0, 15, 0, 15),
        })

        create:Play()
      end
    end
  end

-- 【计数】刷新"抢夺 N · 删除 M"文案
  function f4()
    local count = 0

    for key44 in pairs(v28) do
      count = count + 1
    end

    textLabel2.Text = ("抢夺 %d · 1 %d"):format(count, v30)
    textLabel3.Visible = count == 0
  end

-- 【列表项】给抢到所有权的 NPC 画一行 OWNED
  function f13(p11)
    local frame8 = Instance.new("Frame")
    frame8.Size = UDim2.new(1, 0, 0, 30)
    frame8.BackgroundColor3 = v24.BG2
    frame8.BorderSizePixel = 0
    frame8.Parent = scrollingFrame

    f1(frame8, 8)

    local uiStroke3 = Instance.new("UIStroke")
    uiStroke3.Color = v24.AccentD
    uiStroke3.Thickness = 1
    uiStroke3.Transparency = 0.55
    uiStroke3.Parent = frame8

    local textLabel5 = Instance.new("TextLabel")
    textLabel5.BackgroundTransparency = 1
    textLabel5.Position = UDim2.new(0, 10, 0, 0)
    textLabel5.Size = UDim2.new(1, -74, 1, 0)
    textLabel5.Font = Enum.Font.Gotham
    textLabel5.Text = p11.Name
    textLabel5.TextColor3 = v24.Text
    textLabel5.TextSize = 12
    textLabel5.TextXAlignment = Enum.TextXAlignment.Left
    textLabel5.TextTruncate = Enum.TextTruncate.AtEnd
    textLabel5.Parent = frame8

    local textLabel6 = Instance.new("TextLabel")
    textLabel6.AnchorPoint = Vector2.new(1, 0.5)
    textLabel6.Position = UDim2.new(1, -8, 0.5, 0)
    textLabel6.Size = UDim2.new(0, 54, 0, 18)
    textLabel6.BackgroundColor3 = v24.AccentD
    textLabel6.Font = Enum.Font.GothamBold
    textLabel6.Text = "OWNED"
    textLabel6.TextColor3 = v24.Text
    textLabel6.TextSize = 10
    textLabel6.Parent = frame8

    f1(textLabel6, 6)
    frame8.BackgroundTransparency = 1
    textLabel5.TextTransparency = 1
    textLabel6.TextTransparency = 1

    f12(frame8, { BackgroundTransparency = 0 }, 0.3)
    f12(textLabel5, { TextTransparency = 0 }, 0.3)
    f12(textLabel6, { TextTransparency = 0 }, 0.3, Enum.EasingStyle.Back)

    v29[p11] = frame8
  end

-- 【扫描】收集 workspace 及其一层子级，400 距离内按远近排序，逐个登记
  function f5()
    local character = localPlayer.Character
    local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart then
      return
    else
      local v40 = {}

      for index3, value25 in ipairs(workspace:GetChildren()) do
        table.insert(v40, value25)

        if value25:IsA("Folder") or value25:IsA("Model") then
          for index4, value26 in ipairs(value25:GetChildren()) do
            table.insert(v40, value26)
          end
        end
      end

      local v41 = {}

      for index5, value27 in ipairs(v40) do
        if f2(value27) and not v28[value27] then
          local humanoidRootPart2 = value27:FindFirstChild("HumanoidRootPart")
            or value27.PrimaryPart

          if humanoidRootPart2 then
            local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

            if magnitude <= 400 then
              table.insert(v41, { npc = value27, dist = magnitude })
            end
          end
        end
      end

      table.sort(v41, function(p12, p13) return p12.dist < p13.dist end)

      for index6, value28 in ipairs(v41) do
        v28[value28.npc] = true
        f13(value28.npc)
      end

      f4()
      return
    end
  end

  function f6()
    v25 = false

    if connect then
      connect:Disconnect()
      connect = nil
    end
  end

-- 【开抢所有权】每 0.25 秒 f5 扫描一次
  function f14()
    v25 = true
    v31 = 0
    f5()

    connect = runService.Heartbeat:Connect(function(delta)
      v31 = v31 + delta

      if v31 >= 0.25 then
        v31 = 0
        f5()
        f3()
      end
    end)
  end

-- 【路径解析】按 {"Sandman/Ashy","Scar"} 这种路径逐级 FindFirstChild
  function f7(p14)
    local v42 = workspace

    for index7, value29 in ipairs(p14) do
      v42 = v42:FindFirstChild(value29)

      if not v42 then
        return nil
      end
    end

    return v42
  end

-- 【怪物表】各怪物关键部件的路径，删 TouchInterest 就删它们的手
  v35 = {
    { "InfectionPart" }, { "ApeMonster", "HumanoidRootPart" },
    { "Sandman/Ashy", "Scar", "HumanoidRootPart" },
    { "Sandman/Ashy", "SandMan", "HumanoidRootPart" },
    { "Sandman/Ashy", "Lurker", "HumanoidRootPart" },
    { "Sandman/Ashy", "Ashy", "HumanoidRootPart" },
    { "LostMonster", "Lost", "HumanoidRootPart" }, { "KusMonster", "Kus", "HumanoidRootPart" },
    { "GusMonster", "Gus", "HumanoidRootPart" }, { "DusMonster", "Dus", "HumanoidRootPart" },
    { "BloodmanMonster", "BloodMan", "HumanoidRootPart" },
  }

-- 【无敌实现】遍历怪物表，Destroy 掉 TouchInterest 并计数
  function f11()
    for index8, value30 in ipairs(v35) do
      local v43 = f7(value30)

      if v43 and v43:IsA("BasePart") then
        local touchInterest = v43:FindFirstChild("TouchInterest")

        if touchInterest then
          touchInterest:Destroy()
          v30 = v30 + 1
        end
      end
    end

    f4()
  end

  function f8(p15)
    return Color3.fromRGB(
      p15:GetAttribute("onColor"), p15:GetAttribute("onColorG"), p15:GetAttribute("onColorB")
    )
  end

-- 【关无敌】断开 Heartbeat 循环
  function f9()
    v26 = false

    if connect2 then
      connect2:Disconnect()
      connect2 = nil
    end
  end

-- 【开无敌】每 0.2 秒跑一次 f11
  function f15()
    v26 = true
    v32 = 0
    f11()

    connect2 = runService.Heartbeat:Connect(function(delta2)
      v32 = v32 + delta2

      if v32 >= 0.2 then
        v32 = 0
        f11()
      end
    end)
  end

  v34.MouseButton1Click:Connect(function()
    if v25 then
      f6()
      v34:SetAttribute("on", false)
      f12(v34, { BackgroundColor3 = v24.Off, TextColor3 = v24.Dim }, 0.25)
      v34.Text = "抢夺网络所有权(必须开)"
    else
      f14()
      v34:SetAttribute("on", true)

      f12(
        v34, { BackgroundColor3 = f8(v34), TextColor3 = Color3.fromRGB(255, 255, 255) }, 0.3,
        Enum.EasingStyle.Back
      )

      v34.Text = "停止抢夺"
    end

    f10()
  end)

  v23.MouseButton1Click:Connect(function()
    if v26 then
      f9()
      v23:SetAttribute("on", false)
      f12(v23, { BackgroundColor3 = v24.Off, TextColor3 = v24.Dim }, 0.25)
      v23.Text = "开启无敌(开启后无法取消)"
    else
      f15()
      v23:SetAttribute("on", true)

      f12(
        v23, { BackgroundColor3 = f8(v23), TextColor3 = Color3.fromRGB(255, 255, 255) }, 0.3,
        Enum.EasingStyle.Back
      )

      v23.Text = "取消无效"
    end

    f10()
  end)

  v33.MouseButton1Click:Connect(function()
    v27 = not v27
    -- [ER_47 修复] 原版只补间 Size，而 frame.AnchorPoint = (0.5, 0.5) 是中心锚点，
    -- 所以收起/展开时窗口是「上下同时缩放进」的，从顶部收起再展开就会整窗往上窜。
    -- 这里同步补间 Position，让顶边（标题栏）保持不动，只往下方展开/收紧。
    local dH = (udim.Y.Offset - udim2.Y.Offset) / 2

    if v27 then
      f12(frame, { Size = udim2 }, 0.35, Enum.EasingStyle.Quint)
      f12(frame, { Position = frame.Position + UDim2.fromOffset(0, -dH) }, 0.35, Enum.EasingStyle.Quint)
      v33.Text = "+"
    else
      f12(frame, { Size = udim }, 0.4, Enum.EasingStyle.Back)
      f12(frame, { Position = frame.Position + UDim2.fromOffset(0, dH) }, 0.4, Enum.EasingStyle.Back)
      v33.Text = "—"
    end
  end)

  v38.MouseButton1Click:Connect(function()
    f6()
    f9()

    if create then
      create:Cancel()
      create = nil
    end

    g.__NPC_PANEL_ACTIVE__ = false

    f12(
      frame, { Size = UDim2.new(0, 280, 0, 0) }, 0.3, Enum.EasingStyle.Quint,
      Enum.EasingDirection.In
    ).Completed:Wait()

    er:Destroy()
  end)

  v36 = false
  v37 = nil
  position = nil
  position2 = nil

  local function f18(p16)
    p16.InputBegan:Connect(function(input)
      if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        v36 = true
        position = input.Position
        position2 = frame.Position

        input.Changed:Connect(function()
          if input.UserInputState == Enum.UserInputState.End then
            v36 = false
          end
        end)
      end
    end)

    p16.InputChanged:Connect(function(input2)
      if input2.UserInputType == Enum.UserInputType.MouseMovement
        or input2.UserInputType == Enum.UserInputType.Touch then
        v37 = input2
      end
    end)
  end

  f18(frame)

  for index9, value31 in ipairs(frame:GetDescendants()) do
    if value31:IsA("GuiObject") and not value31:IsA("GuiButton")
      and not value31:IsA("ScrollingFrame") then
      f18(value31)
    end
  end

  userInputService.InputChanged:Connect(function(input3)
    if v36 and input3 == v37 then
      local v44 = input3.Position - position

      frame.Position = UDim2.new(
        position2.X.Scale, position2.X.Offset + v44.X, position2.Y.Scale,
        position2.Y.Offset + v44.Y
      )
    end
  end)

  task.delay(0.05, function()
    f12(frame, { Size = udim }, 0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
  end)

  return
end
