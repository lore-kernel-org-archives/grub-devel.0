Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bbYBs-0000QZ-71
	for mharc-grub-devel@gnu.org; Sun, 21 Aug 2016 15:13:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43836)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bbYBp-0000QR-TG
	for grub-devel@gnu.org; Sun, 21 Aug 2016 15:13:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bbYBl-0005A1-Mt
	for grub-devel@gnu.org; Sun, 21 Aug 2016 15:13:48 -0400
Received: from mail-by2nam03on0136.outbound.protection.outlook.com
	([104.47.42.136]:42720
	helo=NAM03-BY2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bbYBl-00059x-CS
	for grub-devel@gnu.org; Sun, 21 Aug 2016 15:13:45 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=V0NgdfhNGGkXPaqbcC6IcyTh/x0BjxDWFoO4AvHap00=;
	b=CuwvvAtSj1/ogxkq0pzYSU1GgrljSFBHgwEojnxSe6zAyeoadHsVc+nxxlhFaTkef+L2h/240nuseyV5nBQykjCa4RXf7ZeMu7QCtV1RDWhSFrymUd03EuBRB96ZUHfMIaf5H/lH+mMYYEjX/VWWGZVodC1V0NsQuHjkjzB9a70=
Authentication-Results: spf=none (sender IP is ) smtp.mailfrom=skenton@ou.edu; 
Received: from [192.168.1.18] (68.97.3.132) by
	MWHPR03MB2701.namprd03.prod.outlook.com (10.168.207.135) with Microsoft
	SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.587.9; Sun, 21 Aug 2016 19:13:41 +0000
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Steve Kenton <skenton@ou.edu>
Subject: Re: New Maintainers and Release Plans?
Message-ID: <34138a6c-c9cb-4313-f3fd-adf6ef967256@ou.edu>
Date: Sun, 21 Aug 2016 19:13:36 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: BLUPR08CA0039.namprd08.prod.outlook.com (10.141.200.19) To
	MWHPR03MB2701.namprd03.prod.outlook.com (10.168.207.135)
X-MS-Office365-Filtering-Correlation-Id: 8507158f-88d8-47b1-0bd0-08d3c9f743ed
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2701;
	2:H2oenay0aJQaNN25yQ4GK24+UzjTd5tUxplq0K+pMi5M0Sn156BsyxoDjEV0fJej6JkItkM9qvGJAH4oGonjJb87rNjXY8LtoWy0b7NlEHWFIywu8/y3izu4vyjSyL9SNIcyl68tmbcjr2C+AUNSj0dFHORKI+Okh/h8oPKE/ZZ+8I91RCBpVewTfRSckuuP;
	3:3MLnsq5QqA7QFy4NDzH1OnJN2a7FJyTZtczcomFGZMenRgCpiFf+Qu8U8BaUJV/fq5XPIfMzaP1/vC7loQW+VVKOBgdKOxEvfTBqqN9KqHY2F5OJvkwUWnkaxlPI4c0i;
	25:S3Rj98XzP2vd+drxIIkq4aE0oNttPDABN33imUVIHdlOtVpaET6nUKtvC/EBD32T91GiCFSqbPmNcDPv6zeQvQVKzA9Mn5UU4P7wJjXOGSsZ1nPnCzqmN5KEIyglY6UVP9dBwrpJk5AzHmi75cLVYGkdmvMxEV7cKagl+xNDJK4eiAE5N3SCfWIGfrUIOwA5GlPP+GMf+R0zA7eP/+sQIUyArrqaf/0rWxIs5MuF3B/ZZYwcvKzPxWgtX7uXtSTcPnR7LjnWF1d/4hITxboa/TUsr5hOA4QVeakGOq9foZNNROiAu6KJOfGGfKxnVdQlRur/jWRFDg1y76Lu+/cpmhlTro+QXaY2e2lfrva1/o83fDtZocB7SAHiH45l/XKyihqkdLFyqjUUlWrDcPq9SmXYThbdaRCacaY/57RCOI8=
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:MWHPR03MB2701;
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2701;
	31:izc1BedfDpHT49l0bBo0PxdoVOLvWsCCFZrreraHFh+e+FJb9Td6HAdZuA5J437ydcqqfLYpkIyYnjiAz07jOq+Pv0C+2C8CIc+YkZ/wkKTqFIuR5tw7VNMVvkNs34lVTD1lpHYIFra05/GmOvnu4gUA4pf0YoyqlL0ThRJ0cMDg//0DsmXnvpqJ71gCAFNDyOaqy/Tr7Yd7inSfaIxDML8aPwO2dEOO9Ofg1m3kkC0=;
	20:vbB8Zy8YclLVVc30eSCafGoXjHupiX8/3DICrNabRkVJEfNQYRcjNRR2nfqvLQGfOu/lchN91bZHldGKQtZYyKnxi491LEXewfcUn7uHaMveKeKLx/ZzH1PIT/JVuTSoEjUQNHHRerkBhHCVxTY1Cyb1ek0pJDm8LvK+1hu5+tNfE+z4LjZMnel1uCuoW/4/BPzxqql6K3rhlUWCcG0rnhPBaprI9aNEJhmgXoUWAN1P6fzjijRnymtTugSqGlPkmehx+BHYdCk9aznEgp6yEcUU7F/d8vSgI9SQeCFGzHe7v1QWJPzpStD/8/UZR8QHWAw6D9raYL4Bc28CEqgXhieKhpKrsID9/R5VdOJbeUbdFbVpSKGMAupFHFwSkIBY9hoAONkB22Aeuqf+UPSkp9CAte5AEpHDQHwOldD8uxA2fhEVyWa8YdFY0vXbZPD1N/xezAqYceWgUMCqrcMxvfuNUc0YV0JmCQugZ1hF0lM19MZkvYGfWOv2mxUr9b9A
X-Microsoft-Antispam-PRVS: <MWHPR03MB2701B4DAA4AF911469B71BB4DCE90@MWHPR03MB2701.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:;
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046);
	SRVR:MWHPR03MB2701; BCL:0; PCL:0; RULEID:; SRVR:MWHPR03MB2701; 
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2701;
	4:bfp0yq0KGUsjNpEG7fFQfw8KFib8FU7VLbTm/NxPG47kdqmz+GVq9GZ5sm2RGbHHNJsimYNPBupCavX8metCFVjnd7dg6mF7oHUkE7vRHSc82V8nL3wE+/oZFG51yS8LwtXQrqvVAxNuKyNZF3ldT6gzaaFBBoh0nIfpWknyNvm5rmptPEQdxD2l/RVJd0KpYxKIJPsxqszX9EFAfBlc7IFBH5j3XWhghNL7sxP/XFC9IgTgfM5p7LKBmMHmhDbPsM2m3qbRUzF8RBVcKoAJB6H2b9e3SyEd+Q6Bqrok3RXl1dolp1sdrlU/znlLdT6IJ7RBOetnAf31bZdiBS5wX33pA/DlSFfeDDvTBK0xzcrxj7sF2wihgRBXVOhTXHEPXGMmsdCSQ4NPQzUgT/ftFg==
X-Forefront-PRVS: 0041D46242
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6049001)(6009001)(7916002)(189002)(199003)(88552002)(2906002)(50466002)(6116002)(75432002)(90282001)(7846002)(117156001)(7736002)(86362001)(83506001)(31686004)(64126003)(42186005)(23676002)(305945005)(92566002)(8676002)(50986999)(54356999)(36756003)(47776003)(106356001)(105586002)(586003)(97736004)(101416001)(77096005)(3846002)(4001350100001)(65806001)(5660300001)(81156014)(66066001)(65956001)(81166006)(189998001)(107886002)(230700001)(33646002)(450100001)(89122001)(68736007)(31696002)(110136002)(65826006);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR03MB2701; H:[192.168.1.18];
	FPR:; SPF:None; PTR:InfoNoRecords; MX:1; A:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?utf-8?B?MTtNV0hQUjAzTUIyNzAxOzIzOmdmSW5RYjllcXdSV1FvSGFpRUdiV0ZMSzRl?=
	=?utf-8?B?Rkk4K1FqU1dVNThFT3hqYlkrOXpyemtxUmpyTDdsUmVZQ1hVb2VxaDhNcmhz?=
	=?utf-8?B?TVdUd3BxeGxKV3dKQ1drdWZzQVRJREdRSTdQdGhTRUVxQldCV3NlSnJoajlK?=
	=?utf-8?B?L2dTbk1lRmpIWmVGOFZ4ZGtlVFZZdjdKZXpTMTAzRjZOV0E2QmZ5VHJucWx5?=
	=?utf-8?B?R0JqQjcvOUpjVEZmbnk0MDQ4Y1hPc0EvTHdFYU03QTFWekt0QXVuUyt3eUcz?=
	=?utf-8?B?NGZVWWp0bzlMYlkrMnBZcWg0QVBQNXZjQ1o2Y2hsYjBxckhmTEdKNjA0NXNC?=
	=?utf-8?B?NGVpV0JNTE5pM3djbk5FOXVjMWRibmVENEExcnN5TFBNdzF0TkJnck1xeGNi?=
	=?utf-8?B?c0ZhNDRNQzNZWGErdzR6VUJOaTBXUlFNQ2t0UUNMdUozYkdCTFhSaVNKRzM0?=
	=?utf-8?B?MFhLQTdPeFBlOXVVdmMxVnZBb3RDbTl2Rzc0YmtwcE1mVVZ0bnU0czZOZ3ly?=
	=?utf-8?B?azVROVEvRmZLQ1d3YklueUFmQnBKdS8wS0pCaGZvS0JnWWd5S0sxUFgydmN6?=
	=?utf-8?B?NFM3THJvWWtHbVhHQW9kMXNKNWw1ek1VR0xlSVJiNzZhU1Yxci9PR2FoSzRl?=
	=?utf-8?B?a3RSTzU1WDJSYm82TTU0bDJoMXlWNEZUNTdFWHIzRXhDOTZNQnZJTG84eEVY?=
	=?utf-8?B?ZkpXaXZQN014VkQ5Z1Jjd2U4bmw1TGhjTXllYnB5TktkbGtWVWF1eEhqeXpz?=
	=?utf-8?B?cmRWSlhwUytMTXZJWFJncTVrQ1dXVzVMMG1UQjJOYjZiV2JRcDRhRk1DcEJK?=
	=?utf-8?B?WmVlNFhWYlhGQnM5elh3TXkwVnk0bkU1ak1yZm5HRjVnakNBMVBpUHo4K2Vj?=
	=?utf-8?B?ODduZXJKTmJSNXVodUJtamdlTzRsUVZLVHEyQ0FnUFp1aDk5dzU1QmcxRlRD?=
	=?utf-8?B?ZGxGZG1KdjJ5UEdrN1Nja0dkZnF5ekNIcXYwc0w0M1MvOG8xc3dIdnR5U0hQ?=
	=?utf-8?B?RUY1ODVjWTh3bTdQWjlPRVovK0p3QzZJenJaZ3ora2tsdEVZbXdnUG0zZ2Rs?=
	=?utf-8?B?dFVwMDByMmxMT2M3Q0doYktYTHBERlNoc2M5bSsraFp6aUh3cm1hcVNmRlQx?=
	=?utf-8?B?cmpPbkpCVERzMFNqS2QvbnFkTnJxaGUxQnozL1pDcUlpTVhGOWF2dndDMHhz?=
	=?utf-8?B?UHVjbEFWTG5SMmVCOTE1cUlaQkRxMU5qK3ZCMEwxK2o2ZEsydzF5ZWczODJK?=
	=?utf-8?B?QW96SDdsZStKZklibmFvcjFkMGRUbEViSk9EUms4WU5ReUh0eEt3dmptMW4x?=
	=?utf-8?B?bXBuQzBMTHJxZWdod1RHTkRldis5eWlYZnpNWEk3RGNqdDhSeEpvcHduK1kr?=
	=?utf-8?B?eGRtaHVaQkxoQU5WckZ2cHVzcCtIMEtmWTk2UXBZUng5YUpRZnc5ZWVhcURm?=
	=?utf-8?B?ZkVEaUpXYzlWbmxqUlFKVGxONW9Pc2RnRmpjRWpXYzRqNTJvVXhvRkxYdk5j?=
	=?utf-8?B?RWs3bHFJMUZQWm9rekhXaWR3bnJMQUQxcXYvMnl5dVVOU0hqYjNkSHBOZm1Z?=
	=?utf-8?B?SnBqOU12elFWN3BNVlpTU2t5bWlKb3RHMHFYQ2dTNFRTMTBjbG0valptTmVZ?=
	=?utf-8?B?THU2NUhEOHlad2h4WUgzY0pMa0VpczB6WW0wcHVGUDNFdk82RnBmdVE1ZFM1?=
	=?utf-8?Q?x0hxYA2o+prORGNo8I=3D?=
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2701;
	6:lr/Ub1T8VHsm4JZaRMPuE6iRUxaxxmUl56jiYDDwRG7VMNh15i+jaTLXFaLWnmQtrjhYoD0BSM5vPbUH6dvWatBqM8v4rU+CGWskYSGrrkICVJS3/5tBC96zg+O31MoN02ZfDAKmi2pRcTJGESf+opEyFFSWgf6Mqyo0oSxDKfhW0Bmyatq9X3wov1VxqBMYpfBsbK5rknG021u6vUDC1VmqFeqxR27koH1PFUY74ELmVsKrcF6Jtk4hWWmjHwBP3g/PXq9QwK3c4FIsLQak79SWkATRDKm80SPTr80XY60=;
	5:HNYQDQkd9nwaI9dAZt5Bbig+Uiy/xaWtHWx3UC0/SnLXe/ixnt5gNmhDW2/xR9f0mabBjAbjGZuQDGB2Kt5JFb+ES8Cb+LzHw3rgOESJMVp7seIMwKRYR+AwTUV515z4c5VVo0+/pTVcYUppGbotAA==;
	24:Hcw51duCS8b2zX3jnz8vayQXykHy/hy+P4qFpiFs6Jq5yWez/6Hf60w9AhDdKXQ40EFM9iyl/s8IFM259nE0C1D3qSwYgYhxoJN07M/Gvd4=;
	7:1+I0hH+UqeerlQLRA2Kj0SaZ8nXKR0bNy4VR+rmxyKdlGbluBbAxDVeqM+PVB6w1413KvcGWOyebVhsyjD5Use0MWv2s2i3a2CXS+7wQP+5VNOhUxfWWX8K61zjNlk88AfzOPCRkbmF3bXxNZcacy3uiMCIr2vT2pqXfXzY2vgrY1SvEY/xrJvsh8saNziWMsmydDHfjyCuyoC1oztTDRP0eiWD3g++8hSgEEfs/C8dMHGzZW69bBQdYGuwd5V+R
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Aug 2016 19:13:41.8291 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB2701
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.42.136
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
X-List-Received-Date: Sun, 21 Aug 2016 19:13:51 -0000

 >>>We're actively working on merging outstanding bug fixes.

 >>>We're specifically not adding any new features before release unless 
there is a very good reason

 >>>The features can go into next branch but are not a priority

<snip>

OK, fair enough although I think It could be argued that with MBR fading 
away due to drives over 2TB and the corresponding increase in the use of 
GPT labels that something as small and self contained as probe command 
PARTUUID support might be "a good reason", especially given Grub's long 
release cycles.

Your call of course,

Steve Kenton


