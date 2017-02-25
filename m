Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1chTH5-00034v-U0
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2017 22:43:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47310)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1chTH4-00034l-1Z
	for grub-devel@gnu.org; Fri, 24 Feb 2017 22:43:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1chTGz-0006p9-6E
	for grub-devel@gnu.org; Fri, 24 Feb 2017 22:43:58 -0500
Received: from mx0b-00272701.pphosted.com ([208.86.201.61]:41262)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <skenton@ou.edu>) id 1chTGy-0006nR-Su
	for grub-devel@gnu.org; Fri, 24 Feb 2017 22:43:53 -0500
Received: from pps.filterd (m0107986.ppops.net [127.0.0.1])
	by mx0b-00272701.pphosted.com (8.16.0.20/8.16.0.20) with SMTP id
	v1P3gMcY020958
	for <grub-devel@gnu.org>; Fri, 24 Feb 2017 21:43:49 -0600
Received: from nam02-bl2-obe.outbound.protection.outlook.com
	(mail-bl2nam02lp0088.outbound.protection.outlook.com [207.46.163.88])
	by mx0b-00272701.pphosted.com with ESMTP id 28sqxg7w92-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Fri, 24 Feb 2017 21:43:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=mI4LqA4jsySH/hs7X2yTrLf79UZ31jQA4qvoqd9tIlo=;
	b=PjGT+JdX6aoRfEtrwjMSrbRmZbf+hK++Luqv9ZrlUeRkSkgLFKjnCAemD3eUehpwV2zDCcsR5GN+38rr4pyFpMGuUD62n9zNrmPE0tY/RHzERZUoe3Sx6r2IwCC5s5iKzbzSo/TKZFzAS2BPVBPKeWRb6z56Wqup+oRxpIU83jc=
Authentication-Results: ou.edu; dkim=none (message not signed)
	header.d=none;ou.edu; dmarc=none action=none header.from=ou.edu;
Received: from [192.168.1.18] (68.97.3.132) by
	CY4PR03MB2693.namprd03.prod.outlook.com (10.173.43.136) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.919.13; Sat, 25 Feb 2017 03:43:47 +0000
Subject: Re: [PATCH 1/1 V3] add --partuuid to probe
References: <9e79c312-2181-3b2e-638c-5188781223b9@ou.edu>
To: grub-devel@gnu.org
From: Steve Kenton <skenton@ou.edu>
X-Forwarded-Message-Id: <9e79c312-2181-3b2e-638c-5188781223b9@ou.edu>
Message-ID: <6a75e79b-5731-3259-b73b-f9ad329ab99e@ou.edu>
Date: Sat, 25 Feb 2017 03:43:44 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <9e79c312-2181-3b2e-638c-5188781223b9@ou.edu>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: DM5PR02CA0071.namprd02.prod.outlook.com (10.168.192.33) To
	CY4PR03MB2693.namprd03.prod.outlook.com (10.173.43.136)
X-MS-Office365-Filtering-Correlation-Id: da3faeb6-e677-4c39-28df-08d45d308147
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:(22001);SRVR:CY4PR03MB2693;
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	3:NXi2rreQDWLFBIgl8AP5QyahGA8RbqxwEZXz+Sxm0jjCs04httX6gOhGcdZv8PIH55KqNzHA3KyR1b6sgxv2tIpH0uMlB8A4OuJA/x+kh3PETfJIl4aYCbsmO8Nh4QI3/7QmSHCHs3vc99ec/NhKMH1AdVtxuKnGzqDcFt9N4S+bI5bSN9vSBT/GW0BCYV3Wd1zlr7KzFXlhEvhoV8FTl8+TqtYMfZ9Lg0Cc09iPNJI915CTyZ++ft0T7EsMXpn1swLrJBF7/P6GjUdQTQo7BQ==;
	25:OaEtclm/CRcCFAhwDWzEczCkFS8hFcFLFohxRCs1RD/mBkF++4RsiQWb9U/ytDMkdzQeVWBvemihSOUor31T/hD4NMgO7qajcmu32Xzfml5LKdSXPGCD8szOdb3ja915lw9C+zTypKIstbPXmWqAOeLOUjE/PDOFy+BJ9kx4V3wsAchvTtfKJeo4WL1u5CMTQfDhbthqon57v9zJIchpDr8LDejXJTred9HCAUh98NbCY/YZhHsCWjWUEQKl/T/RP+tPhTWei67GueR1Bwk5E8adHIvIfJWHAqMJyLk2BhBfCRIJX2QY1dHBpfp8VJVzttMXT8Poh0vKGvn42J9fmIo87ef+wasf//UOwjMVoUbF7xaJfN7eqXjYYbvWd0d6n5QUxXb0WrQ0LpuIltXGT+ya6E89nODjdX20+CzW1qC/VJjQswzatv8igfUxGoT7OtLPMzzvUaCpbS/BuOz8ZQ==
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	31:wddZE0jaDcIdQtTJbCEBZUcl8PrZFmfYXvl0zI230X9tfWCoTfTwWtCyxiw7NSnPmAm1/72NOjt1/aUEtrO2JW6NXePlwTB1w7IRsg018CedWziCOPK05EOrX75QyrYQIU82rLUc/kTnBbiOnTMZbwBVdWqbQMUFYY/+OMZGQLVDKhy/tfbGv+H60+wNUoqijOXj5tjdeXCRXVmUFilECXhHYJ4HVXS4oHvEDu0qPcxUHBT4WcXmxWLfJS5QniMG;
	20:jei3HFJeGfQR64wwZlwYQJFLBmgGjxvwoeWRgnLqBpxPRtFBOt4QMm45IeK5eehEwP9enquJJb1D3pwMDh3sHWanLtvaj+HxrRA3eGRq2Xj1czqwb6AGu5lQwn3AG93dJSxVuW3Np2PZpgkA7skO+o7kWL1MgaRAOh9jyh173plGwicjcFfZQplAfXEKgcR7+7uuNwp/+4O7ba1PDMifjd9D919n2Xq8W5+3+IdDBPZU0aEndFkAR8OyqwVCh6hS1HHss/F+zpOQClmVYDy2JoTBr8gOn8YuqM9eQ7Xrgp469GvzpaQqs+EWo33ovPz9tenCmbOu2N/M+feQbiMBbUAK2CoQVlha41oncXHQ+KboiPgRSfDSZaU/wgksEgWIl9xBcF8IU0TYa5LrEGuRNpx258SycrzO2sIu1Ljot4dJNMHWY5TC9hmQgy+pUch+FvGOXESS/bInjSYigpumd22eVNZ2l+7WXTi9Me8T8kBuBK/6JyLa1Eg1xN1cS4t/
X-Microsoft-Antispam-PRVS: <CY4PR03MB26935BB9AF7E405E462AF240DC550@CY4PR03MB2693.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:(179259710895377);
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040375)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046)(6041248)(20161123562025)(20161123560025)(20161123558025)(20161123564025)(20161123555025)(6072148);
	SRVR:CY4PR03MB2693; BCL:0; PCL:0; RULEID:; SRVR:CY4PR03MB2693; 
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	4:lIuwGf2Psqr9i6tNWW15msO4dJ6xH7J/WmcwDlAI6CLd3mhbE4NFn8B+6aD8lXYj1+5F7X6V5gvGfbX6DFJhMsEwyE4hf+QaAtA12PG/OlLF1YWLSv8Xyqgv2l23F5Cf2SWh/6HerlTBSPGBIepYCio33etWGeZhRGjbAoXQlDTaUoBmfOJ8MUGFkqq3BUaipwLAkZ4RJG1UwL7n+0LKNaPJh2ObgjnylmAtJWX9mQ+s3enfDy1olCaz8ntqZ7Ig1+A+3vO/UM7LriBh0/+h8F8MlGKOCA8nHylio9AMhR6lZ3QjozQhoZ5FdVLrTTylV5Da5LHy8r+dX2V/qG0XS51oYmEjjnL9r2rBCT/3RqdDG2tPox+jOj6OJTLKzrl7w0XcrZbEzFTZSvZnjQc848qe4yzW+wKxJHTKTGiAzli1J2xXhkRT1w49GI4tvwituRUIrSVRlQU+NTTqp84Xit3IcmfSpfsZwfPMQpBHc0LYjwsC+9bDrEBxUt5EDATbffdzqzDwZl9UJ7nQJ/LDnPaweFOlarhQWIS396ME3Z0LgRtffCW5LInZCeiC+LggCHZtawPzxgu1f5XpI9Y6uN0c5uQeOTlmp0gNsQavcCtqhu0QF44p2Ygdlt2SZLL5BV2CfC6rW3CfkB6h/K7kSw==
X-Forefront-PRVS: 02296943FF
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6009001)(6049001)(7916002)(39450400003)(377454003)(24454002)(69234005)(5660300001)(2906002)(86362001)(90366009)(65826007)(75432002)(25786008)(42186005)(450100001)(77096006)(2950100002)(31696002)(64126003)(65806001)(6666003)(50466002)(83506001)(6916009)(66066001)(36756003)(33646002)(8676002)(88552002)(117156001)(50986999)(6486002)(6116002)(3846002)(305945005)(54356999)(230700001)(110136004)(47776003)(23746002)(189998001)(2351001)(2361001)(6246003)(38730400002)(92566002)(53936002)(53546006)(76176999)(7736002)(81166006);
	DIR:OUT; SFP:1102; SCL:1; SRVR:CY4PR03MB2693; H:[192.168.1.18];
	FPR:; SPF:None; MLV:sfv; LANG:en; 
X-Microsoft-Exchange-Diagnostics: =?Windows-1252?Q?1; CY4PR03MB2693;
	23:k/GXzJ5ynqnpimzmnXIZNaAcv9ffNhmhIaRCx?=
	=?Windows-1252?Q?Imc9XBQ2bhA6VBxedqYy8rIndApQdeLelVDnYTYkE/5qu+8FOfUcYa7h?=
	=?Windows-1252?Q?EQy4hYOk2kIduwixVp3G+dOzAuN921jRiAAObyRIfAPT+lcAxBdW9uho?=
	=?Windows-1252?Q?xU6kY/6t6s1SDzsho8wAdVuWX3vPSrezTlXdTtrkEVzTHQBA70CgDR3/?=
	=?Windows-1252?Q?CnMnOj/L3DOhCs0QdBWNAkOGKRU0KF1QoHYYr+o4fWiFd1krV1UshnXW?=
	=?Windows-1252?Q?nTSSTcAG97FjpxBkwL/51bA64Sj+il97LV7E5LJ136K8TQc8a8ApfLXC?=
	=?Windows-1252?Q?9yk/BcjLgqtLMp27QE/k3AlwyvQGNOCoduL3hEawzTwPafbsBtpCZOyg?=
	=?Windows-1252?Q?DqCBVCRnjqaK/hCTitCMxAbzGAPiU4mz93BZvhApDdD3s9qnOmrewemm?=
	=?Windows-1252?Q?9hetcQeOXaqk+72N+3Y5+Eg934rp/AyR+UrCQvLshSZ5j/OY+QI+dOZW?=
	=?Windows-1252?Q?Y43dcsCI3nUjaJV3okxoGa6cykmfecqfRqP0iTgGjGkRJ/SSV1GOxS1D?=
	=?Windows-1252?Q?UW2vKl/F0B9Oc25+fBQA88Ul9t3E3x3NRiKZnaAT44NMa4dG0LRiWYI6?=
	=?Windows-1252?Q?YgQ3NWksrtBJuA4zf0CEwbFybiRJUigtFDUWEWz7zpTkonLscFcYdc0v?=
	=?Windows-1252?Q?LvYsuwFUOZR/wiBW6hIuEt8vpak6aBIu+hm2MCvE6z2OSTsNPlXHEslm?=
	=?Windows-1252?Q?49BdWcW7ujTldsRIjoNwt8b5HRtJOFP1x5Sq+OEc5DF46MJLQXsPuAcL?=
	=?Windows-1252?Q?hOW0eAGM2fZgdeUo4Ft031HfZ+KOPXrjmDOjadEaIIXd7XYYlzRhKd74?=
	=?Windows-1252?Q?K3YASjwtLno3g5MyxGLKlt5w4XIYMLu4Lnlzz67gweqfa5siaNc43fEe?=
	=?Windows-1252?Q?SVf1taEm4s43KUfpesSOPIi2O3D6CU2XggvdbwPKAcA1WXfx280CT6YF?=
	=?Windows-1252?Q?QfY1kMPc3sVUemXSAAu5v+iyUoZviOIGelDf5GmUF0h8F9/14NP5zxfD?=
	=?Windows-1252?Q?nL6n7yoyI6qN5pN3MgCOXaSsj8VcO3aVaG3pUECNWeY4Xs7s3Gm2u7bv?=
	=?Windows-1252?Q?WTLO5JnhCauBEs8aaAfw7oq1Eq1bppErfpgKHrWERLds60WlrmxgDALE?=
	=?Windows-1252?Q?xUozAKesQ0WVeHYmTBaFHiiR4mjb5LSlUYyuwdGNETOYs06aeM+RlM6h?=
	=?Windows-1252?Q?eJtAD/faS7BNo5YcB4hFehpsdD3pcheYLbVMg5tCLgVIP5LoGeGeD2TM?=
	=?Windows-1252?Q?iDGxAc78RieYlu/7FJB99FqDjeThBfNNeArIrDiBicKvcQ1mXqYaA4C/?=
	=?Windows-1252?Q?l2ZsxEZ/Q+5?=
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	6:Mljlibv/1O0jsTdr6+NJ9xD48iixIBa96X2dOyTE7UlpOiRyivqlMrHVYyhdFEkeIrfp66FJfx6hPoRp2Vr4QknLMphaLN7I0/cM9Xgp71XaY+kA4W3VK8OI9eD4TKpu2mFCSlvvC3Hf9czqejMm3n2hZ1GhwRokQAWkjIdNwzZ9QQfV2avArjpeeicyaXXrPmHXjbUE/yv1wGm6MjELn2Z7dSktt4kRyTXyRqsamIzxe5pt/cJJ/K76hbl30MUuIUBQ/dqnzLQKL3S+0r6nV4LoKIF0aZK7PssLwXDLPyt5yNhVoNIlrdzXwDIuENlWe9tw9/EJtR6APBwXtYdvcYAeJ5Cc2oD8Prrz9hCDV4UzckzfFwCXI3O8RgWUgfSkHykgymoHVYXK5pwo+xExcg==;
	5:OscgTN+GKwXUiw8YEGaDpwtYLNvrumOmORNeu8MihZIr1vSwqLRpubL6qqzrk9YRHkqWKIXsvhDcAWtkW72gNvJ6ogunXu8s20zqWhfVU8WFr3wBZHizya1DmuYQ6kax5DvnNqyfQeHZqhj9cmt7Vw==;
	24:4YMPaIGYA5d1+6LgWUzk25/VpFEJvAG9B/DdotsHnGVIjvnb5Q7Rtovrm3y5uqAQuairNTSoJMLVNB95a9H6HNUEfLYoxonkKChOSfCHn9w=
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-Microsoft-Exchange-Diagnostics: 1; CY4PR03MB2693;
	7:RtTyl4Cbz1p+BPgkQv81dDyWUshvpn8uESOl6+l6JCqNyUQhH9YOR8NkAu60FXD24IoltstDIZCjxhWUygIrD1UDOzsFMtdLPaK52/d9C8dH+yzOLpOdVK6hCVPhK9oc4nfPUrVy1c0LryMm393gCQ5+rHsI+4gsGVVP/FSQQ2F93f1WYse/owGYo41Dg0gslPUew8KWTKNa1y5aoijNdhQ4v0GFGFPJ8o7wQyl0BKJPY9/3+QMjjlh9Ae+wIlJPvSx4kth9A7gQLneB4H5s0SFDQu777L6WwHmeGN8PC5NlVMmygY2UPY5XY6IyOIMUu6a8Pw/JGCV28lY7bOXczA==;
	20:xgVXKkmwAhDbAUvgnO9NfjR2gB+F8UddSyU9cuPzN6PAe3gxuzqAPRTike8aPVrgsiEheqm5TDGUiXwTuqPM/n8ucRRedhALFKaHVBnHsX+3ZX8GuQ62+Q7p98C0aSh2r5z8x2Mx04r0F9iPp4aXJ6bVaUT1YJhwaJexJ+UsKRQ=
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Feb 2017 03:43:47.3038 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY4PR03MB2693
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2017-02-25_01:, , signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
	priorityscore=1501
	malwarescore=0 suspectscore=1 phishscore=0 bulkscore=0 spamscore=0
	clxscore=1011 lowpriorityscore=0 impostorscore=0 adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1612050000
	definitions=main-1702250031
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 208.86.201.61
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 25 Feb 2017 03:43:59 -0000


On 02/21/2017 05:44 PM, Steve Kenton wrote:

> Support both EFI and NT Disk Signature for passing to kernel as root=PARTUUID=$val
>
> Signed-off-by: Steve Kenton <skenton@ou.edu>
> ---
> V3 revert bogus index change it V2, more style cleanups, skip nested partitions
>
> This boots Ubuntu 16.04 properly, verified my checking /proc/cmdline
>
> However, on an embedded system using Buildroot the system boots but shows this
> message and sysfs does not get mounted, udev does not run etc. I thinks it's a
> problem with Buildroot/Busybox but wanted to mention it. The system is usable
> once sysfs is manually mounted on /sys.
>
> mount: libmount/src/tab_parse.c:706: mnt_table_parse_stream: Assertion `fs->refcount == 1' failed.
>
>
Apparently a bug in util-linux-2.28 libmount, already fixed in
upstream/stable 2.28.2

FYI - Steve

<snip>


