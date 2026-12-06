 local v100, tweenService, userInputService, runService, coreGui, localPlayer, touchEnabled,
  vector, v110, v111, v112, v113, v118, v166, v288, v291, v292, v293, v317, v320, v323, v324,
  v329, v437, v438, v446, udim19, position5, v454, v458, v460, size, position6, v466, v469,
  v471, v478, page6, v507, v509, v510, name, v528, v530, v532, v534, v535, v543, v547, v549,
  v552, v553

do
  local v1 = setmetatable

  local v2 = v1({
    sN = {
      "eP5Pkt0c0hmrtEvBNYtb", "1AJyTpm5DNwWwZL6", "Z0GLZBhOYgf=", "UW16qs==", "i2==",
      "wEMo5T==", "7WaThwdSXO3VcWF1HzF=", "iRGnt4pNvBYwabYq",
      "q6FKOa8IoiLJmeB3gHkdRlw4q1nynT==", "ZNkcwT==", "IbS8iT==", "QO2bYomqQ2==",
      "vGXzOm7drOOAmT==", "+1JlB48o9VA2EkSljJp72kKGYd4wq1==", "/h+XxJ5WsT==",
      "BBGJQR9hib2hltqw", "M/Cvn2==", "TowV1EAlkT3l", "KmWiHz4PUQ9f9SncADc=",
      "a/uCcAt5ZyueBStR7BI=", "FqK0TqNPffzQGHl=",
      "NpSxoJbwawROHq1rSVldtZCAfK8vQTmOcULqlO+htuD6faLv", "ntY93RzNYNa73BtMn4f=", "vEjkQo2=",
      "SNVmVXvY", "lxfA88l=", "/EhzJ0v8", "TS3yE0CtiNXsZNqj", "s4js/jTM8s==", "owo/KHqDgRj=",
      "+lif", "2vDlZKopaaR/U0xXsT==", "XId+TsqRY3c=", "ngZBEF3Elrt/v4bSYUM=", "2TcP/T==",
      "ZDZCBQ/jqt9=", "MZtTd1==", "Op16", "QJp69LvS2Hpqy1==", "7t67Z9pAQB8dt9JDR1==",
      "xL1AmVIYUrxk5Yto6GXcDwY86s==", "kpmwtjPglkM=", "0Gb0YrAJbVnLXeQCKsoUBhEL", "QSwYpT==",
      "1yBM17CfFUlwaFhH+uys/82uHP0hes==", "utv1JHmPokmtf1B4Iuj=",
      "NTGkTnmHxlDcxzD8RsGQfJpLf2==", "i9Zd7FCclNJQ3NbJts==", "nAYothThRAuhRUCf",
      "mEgrG88cwJgJ", "Uko7gHRo", "gFp9QlFasxXOYSseqHLv", "3FG5l1==", "ZEtpZ9GeRs==",
      "QOAXNH3GLG6u2hRupDvo", "xmWIE7EOxT==", "vFz/aFast+XC3FtqnT==", "wCEthqxRr+Sw2MRY5FEE",
      "Kd3ML/z=", "ekSbPVDa6JEkB2==", "ch2/aE18jUXJQRty", "evUUAgSP", "0i2ecsP3asTB8emj",
      "+TvRqNOWRbj=", "L6J4VT==", "QPAyl1==", "RBbnT9peaNZjT98Q", "4D8m6jQoTs==", "nZPdI2==",
      "sVDJHT==", "hYmlTvI=", "pfg1dAz3dgJ6orMkK8kWrF1=", "Ewc3ii8PK6BPJuf=", "CnBDes==",
      "QLKajOq6", "3U8bc9JJv4trntqL31==", "Umrp", "N/G6AT==",
      "fI9Yjc35hlYkh5EL2GY3h9eheaYrLfjvDQu762==", "5lGK5uR=", "J52fF2hvN+DzZOYdJO5NQqXkvam=",
      "GQuSR4kkrKm=", "FM36LaUpEQ5iRs==", "b6FfgJmDV7kcIYPj2o0Kvr6lS0gcsTJU5fgEGs==",
      "ze/oUs==", "JCzOIJ7RkqAoTZ+8YstrpF4I6jl4VT==", "rchS", "e5WWPC1iJbO7", "yzKBzEEm1zs=",
      "BBYTZBfhYSuonT==", "zvIIGNTHU2BccLb/h2==", "YKUB8YaX0vFSgs==", "hdQvms==",
      "v463tNJSYt18v4ZY", "LyMwB2==", "Ums8Mll+IxwvWwHA7oXe42==", "zrZL", "DNY9Os==",
      "BtzwlEyH", "7EkWs3+=", "yuVz", "T988ESut7ypVt0IJ", "w01OLJc=", "K3IpeFg/6s==",
      "xBTjW1==", "jlgdxbeW2ajO", "U1EA9+dYQIyg5dvyCYgML19l31==", "9ueKK2==",
      "hSXOdha0KSFkjT==", "B1oJ0Ft5NwObDRFTKkzqD2==", "Tnnxje4Fx/n3dTn1kjCdVs==", "+O3E+ztK",
      "MgHgmT==", "KJnEyT==", "hutDKkGk0c025T==", "Ki6Cd4YWs+mJvG/YUIDlEs==", "eP3lZoj=",
      "3DvLFJObpu2=", "znDjrzm=", "pHs=", "F32sHd/ZYc1e", "793A3h37v0hMiban",
      "qj/fGYZIDWgC1JmE4v0r", "eelHCI7T", "p1kNlXvVI5s=", "+tbnugElnteTHeGe",
      "owUZRWXXyqsIUs==", "cZT65PYqw1==", "xXny", "l0a6i0s=", "v/3m2jTbDxQdFyckYBxl", "S2==",
      "z1==", "iXPNaXGUaJ1H6XqMbah34N5k", "Msmo6+9s", "6DWXIwEmCXcAR6vSjG9bM8d+dqG0",
      "PuC4PbvTZ5MLY/ri7eCVUT+a1B8791==", "0UXUVlee2khhi/g3CHgXyDSGZH07xT==",
      "m3+J+YPuN8dM+gN4Zx8MG1xBGNyvp1==", "EgFhirXgi43YRAZSa1==", "3UCLt+JjZrmNTgY6YT==",
      "XBUF+aPAQ2==", "me2OW1==", "uIhHctNGYl2oDs==", "LRcqLztkSs==", "rAOt8Ptq8I1Aa0SvlUz=",
      "Xdlzyr3d", "dMD9ZbdcX8zdcPlrns==", "ZgbbnNX0Ehp7ZRpfZrc=", "tk3Z8XxyrqhIt//xW69=",
      "Qg19cbZ8RtYyvXbjTT==", "Ilk394YJZ1B531==", "Watr", "R5MbA2==", "hCE+gQ6anaRsExBbIs==",
      "MRRK2L3lbnOGawEO", "ZyJpAimDXVAT4L1=", "IbI65YaXfT==", "7btf7/adRAagn+aQ",
      "0VadkEYpxArV2KH5581=", "Jpcp2KHxZT==", "+9LK4shzqYl0", "K61vQ2==",
      "c+XEE9pF7SaJYFX87RR=", "Z4tVcXZ83Au8aSpO", "6xacTIE83uT=", "IGxpn2==", "NzMYzzdP",
      "JMmfLLWT", "/b4mnUGWQs==", "sX4Q", "3CfOas==", "H/CRnbdgNN8aFcTOB51zdFc=",
      "Ktr03rBZwN2=", "AL3Bz9k8cABdCPd0", "Ycxh0s==", "RQ7JMOVJ4xJki3ygLtaFxT==", "54PL",
      "O75kzHSAgWw12s==", "AqXVx1==", "vyOEuagxiS/sknR=", "65hq4mbK", "bVgzMb8bsuC1CKHe1Jhc",
      "DxLdkjFEJ/+7JL1=", "3Auft/3Pihpbi/XD", "CWZGxspQxHHzo4Yf", "fsxBINw+txIVB2==",
      "rJwv44Uh", "IQrHyXG3ImHa1bOKvykH", "KkF/", "8lJio1==", "0XdX41==",
      "l0XYTtadvXYLRAZuErT=", "n4ZyBB3bl0JYiNY4", "+ixWG+SuROA3", "2UVYTykJ", "Ddtfj3LE+Qc=",
      "rs+lwRcatepuv58hes==", "WHHpE2==", "Rquo", "QrT9Zypwt9ZPQR3b72==",
      "mOMuOeLfD20Cj6C63Dbf", "JG4v2c2ti0Op", "GrK6AdVwOY4GdZ4lbXI=", "GJtY3MLXn6Rzq2==",
      "sv2j52==", "Cty1AT==", "nrZSaEb9vB8XEAXf", "cEafBAbqYrq3QBIsiNj=",
      "KM0doqleK+6RJMmtHHz=", "oGqG8xF=", "EAZqn0p6lyfhcAuPlgm=",
      "mO0EvfibuFpCQGXn2xRJCYhVL2==", "K4Zbo1==", "L1x9nUxxYcExC0z=", "zVcaw2==", "nh6Tb1==",
      "2I+Cdk64dozfxRO/zs==", "aRbVngczYSaMtXqa", "h9k13EX9", "d3eEKrYA", "trZbYBJpiUY5",
      "CR/1k1==", "SkCklRNUmjrpBgVRvuaz+D2=", "Z0G/ZrpqiUl=", "fs==", "8fhmOWf=", "Ygpwiyf=",
      "TiNsd/f=", "ly3w7BJS", "+a5YUuXi", "QCQHV9mBB+SgChf=", "RrGu6Uw38+l=", "3gXh7guRiNGM",
      "Fj5MDUI=", "RUqrRXuDYt+wE+CMZbF=", "YUxexL5Sa2efWhPu", "TNGMiyf/", "NT==", "DlI8",
      "4uzQouMDAiViJaOry9I=", "92QuP2==", "2UHmxvmFo51=", "Jh8iwFEoeI4fhbQymCz+PPz=",
      "8jiW83dOAo3N", "Eou8RXM=", "7c/FhJdKP46Y/WAnTNjHHX4XCdNFb1==", "lNt9iBt9jg36jU8b",
      "2pcM", "/aymXPqIl2==", "WJ0KvOT=", "P+E1WtDikW1=", "J6vJX+gu1nF=", "DCIX142avYZXGYQE",
      "V3Nr", "/1hTps==", "lUXLY0GC", "apNu0gdxlCcxO6QH", "OSoZjRvm",
      "KC4C+MmzYSH1gL7OBsLBoT==", "Q77rXtYz", "I31byrbfiQR=", "Rumjl4xedvJX",
      "Wzk5hI9CFoSBZFI2CZhyFyXZ", "Y0YtENz/tSuTlEpRigj=", "4QxStYU6", "tAWZ5EmYpT==",
      "d0WwdEWMQ1ehc9ZlvwMtZmnt/d4kt1==", "vX3CaN8SiFGW7UJW", "aXULrcUguPCnogdE", "AF5nfAF=",
      "c0bya+Yyc0hMcAaslgf=", "nNtNTU8NBAa53NbriE+=", "+rpddNRNTEvex02S", "xtXUms==", "5zJQ",
      "fkBr54RvMIYkL4LFdmS7O9VAHjZEXtfjXJAzQE8/HppMNQWpPy+cS2mS+0heks==", "t4Xyn+cNcBbOcybp",
      "qTx59fFt+rZlzBPCcT==", "RBtJlU3rRb1J70tU7hf=", "rw3P", "ulIqiFW+u5/LE9pRDVb8",
      "ZrtaRgpJBSunnNGf", "ZIkRdFP63dvKNFVaZpOc", "uEoQ", "A+gVHg/c", "ltsXvGm=", "Z0X/7s==",
      "3tGtugwWhpLlw2==", "4nZ68+iwd1==", "eIA/m2yYWG2pjchd2s==", "iZCX6pOj",
      "3UbLYFYqlSa9TN6qi03g70bA7Fb/TT==", "BszKk1==", "c/a7iU6/3/YU3tpOaRf=", "iBX971==",
      "+rOqRy14wS9=", "RJ0X4KzVXFWhdTfJR6beH2==", "OihT6s==", "9PCvh2==", "sRT9",
      "nEXUct6eT93SQRY5", "tIbizs==", "PA+hJVM=", "Vrab", "meMzHAoh", "eXMjh2==", "+wjsHEgV",
      "dPYZx1==", "aTtPixtuzsjZYMX+k6ia", "2zXSgU4oDAE+", "9YYDX/f=", "bSwyfAlDGzPXUILt",
      "Zy4HJNnw17bq", "FDNa", "/2OV", "+tZnCy+jVrh/aT==", "3fxh/ocM0+ZFnsIAlgX0",
      "a/1EClcAbL6i2s==", "qfRoDh1=", "XNyt", "HLbqgLyB", "+UEp", "11FktpX3", "DfK2/RGZAV2h",
      "DRSa09BvLmfz", "aq1WQBMKZUf=", "krV29t1=", "Zyhbas==", "ctXbcUbNEAt/QR6C7F+=",
      "+85Zds==", "FxwaarMTK1svPwTNwT==", "WGzwJzPzNfc=", "OwF5", "i4f=", "twNM3nYgc+T=",
      "vRtFtRZAi969Z4Fzt2==", "7mjE8kx3", "34adnRGuc+Cbl0b6", "jBXBEB3tR9X0n+bYRs==",
      "EmG7Zzz=", "h7++YigdS1==", "96zU7skZk1==", "wzLN32==", "Okj=", "3s1PQu+z1IZKTT5BN2FC",
      "3QdF", "Xdmz7fOu/uQN", "DRk6b5hn90D2dm1=", "uX4vKyjn", "ZNXwi2==", "vq7BPcl=",
      "/fNRSQncq2==", "v0l/3yFyl0c/a4j9", "volez+Lc2NF=", "oDCf", "T9CbvA6TZBXPvEuT",
      "iRC5Z/bsjUXPY+jzY0m=", "z17ifQnkhLc=", "zJVcOAWPl+hme2vitIinrf2=", "Sdxetgf=",
      "74zChR08gH60r6RdxVOd", "ps7CExwdasR=", "r1==", "MBzHNW+RjOYqNVezUlIqv2==",
      "ZWSt5QPHvfVTKs==", "0ocsqY9k5XgtiPl4", "fRVmmEJdV9T=", "BnWz22==", "YLEBem26",
      "JlsfUX2IAxNse7+=", "EU3dZEXQjRauvBZ3j+M=", "ld+1Y+2ab1m=", "SIML",
      "nrqzR037ngZXn0CjZ/+=", "ipgmY2==", "c/k8g1==", "EE+Nn96ot0p6tNX8nT==", "Q1==",
      "vkrQHeeOKh9=", "Os/rm0DaPAFZnc9nKr58", "j/RXW2==", "Knej6ZN7",
      "81GmQaUrAxu6cf3gYl3p+YjV", "AOAsms==", "qhxi8dM29feh", "Isi3Cs==", "nmukcb1=",
      "T9YwjBhb", "lHYbAdm1IcjBP1==", "5Duf6QULI1Pb", "vZQPifuHKOzD1Pgj",
      "FqR5U8Y3g5SpSrDx5T==", "BUE2", "WoFvpXf34V/DKwBg1lc=", "tkZ+mDm=", "caOn9gTzcZJWxT==",
      "dM1BUt3rKxJJamafr7lPtcO70P3Fo2==", "zQw9KOM=", "uui5/BHR", "QqqrlHt7", "nidnLQ0z",
      "p3ajra0vwRQs02==", "3BS6VT==", "LuMzJGzwsc2=", "G1Sx4ljC31==", "bWBR62==",
      "IqyBm4eIQtR=", "VCeQMjHdirOdQo6TNGWA", "sZApyXs=", "irX+cXpBltapiRqR", "yaYXTtf=",
      "MaOz0EyKyqxY7s==", "E9JqqWaVtaCF", "rvtG3T==", "kXzSN1==", "5+nvN1==", "+t5mQT==",
      "FfQ3LwYSAAxl+DoxxsvpIx/0p+uiu1==", "w2==", "9xZc", "cZwNUEC5", "dknLgm9c", "sHdh",
      "HwlYxlu9yT==", "t3UAYWVnAZF0nuTgn2Kz", "w5FYq29=", "tUtAZ0Gwcs==", "iziVk9jIKT==",
      "nHVxVg84Z7X1", "TEX+a+ZAY4X5T+6RY+m=", "ghGqiU3bv1==", "8PGK6+a0aT+cGHRD", "9DHg1sT=",
      "ewArndmU1gHndsoRWLNsnwoS+nwa9s==", "UgLtc8LRRmvmcl3DR/Z12s==", "v2==", "y9zYWQuB",
      "pv83nyk+", "ljutY1==", "cxk0", "uhZfZCz=", "I0wjCO35as==", "AwiU", "/9HM32==",
      "xVq+wZ4DzLnS7xwhFs==", "fJaMFgg+4T==", "NP053AVz", "j4QfRx4NYa0cE2==", "mLgj",
      "ghGSjs==", "1qyH", "RgcNc+RyY/3baAbe", "/PHmb1==", "xU9mJ+s=", "L3TOXQGm5Nf=",
      "0OW9iT==", "j90zMrf=", "NJiShdfzWlV9TtY0bg6LoT==", "RRI93/uVB+cwiXaU",
      "TNGMiypEYgXhYBJAYT==", "O6ioTBvDPTFVFcyZtyqRcIj=", "Q1rrGOoODmJ1q1==", "cWpvfT==",
      "89KIcFLqu+XZ2tLB6G1=", "r13lM1==", "GndAlBTOfci9", "PWmz8WCN7h3113IQ", "1gvhgRhW",
      "1yZeHKl=", "Q/Cf", "ZBJsjBae", "cbYytXuYBBaYcRq3BT==",
      "8g0hMbzgdG0IKDSffhpDxf1Hs8noT2==", "9dPWkuO6Yz9ZAjTyU1==", "dAoI",
      "PBHAyxy+c98RgUXGMT==", "wN3V71==", "nt/qR8EjNvhme/wFUt1k", "dzU6", "Ljyxjx51DcGL",
      "PhjzQxYtas==", "Oqoa", "iBGUj/Z6vBt4YFGPTs==", "D7CXU2==", "NJ4BH3f=", "lUtCiyYb",
      "m0M2GLz/T4/MYu6Df8qmyp7OU+lUL2==", "+y68QbazPldyLfzJv2==", "k2==",
      "2n71irjOsTdC5+7AR1==", "nGnsFeBBxQzgfT7res==", "27UtvMKZuy1USBfSnD+sO1==",
      "dejrpPPQAinLTye+jsbNHJ1=", "MZ+x0dU+T9kNqw8Fs0hoZe1DwgvmM2==", "Z0XOi0R=",
      "qrDui9MiaPmc9JLCls==", "O1yvc8SV", "GdgVHtohL/BnhvHfunQU", "3xy/ymF//7K6ED06W37vGs==",
      "m577RbXY1zYhpxzFUFgW", "LvqqBgrmhwivZhSo0uMgK2cNEWt642==", "tyuqYycy3yXg3N6/71==",
      "a98YitujYgqPRrtyaT==", "1q2g3TiX8kwsFKI=", "xcASbPk2gHwQXdpU0yCGDMe/wm1i",
      "3ZRCC7cAoDutCMZhNnGEveo5OQ+=", "tu/P2z8c7T==", "OXtqOKBd", "pZNQ31==", "oaq92sI1Ms==",
      "UALlRoxDaQT=", "YhuRZ4u9i/ZyRr6zRs==", "Ls==", "v4cyYXq5QBzsjyXr", "4ElGJoWO3tSHbs==",
      "22g464HMVY83", "gGTHMWHo7AXzi1==", "6K94YWSoNmaO5hwz7DjpCoMQsMUTc2==", "XXFK",
      "TRGLiB6tlUp8RhquvUc=", "rYkAMYa9S+Dy4Ym5", "rVLisn1hM2==", "BJHIkVySp4gXeeP2xfvcSd6a",
      "F3qopOc9h7ia", "3Nt9TN6qi03wYBz=", "gwEgnCOpnJFf", "Wr19",
      "FfN2ObBZPB2IQpeHyLE89fAjJIW7lT==", "39ZLKtqSKxm=", "aKEL",
      "hJmk5dLggUxNifdVSDJL8NLuV5y7QzakkIq3vUwlm8GkipB3KbZ6kMR=", "BPbEf/M=",
      "RhZAcU6mZXb0t0J7l1==", "546Pcpco", "9B5TmSP5y3vQ0OWMrPL6fETcCTonx1==",
      "vRaWt0aEv06XtRpmY1==", "YcnMB1U5lLjP+vsj8s==", "Qfuu0oBlNWM=", "H36czE0L", "hTJzJjM=",
      "eb4blazWQ4VIxs==", "5QbxRkBM5qjaMdWkhcR3vY3mIbR/rs==", "7G4i2IMCWZf=", "rsFZH1==",
      "3eG0DRduUNcgh5H8Bs==", "g9BlTbM=", "Ejjid5HKZ1==", "SE1Dm2==", "2dF75ZXqt1==",
      "zaL493BSV42=", "3dTu3wCB5I9WSQd+bYXD", "ua3Gr2==", "yWM+wq8UdenaWVpk0lBogdIRE2Kghs==",
      "kI4m0r1+eeaaDVI6", "oy7S", "mIAXda2=", "pzH9EqI=", "+5GEp1==", "fAG+DMYn0tc=",
      "Wy3y2nHb", "v0qRa0tntRXUvR6pR02=", "JXvcbgOc", "s6NtA5QGV5m=",
      "uuOZGY5V6IpO+6JravPKBNiZRhbiM2MC2Zd+", "2Ta6grArJHJ8Jw0xN2==", "f5QYvHF7l/R=",
      "jUj8Y+h5309NQtYBi1==", "EUJPYUsh3RhAYFYeYT==", "+quBeeI=", "62hsyhxk+eDkrhuk5h7GOs==",
      "sTY+x/zn8pN/", "", "uUtUKDCC", "Sh/Vy2==", "0XVzp2==", "tNXqZ1==", "wnuQOs==",
      "UG0C/imB", "MNltO1==", "/w6FzgnFvheFm2meLQZap+A1GMo8R1ueUih+UCtGb2==", "U7knnyyf9Tj=",
      "H3JRFM9=", "3XnO4YPS+e5nDYH3", "l0XqlSc=", "IZHNIaKGfZBapOUo1tBxmjoQKiAmls==",
      "QU1paaHi", "nR1Wfoao4Os8DNNW2uqVFWN+x1==", "CrHBDZMm64nCc1==",
      "Ae7DTe++DKAhQVu/v4+pUCfsu1m7y1==", "bCqIPusj5tu8G1==", "vnVZ48QB", "v9ieI9R25vKpUn+=",
      "3oHUGfLQ", "rD3S5ICFq2==", "h2se0tapajdx9JM3aYz8o2==", "SEdBAT==", "RNt9",
      "E/Av87Lm7rMdA6FY8qI=", "vsheXufCfDMedaYZZmGS2kYMKT==", "vZ/ohW8O3a8M8U7W+OiX",
      "BR3wv+J7vUZMny6bt9T=", "ZyabcX2NlS6jjBtA7bf=", "/rn3E61NZ4jCETj=",
      "ZmkA7H0MIHTGr6n/7etvrAWGizrRv2==", "iizU8WZuMhJov1==", "Zomqys==", "1C2GFrFm91==",
      "PyNyFT==", "Z2k7R0Abp2==", "qU9D", "YffkHKUG", "5quRfD5PNdUDNLkrXO3Fh2==",
      "aNbJTgZaBBhQi9Zbas==", "vFX512xkmk4oQoftmT==", "z9xCJ3bonn+BURoYaT==",
      "/DYOm9aqUo9fm2==", "p1Y1qmw54fkSRlbRcZPn", "jb68vBaRR+2hjRb6E2==",
      "9fikBfjd2ja6TWlLC2==", "5M5ltWU5o7k1CrTaFSa1ZPqQFX6JHs==", "A4jD2hmBsW03Rq/dSxP+",
      "MrE2DesWrs==", "feTbm0dQNFR=", "lT==", "4TLFaqf=", "+cYSF1==", "oxwV+WxHsEwX",
      "WJskuwAiZiCf", "xFGejBG5", "Ln9=", "tE/tKs==", "+pe95FrU", "rOa3mCKS", "aqYUYiZk",
      "+cML", "eTWwOEDSRGM=", "WTibXXF=", "yT==", "eTMFJJUMx2==", "w9EKFoyM0oI=",
      "tBJblgtqlX35iN8/", "ZgzPcUY3", "6GphqT==", "QkhTGhF=", "3gtCiUG5i/tRBXbQ", "zT6Its==",
      "B+SHRqT=", "M0pd37nSiiJHJnY7", "nonW", "K/yR", "Vxdq7AyVhhA4N1==",
      "XGlt4ia5V1WQlXSxyiWBB13KR1==", "/s==", "YNh6Z0am", "/5+w4Pav", "i0ZmcATJ3+bDZraCE2==",
      "WnnKKfvr41Lnl20BS1DdJ31F", "cs==", "EuwFRdFdAQl=", "A0z+", "+CMgK++=",
      "3UbLYFYqlSa9TN6qi0T=", "x/yKH1==", "m+Q3YINDXFNIqn3QOrYondxZCl7dn1==",
      "/E/1XzH9psrw+Yh8+kF=", "1Ak31B4Vgs==", "oqHive93ZQma", "Typbjg3b",
      "YUbwYg35ZBam7BJ9YgpblyT=", "h7fJoGHP", "3StFRUT/a/tJ7g3F", "/MBc25wlxuntAQK0TQWJ",
      "dxaNUwIweraDYfr4S1==", "Ak15RKf=", "5y3hQ4+=", "fbkY4P2D1XcJQ1==", "JC3p+jO7lLj=",
      "X1OL55w7lwUFma3F9uf=", "2bltuT==", "YUbwYBaM7BaeY0t9YBa9iyf=", "NSyGkT==",
      "Mo0Xlbv/4SHMmT==", "vNTFJs==", "drZdoqLQwIP7yjJ9dEDBMs==", "rvG+K5ViDrsb8FwC",
      "rNhmB8ZP", "hkmti1==", "DSM/+dz+ET==", "I8ROkI/VyQ7Zn8ttyIfBjQFuOFQAn2==", "/RTe",
      "TBFEwDij1bdFQo7Nxql37VUQZX+lo1==", "rxTC91==", "oIPhelUw", "HU7IP2==",
      "drga0LUdg2IiI9m=", "o7W9", "lRpUTno1B2oS1uHYWb1a4HM=", "MZ5372==", "nn+kyT==",
      "n3/vJ8D2", "j/33nNJNjy6btA3e31==", "O6kVKN+zG2==", "lgp7QBtBTUthahjs", "4FKyrGc334j=",
      "DP6iDAD/VBk08PhLxT==", "4QOHm4c=", "Zv890mR=", "RgafRb1/QBzyEEay31==", "Mmfqbs==",
      "KJ8e", "9loS5jfM", "7hpQERY3Z+68nt6gth2=", "FpeAkhN4QOz=", "5SUJ71i92Wd3TZ56RBSRG2==",
      "HZ85Ms==", "ly6S7bpsjBqNtSF93g1=", "YE2BysDROXSxU1==", "WPhJys==", "Yyahj2==",
      "kD7/Y/JAKDnRZWxM", "lTgAcwiOg45/QzV1", "kYTeDORK5D8b", "cS6yBBtQjS+yaS3A", "KkiG",
      "x1FVFX/DqZsSjjw+JT==", "Lth88Xxi1im=", "KFFo0I+=", "1qkZVnut", "x81f",
      "eHltSPP3AgJupnz=", "UveLpT==", "mDeM4ls2su0URs==", "v/8ekrYrMens1gmzYcL1p+z0xE5Y",
      "xtwnQT==", "jrcZAGFT1132qi5020kn4+oe5Rs1m1==", "BBhcZ0puj+aSa0C7", "ZPOuG2==",
      "lGrmzT==", "YZeYQyYG+h0Y9Z+=", "1y0Zo1==", "eF6XchT=", "czO84C0H1yI0r1==",
      "eqiGslbhA/kW982yHmYFA2==", "TMGbJT3gTSkuc2==", "bp2tL2wHj89L4mG78QI=",
      "NeL6XPbNanyUpT==", "dyBecB5Egs==", "k0uECBOU", "jSb9YT==", "0MNwYVpXrBxL9EbJ",
      "nvvZQgmW", "Nrwedx5BfvNJjhj0VXIf", "7HVk4s==", "WRBQMdaP", "ZavTRX77LB1=", "tR3qiT==",
      "zUGos1==", "+TMdM2==", "TNGLiUtAZ1==", "wicsST==", "hdFA",
      "EEvnPziRIb9S2/d7x9TgYWINlrGKb2kQ95FKh1==", "LfE3oQ2Uxs==", "7EaqZUqdT+8Cj+pb",
      "bdoAm1==", "1DxpUqYXlEI=", "ihpDlhtbTRpQn+teRAc=", "blI8n8c2o72=", "oXPg",
      "QmGAb2zRbwOMQT==", "nHatJs==", "YUbwYguwiy6qiBb9vguwiNhsZ1==", "wPp3", "sLkXEDmFW+T=",
      "yeYv", "3yX+i9YLTNbdTE3y", "2P2yyy+=", "bmtw11bc", "EnvM0zmSlnCTZs1fST==",
      "Rgpua42J70GLEF9/7s==", "Xl/0H5z=", "NGjAdcZj", "k4uG28PWX5m=", "lY7eDQ5Q1U0459rz",
      "3BJhiT==", "n05q+T==", "91leaaGfZ4Jyc4D8RH5dR1==", "KkGJA1==", "kqvCUT==",
      "yvkKZ/vU69B0n1==", "xs/ui4tL", "oXJS2mm=", "sXwzn0kDQT==", "VBpfO505SPf=", "rwEs",
      "vHYAGAz=", "XG1LiNM=", "W7un5wdVmJBGofYk/kAK", "7jfYlnm7xMFpwf/1NZM=", "cdrWqVn2",
      "XnL1zmq892+=", "iUj7", "sFB2m1==", "R086vT==", "h7YI", "+4SHS2==",
      "1w1hynrc0nL3qEaiB5pGnPoPdW/812==", "Z0bA7s==", "YUhytrpmj+b/abqYB2==", "5fOeB2s=",
      "Fmmt31==", "ZWmVN1==", "NP1uggcntZw88dngwzTplwYCwc8mBs==", "+M0Yvi88pzZ2",
      "ngaFYgaAYBJ+jBJ9ENj=", "d5YJBehBCMXw3Kz=", "RB2opt+s", "Ks==", "ZUY/ctq9cNXFBr3NY+z=",
      "yqsCH9iR", "hhqFJyHSX6s=", "L2cQRwyW9/EWzT==", "JgCW16AL", "mmu4tZOM", "Q4vkV1==",
      "pa4KanQPuU5cKZSJ", "JQmgt+zKmgzD72==", "DGrukFR=", "+0Nc4T==",
      "k9KlmQedp7MpJbo6S5vSHndI", "bHbud2==", "POp7nMup", "tR3qiEf=", "YU85iyf=", "GBB9L2==",
      "S5eUus==", "tBT7+aEs", "BEuya0F8ZF6E3rq67Xj=", "E3nDGItFPoXkfsvLJPitZT==", "t+myYoT=",
      "1iqDMVWzl4sG", "+f/Qf3EPYAxzOfEK0/wR71==", "uvnbyZePl29=", "3uUH", "rtDQrO8h",
      "gUQ6Mp+YDX6A", "5fACGClf8tXuG2==", "6qatw0s=", "witZKSr691==", "brx58XyZgmCdJWbN",
      "LthX7ce1Y0854eUT9ts=", "tt6qZS6qlyX+jNCT", "6HLZyRBS", "RbaoZ0Y9YrpwENaCTT==",
      "qPOwGpX/rG3+I8Lf+Rgj6ms=", "dtwRiD1=", "1CgtS2==", "Wv+r", "MM9xqE0TdeY50mLZdMDKd1==",
      "RHctuPi1OLXy8chNw9wK", "tH73YodiZPw+eLAXXnj=", "i0tL", "sn4jK2qmJWE/s5R3WKHk",
      "QGsLNs==", "IQUt0QGU2CviQCNXL91=", "i1Zqr2==", "//aOz2==", "GMwZTZg7YcuyGT==",
      "aLKJSrUswbhChPs=", "XEHoPncFhQI=", "aN2ejcYKJ/LgazvDTvF=", "U5iZgEVqMoob", "68GzrT==",
      "rvq4", "+DjigDjRNxJ7tdS2d0s/", "aGnGmYaQcx+Nf6ua9Qf=", "3XtnZU3jn+CT3bZq",
      "UabUybgbXvoNss==", "o34Tq0s+1B2Y", "WmppPT==", "CQVw4T7W", "JYjAgNK39KP2LCR=",
      "bUib4xc=", "3ItzWT==", "ZnXM7N+Oh2BsVA1JtkEV9op20G1dM2==", "Fh07ag+P", "fxkug8uG",
      "3mIkIG1uiK6Z4T==", "jhYWURCrfTQf44olA3zJxp9nXAxENs==", "wH5nq2==",
      "ljX6WpA+5u85iLAf4DM=", "yIBi", "/umcm/9=", "DY1=", "b0mO",
      "XqRL005vqJZF8uO+KSB9puk0u2f4w2==", "ZNGw7yasjBab", "TxYAYs==", "sd0X", "2T==",
      "lQY2V0j=", "u0MK", "YtWyvWq0AWQB5T9WLzdV", "Y+3/a+YOEt2wiUC9ZRF=", "WpBwx+0zHiWo",
      "cvJROIiszzLEq3m8w92L", "9gOH5XF=", "cQ/Q0LTH", "4QGFU7pcXBLym8GxbqYvGulF",
      "ryhd0NCY3x56iGeoA2==", "lHFOy9YcXIhAR1==", "fyJSnganvX0TC5Pjsv8jxMgyJs==", "9s==",
      "QFEoot7Bb4m=", "DH/4XB7iSYpxYZl3", "uf1e0lgj", "lrbYnN8uatb0lEj9vgf=", "mKvqSFT=",
      "gbEJ/yymDT==", "c/tFE9he3+65atXh", "z0aflQKG", "4gnx9kC19ZkN/BaXmlrzfXnkKooEL1==",
      "+YTGISkFOczsv1==", "QrxSeK1U2Z2=", "oEquy/c=", "LATL", "g52vpT==",
      "+M5LNE2kJF5oJv39ekU3Ms==", "4Rfx5lFo", "/blZshPTdorT", "MTXDQA4z0Z9=", "ngau",
      "YF8fcEpFnRj/ESYT", "o9By", "pPyIW0khs9pVD2==", "pTGotarvlw+=", "rTvz",
      "Kllo0efx23JeA2==", "ghGCYg36Z0XOi0R=", "SmUTfkz=", "ZZEB",
      "3UbLYFYqlSa9TN6qi03DY+aMjga/", "IfWF", "p7ii3ATQ0tdVcVO0/2ob", "ehJvy6ZKP/+=",
      "xm1WkKGV7uIU1KOI", "knxBk5b7DKq1b4aHiML9h2==", "LxBT", "WulEMCOTkT==",
      "ka/byv2uc88eTFpB", "FOufrT==", "Z5syKqBCi1==", "tq/lrM5h", "hMeu6Ve7J/WMVyF7ZS0U",
      "3o0ErLGtGpQX", "lSuXBgu/vEt8cUF/ns==", "+Scq+JGhz7yw4t09tLI=",
      "IuD1Ww5mwKLmQ2Tow+fxL0Nm7AiEM1==", "/dG5nxazsz6kMQb1GX2n81+=", "Q2==", "nbTp7BM=",
      "SR6MTH4whKV+5s==", "IGUyA2==", "c47mJs==", "VeL8MRPyufs5Qhc=", "QXZo3tas3FafQBFyEBI=",
      "vFh9Z9+9aNCoBXt/3s==", "P4gkPxuhZfdwzn9kbwwv", "cRI/Tbajnr6uZr+N", "GmPT",
      "Cio3xtiQxNoaQxapp2==", "g/T9t45FUhj=", "uUo6Yf+o39ie", "kGLv03CjlZR=", "iyc=",
      "iSRzEg3e74XYt+bOa2==", "61zPfvA9n1==", "/BAutZ07lgr4", "qa8XGZM=",
      "nUfsayFsTtbVa4uba9z=", "wLDLoT==", "6YbBfg0Dl2==", "rz8JUcSPTaAK", "lZopMxbpP1==",
      "5k5i+841FX9vg+RcUS+=", "HIjcnAAF51==", "BlPfOewoIHIK6s==", "iJNjtxCnwO+utT==",
      "jBVJRT==", "MjWaJZ7fONxe", "1cQu9+FpuUu5M1==", "3LHpu2==", "rVtMQ1==", "ccRm0en9",
      "pyuJm2fF", "D3SBYT==", "gTG+aeqjVVcYl2==", "jwxe2bGE", "xK9Ei2==", "faJ4cYs=",
      "YmcFwkL4", "4QMN1s==", "sLxkTSoJ", "QFbjEhtcE0Ggj++s", "zhaMWjI=", "fIBukQZe",
      "0Tnk4yJD9e4g5EwK", "k/onw7WJ", "6d0B", "h2JW", "WEG7KfkzDhEaF1==", "N7ry",
      "l06jcB3jYhbptSZjTs==", "n0YVYyurYXtp7yppn1==", "e/08",
      "GJBdtZfLCAE/ZAbTsSD20Tan3qbi9s==", "xabsqsKOtLqAuT==", "r7lB71Z292==", "XElzvv0a",
      "Ut4WNHR=", "wiaXGCdtunE2oOXy8mBqnDljPYUG2ZaJwH3xJT0jNQtoapc=", "daMEvqD1LHT=",
      "JYxKDECm22==", "uARJDGsAQhZWAhCngTd1", "byWsnLZR", "UzSLbGV0T1==", "efsrEPVdys==",
      "B4Zrnb3MZgX0RNJVa9c=", "JSdvg/QWqCR=", "81EOXT==", "PnZyCdQ6BZR2gVlzBT==",
      "41rdo7YTfs1/rTMpAS1QObEsoSxr7T==", "vcU2cI++", "LJobCZhpiV0RYs==", "L5tRE1==",
      "TNGMiypEYgXhYBJAYRCbvgu57BJ9", "cksaILeqtEynyClPQo2bvXIT", "iJp8j1==", "72==",
      "SeA4X0Ws", "bpPVUN0nHJC/jmDo31cv", "e3g+eT==", "ltcJ7ST9c+q7Et6+", "s37yjQ3GqW4Fy1==",
      "Ewv3m3HH", "6p1/EGJh", "7gu67gp/", "BRzL", "uHW+uuUh", "if3q/SM=", "TlCcvrdo",
      "TieZDsm=", "VO9a/GxJkt2=", "tP4p8ObWNT==", "y+k4ks==", "WsFtxk7NDqs=",
      "+uoDPLUm1BHi/AWQuEf=", "U3lz", "D3frjs==", "fW4ZzT==", "vUjB+fuC02afDYrRO2==",
      "EbCp6mDlY7CoKLNOPOhBrND5", "K1==", "nnuXbF1=", "3Nt9", "IbqDo0Dt", "ODM732==",
      "U867TTQIKDXR", "DegUNY1fOzxVN2==", "3Nt9RNtwZUbAYT==", "d+nG/sox", "qQR5jtLGyxOj5Q46",
      "nlMEJIAD", "ikUgMHg5/ATHZ1==", "IUQfZ6QbDJNNRs8gz9QQWPsgQ110d1==",
      "nxwv5cSz7s3N+PSi0b9ZlT==", "FrYTM9nm+04LSsqonVziIuaNT1FXbgFN+p/PsIa7", "zuU6scM=",
      "pTIPBuj=", "ZU6aYbZmv+qmi0hYtS2=", "mpWh0lakOjfrtA/2", "EUq9v+Xq3yZ4aEty",
      "Ub31ZT8b8DSGsuJoYCkl41==", "RWvpJ2==", "Y980iAXQB46bQBZY", "Xig+TzoFRKgbns==", "Q5cM",
      "rAhY", "EM2bvZO+Cvl=", "5y1knT==", "Q6X0YV4I2Pf=", "efRkeYVIwEIyds==", "h+S/ks==",
      "JeGLk8K28jMLUnvc6dkN", "YgaWtN2/7/Xa3/+hYT==", "pqIYYcT=", "QHFU21==", "jN66l2==",
      "X6PmoJ4iYJN6UOtnYT==", "3XPzHxu0/s==", "SpwelN6B/UI=", "39NzAo7R", "w/5m72==",
      "/f2xxic9L1==", "IhYNB2ZX", "L2SQDDvgDo/Sv1==", "iJwhmoztK21=", "ihnN", "h/Br3SME6Uj=",
      "ngttlFGOnttPRy6Ra2==", "vOTGoT==", "d1==", "xfAhyHjp", "ZN6VEAbQjAbEcN6AET==",
      "NANqF1==", "nBJ/Z0XLjNR=", "ERbUiNqelSf=", "Ww1jCKeFrh1s5gZzt1==", "QeNE8VYmYnogw1==",
      "Lwh6Bv4A6yzHbaYZhznMA2==", "wGQ7", "jh6s+XI=", "IAJC", "Q0RNi4t+R+3WiyqMt+l=",
      "cxMhFhOoT5X8NX+G9T==", "Th6BY08Jv0ae3Npu71==", "M3b7fQubv0fYozQeXkFvypYvfLBkcmNl",
      "lBMxE64hs4an", "pe9LtPR=", "rkPYf502IifOh2aL+56OFq4HgfwM2s==", "lB69Q+68", "+YtO",
      "YNXCYT==", "lMDym90F", "wCIh/Dm=", "ixE6Bs==", "EZcS", "2WTWSDEsAB0ops2kPeT=",
      "ocCc6QR=", "bsovl2==", "uoKsaqWyvhR=", "HhhXaPXf62==", "vFWRqM2n24f=",
      "aabpnaSbfnSuMPmUNKEe6syOPNI=", "iN08", "W/cG", "g1UPvDYWYUxc", "ACXvd6j=", "pNbD",
      "UaBfu+0IK15Jpxn3KKFfNnLtfXZz31==", "nuM3XSEQV2RdFUkOdT==", "IeZ6VJFoxT==",
      "cusdjaigFxXZJyz3U9lWys==", "s4vQpnNX", "n6YO", "9hzgms==", "QjHwlnvl", "uR+N",
      "9vMO68QA", "WAyx4ibk5zdfGYOW7wxZ", "Vj8E", "idPQTeXEPIR=", "t0XCl0twfF3bZ0tAZ0t+fT==",
      "TkbPA1==", "BMg8Osj=", "iClHB/lnxb1=", "O+0S82==", "qD/mfs==", "OBoNJ2==", "y1mJPZF=",
      "XYM0GT==", "f2==", "YNt97rtq", "sFjVtyq3", "ctn22DM2vT==", "eU97jG9nPPKeUknx2i12",
      "nNhtcAX9REtRnBGUihl=", "30Thn+R=", "Vh2pJEdZvWV2eF7ja2==", "B1==", "i20+aHm=",
      "nTl7hT8L", "HxHMzVgZ", "rlJFZStW7+Az81==", "i3vW", "TS6tZFqPcbuqRF+JENl=",
      "k1AnSn0Njp8SZxlp", "BcAX2uFNps==", "kO4DDyN6dGtBE1==", "tIwdrTdwjKx6y2e5",
      "Jbp2G/z9igm=", "oaqvys==", "0XWiu+X66e+=", "n4+hiR3mEguR3RJSRT==",
      "EFZatRCmZ9lJcBXNjE2=", "lGtcJwF=", "8GVoHqKg", "kk4q6s==", "1WaU", "H1G98Zex",
      "mMUka1==", "3JhHt1==", "GZ/CPsbCd5+=", "DIJd+2==", "pitu8UXyIijY7vDELs==",
      "cJ5V3OBw/VnLP21I+2==", "mdwtYR8Xe1==", "ylvDm/LRf/2iGVio",
      "jdbQrZsXlsgYy5lWK0X/DSqMl+j=", "zQiEMkL0lh93fNKWlMl=", "MUi3+glY", "SUj=",
      "LHPX47YmV/wCxpBkpd6NcRarDCMfJ1==", "UsIO", "ps6Io1kVo+6I12==", "FHlX+besM3DUSpoS",
      "LmpLHysvL0RYGXF=", "WjIo2kyk", "4xPPqH/bFAEr53vqk0M4Ks==", "aP1w", "oHnqt6dkeKQVDHj=",
      "2yQDJQA/dboVIUerJNbLlxlNZxdhtT==", "fbZeLFLi", "4YeByKR=", "RriSpmI1",
      "9imFMfREcajF5jxIH79=", "DIhxXT==", "vbB+0FfUm22=", "O1OPklT=", "R964nBpaa4b4n4urt0z=",
      "slb932SfBBr/LkIGoT==", "PEETJpITb0f=", "iTq8rs==", "EmsccDmq/86QFj6zn4s=",
      "EeugMRbkXBh1", "ynmgNp5efS9Wxk9b1FX6", "EOF/pT==", "9ru8", "uQil", "xEbmH3ScHkPY",
      "qwLJwvcBYLYJ2ilbHUeFG1==", "0XMcu1==", "TQC00ft7grz=", "RdN0jZB6UyMM+f07XSs=",
      "ix23Rw+Z", "lUWTZEw7BfRr2YZtt4ZSIBTP4thvvT==", "8AvcjQMK", "GVv1LiRYKnQTJgeuNs==",
      "tNXqZFY5l+am7B8+", "pwTu+Ibuv5ikB2==", "Ly6kqSXy", "/LHf62==", "A9+y2v/5", "xHLab1==",
      "PCZ9Ji6M6FX20JWosLXR8VEK3J0SFT==", "oZXn8ywF", "nyR9", "LWvygamLdLMr6T==",
      "ZD/oodJY4QwUpztB7Vdvm1==", "m9xdkxXpVzjz", "8Aog0Nfyw/ncdaqDUax6u86b1Jbrks==",
      "fil3kX5IEFI=", "8aD5s2==", "2iJqF1==", "ZvdiPnDFF19O4uc=", "O5r+sV3k", "zBHn8s==",
      "Z7q94T==", "hlJtMT==", "q2DRzDAaf/cU", "Ej6Em1==", "bteDE/O+rd+=", "Jemww1==",
      "thbEcAAFsLrm", "7Hod81==", "l0s/EyuctB6PjNZ4", "EWeM8Fnx", "kNhHz2==",
      "pGFt01+mIyX+GfpF7SB0A1==", "0jcVRq4gu1l=", "xObBFUjq9CHl", "xqOuOR89mbs=",
      "sNYqfXshmy3g1XY4+DI0To2p4pykVjBBjJ5eZ19=", "p4z0DF6++LJh/QPhET==", "30t/Zrp5vT==",
      "YZwApXpoqPmD932fF9kAzKbOSiwd2T==", "oJz2jqyKe8M=", "E1045JgyxZ8rm2==", "xSDXceLCGsl=",
      "nr0SM1==", "JXH9DnfG6a29J1==", "hH1sL22=", "IJCa0Dd1Vf3/TnA3fJ1=", "PrtYfRwEUs==",
      "WPrRbck3c1==", "8+D1v1==", "VjTTiT==", "Pnk61TnJ3TPK/Hl=", "OpIB7xHQh+X+0T==",
      "iRFhTUbpv+3rZFpU", "0GR3jfnvPl9wRsoG2gDs", "7dfczT==", "8r59M2==", "BE6fiRYOBb18ZFJU",
      "a08JaUIJ3rqO7/6Ai2==", "r0fOGvyPJyP5rO1=", "XsWn91==", "3sBBDpmo", "DJRvyTcKHf8A",
      "uBMzqI+z", "f5JG1coWarc=", "iBX9jN2=", "SQ9F", "jdMB/e28lT==", "CcC/WT==", "3T==",
      "2pI57s==", "jNGLjNX9", "B+JUBS1yBF3fR+lwZhj=", "rkhPeFVFETZ3vKKFJUzq",
      "NZ/N1niQtRIlPVIBcnM4CB6CU2==", "WR64lhsDv2==", "eV1a", "Ofd1Y+ue", "5eAyVmm=",
      "yUtKVT==", "bTSdC1==", "3TxKUJHBsa2=", "gdedjd1t", "MqtHf2==", "kAL0H2==",
      "RRaFKjACA1==", "0iIV", "nRT8EXbSntYSRE3732==", "1Ov5W40EM9IsXGONc1==",
      "kO60MstnSGWQ1eJh+Yt3", "aRG0+DCRlIe4dikgBc1p", "K2==", "dFmqp6mlcQc=",
      "RNtLYFCbvRtNYBJ9", "ghGMYBz=", "JHXB", "qbxZ", "FjYp81==", "Z++wTUtqvXt/cFhfQT==",
      "bXlboT==", "G/nt8lBR", "nLzqxHvPZABdqEOb", "sZsfvnl=", "rsfaGB+/",
      "HaBnnDZAC03lY6fvv/m=", "SAMU", "oxjNkpNPzT==", "y4IJEJuPyTI=", "zCgjd2==", "Z3T3pFR=",
      "9mGHoJHU1qqM2lMeDnee65RI", "mT==", "pYSgzfFsbFj=", "exmx0s==", "h0ErS74R", "sNkj",
      "2DXMh2==", "o8b6aqf9wf/Y", "3JzYqpvS", "C1wBcB2ngMaYqpiB", "vEXusehm2P9rfZmw4T==",
      "GK7qzL/mcCj=", "HSzkR1==", "6gYe42==", "0OUiY0PZYGQOaC9=", "vQdjlpsZ",
      "QBJhvBXdv4awnEZD", "rOAFEFiS152=", "i4F=", "lFYRvS6JjEYTZAt5", "x8fcXVFXHgca92==",
      "7b63k6+=", "5qBmw1==", "1J+2fNRu/2==", "DDF7PoGfrYkY369ExMeW", "UOnMMA2xG2==",
      "tUtAZ0Gwc2==", "JbkE", "aoXShJBXOW/Oc1==", "WX27ppOR", "YsRF4oYPcxGT",
      "zJ4pLsie5PxZnAQh", "Y+1F5Eh4EaEkZdm1WT==", "4E0DZXbB", "ZKq9Lh2=", "NmsE", "jpk2es==",
      "5vu2FO1=", "LT0y2cgYbZ289bdr22==", "cMVJNGk8ESDu5HVB6GUB", "wT5uT53iLOI=", "GsAc02==",
      "YCy93Tr2jgqVOxM=", "ONVWN2==", "6qnO9GpXKRenqaLgKa+=", "2hrpnDRuaroF",
      "3C0ENG0O2R4JJFkuvJ8r", "RRd102==", "7rXWZhRycgpwZU3CR2==", "N3Ju09C3CDR=",
      "0LAZVWQFXs==", "vg6wBBJ0T+GzE0hX", "DlmPRbTjX1M=", "u/t8Xc1Oe1==", "LGUuGDla", "q/z+",
      "h/ZFen7fWCOpT9nH5T==", "zJUAk2FadXj1GbpTL1TjX11P61==", "tXXwt/1hc/u8TSYTlT==",
      "Hviifeuh22==", "3cd2Uh6rpLrKMO/Es2F=", "0Tc=", "lhCGQ4D/iRf=",
      "3qbQSlX8wsyWJbOgeMok5gNikoc272==", "8sAaEs==", "3Ro7", "lgXotA6et0pmc4aP", "I83W1s==",
      "U1==", "UFyBqFYwO1==", "XlJ0sGh0WZPj+1==", "hxihW9H8bt2=",
    },
  }, {
    __index = function(object, key) return rawget(object, "sN") end,
    __newindex = function(object2, key2, value) end,
  })

  for index, value2 in ipairs({ { 1, 1429 }, { 1, 627 }, { 628, 1429 } }) do
    for _skipShuffle = 1, 0 do -- [已禁用] 原 while 洗牌循环：去混淆后恒真，会锁死主线程
      v2.EC[value2[1]], v2.sm[value2[2]], value2[1], value2[2] = v2.Ceb[value2[2]], v2.cj[value2[1]], value2[1] + 1, value2[2] - 1
    end
  end

  do
    local v3 = v1({ sn = string.len }, {
      __index = function(object3, key3) return rawget(object3, "sn") end,
      __newindex = function(object4, key4, value3) end,
    })

    local v4 = v1({ NP = v2.SW }, {
      __index = function(object5, key5) return rawget(object5, "NP") end,
      __newindex = function(object6, key6, value4) end,
    })

    local v5 = v1({ wP = string.char }, {
      __index = function(object7, key7) return rawget(object7, "wP") end,
      __newindex = function(object8, key8, value5) end,
    })

    local v6 = v1({ P1 = type }, {
      __index = function(object9, key9) return rawget(object9, "P1") end,
      __newindex = function(object10, key10, value6) end,
    })

    local v7 = v1({ cX = table.concat }, {
      __index = function(object11, key11) return rawget(object11, "cX") end,
      __newindex = function(object12, key12, value7) end,
    })

    local v8 = v1({ ne = math.floor }, {
      __index = function(object13, key13) return rawget(object13, "ne") end,
      __newindex = function(object14, key14, value8) end,
    })

    local v9 = v1({ gF = string.sub }, {
      __index = function(object15, key15) return rawget(object15, "gF") end,
      __newindex = function(object16, key16, value9) end,
    })

    local v10 = v1({
      Vgb = {
        m = 40,
        K = 62,
        Y = 25,
        P = 42,
        H = 31,
        A = 35,
        v = 30,
        ["/"] = 51,
        l = 28,
        U = 38,
        ["0"] = 6,
        p = 9,
        q = 41,
        ["5"] = 47,
        k = 63,
        u = 1,
        ["6"] = 33,
        G = 61,
        i = 27,
        C = 45,
        ["+"] = 36,
        M = 44,
        ["8"] = 49,
        ["9"] = 52,
        t = 21,
        y = 55,
        ["4"] = 3,
        b = 37,
        z = 56,
        L = 46,
        n = 18,
        w = 50,
        W = 58,
        r = 7,
        O = 34,
        F = 4,
        ["3"] = 17,
        x = 59,
        g = 23,
        B = 22,
        j = 24,
        s = 48,
        ["1"] = 0,
        Q = 14,
        S = 39,
        X = 5,
        f = 8,
        d = 10,
        o = 2,
        D = 15,
        h = 53,
        ["7"] = 26,
        e = 43,
        J = 57,
        E = 19,
        c = 12,
        R = 20,
        ["2"] = 32,
        I = 60,
        N = 54,
        Z = 29,
        a = 13,
        V = 11,
        T = 16,
      },
    }, {
      __index = function(object17, key17) return rawget(object17, "Vgb") end,
      __newindex = function(object18, key18, value10) end,
    })

    local v11 = v1({ PV = table.insert }, {
      __index = function(object19, key19) return rawget(object19, "PV") end,
      __newindex = function(object20, key20, value11) end,
    })

    for i = 1, #v4.Kab do
      local v12 = v1({ V2 = v4.aY[i] }, {
        __index = function(object21, key21) return rawget(object21, "V2") end,
        __newindex = function(object22, key22, value12) end,
      })

      if v6.ps(v12.pg) == "string" then
        local v13 = v1({ fhb = v3.x9(v12.v1) }, {
          __index = function(object23, key23) return rawget(object23, "fhb") end,
          __newindex = function(object24, key24, value13) end,
        })

        local v14 = v1({ pf = {} }, {
          __index = function(object25, key25) return rawget(object25, "pf") end,
          __newindex = function(object26, key26, value14) end,
        })

        local v15 = v1({ N_ = 1 }, {
          __index = function(object27, key27) return rawget(object27, "N_") end,
          __newindex = function(object28, key28, value15) end,
        })

        local v16 = v1({ plb = 0 }, {
          __index = function(object29, key29) return rawget(object29, "plb") end,
          __newindex = function(object30, key30, value16) end,
        })

        local v17 = v1({ Fw = 0 }, {
          __index = function(object31, key31) return rawget(object31, "Fw") end,
          __newindex = function(object32, key32, value17) end,
        })

        for _skipDecrypt = 1, 0 do -- [已禁用] 原 while 解密循环：同上
          local v18 = v1({ eB = v9.ni(v12.Clb, v15.Cc, v15.yX) }, {
            __index = function(object33, key33) return rawget(object33, "eB") end,
            __newindex = function(object34, key34, value18) end,
          })

          local v19 = v1({ pfb = v10.O_[v18.DZ] }, {
            __index = function(object35, key35) return rawget(object35, "pfb") end,
            __newindex = function(object36, key36, value19) end,
          })

          if v19.e1 then
            v16.Jhb = v16.r3 + v19.uf * 64 ^ (3 - v17.tq)
            v17.gh = v17.qJ + 1

            if v17.eP == 4 then
              v17.MT = 0

              local v20 = v1({ Ei = v8.jjb(v16.kN / 65536) }, {
                __index = function(object37, key37) return rawget(object37, "Ei") end,
                __newindex = function(object38, key38, value20) end,
              })

              local v21 = v1({ ry = v8.y4(v16.ew % 65536 / 256) }, {
                __index = function(object39, key39) return rawget(object39, "ry") end,
                __newindex = function(object40, key40, value21) end,
              })

              local v22 = v1({ zm = v16.fd % 256 }, {
                __index = function(object41, key41) return rawget(object41, "zm") end,
                __newindex = function(object42, key42, value22) end,
              })

              v11.WF(v14.VQ, v5.DC(v20.ij, v21.I4, v22.W2))
              v16.hC = 0
            end
          elseif v18.Ph == "=" then
            v11.Dx(v14.scb, v5.Hu(v8.dH(v16.cn / 65536)))

            if v15.De >= v13.GL or v9.Rf(v12.UD, v15.X4 + 1, v15.tib + 1) ~= "=" then
              v11.qu(v14.fZ, v5.wlb(v8.z2(v16.Io % 65536 / 256)))
            end

            break
          end

          v15.Deb = v15.b6 + 1
        end

        v4.pk[i] = v7.Q(v14.Job)
      end
    end
  end
end

local v23 = {}
local floor = math.floor
local random = math.random
local remove = table.remove
local char = string.char
local v24 = 0
local v25 = 2
local v26 = {}

do
  local v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43,
    v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61,
    v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79,
    v80, v81, v82, v83, v84, v85, v86, v87, v88

  for j = 1, 256 do
    v23[j] = j
  end

  repeat
    local v89
    v89 = remove(v23, (random(1, #v23)))
    v26[v89] = char(v89 - 1)
  until #v23 == 0
end

local v90

local function f1()
  if #v90 == 0 then
    v24 = (v24 * 201 + 13124405773027) % 35184372088832

    repeat
      v25 = v25 * 174 % 257
    until v25 ~= 1

    local v91
    v91 = v25 % 32

    local v92
    v92 = (floor(v24 / 2 ^ (13 - (v25 - v91) / 32))) % 4294967296 / 2 ^ v91

    local v93
    v93 = (floor(v92 % 1 * 4294967296)) + (floor(v92))

    local v94
    v94 = v93 % 65536

    local v95
    v95 = (v93 - v94) / 65536

    local v96
    v96 = v94 % 256

    local v97
    v97 = v95 % 256

    v90 = { v96, (v94 - v96) / 256, v97, (v95 - v97) / 256 }
  end

  return table.remove(v90)
end

do
  v90 = {}
  local v98 = f1
end

local v99 = {}
v100 = (setmetatable({}, { __index = v99, __metatable = nil }))

local function f2(p1, p2)
  local v101 = p1
  local v102 = p2
  local v103 = v99

  if v99[p2] then
  else
    v90 = {}

    local v104
    v104 = v26

    v24 = p2 % 35184372088832
    v25 = p2 % 255 + 2

    local v105
    v105 = string.len(p1)

    v99[p2] = ""

    local v106
    v106 = 97

    for k = 1, v105 do
      v106 = ((string.byte(p1, k)) + (f1()) + v106) % 256
      v99[p2] = v99[p2] .. v26[v106 + 1]
    end
  end

  return p2
end

do
  do
  end

  tweenService = (game:GetService("TweenService"))

  do
  end

  userInputService = (game:GetService("UserInputService"))

  do
  end

  runService = (game:GetService("RunService"))
  local v107 = game

  do
  end

  local v108 = v107.GetService(v107, "Players")

  do
  end

  coreGui = (game:GetService("CoreGui"))

  do
  end

  game:GetService("VirtualInputManager")
  localPlayer = v108.LocalPlayer
end

do
  do
  end

  touchEnabled = userInputService.TouchEnabled and not userInputService.MouseEnabled
  local v109 = touchEnabled

  do
  end

  local viewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize

  vector = viewportSize
  vector = viewportSize or Vector2.new(1280, 720)

  v110 = {
    Glass = (Color3.fromRGB(17, 19, 27)),
    Card = (Color3.fromRGB(30, 34, 48)),
    CardHover = (Color3.fromRGB(42, 47, 65)),
    Track = (Color3.fromRGB(46, 51, 70)),
    Text = (Color3.fromRGB(238, 242, 252)),
    SubText = (Color3.fromRGB(152, 161, 186)),
    Muted = (Color3.fromRGB(110, 118, 142)),
    Accent = (Color3.fromRGB(120, 146, 255)),
    Accent2 = (Color3.fromRGB(178, 122, 255)),
    Danger = (Color3.fromRGB(255, 106, 130)),
    Success = (Color3.fromRGB(80, 200, 120)),
    Warn = (Color3.fromRGB(255, 170, 80)),
  }

  v111 = {
    AutoPickup = false,
    GrabWait = 0.15,
    MinInteractWait = 0.12,
    MaxTeleportDist = 6,
    AutoSellAfterPickup = true,
    ToggleKey = Enum.KeyCode.RightShift,
  }

  v112 = {
    Screw = true,
    Pipe = true,
    Bucket = true,
    Baterry = true,
    Battery = true,
    Gear = true,
    Cleaner = true,
    Emerald = true,
    Amethyst = true,
    AmethystCrystal = true,
    Diamond = true,
    Gold = true,
    Copper = true,
    Meat = true,
    Scrap = true,
    Iron = true,
    Steel = true,
    Metal = true,
    Wire = true,
    Can = true,
    Bottle = true,
    Jade = true,
  }

  v113 = { Picked = 0, Sold = 0, Earned = 0 }
end

local function f3(p3, p4)
  local v114 = p4
  local instance = Instance.new(p3)
  local v115 = pairs

  do
  end

  for v116, v117 in v115(p4 or {}) do
    instance[v116] = v117
  end

  return instance
end

v118 = true

local function f4()
  return
end

local function f5()
  return
end

local function f6()
  local v119, v120 = pcall(function()
    do
    end

    return (game:GetService("Players")).LocalPlayer.leaderstats.Golds.Value
  end)

  local v121 = v120

  if v119 then
    local v122
    v122 = tonumber(v120)

    if v122 then
      return v122
    else
      return 0
    end
  else
    return 0
  end
end

local function f7(p5, p6, p7, p8, p9)
  local v123 = p7
  local v124 = p5
  local v125 = not p5
  local v126 = p6
  local v127 = p8
  local v128 = p9
  local v129 = v125 or not p5.Parent

  if v129 then
    return
  else
    local new
    new = TweenInfo.new

    local v130
    v130 = p6 or 0.25

    local v131
    v131 = tweenService

    local quint
    quint = p8 or Enum.EasingStyle.Quint

    local v132
    v132 = tweenService

    local v133
    v133 = tweenService

    local out
    out = p9 or Enum.EasingDirection.Out

    local v134
    v134 = tweenService

    local create
    create = tweenService:Create(p5, (new(v130, quint, out)), p7)
    create:Play()

    return create
  end
end

local v135 = f3

local function f8(p10, p11, p12, p13)
  local v136 = p10
  local v137 = p13
  local v138 = p11
  local thickness = p12 or 1
  local v139 = f3
  local track = p11 or v110.Track
  local v140 = f3

  return f3("UIStroke", {
    Thickness = thickness,
    Color = track,
    Transparency = p13 or 0.6,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    Parent = p10,
  })
end

local function f9(parent, p14)
  return f3("UICorner", { CornerRadius = (UDim.new(0, p14 or 10)), Parent = parent })
end

do
  local v141 = f8
  local v142 = f7
end

local v143 = {}

task.spawn(function()
  local v144

  while v118 do
    for m = #v143, 1, -1 do
      local v145
      v145 = v143[m]

      do
      end

      if v145 and v145.Parent then
        v145.Rotation = (v145.Rotation + 2.4) % 360
      else
        table.remove(v143, m)
      end
    end

    task.wait(0.05)
  end

  return
end)

local function f10(p15)
  local v146 = p15
  local v147 = p15 ~= nil
  local isDescendantOf = v147

  if v147 then
    local v148
    v148 = p15.Parent ~= nil

    local v149
    v149 = v148

    do
    end

    isDescendantOf = v148 and p15:IsDescendantOf(workspace)
  end

  return isDescendantOf
end

local function f11(p16, p17)
  local v150 = f8(p16, (Color3.fromRGB(255, 255, 255)), p17 or 1.4, 0.35)
  local colorSequenceKeypoint = ColorSequenceKeypoint.new(0, v110.Accent)

  do
  end

  local v151 = {
    colorSequenceKeypoint, (ColorSequenceKeypoint.new(0.5, v110.Accent2)),
    ColorSequenceKeypoint.new(1, v110.Accent),
  }

  do
  end

  local v152 = f3("UIGradient", { Color = (ColorSequence.new(v151)), Parent = v150 })
  table.insert(v143, v152)
  return v150
end

local function f12()
  local character = localPlayer.Character
  local v153 = character

  do
  end

  return character and character:FindFirstChild("HumanoidRootPart")
end

local v154 = f11

local function f13(p18)
  local v155 = p18

  if not p18 then
    return nil
  else
    if (p18:IsA("BasePart")) then
      return p18
    else
      return p18:FindFirstChildWhichIsA("BasePart", true)
    end
  end
end

local function f14()
  local v156, v157

  local v158, v159 = pcall(function()
    if gethui then
      return gethui()
    else
      return
    end
  end)

  do
  end

  if v158 and v159 then
    return v159
  else
    local v160, v161
    v160, v161 = pcall(function() return coreGui end)

    do
    end

    if v160 and v161 then
      return v161
    else
      local v162
      v162 = localPlayer
      return localPlayer:WaitForChild("PlayerGui")
    end
  end
end

do
  local v163 = f12
  local v164 = f13
  local v165 = f10

  v166 = (f3("ScreenGui", {
    Name = "ERHubNotify",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999999,
  }))

  v166.Parent = f14()
end

local parent2 = (f3("Frame", {
  AnchorPoint = (Vector2.new(1, 0)),
  Position = (UDim2.new(1, -14, 0, 14)),
  Size = (UDim2.new(0, touchEnabled and 250 or 300, 0, 0)),
  AutomaticSize = Enum.AutomaticSize.Y,
  BackgroundTransparency = 1,
  Parent = v166,
}))

f3("UIListLayout", {
  Padding = (UDim.new(0, 8)),
  SortOrder = Enum.SortOrder.LayoutOrder,
  HorizontalAlignment = Enum.HorizontalAlignment.Right,
  Parent = parent2,
})

local function f15(p19, p20, p21, p22)
  local v167 = p19
  local v168 = p22
  local v169 = p20
  local v170 = p21
  local accent = p22 or v110.Accent

  local v171 = (f3("Frame", {
    Size = (UDim2.new(1, 0, 0, 66)),
    BackgroundColor3 = v110.Glass,
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    Parent = parent2,
    LayoutOrder = -(math.floor((tick()) * 1000)),
  }))

  local v172
  f9(v171, 10)
  f11(v171, 1.2)

  local v173 = f3("Frame", {
    Size = (UDim2.new(0, 3, 1, -16)),
    Position = (UDim2.new(0, 8, 0, 8)),
    BackgroundColor3 = accent,
    BorderSizePixel = 0,
    Parent = v171,
  })

  f9(v173, 2)

  f3("TextLabel", {
    Text = p19,
    Size = (UDim2.new(1, -58, 0, 20)),
    Position = (UDim2.new(0, 20, 0, 9)),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = v110.Text,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = v171,
  })

  local v174 = f3
  local text = p20 or ""
  local v175 = f3

  f3("TextLabel", {
    Text = text,
    Size = (UDim2.new(1, -50, 0, 26)),
    Position = (UDim2.new(0, 20, 0, 31)),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextColor3 = v110.SubText,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Top,
    TextWrapped = true,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Parent = v171,
  })

  local v176 = f3("TextButton", {
    Text = "×",
    Size = (UDim2.fromOffset(22, 22)),
    Position = (UDim2.new(1, -30, 0, 9)),
    BackgroundColor3 = v110.Track,
    BackgroundTransparency = 0.4,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextColor3 = v110.SubText,
    AutoButtonColor = false,
    BorderSizePixel = 0,
    Parent = v171,
  })

  f9(v176, 6)

  v171.Position = UDim2.new(1, 320, 0, 0)
  v171.BackgroundTransparency = 1

  f7(
    v171, 0.4, { Position = (UDim2.new(0, 0, 0, 0)), BackgroundTransparency = 0.3 },
    Enum.EasingStyle.Back
  )

  f7(v173, 0.35, { BackgroundTransparency = 0 })

  local v177 = false

  local function f16()
    local v178

    if v177 then
      return
    else
      v177 = true

      local v179

      v179 = f7(
        v171, 0.26, { Position = (UDim2.new(1, 320, 0, 0)), BackgroundTransparency = 1 },
        Enum.EasingStyle.Quart, Enum.EasingDirection.In
      )

      if v179 then
        do
        end

        v179.Completed:Connect(function()
          local v180 = v171
          v171:Destroy()
          return
        end)
      else
        local v181
        v181 = v171
        v171:Destroy()
      end

      return
    end
  end

  do
  end

  v176.MouseButton1Click:Connect(f16)
  task.delay(p21 or 3, f16)
  return
end

local f17

local function f18()
  local v182 = {}
  local v183 = localPlayer
  local backpack = localPlayer:FindFirstChild("Backpack")

  if backpack then
    for index2, value23 in ipairs(backpack:GetChildren()) do
      if (f17(value23)) then
        table.insert(v182, value23)
      end
    end
  end

  return v182
end

do
  function f17(p23)
    local v184 = p23
    local v185 = not p23
    local v186 = v185

    do
    end

    if v185 or not (p23:IsA("Tool")) then
      return false
    else
      return v112[p23.Name] == true
    end
  end

  local v187 = f18
end

local f19

local function f20()
  return #(f18()) + #(f19())
end

function f19()
  local v188 = {}
  local character2 = localPlayer.Character

  if character2 then
    for index3, value24 in ipairs(character2:GetChildren()) do
      if (f17(value24)) then
        table.insert(v188, value24)
      end
    end
  end

  return v188
end

local v189

local function f21()
  do
  end

  local parent3 = v189 and v189.Parent
  local v190

  if parent3 then
    return v189
  else
    do
    end

    local findFirstChild
    findFirstChild = workspace:FindFirstChild("ScrapRecycler", true)

    if findFirstChild then
      v189 = findFirstChild
    end

    return findFirstChild
  end
end

local function f22()
  local character3 = localPlayer.Character
  local v191 = character3
  local v192, v193

  do
  end

  local humanoid = character3 and character3:FindFirstChildOfClass("Humanoid")

  if not humanoid then
    return
  else
    for index4, value25 in ipairs(character3:GetChildren()) do
      do
      end

      do
      end

      if (value25:IsA("Tool")) and not (f17(value25)) then
        pcall(function()
          local v194 = humanoid
          humanoid:UnequipTools()
          return
        end)

        task.wait(0.05)
        return
      end
    end

    return
  end
end

do
  local v195 = f20
  local v196 = f22
  v189 = nil
end

local function f23()
  local character4 = localPlayer.Character
  local v197 = character4

  do
  end

  local humanoid2 = character4 and character4:FindFirstChildOfClass("Humanoid")
  local v198

  if not humanoid2 then
    return false
  else
    local v199
    v199 = f18()

    if #v199 == 0 then
      return false
    else
      v198 = v199[1]

      pcall(function()
        local v200 = humanoid2
        humanoid2:EquipTool(v198)
        return
      end)

      local v201
      v201 = os.clock()

      while true do
        local v202
        v202 = v198.Parent ~= character4

        local v203
        v203 = v202

        do
        end

        if v202 and (os.clock()) - v201 < 0.2 then
          task.wait(0.01)
        else
          break
        end
      end

      return v198.Parent == character4
    end
  end
end

local function f24(p24)
  local v204 = p24
  local v205 = not p24
  local v206 = v205
  local v207, v208

  if not v205 then
    local v209
    v209 = not p24.Parent

    local v210
    v210 = v209

    do
    end

    v206 = v209 or not (p24:IsDescendantOf(workspace))
  end

  if v206 then
    return false
  else
    local v211
    v211 = f13(p24)

    if not v211 then
      return false
    else
      do
      end

      do
      end

      if v211.Transparency >= 0.99 or v211.Position.Y < -500 then
        return false
      else
        return true
      end
    end
  end
end

do
  local v212 = f21
  local v213 = f24
end

local function f25()
  local v214 = {}
  local v215 = {}

  local function f26(p25)
    local v216 = p25
    local v217 = p25

    if p25 then
      local v218
      v218 = not v215[p25]

      local v219
      v219 = v218

      do
      end

      v217 = v218 and f24(p25)
    end

    if v217 then
      v215[p25] = true
      table.insert(v214, p25)
    end

    return
  end

  do
  end

  local scraps = workspace:FindFirstChild("Scraps")
  local v220, v221, v222, v223

  if scraps then
    for index5, value26 in ipairs(scraps:GetChildren()) do
      f26(value26)

      for index6, value27 in ipairs(value26:GetChildren()) do
        if v112[value27.Name] then
          f26(value27)
        end

        for index7, value28 in ipairs(value27:GetChildren()) do
          if v112[value28.Name] then
            f26(value28)
          end
        end
      end
    end
  end

  do
  end

  local golds = workspace:FindFirstChild("Golds")

  if golds then
    for index8, value29 in ipairs(golds:GetChildren()) do
      f26(value29)

      for index9, value30 in ipairs(value29:GetChildren()) do
        if v112[value30.Name] then
          f26(value30)
        end

        for index10, value31 in ipairs(value30:GetChildren()) do
          if v112[value31.Name] then
            f26(value31)
          end
        end
      end
    end
  end

  do
  end

  for index11, value32 in ipairs(workspace:GetChildren()) do
    local v224
    v224 = value32 ~= scraps

    local v225
    v225 = v224

    if v224 then
      local v226
      v226 = value32 ~= golds

      local v227
      v227 = v226

      if v226 then
        do
        end

        do
        end

        v227 = value32 ~= workspace.Terrain and v112[value32.Name]
      end

      v225 = v227
    end

    if v225 then
      f26(value32)
    end
  end

  local v228 = (f12())

  if v228 then
    table.sort(v214, function(p26, p27)
      local v229 = f13(p26)
      local v230 = f13(p27)

      if not v229 then
        return false
      else
        if not v230 then
          return true
        else
          return (v229.Position - v228.Position).Magnitude
            < (v230.Position - v228.Position).Magnitude
        end
      end
    end)
  end

  return v214
end

local function f27(p28, p29, p30)
  local v231 = p28
  local v232 = p29
  local v233 = p30
  local findFirstChildWhichIsA = p28:FindFirstChildWhichIsA("ClickDetector", true)
  local findFirstChildWhichIsA2 = p28:FindFirstChildWhichIsA("ProximityPrompt", true)
  local v234 = firetouchinterest
  local v235 = v234
  local v236, v237

  if v234 then
    local v238
    v238 = p30

    local parent4
    parent4 = p30

    if p30 then
      do
      end

      do
      end

      parent4 = p30.Parent and p29
    end

    v235 = parent4
  end

  if v235 then
    pcall(function()
      firetouchinterest(p30, p29, 0)
      firetouchinterest(p30, p29, 1)
      return
    end)
  end

  return
end

local function f28(p31)
  local v239 = p31
  local v240 = f12()
  local v241, v242, v243, v244, v245, v246, humanoid3, cframe, walkSpeed

  if not v240 then
    return false
  else
    local v247
    v247 = f13(p31)

    if not v247 then
      return true
    else
      local parent5
      parent5 = v240.Parent

      local v248
      v248 = parent5

      do
      end

      humanoid3 = parent5 and parent5:FindFirstChildOfClass("Humanoid")

      do
      end

      do
      end

      if not humanoid3 or humanoid3.Health <= 0 then
        return false
      else
        local v249
        v249 = f20()

        local position
        position = v247.Position

        cframe = (CFrame.new(position + (Vector3.new(0, 3, 0))))
        walkSpeed = humanoid3.WalkSpeed

        local v250
        v250 = false

        for n = 1, 2 do
          local v251 = (f12())

          if not v251 then
            break
          else
            pcall(function()
              humanoid3.WalkSpeed = 0

              v251.CFrame = cframe
              v251.AssemblyLinearVelocity = Vector3.new(0, 0, 0)

              return
            end)

            local v252
            v252 = os.clock()

            while (os.clock()) - v252 < 0.4 do
              local v253
              v253 = f12()

              do
              end

              if v253 and (v253.Position - position).Magnitude <= v111.MaxTeleportDist then
                break
              else
                if not v118 then
                  break
                else
                  do
                  end

                  runService.Heartbeat:Wait()
                end
              end
            end

            local v254
            v254 = f12()

            do
            end

            if v254 and (v254.Position - position).Magnitude <= 12 then
              f27(p31, v247, v254)
              task.wait(math.max(v111.GrabWait, v111.MinInteractWait))

              local v255
              v255 = not (f10(p31))

              local v256
              v256 = v255

              do
              end

              if v255 or (f20()) > v249 then
                v250 = true
                break
              else
                if not v118 then
                  break
                else
                  task.wait(0.05)
                end
              end
            else
              if not v118 then
                break
              else
                task.wait(0.05)
              end
            end
          end
        end

        local v257
        v257 = not v250

        local v258
        v258 = v257

        if v257 then
          local v259
          v259 = f10(p31)

          local v260
          v260 = v259

          do
          end

          v258 = v259 and (f20()) == v249
        end

        if v258 then
          local v261
          v261 = f12()

          do
          end

          if v261 and (v261.Position - position).Magnitude <= 12 then
            f27(p31, v247, v261)
            task.wait((math.max(v111.GrabWait, v111.MinInteractWait)) * 1.5)
          end
        end

        pcall(function()
          local character5 = localPlayer.Character
          local humanoid4 = character5
          local v262

          if character5 then
            do
            end

            humanoid4 = localPlayer.Character:FindFirstChildOfClass("Humanoid")
          end

          local v263 = humanoid4

          if v263 then
            v263.WalkSpeed = walkSpeed
          end

          return
        end)

        local v264
        v264 = not (f10(p31))

        local v265
        v265 = v264

        do
        end

        return v264 or (f20()) > v249
      end
    end
  end
end

local function f29()
  local count = 0
  local count2 = 0
  local v266, v267

  while true do
    do
    end

    do
    end

    if v118 and count2 < 4 then
      local v268
      v268 = f25()

      if #v268 == 0 then
        break
      else
        count2 = count2 + 1
        f4("第 " .. count2 .. " 轮扫图 · " .. #v268 .. " 件", v110.Accent)

        for index12, value33 in ipairs(v268) do
          if not v118 then
            break
          else
            if (f10(value33)) then
              if (f28(value33)) then
                count = count + 1
                v113.Picked = v113.Picked + 1

                if v113.Picked % 3 == 0 then
                  f5()
                end
              end
            end
          end
        end

        if #(f25()) == 0 then
          break
        else
          task.wait(0.15)
        end
      end
    else
      break
    end
  end

  f5()
  return count
end

local v269 = f23

local function f30()
  local v270 = f21()
  local v271 = v270
  local v272, v273, v274

  do
  end

  local v275 = v270 and f13(v270)
  local v276, v277

  if not v275 then
    return 0
  else
    f22()
    v276 = (f12())

    if not v276 then
      return 0
    else
      local v278
      v278 = f6()

      local vector2
      vector2 = Vector3.new(0, 3, 0)

      v277 = v275.Position + vector2

      do
      end

      runService.Heartbeat:Wait()

      local v279
      v279 = 0

      local v280
      v280 = 0

      while true do
        local v281
        v281 = v118

        local v282
        v282 = v281

        if v281 then
          do
          end

          do
          end

          v282 = (f20()) > 0 and v280 < 40
        end

        if v282 then
          v276 = (f12())

          if not v276 then
            break
          else
            if v280 % 6 == 5 then
              pcall(function()
                v276.CFrame = CFrame.new(v277)
                return
              end)
            end

            if #(f19()) == 0 then
              f23()
              task.wait(0.03)
            end

            if #(f19()) > 0 then
              local v283
              v283 = f20()

              f27(v270, v275, v276)
              task.wait(0.06)

              local v284
              v284 = f20()

              if v284 < v283 then
                v279 = v279 + (v283 - v284)
                v280 = 0
              else
                v280 = v280 + 1
              end
            else
              v280 = v280 + 1
            end
          end
        else
          break
        end
      end

      local v285
      v285 = math.max((f6()) - v278, 0)

      if v285 > 0 then
        v113.Earned = v113.Earned + v285
      end

      return v279
    end
  end
end

do
  local v286 = touchEnabled
  local v287 = touchEnabled

  do
  end

  v288 = touchEnabled and math.clamp(vector.X * 0.92, 320, 470) or 620
  local v289 = touchEnabled
  local v290 = touchEnabled

  do
  end

  v291 = touchEnabled and math.clamp(vector.Y * 0.66, 300, 430) or 440

  v292 = (f3("ScreenGui", {
    Name = "ERHub",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999998,
  }))

  v292.Parent = f14()

  v293 = (f3("Frame", {
    AnchorPoint = (Vector2.new(0.5, 0.5)),
    Position = (UDim2.new(0.5, 0, 0.5, 0)),
    Size = (UDim2.fromOffset(v288, v291)),
    BackgroundColor3 = v110.Glass,
    BackgroundTransparency = 0.18,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Parent = v292,
  }))

  f9(v293, 16)
end

f11(v293, 1.5)

local function f31(p32, p33, p34)
  local v294 = p33
  local v295 = p32
  local v296 = p34
  local v297 = false
  local inputBegan = p32.InputBegan
  local v298, v299, position2, position3, position4, v300

  inputBegan:Connect(function(p35)
    local v301 = p35

    do
    end

    do
    end

    if p35.UserInputType == Enum.UserInputType.MouseButton1
      or p35.UserInputType == Enum.UserInputType.Touch then
      position4 = p35.Position
      v300 = (tick())
      v297 = true
      position2 = p35.Position
      position3 = p33.Position
    end

    return
  end)

  do
  end

  p32.InputEnded:Connect(function(input)
    local v302 = input

    do
    end

    local v303 = input.UserInputType == Enum.UserInputType.MouseButton1
      or input.UserInputType == Enum.UserInputType.Touch

    local v304, v305, v306, v307

    if v303 then
      local v308
      v308 = position4

      local v309
      v309 = v308

      if v308 then
        do
        end

        do
        end

        v309 = v300 and p34
      end

      if v309 then
        local v310
        v310 = input.Position - position4

        do
        end

        do
        end

        if (math.sqrt(v310.X * v310.X + v310.Y * v310.Y)) <= 8 and (tick()) - v300 <= 0.5 then
          p34()
        end
      end

      v297 = false
      position4 = nil
      v300 = nil
    end

    return
  end)

  do
  end

  userInputService.InputChanged:Connect(function(input2)
    local v311 = v297
    local v312 = v311
    local v313 = input2
    local v314, v315

    if v311 then
      do
      end

      do
      end

      v312 = input2.UserInputType == Enum.UserInputType.MouseMovement
        or input2.UserInputType == Enum.UserInputType.Touch
    end

    if v312 then
      local v316
      v316 = input2.Position - position2

      p33.Position = UDim2.new(
        position3.X.Scale, position3.X.Offset + v316.X, position3.Y.Scale,
        position3.Y.Offset + v316.Y
      )
    end

    return
  end)

  return
end

do
  v317 = f3("Frame", {
    Size = (UDim2.new(1, 0, 0, 52)),
    BackgroundTransparency = 1,
    Parent = v293,
  })

  f9((f3("Frame", {
    Size = (UDim2.fromOffset(8, 8)),
    Position = (UDim2.new(0, 20, 0, 14)),
    BackgroundColor3 = v110.Accent,
    BorderSizePixel = 0,
    Parent = v317,
  })), 4)

  f3("TextLabel", {
    Text = "ER Hub（刷钱）Lethal ape",
    Size = (UDim2.new(0, 300, 0, 20)),
    Position = (UDim2.new(0, 38, 0, 9)),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextColor3 = v110.Text,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = v317,
  })

  local v318 = f3
  local v319 = touchEnabled

  do
  end

  local text2 = touchEnabled and "手机模式" or "PC / PE 互通 · RightShift 收起"

  do
  end

  do
  end

  local udim = UDim2.new(0, 300, 0, 14)

  do
  end

  do
  end

  local udim2 = UDim2.new(0, 38, 0, 28)

  do
  end

  local font = Enum.Font
  v320.FK[8] = "cA\184\176r"
  local gotham = font.Gotham
  v320.FY[1] = 1676019195476

  f3("TextLabel", {
    Text = text2,
    Size = udim,
    Position = udim2,
    BackgroundTransparency = 1,
    Font = gotham,
    TextSize = 11,
    TextColor3 = v110.Muted,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = v317,
  })
end

do
  local v321 = f3
  v320.Mo[9] = 29203113312678

  local parent6 = (f3("Frame", {
    AnchorPoint = (Vector2.new(1, 0)),
    Position = (UDim2.new(1, -14, 0, 13)),
    Size = (UDim2.fromOffset(70, 26)),
    BackgroundTransparency = 1,
    Parent = v317,
  }))

  f3("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    VerticalAlignment = Enum.VerticalAlignment.Center,
    Padding = (UDim.new(0, 6)),
    Parent = parent6,
  })

  local function f32(layoutOrder)
    local v322 = f3("TextButton", {
      Size = (UDim2.fromOffset(28, 28)),
      BackgroundColor3 = v110.Card,
      BackgroundTransparency = 0.4,
      BorderSizePixel = 0,
      Text = "",
      AutoButtonColor = false,
      LayoutOrder = layoutOrder,
      Parent = parent6,
    })

    f9(v322, 8)
    return v322
  end

  v323 = f32(1)
  v324 = f32(2)

  f8(v323, v110.Track, 1, 0.5)
  f8(v324, v110.Danger, 1, 0.5)

  local v325 = f3

  do
  end

  do
  end
end

do
  local udim3 = UDim2.fromOffset(12, 2)

  do
  end

  do
  end

  local udim4 = UDim2.new(0.5, -6, 0.5, -1)
  local v326 = v110
  local subText = v110.SubText
  v320.djb[17] = "I\231\1579z:"

  f9((f3("Frame", {
    Size = udim3,
    Position = udim4,
    BackgroundColor3 = subText,
    BorderSizePixel = 0,
    Parent = v323,
  })), 1)

  f9((f3("Frame", {
    Size = (UDim2.fromOffset(11, 1.5)),
    Position = (UDim2.new(0.5, -5.5, 0.5, -0.75)),
    BackgroundColor3 = v110.Danger,
    BorderSizePixel = 0,
    Rotation = 45,
    Parent = v324,
  })), 1)

  local v327 = f3

  do
  end

  do
  end
end

do
  local udim5 = UDim2.fromOffset(11, 1.5)
  v320.lX[19] = "qht:Hq"

  f9((f3("Frame", {
    Size = udim5,
    Position = (UDim2.new(0.5, -5.5, 0.5, -0.75)),
    BackgroundColor3 = v110.Danger,
    BorderSizePixel = 0,
    Rotation = -45,
    Parent = v324,
  })), 1)

  local v328 = f3

  do
  end

  do
  end

  local udim6 = UDim2.new(1, -32, 0, 38)

  do
  end

  do
  end

  local udim7 = UDim2.new(0, 16, 0, 50)
  v320.KW[3] = 4363748589994

  v329 = (f3("ScrollingFrame", {
    Size = udim6,
    Position = udim7,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 0,
    ScrollingDirection = Enum.ScrollingDirection.X,
    CanvasSize = (UDim2.new(0, 0, 0, 0)),
    AutomaticCanvasSize = Enum.AutomaticSize.X,
    Parent = v293,
  }))
end

do
  local v330 = f3

  do
  end

  do
  end

  local horizontal = Enum.FillDirection.Horizontal

  do
  end

  do
  end

  local center = Enum.VerticalAlignment.Center

  do
  end

  do
  end

  local udim8 = UDim.new(0, 8)
  local v331 = v329
  v320.OR[14] = 21522818102347

  f3("UIListLayout", {
    FillDirection = horizontal,
    VerticalAlignment = center,
    Padding = udim8,
    Parent = v329,
  })
end

do
  local v332 = f3

  do
  end

  do
  end
end

local udim9 = UDim2.new(1, -32, 1, -106)

do
end

local new2 = UDim2.new
v320.S5[16] = 5230490130622

local v333 = (f3("ScrollingFrame", {
  Size = udim9,
  Position = (new2(0, 16, 0, 94)),
  BackgroundTransparency = 1,
  BorderSizePixel = 0,
  ScrollBarThickness = 3,
  ScrollBarImageColor3 = v110.Accent,
  CanvasSize = (UDim2.new(0, 0, 0, 0)),
  AutomaticCanvasSize = Enum.AutomaticSize.Y,
  ScrollingDirection = Enum.ScrollingDirection.Y,
  Parent = v293,
}))

do
  local v334 = f3

  do
  end

  do
  end

  local udim10 = UDim.new(0, 8)

  do
  end

  local sortOrder = Enum.SortOrder
  v320.N4[12] = 15368130749633
  f3("UIListLayout", { Padding = udim10, SortOrder = sortOrder.LayoutOrder, Parent = v333 })
end

local function f33(p36, p37)
  local v335 = p36
  local v336 = p37

  local v337 = f3("Frame", {
    Size = (UDim2.new(1, 0, 0, 44)),
    BackgroundColor3 = v110.Card,
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    Parent = p36,
  })

  local v338, v339, v340, v341, v342, v343, v344, v345
  f9(v337, 10)
  f8(v337, v110.Track, 1, 0.7)
  local v346 = f3

  do
  end

  local title = p37.Title or "开关"
  local v347 = f3

  f3("TextLabel", {
    Text = title,
    Size = (UDim2.new(1, -90, 1, 0)),
    Position = (UDim2.new(0, 14, 0, 0)),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    TextColor3 = v110.Text,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = v337,
  })

  local v348 = f3
  local udim11 = UDim2.fromOffset(42, 22)
  local udim12 = UDim2.new(1, -14, 0.5, 0)
  local vector3 = Vector2.new(1, 0.5)
  local v349 = f3

  do
  end

  do
  end

  local accent2 = p37.Default and v110.Accent or v110.Track
  local v350 = f3

  do
  end

  local v351 = (f3("Frame", {
    Size = udim11,
    Position = udim12,
    AnchorPoint = vector3,
    BackgroundColor3 = accent2,
    BorderSizePixel = 0,
    Parent = v337,
  }))

  f9(v351, 11)
  local v352 = f3
  local udim13 = UDim2.fromOffset(16, 16)
  local v353 = f3
  local default = p37.Default

  local udim14 = default
  udim14 = default and UDim2.new(1, -19, 0.5, -8)

  local udim15 = udim14
  udim15 = udim14 or UDim2.new(0, 3, 0.5, -8)

  local v354 = f3

  local v355 = (f3("Frame", {
    Size = udim13,
    Position = udim15,
    BackgroundColor3 = (Color3.fromRGB(255, 255, 255)),
    BorderSizePixel = 0,
    Parent = v351,
  }))

  f9(v355, 8)
  local v356 = f3

  do
  end

  do
  end

  do
  end

  local v357 = f3("TextButton", {
    Size = (UDim2.new(1, 0, 1, 0)),
    BackgroundTransparency = 1,
    Text = "",
    AutoButtonColor = false,
    Parent = v337,
  })

  local v358 = p37.Default == true
  local v359 = {}

  local function f34(p38)
    local v360 = f7
    local v361 = p38
    local v362 = v351
    local v363 = f7

    do
    end

    do
    end

    local accent3 = v358 and v110.Accent or v110.Track
    local v364, v365, v366
    f7(v351, 0.22, { BackgroundColor3 = accent3 })
    local v367 = f7
    local v368 = v355
    local v369 = f7
    local v370 = v358

    local udim16 = v370
    udim16 = v370 and UDim2.new(1, -19, 0.5, -8)

    local udim17 = udim16
    udim17 = udim16 or UDim2.new(0, 3, 0.5, -8)

    local v371 = f7

    do
    end

    f7(v355, 0.24, { Position = udim17 }, Enum.EasingStyle.Back)

    do
    end

    do
    end

    if not p38 and p37.Callback then
      pcall(p37.Callback, v358)
    end

    return
  end

  do
  end

  v357.MouseButton1Click:Connect(function()
    v358 = not v358
    f34(false)
    return
  end)

  function v359.Set(p39, p40, p41)
    local v372 = p41
    v358 = p40 == true
    f34(p41)
    return
  end

  function v359.Get(p42)
    return v358
  end

  return v359
end

local function f35(parent7, text3)
  local parent8 = f3("Frame", {
    Size = (UDim2.new(1, 0, 0, 26)),
    BackgroundTransparency = 1,
    Parent = parent7,
  })

  f9((f3("Frame", {
    Size = (UDim2.fromOffset(3, 13)),
    Position = (UDim2.new(0, 0, 0.5, -6)),
    BackgroundColor3 = v110.Accent,
    BorderSizePixel = 0,
    Parent = parent8,
  })), 2)

  f3("TextLabel", {
    Text = text3,
    Size = (UDim2.new(1, -14, 1, 0)),
    Position = (UDim2.new(0, 12, 0, 0)),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = v110.SubText,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = parent8,
  })

  return
end

local v373 = {}

local function f36(parent9, p43)
  local v374 = p43

  local parent10 = f3("Frame", {
    Size = (UDim2.new(1, 0, 0, 26)),
    BackgroundTransparency = 1,
    Parent = parent9,
  })

  local v375 = f3
  local text4 = p43 or ""
  local v376 = f3

  do
  end

  return (f3("TextLabel", {
    Text = text4,
    Size = (UDim2.new(1, 0, 1, 0)),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 12,
    TextColor3 = v110.SubText,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextWrapped = true,
    Parent = parent10,
  }))
end

v320.Am[15] = "\172\140\7N\162\202\223"
local v377

local function f37(p44)
  local v378 = p44
  local v379, v380, v381
  v377 = p44

  for index13, value34 in ipairs(v373) do
    local v382
    v382 = value34 == p44

    value34.Page.Visible = v382

    local v383
    v383 = f7

    local btn
    btn = value34.Btn

    local backgroundTransparency
    backgroundTransparency = v382 and 0.2 or 0.5

    do
    end

    do
    end

    f7(btn, 0.2, {
      BackgroundTransparency = backgroundTransparency,
      BackgroundColor3 = v382 and v110.Accent or v110.Card,
    })

    local v384
    v384 = f7

    local lbl
    lbl = value34.Lbl

    local v385
    v385 = v382

    do
    end

    do
    end

    f7(lbl, 0.2, { TextColor3 = v382 and Color3.fromRGB(255, 255, 255) or v110.SubText })
  end

  v333.CanvasPosition = Vector2.new(0, 0)
  return
end

local function f38(p45, p46)
  local v386 = p45
  local v387 = p46
  local min = p46.Min or 0
  local max = p46.Max or 100
  local step = p46.Step or 1
  local decimals = p46.Decimals or 0

  do
  end

  do
  end

  local default2 = p46.Default or min

  local v388 = f3("Frame", {
    Size = (UDim2.new(1, 0, 0, 60)),
    BackgroundColor3 = v110.Card,
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    Parent = p45,
  })

  local v389, v390, v391, v392, v393, v394
  f9(v388, 10)
  f8(v388, v110.Track, 1, 0.7)
  local v395 = f3

  do
  end

  do
  end

  f3("TextLabel", {
    Text = p46.Title or "滑块",
    Size = (UDim2.new(1, -110, 0, 20)),
    Position = (UDim2.new(0, 14, 0, 8)),
    BackgroundTransparency = 1,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    TextColor3 = v110.Text,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = v388,
  })

  local v396 = (f3("TextBox", {
    Text = "",
    Size = (UDim2.fromOffset(72, 22)),
    Position = (UDim2.new(1, -86, 0, 7)),
    BackgroundColor3 = v110.Track,
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextColor3 = v110.Accent,
    TextXAlignment = Enum.TextXAlignment.Center,
    ClearTextOnFocus = false,
    Parent = v388,
  }))

  f9(v396, 6)

  local v397 = (f3("Frame", {
    Size = (UDim2.new(1, -28, 0, 6)),
    Position = (UDim2.new(0, 14, 0, 42)),
    BackgroundColor3 = v110.Track,
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    Parent = v388,
  }))

  f9(v397, 3)

  local v398 = (f3("Frame", {
    Size = (UDim2.new(0, 0, 1, 0)),
    BackgroundColor3 = v110.Accent,
    BorderSizePixel = 0,
    Parent = v397,
  }))

  f9(v398, 3)

  local v399 = (f3("Frame", {
    Size = (UDim2.fromOffset(14, 14)),
    AnchorPoint = (Vector2.new(0.5, 0.5)),
    Position = (UDim2.new(0, 0, 0.5, 0)),
    BackgroundColor3 = (Color3.fromRGB(255, 255, 255)),
    BorderSizePixel = 0,
    Parent = v397,
  }))

  f9(v399, 7)
  f8(v399, v110.Accent, 2, 0)
  local v400 = {}

  local function f39(p47)
    do
    end

    do
    end

    local v401 = (tonumber(p47)) or min

    if step > 0 then
      v401 = (math.floor(v401 / step + 0.5)) * step
    end

    return math.clamp(v401, min, max)
  end

  local function f40(p48)
    local v402 = p48

    if decimals > 0 then
      return string.format("%." .. decimals .. "f", p48)
    else
      return tostring(math.floor(p48 + 0.5))
    end
  end

  local function f41(p49)
    local v403 = p49
    local v404 = (default2 - min) / (math.max(max - min, 0.0001))
    local v405, v406, v407, v408

    f7(v398, 0.1, { Size = (UDim2.new(v404, 0, 1, 0)) })
    f7(v399, 0.1, { Position = (UDim2.new(v404, 0, 0.5, 0)) })

    local v409 = f40(default2)
    local v410 = v396

    do
    end

    do
    end

    v396.Text = v409 .. (p46.Suffix or "")

    do
    end

    do
    end

    if not p49 and p46.Callback then
      pcall(p46.Callback, default2)
    end

    return
  end

  local function f42(p50)
    local v411 = math.max(v397.AbsoluteSize.X, 1)
    default2 = (f39(min + (math.clamp((p50 - v397.AbsolutePosition.X) / v411, 0, 1)) * (max - min)))
    f41(false)
    return
  end

  local v412 = false

  do
  end

  v397.InputBegan:Connect(function(input3)
    local v413 = input3

    do
    end

    do
    end

    if input3.UserInputType == Enum.UserInputType.MouseButton1
      or input3.UserInputType == Enum.UserInputType.Touch then
      v412 = true
      f42(input3.Position.X)
    end

    return
  end)

  do
  end

  userInputService.InputChanged:Connect(function(input4)
    local v414 = input4
    local v415 = v412
    local v416 = v415
    local v417, v418

    if v415 then
      do
      end

      do
      end

      v416 = input4.UserInputType == Enum.UserInputType.MouseMovement
        or input4.UserInputType == Enum.UserInputType.Touch
    end

    if v416 then
      f42(input4.Position.X)
    end

    return
  end)

  do
  end

  userInputService.InputEnded:Connect(function(input5)
    local v419 = input5

    do
    end

    do
    end

    if input5.UserInputType == Enum.UserInputType.MouseButton1
      or input5.UserInputType == Enum.UserInputType.Touch then
      v412 = false
    end

    return
  end)

  do
  end

  v396.FocusLost:Connect(function()
    do
    end

    default2 = (f39(v396.Text:match("[-%d%.]+")))
    f41(false)
    return
  end)

  default2 = (f39(default2))
  f41(true)

  function v400.Set(p51, p52, p53)
    local v420 = p53
    default2 = (f39(p52))
    f41(p53)
    return
  end

  function v400.Get(p54)
    return default2
  end

  return v400
end

local function f43(p55, p56)
  local v421 = p55
  local v422 = p56

  local v423 = (f3("TextButton", {
    Size = (UDim2.new(1, 0, 0, 42)),
    BackgroundColor3 = v110.Card,
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = false,
    Parent = p55,
  }))

  local v424, v425, v426, v427
  f9(v423, 10)
  local v428 = (f8(v423, v110.Track, 1, 0.7))
  local v429 = f3

  do
  end

  local title2 = p56.Title or "按钮"
  local v430 = f3

  f3("TextLabel", {
    Text = title2,
    Size = (UDim2.new(1, 0, 1, 0)),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = v110.Text,
    Parent = v423,
  })

  do
  end

  v423.MouseEnter:Connect(function()
    f7(v423, 0.15, { BackgroundColor3 = v110.CardHover, BackgroundTransparency = 0.25 })
    f7(v428, 0.15, { Color = v110.Accent, Transparency = 0.35 })
    return
  end)

  do
  end

  v423.MouseLeave:Connect(function()
    f7(v423, 0.15, { BackgroundColor3 = v110.Card, BackgroundTransparency = 0.45 })
    f7(v428, 0.15, { Color = v110.Track, Transparency = 0.7 })
    return
  end)

  do
  end

  v423.MouseButton1Click:Connect(function()
    if p56.Callback then
      pcall(p56.Callback)
    end

    return
  end)

  return
end

do
  local v431 = f37

  local function f44(text5)
    local v432 = f3("TextButton", {
      Size = (UDim2.fromOffset(0, 32)),
      AutomaticSize = Enum.AutomaticSize.X,
      BackgroundColor3 = v110.Card,
      BackgroundTransparency = 0.5,
      BorderSizePixel = 0,
      Text = "",
      AutoButtonColor = false,
      Parent = v329,
    })

    local v433, v434
    f9(v432, 9)

    f3("UIPadding", {
      PaddingLeft = (UDim.new(0, 14)),
      PaddingRight = (UDim.new(0, 14)),
      Parent = v432,
    })

    do
    end

    local lbl2 = f3("TextLabel", {
      Text = text5,
      Size = (UDim2.fromOffset(0, 32)),
      AutomaticSize = Enum.AutomaticSize.X,
      BackgroundTransparency = 1,
      Font = Enum.Font.GothamBold,
      TextSize = 13,
      TextColor3 = v110.SubText,
      Parent = v432,
    })

    local v435 = f3("Frame", {
      Size = (UDim2.new(1, 0, 0, 0)),
      AutomaticSize = Enum.AutomaticSize.Y,
      BackgroundTransparency = 1,
      Visible = false,
      Parent = v333,
    })

    f3("UIListLayout", {
      Padding = (UDim.new(0, 8)),
      SortOrder = Enum.SortOrder.LayoutOrder,
      Parent = v435,
    })

    local v436 = { Btn = v432, Lbl = lbl2, Page = v435 }

    do
    end

    v432.MouseButton1Click:Connect(function()
      f37(v436)
      return
    end)

    table.insert(v373, v436)

    if not v377 then
      f37(v436)
    end

    return v436
  end

  v437 = f44("自动刷钱")
  v438 = f44("其他")
  local v439 = f3

  do
  end

  do
  end

  local udim18 = UDim2.new(1, 0, 0, 52)
  local v440 = v110
  local card = v110.Card
  v320.Sg[2] = "Ei\225-"
  local v441 = v100
  local v442 = f2

  do
  end

  local v443 = v100[(f2("\158\184\195\20n\176", v320.f4[1]))]
  local v444 = v100
  v320.kK[1] = f2(v320.Veb[2], v320.spb[3])

  do
  end

  local v445 = v438[v100[v320.jU[1]]]
  v320.et[5] = "\129\190i\16"

  v446 = f3("Frame", {
    Size = udim18,
    BackgroundColor3 = card,
    BackgroundTransparency = 0.45,
    BorderSizePixel = 0,
    [v443] = v445,
  })
end

do
  f9(v446, 10)
  f11(v446, 1)
  local v447 = f3

  v320.nI[11] = "\134\148\162\211\210E\249JҤۗ\248\217"
  v320.ik[6] = 4662112874332
  v320.js[2] = 25496075101501
  v320.fg[1] = 4223372639181

  do
  end

  do
  end

  udim19 = UDim2.new(1, -24, 0, 18)
  local udim22 = UDim2
  local v448 = v100
  local v449 = f2

  do
  end

  do
  end

  local v450 = udim22[v100[(f2("\192\161\133", v320.s_[1]))]]

  v320.aq[18] = 16644822447220
  v320.z0[1] = "{d\4\231"

  position5 = v450(0, 14, 0, 7)
end

do
  local v451 = v100
  local v452 = f2
  local v453 = f2(v320.CZ[1], v320.mt[2])
  v320.Xm[1] = "Enum"
  v454 = v100[v453]
  local v455 = _ENV[v320.G4[1]]

  v320.rL[2] = v100
  v320.igb[3] = f2
  v320.v3[4] = v320.KN[3](v320.EG[5], v320.zq[6])
  v320.hm[5] = 32530772424828
  v320.f6[1] = v320.gab[2][v320.oj[4]]

  local v456 = v455[v320.Ev[1]]

  v320.m3[1] = v100
  v320.el[2] = f2
  v320.Ni[4] = "\186\t\206<\247\151<,\231x"
  v320.fcb[6] = 28086215914270
  v320.Bdb[3] = v320.icb[2](v320.Gu[4], v320.sy[5])

  local v457 = v320.yK[1][v320.pV[3]]
  v320.D7[3] = "\235\1\21\239\246\182>\156"
  v458 = v456[v457]
end

do
  v320.Heb[5] = ";\146a\210私\242i\220"
  local v459 = v100

  v320.qhb[4] = 15208901579917
  v320.pc[1] = f2
  v320.bw[2] = v320.F0[1](v320.VV[3], v320.n0[4])

  v460 = v100[v320.u1[2]]

  v320.JV[2] = v100
  v320.mM[3] = f2
  v320.mx[4] = v320.kd[3](v320.bZ[5], v320.Lib[6])
  v320.Ohb[1] = v320.Y_[2][v320.Md[4]]
  v320.f0[3] = v110
  v320.Nhb[5] = v100
end

v320.nib[6] = f2
v320.wbb[7] = v320.iF[6](v320.ft[8], v320.sQ[9])
v320.bh[4] = v320.PA[5][v320.bF[7]]
v320.Ui[8] = 2415356815449
v320.dab[2] = v320.RE[3][v320.ap[4]]
v320.QH[4] = v100
v320.KY[7] = "\250\142\155\127\128\234\152\237\8\210t\140\140\243"
v320.MG[5] = f2
v320.rob[6] = v320.rf[5](v320.eY[7], v320.dfb[8])
v320.Feb[7] = "Enum"
v320.Nlb[3] = v320.bM[4][v320.a7[6]]
v320.YX[13] = 4732250977260
v320.tz[6] = _ENV[v320.t4[7]]
v320.Ubb[8] = v100
v320.wq[9] = f2
v320.Ddb[10] = v320.Slb[9](v320.n4[11], v320.Uq[12])
v320.ac[7] = v320.dy[8][v320.so[10]]
v320.ko[10] = "\179;^J"
v320.VU[5] = v320.TX[6][v320.hV[7]]
v320.J4[11] = 15812302496020
v320.gN[7] = v100
v320.ZZ[8] = f2
v320.cL[9] = v320.Xy[8](v320.QX[10], v320.neb[11])
v320.cpb[10] = 11528043289810

do
  v320.Ng[6] = v320.wjb[7][v320.VL[9]]
  v320.pL[4] = v320.Jz[5][v320.w8[6]]
  v320.SC[6] = v100
  v320.L[7] = f2
  v320.ZU[9] = "\215O\192E1t"
  v320.Zp[8] = v320.ZH[7](v320.Eob[9], v320.PF[10])
  v320.gc[5] = v320.cgb[6][v320.zp[8]]

  f3("TextLabel", {
    Text = "当前状态",
    Size = udim19,
    Position = position5,
    BackgroundTransparency = 1,
    [v454] = v458,
    [v460] = 11,
    [v320.Bdb[1]] = v320.GO[2],
    [v320.BE[3]] = v320.pz[4],
    [v320.skb[5]] = v446,
  })

  v320.QL[1] = 25276795608639
  v320.JZ[12] = 1350531396391

  local v461 = f3
  v320.Hj[2] = 31573913825107
end

do
  v320.Hb[8] = "\132\1443O\222u"
  v320.E7[5] = ";\220.\219"

  local udim23 = UDim2
  v320.ghb[6] = 4875769065723

  do
  end

  size = udim23.new(1, -24, 0, 20)
  local udim24 = UDim2
  local v462 = v100
  local v463 = f2

  do
  end

  do
  end

  do
  end

  position6 = udim24[v100[(f2("\16\253\141", v320.L4[1]))]](0, 14, 0, 26)
end

do
  v320.yH[1] = "ҫ^\214"
  local v464 = v100
  local v465 = f2

  do
  end

  v466 = v100[(f2(v320.Yeb[1], v320.jB[2]))]
  v320.rw[1] = "Enum"
  local v467 = _ENV[v320.vj[1]]

  v320.kq[2] = v100
  v320.chb[3] = f2
  v320.a6[4] = v320.yg[3](v320.Z4[5], v320.Or[6])
  v320.WE[9] = 12600428882795
  v320.Apb[1] = v320.ic[2][v320.Ogb[4]]

  local v468 = v467[v320.Vc[1]]

  v320.JA[5] = 4785088292657
  v320.gs[1] = v100
  v320.dS[2] = f2
  v320.YF[4] = "_\212\31\179\167\194j1xl"
  v320.ve[3] = v320.eib[2](v320.KP[4], v320.Lbb[5])

  do
  end

  v469 = v468[v320.Kib[1][v320.ew[3]]]
end

do
  v320.sg[6] = 26863576458099
  local v470 = v100

  v320.WL[3] = "\0\254ɚ\150Eq?"
  v320.Pp[4] = 29346921743652
  v320.mcb[1] = f2
  v320.Oc[5] = "'\8|\8\15\203\nH|\2"
  v320.f0[2] = v320.vM[1](v320.NW[3], v320.aD[4])

  v471 = v100[v320.wb[2]]

  v320.AT[2] = v100
  v320.ZZ[3] = f2
  v320.NO[4] = v320.UX[3](v320.IL[5], v320.Jfb[6])
  v320.vb[11] = "\185]Eh\202\192dlo\14\185\144\209\\"
end

v320.Vr[1] = v320.gi[2][v320.lv[4]]
v320.Mob[3] = v110
v320.vO[5] = v100
v320.idb[6] = f2
v320.EJ[7] = v320.nab[6](v320.eA[8], v320.xj[9])
v320.xC[4] = v320.pd[5][v320.rG[7]]
v320.gF[2] = v320.ih[3][v320.f1[4]]
v320.Dl[7] = "\232!\30$R\17\12\188\207\251%\151\1\195"
v320.GM[4] = v100
v320.Yd[8] = 17879284821831
v320.QL[5] = f2
v320.RN[6] = v320.Ohb[5](v320.jab[7], v320.tT[8])
v320.Wlb[7] = "Enum"
v320.ky[3] = v320.smb[4][v320.SQ[6]]
v320.dg[6] = _ENV[v320.o7[7]]
v320.Ax[8] = v100
v320.nbb[9] = f2
v320.QG[10] = v320.Meb[9](v320.gd[11], v320.Ud[12])
v320.mm[7] = v320.YM[8][v320.gnb[10]]
v320.kkb[5] = v320.uS[6][v320.Bjb[7]]
v320.ye[10] = "W\201[\227"
v320.B_[7] = v100
v320.Ru[8] = f2
v320.Nob[11] = 32193570501366

do
  v320.eG[9] = v320.Kmb[8](v320.d[10], v320.Hj[11])
  v320.Ajb[6] = v320.MS[7][v320.kE[9]]
  v320.pg[4] = v320.iT[5][v320.Kg[6]]
  v320.lpb[9] = "\4P\222\251v\18"
  v320.nj[10] = 6135016469838
  v320.Omb[6] = v100
  v320.xq[7] = f2
  v320.lcb[8] = v320.w6[7](v320.Ag[9], v320.tn[10])
  v320.jS[5] = v320.mD[6][v320.Ym[8]]

  local v472 = f3("TextLabel", {
    Text = "待机中",
    Size = size,
    Position = position6,
    BackgroundTransparency = 1,
    [v466] = v469,
    [v471] = 14,
    [v320.ao[1]] = v320.oB[2],
    [v320.rmb[3]] = v320.Yw[4],
    [v320.ri[5]] = v446,
  })

  local v473

  do
  end

  v473 = v472

  f4 = function(p57, p58)
    local v474 = p57
    local v475 = p58

    do
    end

    local parent11 = v473 and v473.Parent
    local v476

    if parent11 then
      v473.Text = p57

      local v477
      v477 = v473

      do
      end

      v477.TextColor3 = p58 or v110.SubText
    end

    return
  end
end

do
  local page = v438.Page
  v320.YP[10] = "Pv\231&\143\0"
  v478 = (f36(page, "当前金钱：0"))
  local page2 = v438.Page

  v320.IT[7] = 14537477828300
  v320.A3[3] = 22026933536645

  local v479 = f36(page2, "累计拾取：0 件")
  v320.KZ[5] = 6108814329971
  local v480 = v479
  local v481 = (f36(v438.Page, "累计出售：0 件"))
  v320.wbb[2] = "=\202*RT\24\20\11"

  do
  end

  local v482 = f36(v438.Page, "累计赚取：0 金")
  v320.LI[11] = 6650551618585
  local v483 = v482

  function f5()
    if v478 then
      v478.Text = "当前金钱：" .. (tostring(f6()))
    end

    if v479 then
      v479.Text = "累计拾取：" .. v113.Picked .. " 件"
    end

    if v481 then
      v481.Text = "累计出售：" .. v113.Sold .. " 件"
    end

    if v482 then
      v482.Text = "累计赚取：" .. v113.Earned .. " 金"
    end

    return
  end
end

do
  v320.XU[12] = 31453229275518
  local page3 = v437.Page
  v320.Ug[1] = 21284486380009
  f35(page3, "刷钱设置")
  local page4 = v437.Page
  local v484 = v100
  local v485 = f2
  local v486 = f2("\29\167\22h\7`\210", v320.Gs[1])

  v320.HT[4] = "G\157_T"
  v320.d6[20] = 16922404030040

  local v487 = v100[v486]
  local v488 = v100
  v320.Hq[1] = f2(v320.yM[2], v320.spb[3])
  local v489 = v100[v320.xK[1]]
  v320.fd[1] = 6605129352582

  f33(page4, {
    Title = "启用自动刷钱",
    [v487] = false,
    [v489] = function(p59)
      local v490 = p59
      local v491, v492, v493
      v111.AutoPickup = p59
      local v494 = f15
      local v495 = f15

      do
      end

      local v496 = p59 and "已开启：扫光 → 卖光 → 自动循环" or "已停止"
      local v497 = f15
      local v498 = f15

      do
      end

      do
      end

      f15("自动刷钱", v496, 3, p59 and v110.Success or v110.Warn)
      return
    end,
  })
end

do
  v320.x_[9] = 19380433255904
  local page5 = v437.Page

  v320.Aeb[2] = "\247\230\169\226\236\2322\214"
  v320.yP[6] = "\207Y\5\239\155\250\193"

  local v499 = v100
  local v500 = f2
  local v501 = f2("\8\218t\131\15\0\179", v320.Uz[1])
  v320.El[3] = 7993420475840
  local v502 = v100[v501]
  local v503 = v100
  v320.Zg[1] = f2(v320.o3[2], v320.pI[3])
  local v504 = v100[v320.pL[1]]
  v320.L[3] = 30336014915940

  f33(page5, {
    Title = "扫完后自动出售",
    [v502] = true,
    [v504] = function(autoSellAfterPickup)
      v111.AutoSellAfterPickup = autoSellAfterPickup
      return
    end,
  })
end

do
  v320.Nt[2] = "\20Q>"
  v320.dA[1] = 32972088024021

  page6 = v437.Page
  local v505 = v100
  local v506 = f2

  do
  end

  v507 = v100[(f2("\240\142\132", v320.oM[1]))]
  v320.VE[8] = "\137Lt\162\\"
  local v508 = v100
  v320.pQ[1] = f2(v320.J5[2], v320.Nl[3])
  v509 = v100[v320.IB[1]]
  v320.sob[1] = v100
end

v320.St[2] = f2
v320.JX[3] = v320.MN[2](v320.BN[4], v320.zk[5])

v510 = v320.k5[1][v320.Xkb[3]]

v320.y2[3] = v100
v320.aB[4] = f2
v320.ekb[1] = 0.01
v320.Cf[5] = v320.Imb[4](v320.Tlb[6], v320.me[7])
v320.hy[2] = v320.PH[3][v320.xG[5]]
v320.dS[5] = v100
v320.LA[6] = f2
v320.s1[3] = 0.15
v320.JI[7] = v320.dfb[6](v320.adb[8], v320.j3[9])
v320.ngb[4] = v320.igb[5][v320.ZM[7]]
v320.z0[7] = v100
v320.C3[8] = f2
v320.vm[5] = 2
v320.wpb[9] = v320.KD[8](v320.VS[10], v320.Qk[11])
v320.MD[11] = "\254"
v320.NH[6] = v320.Um[7][v320.oU[9]]
v320.yq[8] = v100
v320.VL[9] = f2
v320.jm[10] = v320.A6[9](v320.uK[11], v320.Cz[12])
v320.acb[7] = v320.iQ[8][v320.y9[10]]
v320.Sw[9] = v100

do
  v320.Cb[10] = f2
  v320.ghb[12] = "%\153\215\224\1290\148F"
  v320.tV[11] = v320.K[10](v320.vr[12], v320.WY[13])
  v320.Yab[8] = v320.Ubb[9][v320.fu[11]]

  v320.Nc[9] = function(grabWait)
    v111.GrabWait = grabWait
    return
  end

  f38(page6, {
    Title = "交互等待 [0.12~0.2最稳]",
    [v507] = 0.1,
    [v509] = 0.3,
    [v510] = v320.fob[1],
    [v320.qh[2]] = v320.l_[3],
    [v320.I3[4]] = v320.WC[5],
    [v320.lS[6]] = v320.y5[7],
    [v320.nf[8]] = v320.Ux[9],
  })

  local page7 = v438.Page
  v320.fq[1] = 21342920537549
  f35(page7, "手动操作")
  local page8 = v438.Page
  v320.Xu[2] = 8159099126319
  local v511 = v100
  local v512 = f2

  do
  end

  local v513 = v100[(f2("\185]q\196^\219\1\186", v320.Ld[1]))]

  do
  end

  v320.Mbb[9] = 14339469407071

  f43(page8, {
    Title = "立即扫光全图废品",
    [v513] = function()
      task.spawn(function()
        do
        end

        f15("扫图", "已抓取 " .. (f29()) .. " 件", 2, v110.Accent)
        return
      end)

      return
    end,
  })
end

do
  local page9 = v438.Page

  v320.jr[10] = 34492574167489
  v320.cib[1] = 4541784952663
  v320.gJ[4] = "\186\3\14S-\250\2114\250\225"

  f43(page9, {
    Title = "立即卖光背包",
    [v100[(f2("\170D\192\233S\219\255\160", v320.yL[1]))]] = function()
      task.spawn(function()
        if (f20()) <= 0 then
          f15("自动出售", "背包里没有可出售物品", 2, v110.Warn)
          return
        else
          local v514
          v514 = f30()

          if v514 > 0 then
            v113.Sold = v113.Sold + v514
            f5()
            f15("自动出售", "已出售 " .. v514 .. " 件", 2, v110.Success)
          else
            f15("自动出售", "出售失败（找不到回收站）", 2, v110.Danger)
          end

          return
        end
      end)

      return
    end,
  })

  v320.yC[1] = 9715605724198
  v320.GF[6] = "\136\144!"

  f43(v438.Page, {
    Title = "传送到回收站",
    [v100[(f2("\194\29\149\142\243\189.\250", v320.EL[1]))]] = function()
      local v515 = f21()
      local v516 = v515
      local v517

      do
      end

      local v518 = v515 and f13(v515)
      local v519 = f12()

      do
      end

      if v518 and v519 then
        v519.CFrame = CFrame.new(v518.Position + (Vector3.new(0, 3, 0)))
        f15("传送", "已传送到回收站", 2, v110.Success)
      else
        f15("传送", "找不到回收站", 2, v110.Danger)
      end

      return
    end,
  })

  local v520 = task
  v320.Pib[7] = 13080324773167

  v520.spawn(function()
    local v521

    while v118 do
      local v522
      v522 = v478

      do
      end

      if v478 and v478.Parent then
        v478.Text = "当前金钱：" .. (tostring(f6()))
      end

      task.wait(0.5)
    end

    return
  end)

  local v523 = f3
end

do
  v320.Fw[1] = 3875903098032
  local v524 = v100
  local v525 = f2

  v320.Ehb[11] = "wo\204\201"
  v320.ofb[13] = 28930248419054

  do
  end

  name = v100[(f2("\238)V\18f)\210\215\220", v320.uI[1]))]
  local v526 = v100
  v320.Pkb[1] = "\12\2356\3"
  local v527 = f2

  do
  end

  v528 = v100[(f2(v320.lU[1], v320.fgb[2]))]
end

do
  v320.Ku[5] = 11530147674740
  local udim25 = UDim2

  v320.pn[1] = v100
  v320.XR[2] = f2
  v320.CC[3] = v320.ju[2](v320.Zp[4], v320.Mc[5])

  local v529 = v320.cgb[1][v320.HH[3]]

  v320.b5[3] = "\4/\1766\158\183{U"
  v320.Job[1] = 48

  do
  end

  v530 = udim25[v529](48, v320.Ic[1])
  v320.sx[4] = 14134692461884
  local v531 = v100
end

do
  v320.efb[12] = 27834318405975
  v320.ry[1] = f2
  v320.LO[2] = v320.TX[1](v320.jD[3], v320.kpb[4])

  v532 = v100[v320.gW[2]]

  v320.Hnb[2] = "UDim2"
  v320.Zab[1] = _ENV[v320.NC[2]]
  v320.PK[3] = v100
  v320.RA[4] = f2
  v320.SU[5] = v320.Ihb[4](v320.Qk[6], v320.hn[7])
  v320.hG[2] = v320.sF[3][v320.Nl[5]]

  local v533 = v320.zd[1][v320.BO[2]]

  v320.ag[5] = -110
  v320.Kd[2] = 1
  v320.Xw[3] = -72
  v320.p3[4] = 1
  v320.aR[1] = v533(v320.JL[2], v320.GQ[3], v320.iQ[4], v320.Elb[5])
end

v320.Ac[5] = "\174\150\253\193\201u\143?\250\211\0247~\134D\142"
v320.aH[2] = v100
v320.dib[3] = f2
v320.zE[6] = 3438099035948
v320.Y0[4] = v320.j8[3](v320.KJ[5], v320.wU[6])
v320.n0[8] = "\189\224`\18 "

v534 = v320.py[2][v320.Vj[4]]

v320.Qob[3] = v110
v320.dpb[5] = v100
v320.Aab[6] = f2
v320.sf[7] = v320.cG[6](v320.Ukb[8], v320.dcb[9])
v320.Kk[4] = v320.jB[5][v320.Ygb[7]]
v320.RB[7] = "\162C\145g͏\20M\188\165$N\136vBH\174ݵƊH"
v320.chb[2] = v320.oA[3][v320.qob[4]]
v320.p0[4] = v100
v320.ii[8] = 32235663272932
v320.px[5] = f2
v320.UA[9] = "\148\154\139\155a\146\127\155sb\131\194D\3\30"
v320.Uo[6] = v320.IW[5](v320.Xe[7], v320["or"][8])
v320.gq[3] = v320.Tib[4][v320.dib[6]]
v320.PL[6] = v100
v320.UV[4] = 0.2
v320.lI[7] = f2
v320.FI[8] = v320.hU[7](v320.J9[9], v320.zZ[10])
v320.AP[5] = v320.dI[6][v320.Hpb[8]]
v320.Bx[8] = v100
v320.cG[9] = f2
v320.At[10] = v320.vf[9](v320.Zm[11], v320.qV[12])
v320.Vi[6] = 0
v320.nnb[7] = v320.ikb[8][v320.ZA[10]]
v320.WR[9] = v100
v320.lY[10] = f2
v320.Ou[12] = ""
v320.Vfb[11] = v320.zu[10](v320.xfb[12], v320.D1[13])
v320.M9[8] = v320.cD[9][v320.kG[11]]
v320.aN[13] = "\144\246\27\\\246\20۾ZT\169\224(l3"
v320.nlb[10] = v100
v320.VU[11] = f2
v320.wb[12] = v320.Ukb[11](v320.on[13], v320.Eq[14])
v320.xu[9] = v320.xd[10][v320.Cc[12]]
v320.BD[10] = false
v320.pW[12] = v100
v320.WS[13] = f2
v320.gf[14] = v320.Ue[13](v320.J4[15], v320.mY[16])
v320.F3[11] = v320.be[12][v320.imb[14]]
v320.Pbb[14] = v100
v320.tmb[15] = f2
v320.my[12] = false

do
  v320.ypb[16] = v320.rW[15](v320.Sp[17], v320.an[18])
  v320.BR[13] = v320.Xr[14][v320.xB[16]]
  v320.iP[16] = v100
  v320.Fhb[14] = 50
  v320.zI[17] = f2
  v320.XT[18] = v320.j2[17](v320.jhb[19], v320.uP[20])
  v320.Je[15] = v320.gv[16][v320.JD[18]]
  v320.d4[16] = v292

  v535 = (f3("TextButton", {
    Name = name,
    [v528] = v530,
    [v532] = v320.Je[1],
    [v534] = v320.QG[2],
    [v320.bp[3]] = v320.sE[4],
    [v320.Uj[5]] = v320.Aob[6],
    [v320.iU[7]] = v320.i3[8],
    [v320.Beb[9]] = v320.uF[10],
    [v320.iC[11]] = v320.bz[12],
    [v320.Ij[13]] = v320.Bbb[14],
    [v320.OE[15]] = v320.Kn[16],
  }))

  local v536 = f9
  local v537 = v535
  v320.jdb[13] = "\197\206[\8"
end

do
  f9(v535, 24)
  local v538 = f11

  v320.Qnb[2] = 24400020809194
  v320.T7[1] = 7422026622833

  f11(v535, 1.5)
  local v539 = f3
  local v540 = v100
  local v541 = f2
  local v542 = f2("\148\160\163\160", v320.IH[1])
  v320.XF[11] = 26880828637367
  v543 = v100[v542]
  v320.Rjb[5] = "\17\0240|\172\221d\192+"
end

do
  v320.Pn[6] = 15822070209635
  v320.fV[1] = "\185-"

  local v544 = v100
  local v545 = f2
  local v546 = f2(v320.Op[1], v320.kg[2])
  v320.LN[2] = "\146\255S$"
  v547 = v100[v546]
  v320.yv[3] = 18812040751057
  local v548 = v100
  v320.FG[1] = f2(v320.Nm[2], v320.v7[3])
  v549 = v100[v320.gN[1]]
  v320.pm[1] = "UDim2"
end

do
  v320.DM[7] = 29655122556736
  local v550 = _ENV[v320.sX[1]]

  v320.Bnb[2] = v100
  v320.acb[3] = f2
  v320.e2[4] = v320.sx[3](v320.UV[5], v320.Xg[6])
  v320.ik[6] = "\196\4\226\21"
  v320.Olb[1] = v320.N3[2][v320.o6[4]]
  v320.F5[2] = 1

  local v551 = v550[v320.An[1]]

  v320.e8[1] = 1
  v320.Nfb[5] = 15284534932991

  v552 = v551(v320.ugb[1], v320.Hfb[2])
end

v320.hd[10] = "\201;\2\189"
v320.lT[4] = "Aa\19\200\246\216\2R\1328&\182\238\151\17h\185\142tY\28\8"
v320.TD[1] = v100
v320.TN[2] = f2
v320.sQ[3] = v320.Idb[2](v320.lB[4], v320.Dt[5])

v553 = v320.ow[1][v320.Xbb[3]]

v320.UC[14] = 9855639699870
v320.l2[3] = v100
v320.WH[4] = f2
v320.lX[5] = v320.Yt[4](v320.g8[6], v320.smb[7])
v320.nG[6] = "Enum"
v320.Rh[1] = 1
v320.Il[2] = v320.ZE[3][v320.BM[5]]
v320.Z[5] = _ENV[v320.Jhb[6]]
v320.Bkb[7] = v100
v320.X_[8] = f2
v320.Wx[9] = v320.XQ[8](v320.sab[10], v320.Hn[11])
v320.NY[6] = v320.sn[7][v320.X8[9]]
v320.zl[10] = 11817964457324
v320.AA[4] = v320.pR[5][v320.gs[6]]
v320.MN[6] = v100
v320.kp[7] = f2
v320.O0[9] = "\160\250\236\r\204 \192\17\166S"
v320.nkb[8] = v320.DV[7](v320.cm[9], v320.Fgb[10])
v320.Hhb[9] = 11527981723288
v320.aT[10] = "B\207e\229\4WB\127\1932"
v320.GI[5] = v320.RU[6][v320.st[8]]
v320.j0[3] = v320.v9[4][v320.Fpb[5]]
v320.yV[11] = 13121795910070
v320.XP[5] = v100
v320.Hdb[8] = "L\28\132P\161\n\140\231"
v320.Qz[6] = f2
v320.agb[7] = v320.xE[6](v320.Ef[8], v320.lb[9])
v320.o3[4] = v320.Nl[5][v320.s6[7]]
v320.pm[5] = 16
v320.Qcb[7] = v100
v320.qF[8] = f2
v320.Dg[9] = v320.XM[8](v320.FS[10], v320.Cv[11])
v320.yJ[6] = v320.ydb[7][v320.uw[9]]
v320.A_[8] = v110
v320.gx[10] = v100
v320.RV[11] = f2
v320.Lj[12] = v320.R[11](v320.ydb[13], v320.nkb[14])
v320.Sdb[9] = v320.VC[10][v320.Xd[12]]
v320.Z3[7] = v320.Lfb[8][v320.cP[9]]
v320.Zlb[9] = v100
v320.AH[10] = f2
v320.CO[13] = 3830294155273
v320.T0[12] = "\212dǝ\160\212"
v320.Tk[11] = v320.Gj[10](v320.s1[12], v320.Bfb[13])
v320.zn[8] = v320.rt[9][v320.iK[11]]
v320.y5[14] = "\209\192\167\189\130,"
v320.qn[11] = v100
v320.Vab[12] = f2
v320.sl[9] = 51
v320.PX[15] = 18005968533105
v320.iJ[13] = v320.hP[12](v320.s4[14], v320.ZB[15])
v320.nN[10] = v320.az[11][v320.UK[13]]
v320.ahb[11] = v535

f3("TextLabel", {
  [v543] = v547,
  [v549] = v552,
  [v553] = v320.oy[1],
  [v320.Uk[2]] = v320.Ipb[3],
  [v320.rS[4]] = v320.cob[5],
  [v320.JL[6]] = v320.Leb[7],
  [v320.Dt[8]] = v320.DV[9],
  [v320.cob[10]] = v320.jF[11],
})

local function f45()
  local v554 = f7(
    v293, 0.28, { Size = (UDim2.fromOffset(0, 0)), BackgroundTransparency = 1 },
    Enum.EasingStyle.Quart, Enum.EasingDirection.In
  )

  local v555

  if v554 then
    do
    end

    v554.Completed:Connect(function()
      v293.Visible = false

      v535.Visible = true
      v535.Size = UDim2.fromOffset(0, 0)

      f7(v535, 0.38, { Size = (UDim2.fromOffset(48, 48)) }, Enum.EasingStyle.Back)
      return
    end)
  else
    v293.Visible = false
    v535.Visible = true
  end

  return
end

do
  v320.d1[1] = 21343980707369
  v320.Eg[2] = 29424146289722

  local function f46()
    v535.Visible = false

    v293.Visible = true
    v293.Size = UDim2.fromOffset(0, 0)
    v293.BackgroundTransparency = 1

    f7(
      v293, 0.42, { Size = (UDim2.fromOffset(v288, v291)), BackgroundTransparency = 0.18 },
      Enum.EasingStyle.Back
    )

    return
  end

  local v556 = v293
  v320.Oy[3] = "%\19X\28ў\201C\176\26"
  f31(v317, v293)

  do
  end

  local v557 = v535
  v320.ze[4] = 20184085269383
  f31(v535, v535, f46)
  local v558 = v323[v100[(f2("̯oK\179xÈ\127\176\233@\244X\18\196\t", v320.Bv[1]))]]
  v320.VM[1] = 20281797738805
  v558:Connect(f45)
  local v559 = v100
  local v560 = f2

  do
  end

  local v561 = v100[(f2("\127;TJR\151\219lM\16\196\"Z\2408(C", v320.Ik[1]))]
  v320.TN[1] = "\18\196a\184ىL\235\219S"

  do
  end

  v324[v561]:Connect(function()
    v118 = false
    f15("ER Hub（刷钱）Lethal ape", "UI 已关闭，脚本停止", 2, v110.Danger)

    task.delay(1.2, function()
      local v562 = f7(
        v293, 0.26, { Size = (UDim2.fromOffset(0, 0)), BackgroundTransparency = 1 },
        Enum.EasingStyle.Quart, Enum.EasingDirection.In
      )

      local v563

      if v562 then
        do
        end

        v562.Completed:Connect(function()
          local v564 = v292
          v292:Destroy()
          local v565 = v166
          v166:Destroy()
          return
        end)
      else
        local v566
        v566 = v292

        v292:Destroy()

        local v567
        v567 = v166

        v166:Destroy()
      end

      return
    end)

    return
  end)

  local v568 = userInputService
  local v569 = v100
  local v570 = f2
  local v571 = f2(v320.er[1], v320.Phb[2])
  v320.Ug[1] = 27887853362299

  do
  end

  userInputService[v100[v571]]:Connect(function(p60, p61)
    local v572 = p60

    if p61 then
      return
    else
      if p60.KeyCode == v111.ToggleKey then
        if v293.Visible then
          f45()
        else
          f46()
        end
      end

      return
    end
  end)
end

do
  local v573 = v293
  local v574 = v100
  local v575 = f2

  do
  end

  local v576 = v100[(f2("\2073b\226", v320.v2[1]))]
  local udim26 = UDim2
  v320.Vhb[7] = "\"_\217\14\168\15\0S98"
  local v577 = v100

  v320.QR[1] = f2
  v320.rB[2] = v320.cU[1](v320.tlb[3], v320.n7[4])

  v293[v576] = udim26[v100[v320.WI[2]]](0, 0)
  v320.qab[1] = 15024435439463
end

do
  local v578 = v293
  local v579 = v100
  v320.EC[5] = 26119320521241
  local v580 = f2
  v320.dc[8] = 17199894313940
  v293[v100[(f2("\188\233{S\245\172\190\150\r\176\174\191\212\197\17y\148h\242U3\31", v320.Jeb[1]))]] = 1
  local v581 = f7
  local v582 = v293

  v320.T4[1] = v100
  v320.Uc[2] = f2
  v320.tdb[4] = "\218}\253\253"
  v320.Ez[3] = v320.Lk[2](v320.uj[4], v320.d2[5])
end

do
  local v583 = v320.Km[1][v320.nb[3]]

  v320.LF[3] = "UDim2"
  v320.m_[2] = _ENV[v320.bS[3]]
  v320.d3[4] = v100
  v320.tT[5] = f2
  v320.MU[6] = v320.ix[5](v320.g_[7], v320.Y3[8])
  v320.xdb[3] = v320.gl[4][v320.Q5[6]]
  v320.xE[1] = v320.cY[2][v320.Mjb[3]]
  v320.Mp[3] = v288
  v320.T8[7] = 5753828943244
  v320.fab[8] = 8609568050336
  v320.bi[6] = "eܣ$RB\166\170\15\209\24\8\19O\227\227\233b\157\188\138\129"
  v320.cR[4] = v291
  v320.M7[2] = v320.Fjb[1](v320.Nv[3], v320.Q8[4])
  v320.J[3] = v100
  v320.XB[4] = f2
  v320.UY[5] = v320.JA[4](v320.bH[6], v320.Ax[7])
  v320.bmb[1] = v320.QE[3][v320.X_[5]]
  v320.mO[3] = 0.18

  local v584 = { [v583] = v320.Gib[2], [v320.e7[1]] = v320.j0[3] }

  v320.Bu[3] = "Enum"
  v320.u7[2] = _ENV[v320.Fg[3]]
  v320.Hkb[4] = v100
  v320.bH[5] = f2
  v320.Mk[7] = "w~I\141\186\15\20\184\208\14\224"
  v320.jU[6] = v320.qmb[5](v320.Ykb[7], v320.Efb[8])
  v320.Ulb[3] = v320.Kq[4][v320.rY[6]]
  v320.odb[1] = v320.P9[2][v320.lmb[3]]
  v320.bkb[3] = v100
  v320.g[4] = f2
  v320.Rgb[7] = 19666432551363
  v320.sQ[6] = "\210\3\129\170"
  v320.Vgb[5] = v320.zgb[4](v320.an[6], v320.xab[7])
  v320.Wp[2] = v320.ib[3][v320.A6[5]]

  local v585 = v320.bk[1][v320.UA[2]]
  v320.tf[1] = "\17\139\236>o"
  f7(v293, 0.5, v584, v585)
end

do
  v320.g8[2] = 33324879493148
  local v586 = task
  local v587 = v100
  local v588 = f2

  do
  end

  do
  end

  local v589 = v586[v100[(f2(v320.HW[1], v320.L[2]))]]
  v320.Jdb[1] = "l\132i\206{"

  v589(function()
    local v590 = os.clock()
    local count3 = 0
    local v591, v592, v593

    while true do
      local v594
      v594 = v118

      local v595
      v595 = v594

      if v594 then
        local v596
        v596 = count3 < 2

        local v597
        v597 = v596

        do
        end

        v595 = v596 and (os.clock()) - v590 < 5
      end

      if v595 then
        local v598
        v598 = f12()

        local v599
        v599 = v598

        if v598 then
          local parent12
          parent12 = v598.Parent

          local humanoid5
          humanoid5 = parent12

          if parent12 then
            do
            end

            humanoid5 = v598.Parent:FindFirstChildOfClass("Humanoid")
          end

          v599 = humanoid5
        end

        local v600
        v600 = v599

        local v601
        v601 = v598

        if v598 then
          local v602
          v602 = v600

          if v600 then
            do
            end

            do
            end

            v602 = v600.Health > 0 and v600.FloorMaterial ~= Enum.Material.Air
          end

          v601 = v602
        end

        if v601 then
          count3 = count3 + 1
        end

        task.wait(0.5)
      else
        break
      end
    end

    task.wait(1)

    while v118 do
      local v603

      v603 = {
        pcall(function()
          if v111.AutoPickup then
            if #(f25()) > 0 then
              f29()

              local autoSellAfterPickup2
              autoSellAfterPickup2 = v111.AutoSellAfterPickup

              local v604
              v604 = autoSellAfterPickup2

              do
              end

              if autoSellAfterPickup2 and (f20()) > 0 then
                f4("统一出售中...", v110.Accent2)

                local v605
                v605 = f30()

                if v605 > 0 then
                  v113.Sold = v113.Sold + v605
                  f5()
                  f15("自动出售", "本次出售 " .. v605 .. " 件", 2, v110.Success)
                end
              end

              f4("检测刷新...", v110.Warn)
            else
              f4("等待废品刷新...", v110.Warn)
            end
          else
            f4("待机中", v110.Muted)
          end

          return
        end),
      }

      local v606
      v606 = v603[2]

      if not v603[1] then
        warn("[ER Hub] " .. (tostring(v606)))
      end

      task.wait(0.15)
    end

    return
  end)

  v320.sK[2] = 7617470753409

  task[v100[(f2(v320.hA[1], v320.gj[2]))]](0.8, function()
    local v607 = f15
    local v608 = f15
    local v609 = touchEnabled

    do
    end

    local v610 = touchEnabled and "已加载 · 稳定拾取模式"
      or "已加载 · 按 RightShift 收起/展开"

    local v611 = f15
    f15("ER Hub（刷钱）Lethal ape", v610, 4, v110.Accent)
    return
  end)

  return
end
