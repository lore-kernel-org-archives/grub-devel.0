Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bYKHF-0000po-Rf
	for mharc-grub-devel@gnu.org; Fri, 12 Aug 2016 17:46:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43266)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bYHRI-0001jK-F5
	for grub-devel@gnu.org; Fri, 12 Aug 2016 14:44:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bYHRF-0003UU-4M
	for grub-devel@gnu.org; Fri, 12 Aug 2016 14:44:16 -0400
Received: from mail-bn3nam01on0131.outbound.protection.outlook.com
	([104.47.33.131]:52632
	helo=NAM01-BN3-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bYHRE-0003TT-Uu
	for grub-devel@gnu.org; Fri, 12 Aug 2016 14:44:13 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=4nGrQQoKNhZeKtvXgLhMH/Mp4UWJvbzpnPa04TTZTRw=;
	b=KYn+HMlkzXNJIE1RfzKm+Wsn9m67x7rz9G/ZR0+bAT+pZUb+v/L04EMiGifskj29rIVFtYOdKHNc4pSvC0JXWt78XSG9qznNT0KkdTidfimVzPc4nOyj1v8PUkmDcop1eSnp+nDf/bJMWGhFUGTq+fd3jiAo8XIOzLmfXDG0EYg=
Authentication-Results: spf=none (sender IP is ) smtp.mailfrom=skenton@ou.edu; 
Received: from [192.168.1.18] (68.97.3.132) by
	BN6PR03MB2690.namprd03.prod.outlook.com (10.173.144.9) with Microsoft
	SMTP Server (version=TLS1_0,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P384) id
	15.1.549.15; Fri, 12 Aug 2016 14:11:47 +0000
To: <grub-devel@gnu.org>
From: Steve Kenton <skenton@ou.edu>
Subject: Grub module to return partuuid of a device such as (hd0, gpt1) at boot
	time
Message-ID: <cfd1e050-0f8d-839b-c8ba-41da915d2cb6@ou.edu>
Date: Fri, 12 Aug 2016 14:11:42 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: CO2PR04CA021.namprd04.prod.outlook.com (10.141.240.149) To
	BN6PR03MB2690.namprd03.prod.outlook.com (10.173.144.9)
X-MS-Office365-Filtering-Correlation-Id: 51f1fd5f-f321-41ac-427b-08d3c2ba9932
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2690;
	2:ucJTQtdNb1NmpfhTUh+ueTrghwfIW3mYEe7UtVtVY67qQvGHxUhEgoNiCho2Ur/FV1CRCCYJ4pEJOnosgxyUZlqgPL7PLb7ylBHh2jCUcevV5HpduJswAbo6S/H3Y9NQ2BnPO8TZUOubiZfj3OlL+/6gXvxSYBY9gBaHPQPcyEd1RBQU+12ToDDe08LPc0Bq;
	3:Bj4CwnYlSnVZ1K7MxD0IYQdjZI/XLG5qdboadRz5FCs2GQHrUmC+Ip+u8XP24hbZpUvcHlECIne3kgMvWbitvL5l4IcvI7QHOFriDs32LtyxnLjboPQU4zrz+BZl+X/0;
	25:3tWwkXR3qXU5jKXffD5bIt7xliA+srrUOqnrtAt6+xwb4BkR2f6YoP59LPEe12SXl4WzNQLcpmu888WkJF65sw/8drQQcDZs+ZnEEeq8flIDue8boLbqaMiqoB8zVdK/aihgQbF/kjEsQ1pEc534smIJxPABjLhSqnfdy18fG3F35wQlBeyH1G1qV2I5sTJspWciVZpWWzVZ2vkCC8gBR73sapenNoydJgnUajXRUADFXjR0AEtX3cxZu0qAAnihFJnFWA/mncBSbLgegfCe16/R1PddZRJJP1YOWQ1G6do+ekVX2CWc165NQ6Y/VqnLzPKx2VBBGhT/pRm/mC9w1cqQvNdKovJljopSZ/0l6eXEu2JBbvw72QFNIBrXp4fbtzKJvJrLU4Cq25x1Ep0Yi6DJ8Qs+UwVRZ9Z4/9fIJ1c=
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:BN6PR03MB2690;
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2690;
	31:05hM/CHYKN2A3IRBH204KYD/BMc8GCrku0HZ16/LruzMOeNSXCAkiXft0R76n3ZR/glDTLfdApZ9YQG+noNRR7Vpqob9s15BTmHVcYQwDLfF8g2kAvl666jIM7Flk1EE2Cbsp7gtjrTVt5TWd+FW97RMHqqnVqXMYvhRf/LIepYzDS+X88kjcXNcnvgG2SQUp7XXNlTBBMa0+sLEdAHTsA3WIQIlfvhD3N9V+pDRB5U=;
	20:JwaruqxIFD+UjZbFBENVdc22LjXHihGUV5HS4j35CBQ3b6tcQOjN0aFqw4zdz06Jf9o/5IFml2I2BmW4sd6nimoGIGfj6puV3wVvqjUNOgjWjzRbKnWKAUJXFev3VbCyG0wQ3eki0w3NaYDTiR+exxUwOYtgQl6rz8BdRuhzRus1JpSfWE2ZeygfK9FCfK5Z+WHH7RtkdZuW0BDUYPneCfu3t87VApyOnrs4YhT2/LJNXZl/luIA/SCi3ddzvyM713sgbBs9tdqUgbjfoW0iHkSRCsq/94fRbvEmchhbHcT4Q4TDzui4pEIXWVv578pdjbj5WsTrheitX40l/exlyFh76wMo0yiuf50A1DXX542OwX3IfoBAsOMt5aBg67pzoH8JOonJ4fcvNOO3+Eevs7JNHUUKNxpfoHKunNeKD6j2fpXQEmwqYhOGO2atTqyVJTLDFP1sosuE5liWydGeMqCEUklwQZtD9twp8A0qwB5V6Uj9pAyIN8MO+Fc+bmND
X-Microsoft-Antispam-PRVS: <BN6PR03MB2690440C947FBA6A4B6287D6DC1F0@BN6PR03MB2690.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:;
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046);
	SRVR:BN6PR03MB2690; BCL:0; PCL:0; RULEID:; SRVR:BN6PR03MB2690; 
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2690;
	4:6+BtW3DJe5m0Iwy7s49fm5HmwGRHbbR2x2cZNYOnJ0otKwEGN6wyVJF52baW47gkfgFMrM0y/2yBNwjXmaZhvKN69QKdUqCCHpKN8ZZx6h67Kn/Pfgaf5p/dMDjbfrb1W1iJ8y3tDdTGiOeUYimNZi0LOWxNgLuuk5yz1q4maFGeHtaL2EgbrJG5TcfYDVUvuuN+0x6Q3OoTVsq/vetnltkxb/bYegLXrt8uo+8XYmkG8A8VwZIScENajAeOIpRjkr+QkG+palH+Gb7Z8ZfrjxmEmbQsiaHUcvG3T5EmZ3E490x2UerWTmH52C0j0Tqzc18sJ4y/e3sk4APeiQoMZyLDphHzfE8Ts89ODM2MpN/AI6IbVrp7ynTRmtC/VRaf3jsLkqL1m92y8XuVsWiNfQ==
X-Forefront-PRVS: 003245E729
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6009001)(6049001)(7916002)(189002)(199003)(105586002)(23676002)(110136002)(107886002)(7736002)(81156014)(81166006)(230700001)(7846002)(31686004)(189998001)(36756003)(586003)(305945005)(42186005)(88552002)(97736004)(4001350100001)(6116002)(8676002)(68736007)(3846002)(2906002)(54356999)(92566002)(77096005)(89122001)(86362001)(117156001)(450100001)(33646002)(31696002)(90282001)(83506001)(229853001)(75432002)(106356001)(2351001)(65806001)(47776003)(64126003)(50986999)(65956001)(66066001)(101416001)(50466002)(65826006)(21314002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:BN6PR03MB2690; H:[192.168.1.18];
	FPR:; SPF:None; PTR:InfoNoRecords; MX:1; A:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?utf-8?B?MTtCTjZQUjAzTUIyNjkwOzIzOkZ4WFR4akZEMXd6cWR6MTYxM2tJNkcrbVRo?=
	=?utf-8?B?YWlEbm1ZUEdCcnlRbm9ZL0hRYmVrR0ZwRjVsWW41TmZVWnFCRW9BTTFIM0Jo?=
	=?utf-8?B?Q1pKTU9KZUxmV0s0Rks0cDJPUDhSY0dudFlzeHVrYUxGU20wLytwUmtmQmYw?=
	=?utf-8?B?WmM2c2VQYjZVMGRBL29XZTZnYzhaVkRVNlRIZTRocnpub3lDdVROQUdLdVlp?=
	=?utf-8?B?MjlSRWJLQ0t6WjdCKzBFSXM1Z3c2V3EvUmlUL0l0b2txbm10eGtKNnJzVExx?=
	=?utf-8?B?TFVHZVA4ZkQyOVFSMUk0aEdHVFRFZWYvUHRjVmdjRmJORFNsVjBkc0FuODll?=
	=?utf-8?B?U09QbDliMWVMV2FTMFZKbEZuN2xqY3h1ZlNsbHFLdUNXM1hIdEpaN2E2N1dM?=
	=?utf-8?B?TlFyT2RVejdnUGJJSjg5bHoxbTR3aEpRMVhnb2xCMjNORWx0TVpCQTdXbVNv?=
	=?utf-8?B?V0ljRlhLSFJmMmx6UE54MTFkbW1kSUZwVWZ0UWl5MnJyN2I1K24wSkhYM05k?=
	=?utf-8?B?bFlXRWloU0FJSWFRYmJENjMvYVE5RG9KT1JUUWo4eGF1eWgzd21zMERoeitW?=
	=?utf-8?B?S2ZnYXlGWk5mL3paQXVMSG1OLzNDanBRNkJuVTJNaFkrbG1NMkJGVUlmREJu?=
	=?utf-8?B?TUlxcGF1S2tic3hiV01WQml1YmgrL0o5NFBrd29PN2RadkhuOUxsTVZOa3M4?=
	=?utf-8?B?ZGtBOGdmaXlDejJRMzdaOGpqQy9zbHJ6OGRoS3RSK0p5R3hxdEFESkJiMEt1?=
	=?utf-8?B?V1NyK1ZuQlRiUW5rdit2aWZmODB0NlU2RitJZm4yZEtlMEhxR2o4UUZXR3Zh?=
	=?utf-8?B?WDFuWmE2ZXp0NWRzZUE3ZzluUE84QUN3WW1nRk1jV2ViYUFpdGc0R1l4VXYx?=
	=?utf-8?B?c0FHREExbUZvOG1pSGNtbkh4L3ptUUxIR0FDNHkyaExDenRUVTQ3clhoZHp3?=
	=?utf-8?B?N1VtQUtmV3hjcXMrZWxiUUhUd2tuRlFwK3lqdjEzQWQzOEVEblZ4RmlsVGRm?=
	=?utf-8?B?eXJSVi81YVFoUTV2QTY5dEpOL1VaTkg0YnNPL2kvaUxGS3g0WStIcmFXT0gz?=
	=?utf-8?B?cVBZeDZhRFBqRFg5TTI1UEFhdXZUUnh5aGhQM0JDU0QyV3drZlpCcjd4dUpZ?=
	=?utf-8?B?cHViNHpGK04yN25GT3d5QzJGY2pWWlZsTUJTSDRRTUhCUVdIeHZMY3lBVXc4?=
	=?utf-8?B?QlhjYjNjZ1VteU85b2FNUmZaaWxkeExsQVFoZEZtWVNKNitkWEw3YWhiaUd3?=
	=?utf-8?B?Y00wMnB5dk5PYkR0TGxZK01OYzdUMTd0anlTOHI4bTVnWWtXbUx1U3VXM2ZU?=
	=?utf-8?B?UW56RTQ4SkRveXljL3BQbTFaU05zdWluckh5aDVjUHk5Z1ZEMEhzRGFNNjI5?=
	=?utf-8?B?dkFudmtsd1NxS01YREk0d1QyU1hLRmc0emdyVlNBWkhSVXZxRThQNTRLUDBZ?=
	=?utf-8?B?dG54RlFCZ24rSzUyN1ZxYlk2VlNiMTZQM2xid1hBcFdBb1JvTnJUWVkzOXJG?=
	=?utf-8?B?dkd1N1ZkTytUTTJuQnNpL0FtTXNFc080MFpsQVdHYzlJR2xUdklUYk9sdXZO?=
	=?utf-8?B?aGVGYXBmQlloRitKT1hweEZHeEN4ZTlHbnlqWTNkT2tEb3MyYWd0eGpMek44?=
	=?utf-8?B?TVpVa05TanZIeElWa2dyN3BXYkV0d3NvWDZnWVo5c2ErbnFXbnpmdWpCR1Fh?=
	=?utf-8?Q?/VNzQJy+zkWrZXDAyJpQBl4q5D4//ESFv3whBLI?=
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2690;
	6:kupd7IWIbGDpDMY1l8stefQzc4yfZLGIUi+crP8vk8Ajh3OCMg8DJ1z9BXmlGOR1h8+Q1qTfCI7gtai8B1cvs++u5z8YlolEnVlZWe9XIfOudI6Pytid61Q3qcvGxotydBxnFSzn7hW5NhHux8v/OEVEwP8sXtQ+e8YEETG9K2bTTvt6GxOD/K45IobjZffmfAT4/szqi8XNC9+4i/1CleE5CNIiAwif2iPbLOcFYLV327t/JOOp9pnQdy5zCndkLSBbu1AQVpgpEwMXVwTR9XwgUNsAlnk+JrFPsVRjWHI=;
	5:3BewcWLNq3cShn7hkhMM2iArjqvh9uBm7489XOqGfMbrElwnat8y2J+jr4qUVkRgG7YmvkvqKs6kE9I6pOozngKuutFx9E5m9WIjMdy5VtgwkU18/ybbEgqKVucdQtLqsG1hwAoOZ5HNRWnDm4Y3Bg==;
	24:Qc/2U623vd6pdsmrTj9MGVUurDjG21LVnbABb+Qw4fSEdYhjfwZtCAP0RxrMXhqCvJyM92L5MCXyi4F+j9LkjCO7Ugl6g50ybNYmzpppoes=;
	7:AfrVAGV/nbCIKK6RH2+1Ec8SZl443EyJaoEzsimp7mMpeOmK9dOPwhwzEGsPvjBNq5ps7qTYnV3zpSf54d9MBOPGanmZp0CLd+7DwQqCIbjb/7SDvABe1k/dt3dswz5slJpu9cXXaIahV3gVHFq9bdhTxR2Qn8cr60vbq9QgGIbE0Gm0/4RSUx0Nb090Br7QbgYN9tQU0jA3wdPqG2gBYdyrW/TI9zMO+9cdnicFY+c4iMc5LXyQOJZF6v/OTaYC
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Aug 2016 14:11:47.3490 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR03MB2690
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.33.131
X-Mailman-Approved-At: Fri, 12 Aug 2016 17:46:04 -0400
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
X-List-Received-Date: Fri, 12 Aug 2016 18:44:17 -0000

As far as I can tell there is no search module that can be used to get 
the partuuid at boot time given a grub root device such as (hd0,gtp1). I 
think is would be a useful addition since the resulting partuuid could 
be passed directly to the kernel as root=PARTUUID=xxx and it does not 
seem like it should be hard to do. Am I missing something obvious? And, 
before I jump end the deep end of the pool and try to write it, is 
anyone else working on something similar?

Not subscribed, please cc me on reply.

Steve Kenton


