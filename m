Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYfZf-0006aw-LR
	for mharc-grub-devel@gnu.org; Sat, 13 Aug 2016 16:30:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33963)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bYfZd-0006al-Ph
	for grub-devel@gnu.org; Sat, 13 Aug 2016 16:30:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bYfZX-0000lm-P1
	for grub-devel@gnu.org; Sat, 13 Aug 2016 16:30:28 -0400
Received: from mail-bl2nam02on0137.outbound.protection.outlook.com
	([104.47.38.137]:31168
	helo=NAM02-BL2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bYfZX-0000la-JJ
	for grub-devel@gnu.org; Sat, 13 Aug 2016 16:30:23 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=/ekUAIvm8RCqVdEydEOsyzh7WoUWrNV6lYjN4b8H2sM=;
	b=OKpdCviY9FNrQS3flO5ZuTHck+a6GOLqH+JM1IY1jAgrWV06BQ/KyEg3NvkEYMTWR+R4UF1eB+lIZeljN2g7HiLVEHlPNqKxiOlMn+8fYYuGPBU8AN5DJN5udYXobqa4VbKC6VrBxY7XXSwZ1Ed7nEDsmfVJxljYzUUtLwzph0E=
Authentication-Results: spf=none (sender IP is ) smtp.mailfrom=skenton@ou.edu; 
Received: from [192.168.1.18] (68.97.3.132) by
	DM5PR03MB2697.namprd03.prod.outlook.com (10.168.197.135) with Microsoft
	SMTP Server (version=TLS1_0,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P384) id
	15.1.557.21; Sat, 13 Aug 2016 20:30:21 +0000
Subject: Re: Grub module to return partuuid of a device such as (hd0, gpt1) at
	boot time
To: adrian15 <adrian15sgd@gmail.com>, The development of GNU GRUB
	<grub-devel@gnu.org>
References: <cfd1e050-0f8d-839b-c8ba-41da915d2cb6@ou.edu>
	<57AF593D.4090608@gmail.com>
From: Steve Kenton <skenton@ou.edu>
Message-ID: <4e579250-1c01-221d-d0e5-b929055cb844@ou.edu>
Date: Sat, 13 Aug 2016 20:30:15 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <57AF593D.4090608@gmail.com>
Content-Type: text/plain; charset="windows-1252"; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: CO2PR04CA024.namprd04.prod.outlook.com (10.141.240.152) To
	DM5PR03MB2697.namprd03.prod.outlook.com (10.168.197.135)
X-MS-Office365-Filtering-Correlation-Id: 81143ecb-6fad-483f-f8e0-08d3c3b8a616
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2697;
	2:78LauYtPKLGnpH4LNuAmqIuB373gd/+05HqckiIhZhTMae3/I75Zs5uD0CMCxIWtNae2DzsSso7q3FU1UuUUbTH4G/5YY+orXZMcVzhSU8/bfNlOXz3Z7+7DAxh5ofLO0DyPjo/CgDclbge2+jOdxNdgLh0pP9fjVgcBMuIFrl0wcwUTxW88fqOM8OiLTtpp;
	3:DE+M6mgwAH9zpcOz8GOozhCHifUYy35Plfy9PSNQYw0uwaDW1Xx2cYt04cXF9ZFFdK5dh8u7RqqYNPn2jhP2wYXEB//RspfShhfBkzaAggngtc27FpsKL1unkJmSdbPy;
	25:7DtSs4vIDXboLuUq4DU3bdLiaWWrCtZuWr/G3eADbNbFVMOAHc/3eEW8V6lS7eRDVFy0T9Zux3irSnjRaBB19ImBy80HD7yz5Fa+UzT+cu7GIw/lPv/MXNMY3l3xrh+HWszHZwD8RoupHq2AXkuaI2RcRurgQQ7ULmOYwK4QOhBAmv+Hkney0R7wuHbCcxXk+2ZZs8AJeorbz8t5y61qC7WIPz0rghrPJSn46vBvCwjVbCCR8kdkxUdW8rSxHCFixTstO1OOfiBDAVfna78Q2Kivs1+kaTrix6YrUafimRFM1U9CfjYauxPakVRpqtnF35UqaQWnx1bRobVVvqG2Z2rBba9SFJPgKBKBHIMVXegnucfkl3TKNWOrTe7zZrAdURerfspuohebH3ClrsMlvVXFWBwINBooxLOxR3pw70U=
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:DM5PR03MB2697;
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2697;
	31:6FlLHFvjxadkbzeWvyFn7w+8IODtvoNI9et+3yFiGmohfKCSTSPDoeJnBuzrJG+6oBEtUdC/7cJ9Bx/GN2bqW0eFryLZWG+OMp3JHWDFUgH1L7LHadQgX3eBPRl/WkddLBgvfZrH4KtVg/X2wQYisYnF94IVpGu7FbRQlQXjgXO9MEcmIJovDrBtUHHdnrA/GGCtuJKHO/tEXHFF6ijay9ZBRNe6XEN8fSEXzcrHyrA=;
	20:cWTJl0VUUUcGb/HWLbMkQoqBCt4dStBBzFYwlItUGDMFKbhf6Ai0aOqJZBayx/D5n18CmTgSkPdtJLXkD7UZkUiQNi6hJA+8v0kNRLIgP+IGhBFF0dnxA21b/JMqcK4Ao0JvYAMN7v9EdhOHnTlyjU5biVJBXVU+ywrm37qN1CL6oUToTxTPwWYIQ/k/7cFV3ju6DR5gp9MQdGIEpoWQ76N500P5cFxbUJ5zAoFbTdlbcWYMXCCYRtn+y6BEwYtRjXBQOsD+kQ4YWSgoQZcdfLuHF4oLbotRqY7OfmiaVdKFfEhQU4wzJ4CDzmFAW519I2pExSNzAuvuRlW7GeZD55jNAKLKDDgcw5pnmp9dQa6f9qQ9VMAbb+news/daFnvWu92GS23ujGB3S/znMCBJmOAOXFUlDuuGXmn5+LaPMiEypVjLkK6LFwVDTYddYn1qYQp4FyYg1aSiunPnVmmlOCoTNhrSSvGUMpZkN9SAEbPLvyxxE5iI7aoH79BKd7p
X-Microsoft-Antispam-PRVS: <DM5PR03MB2697B176B66B8B6352205F17DC100@DM5PR03MB2697.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:(226959686518644)(22074186197030);
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046);
	SRVR:DM5PR03MB2697; BCL:0; PCL:0; RULEID:; SRVR:DM5PR03MB2697; 
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2697;
	4:qbm8r20cVtcILjuygB0ifnhlw+6YZPrVFJKxbxD6XvSv0DpoGzYpN9nvgFGHjDfYVf3ZeiGrrmgObAvetAxtEuv13v8Fon0ViDw821fdwLDHhJhvzU7l2mfJKR7pRZ5+3QR4JnYLdR3gJsHCq2FRlELD7wfopamss01P23C7kE9JJkNeX52Mne0sZhkOjWWjy4HW6rrvGytv7NRWV+s1cJJ/Jc6YYjWM4uGS/yu+l9yVdgjvkvC4FvPsdPtlF9AA6kg0YCBnwmFb+QfTfpu5+q1QEhzafm7n6QPff1uR55wfKIXUtO5F0eND2peis9GGg9FsrSzIlpcoP0W/VIzoChZnipWEkv22hpZEDw3QSklxpxKW2gmEHFj+daecAV33gW/Q0B9SJJKEAYCp/pcFEqqyyzbp6olNDjOg34J2rBBi5RkhMh1Nyh7ytf7gUQ0irzBpiuKx1o7bfyaj64LaYg==
X-Forefront-PRVS: 0033AAD26D
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6049001)(6009001)(7916002)(24454002)(189002)(199003)(377454003)(23746002)(19580395003)(75432002)(65956001)(66066001)(19580405001)(64126003)(5001770100001)(97736004)(83506001)(42186005)(36756003)(4001350100001)(31686004)(50466002)(89122001)(117156001)(33646002)(54356999)(86362001)(106356001)(101416001)(65806001)(76176999)(50986999)(90282001)(81166006)(47776003)(81156014)(2950100001)(189998001)(31696002)(7736002)(92566002)(8676002)(68736007)(7846002)(305945005)(77096005)(107886002)(15975445007)(88552002)(105586002)(2906002)(586003)(3846002)(6116002)(2870700001)(65826006)(21314002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:DM5PR03MB2697; H:[192.168.1.18];
	FPR:; SPF:None; PTR:InfoNoRecords; MX:1; A:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?us-ascii?Q?1; DM5PR03MB2697;
	23:3Ry0a8t1jTImLpbfRAtKKx7NmfhouoyjXzvAlku+Q?=
	=?us-ascii?Q?4iTtUbSr+kcKWQk5MdV6he4kdNVckXvbqajsT5mEOvCeiUGT2YjjkSfyMcaU?=
	=?us-ascii?Q?eIcbH7a12fsivJaFNy6DkM1qINoOK/2LR2Ki6NziA0yi2pQRn7r4Mwm7urgi?=
	=?us-ascii?Q?UaUdkEkE0J0BhvByDWMQOR6wh2sTH1oQvGkEl08YLtJNiaZ1JEiaQ486Gmvy?=
	=?us-ascii?Q?8pe460KywfsAfPTU8Qx6qi9zO/+Ch+n/LOKxjQRtwYxVeRAKziLIH5T8FhCl?=
	=?us-ascii?Q?HVvwJqm0qpFRrEknaW6lU6f1WVu0R37A7ASW7ZGjKXVnFGp/8tYA8zC81AFS?=
	=?us-ascii?Q?LQrOzc2c9wLdDzJG8b0ImXPhnkktl27rL6/JyDJFoHmuzJtzgZ/eKa1qLGay?=
	=?us-ascii?Q?jdz30DxJ2c1XzLJle8Y0Ka1nDzQUbDhT8ahvxxjYXGihQKsmtxiKVIXViAbA?=
	=?us-ascii?Q?PKR5KYYcyrYbZX4FwquEYcIpDD8XU6o8iS2/w8q19neTykoj8hYkKutRUX+W?=
	=?us-ascii?Q?MpUpTAHMzMNqIib9aEOALUaZQe3oy1/F+IPPO2DesRWnML1yNkMLhifgIpp1?=
	=?us-ascii?Q?c5pjVyxucly7VYAjMaw5KO6itOWfdYNeQLNSaYurcbFNOhRq+q3wD1aEVdHd?=
	=?us-ascii?Q?qYPEBEDSPZbkVTqHg7n9+z1JUxdtlN9YMLyrHyvgLYgBf1k7ILgYWBnb89uf?=
	=?us-ascii?Q?LnfjNYduLnWlmAves0nhcZaqqKN64828acthn95MloywfO+j1M6akNgaXNwu?=
	=?us-ascii?Q?UvaGufWQHx0AyFgbDfKPx/0m2yiJ4fGA23XLGuL15jNgbjY2XIuhOQ5Yc8ml?=
	=?us-ascii?Q?M6dwJn013KAZ3xFzYb9ig403i+GRAutpwaFLu5ak39sHJ/8GRHA7bqMcPl3L?=
	=?us-ascii?Q?2uxddEvxcQptZxLqT+sM5MVHhk93uHDXXPfidz4pS4+FDD4YaW+SaytEHE95?=
	=?us-ascii?Q?25LO+cZMeRCKcG7b1atXpPT389wBWPklYyceom7l4YK/t+Cn4KKQnvCZJ5+q?=
	=?us-ascii?Q?0YwCQ1M2dTsSAOGzoVJwOQ+/PwbZ6jZ6lTp7dc14U+aWuNasA+IVctXxU0ze?=
	=?us-ascii?Q?izaSBJmS5REA7GwYEvz8YPylxUKknPU0F69hnnnqh+ZB4Y4cpjYcSM4gnRvq?=
	=?us-ascii?Q?9qlP82GgI6nYh9o34/G1kHlko3EM9iBmO6IBDFWrd99CqC4Y2Vmjfg2WEfCl?=
	=?us-ascii?Q?A+k3x+JguYADLCr3AN1hD6MHaJmET6AHLH4sh+V7JPd+PGyrpFDZdIsy+QZT?=
	=?us-ascii?Q?LoRmmSYiBe0fCsS/SGmwa95Rr1hRiASCCEXx1qamq8s89Gmz3qP1xKDMvBSY?=
	=?us-ascii?Q?Xl9Yn63a3RyurgQlN5QQBDlom3/5YWM5Jggzhm6B8oSwSq6E0oM/Y5OmxoDt?=
	=?us-ascii?Q?EMvRj0qdfHYYO5q2F+4xq/IKfx+KLtSClZFq5VS8kwqQPGo?=
X-Microsoft-Exchange-Diagnostics: 1; DM5PR03MB2697;
	6:udtS1jsV6mMXFRi1hmLTjWKTXulMdK85QC7acZJUDo+7R56tU4Z1C985L86chfDf1ptZN6R6qvWpG1agmgg5NpuwVP2i/gYJRcMi2RS23ITyDVenBIOgt4u9Nr0foBhUFxYl83l9D+z7G0v9ZtdgEmUCptoO/TT1pCSD01jaHHaVtVww5T6GU+H7p5HVuykqPoHbujGrfsKo0zBqaIYs/PNriVOIkkVICKm8tAHv646iYPnLoxNeLdsYHu0E3nuz1jXeveAC5BKuqfHRzHADzr19vtivVuzgps1kgEvpuos=;
	5:w4C4edQw9Xv5QPupXdn9jrNwEH9RW4qiOAJCR9m8xN0Meiban2gRbdwVwP1N7C8PMXybhYDE7x55V/opUWdqI3t12SHiSzp+DOlPdVb/bNTZVb8ohkxDyGuLRhpbJXjT212tO50x8v+Y0F8sXWZbpw==;
	24:qLAnKfV010XhJi7TFHUKeSz6DCcUrv1TJui5DX+bRH86r9D2jpBehVJ53crrrjVxE3zyUgYcms8dEKdkmvF1+XaXZitUIk10Prz5eEd6TYM=;
	7:I8OaBWHUSknlyTjgXF447+ketYP0Q+FGmXMDdDh4NDynQR5nvz+itf6YI3gtfzIAqNqp7dITzsoVYeXOXrNQ/WrPQd1NBCeapsIYt17fJDV/PAOU70sIpUxvqNTW09QI81kcLgdsmGfC3bKLOjx2hDFTwD/x4oY7sU8EZ23tPUTLzzqt0HO7bSTEkVdzWr9rs+XjkZ9K9SXRfF2WJ0mvay+uPPOvYKQ2HfY8vRlg5TF2qpS4E0L1UasSTOfkdJDz
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Aug 2016 20:30:21.1329 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM5PR03MB2697
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.38.137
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
X-List-Received-Date: Sat, 13 Aug 2016 20:30:30 -0000

Embedded Linux on flash with no initramfs. I'm in the USA and recently=20
had lots of "fun" trying to help a dealer in Australia with a unit that=20
apparently had something plugged into the wrong slot. My goal is to=20
always have our system at least boot and complain if physically possible=20
no matter what creative re-configuration the dealers or end-users might=20
have done to it.

Steve Kenton


On 08/13/2016 05:30 PM, adrian15 wrote:
> What's your use case?
>
> adrian15
>
> El 12/08/16 a las 16:11, Steve Kenton escribi=F3:
>> As far as I can tell there is no search module that can be used to get
>> the partuuid at boot time given a grub root device such as (hd0,gtp1). I
>> think is would be a useful addition since the resulting partuuid could
>> be passed directly to the kernel as root=3DPARTUUID=3Dxxx and it does no=
t
>> seem like it should be hard to do. Am I missing something obvious? And,
>> before I jump end the deep end of the pool and try to write it, is
>> anyone else working on something similar?
>>
>> Not subscribed, please cc me on reply.
>>
>> Steve Kenton
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>


