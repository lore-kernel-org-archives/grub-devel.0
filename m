Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bZ8cP-0004Ch-E8
	for mharc-grub-devel@gnu.org; Sun, 14 Aug 2016 23:31:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46324)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bZ8cM-0004CL-Rr
	for grub-devel@gnu.org; Sun, 14 Aug 2016 23:31:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bZ8cH-0002wS-W6
	for grub-devel@gnu.org; Sun, 14 Aug 2016 23:31:13 -0400
Received: from mail-by2nam03on0100.outbound.protection.outlook.com
	([104.47.42.100]:58496
	helo=NAM03-BY2-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bZ8cH-0002wN-HV
	for grub-devel@gnu.org; Sun, 14 Aug 2016 23:31:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=EtZTiJ8wqKR//isSUyvMQs4IfhZMAE8pOW2BLmLOtSg=;
	b=ZUqkrUQsTg6ouNBKLWAhSftaelungMRJ8K19u1F7e7AcgSVUx+NpNIV4GPrN6fTr8ekVNd3Li8JWK8j9nNeFkJ1iLRUyjn/Vshzn9ldNHfB1latEtUB8PnexzMRnNoaDSnemJuoAFbm+DoECwONdNCHrzBNqpK3c+weQkX6F/wg=
Authentication-Results: spf=none (sender IP is ) smtp.mailfrom=skenton@ou.edu; 
Received: from [192.168.1.17] (68.97.3.132) by
	BN6PR03MB2692.namprd03.prod.outlook.com (10.173.144.11) with Microsoft
	SMTP Server (version=TLS1_0,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P384) id
	15.1.557.21; Mon, 15 Aug 2016 02:58:39 +0000
User-Agent: K-9 Mail for Android
In-Reply-To: <5023d411-cec2-71b1-98f2-6720ec236534@comcast.net>
References: <5023d411-cec2-71b1-98f2-6720ec236534@comcast.net>
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="----6GKLOCT14IXDV9ZZCBMN1YEKXEBYBX"
Subject: Re: Grub module to return partuuid of a device such as (hd0,
	gpt1) at boot time
From: <skenton@ou.edu>
Date: Sun, 14 Aug 2016 21:58:30 -0500
To: Nick Vinson <nvinson@comcast.net>
CC: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <7E1F1C78-2886-4675-82A5-372EA5601706@ou.edu>
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: DM2PR09CA0027.namprd09.prod.outlook.com (10.160.127.37) To
	BN6PR03MB2692.namprd03.prod.outlook.com (10.173.144.11)
X-MS-Office365-Filtering-Correlation-Id: 34695df7-e6ca-480f-3825-08d3c4b80f5f
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2692;
	2:zrzYriyHCFao3O1CbK2Eo0uzrO/J+YR/XnkoETisoFSFEP0TQ+5mW7PBMvt0ao3oepvT6tb06bgAgQ1Dncooz1af+9q5B5Cq5pIF9DvjBmvmMtPujJLdU8J6Ikd0wo9z1+w/W6UKJ+55/xgRHnpY6fVm+5c4MzrJ1CbS2Xvc/4TRZ+U+o/wdu2b5Eln4fT2T;
	3:DlQRWaWj8QpLaq9ZSKhsPMA1tAAeUzB3P2nS8IDkV9PMVZy2JXMMjqncoTwwGD66g/kwLOX/FZHL8NfbMD1iDUK1AogqL7HBXbRDJWUmDRmKDGM2MwskWvHm4RXekEHc;
	25:T1bnXTZxYl1BP3z4mVh7UQSYJ0aZH+CnQKiDRZQpN0kJwE7PcZcwNX5k2Qu81I85scGKRX4nkgj5MqdsMzg4xOyAZ3BNg1n3PmHVOsZLVNRptDfItUIek4Z3/0gaZ7HvzSJQJLDOYjsQeI71zD2mnwIXTFmr8njLO6KRsgPM8SRr4vvmNc9lP795z3VXAUWnzuWOf7KLDK1E0CLUhF2T2bk/5FnIv2fRurqMX1Pa5C32jfxHAsAw39YlbF9WCioN56YAraC9/Ork1IkKAxdDd4sRlpgw1IRENoXy5Dg87KhEdNui6DEvsJHJQUynbp6lKALOZiHCVOEaOFWDnX2t+QnX8qxdGQ+fcsgeT4+9dSKqsiI5S6KeuLRme5E9s/6s+O3KuwSrCOUJaOE4y4Li6EBoaQNd5VvRYpq76G22G+8=
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:BN6PR03MB2692;
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2692;
	31:7rO7GxJafZW/JrQnY3GvHoAJ4WFGsbrLnIy5Yxn/otDmtgmMyokZZ+ma/QAl1YAWBS3ZMoR60DJu1VKmQVjQgvnT3HYhms7+D7bpzo+cRBb9+doaCjsWn52qU2hpijECdjIfOLJErWU8V3DQiENay3mVL37aPkM17ruivGxShj9U8r3xipvALxSvxHBcoigJ/hkgxpBM/KCB10ULQByxcUBResDjdBxf9KwURVmb6ok=;
	20:h9n6p5FQFAhzmyzmYFF/JvfwP4fzxHpz95C7j2N3lEpy3eixH0WH+UIkChe2VeMNbj+mUO+HMsa3SG70DcgIVuQWwkhbCqRQGWsYepL/XH+cdtQoBr2iuuytsbo+tUs7D74BwJrliD8eborEJEEcsSYTYJPGJEV2cJS8nlKLHhkJa2pNUURzuMzKtUqamzd8oZXTbR8V0YbhLdHDCTf7ALkGmWiKXn8yISZyrT6NZAiVn2pwiZXQMA6V1BpfYu0sRw3yRRQuhd50xQh8h4V04g2HJvPAceYmS6KLOmVodE2LW9c796ObsLR7gkPt9VzPd/Z/qHQvGXPo53ruS1L9Y0cfgbxx2OrwTEzQ118Hm1uCN41mqZwppE3tOQaYZJqDjubhOPZJB94M6ojXTM+puCCNMZbMyINOiF34jNokGFKvPzd/vHhMkn8tVXo2hxWyqHbx3seqmQsYLGTaegBHq2Q73+IpJbhHx2ZE1nW+QSHkishQ0L1KAN5YZkqJyVcM
X-Microsoft-Antispam-PRVS: <BN6PR03MB2692F25952A09BD794DE575FDC120@BN6PR03MB2692.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:(68173958961439)(22074186197030)(226959686518644); 
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046);
	SRVR:BN6PR03MB2692; BCL:0; PCL:0; RULEID:; SRVR:BN6PR03MB2692; 
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2692;
	4:HffdyYQO6PAwQ8aNrzCHj1G42XyQKttHHB57S+bIHceK2rBoma243piLTzjVlZ194R9JoOX3qUzGrwHioCqm9PWxoE42lrgKho41NaSOc8XUVBMJSPbDjSYYEKEPWPQ2Wf/OwomKFV+Ks3RM3zKsbEE9OZZSM9dxc/M99WJFOoRHw8juUR0igRqGwKs/FuoD/PqtQQhH+DZBEg+aadJA+WgUQqJ4+CCe4XGtBIXgcvgMJvzlGZHDU4hZQzX4o4NleRqpfi+EhVPFNYl4pX8qPiZVvNIlySmOzlpGwJHax5mvg2ffrgwOK02sVAUND0RyAnuFVS0EsydxjSkL8ej5inRGGh+P6+cq0b5ArrM4HSBMLcFOYnOFJsXQt2QDUCQat6DwbwfisRsQ6doVdTo2PgcNWp5CnvttMBnCJRFMo1K5HIFhXlR4LLXi3yOP3jznaIPxAxuxp9uZjPAf0Mj8mXjDRG3TRCyKOwKODg5X16c+53L2OO3upE+MnnP0JYfd
X-Forefront-PRVS: 0035B15214
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6049001)(7916002)(199003)(377454003)(189002)(24454002)(76104003)(2906002)(4326007)(189998001)(83716003)(110136002)(105586002)(42186005)(36756003)(82746002)(7736002)(7846002)(8666005)(101416001)(66066001)(83506001)(90282001)(88552002)(2870700001)(33656002)(75432002)(117156001)(4001350100001)(97736004)(84326002)(2876002)(19617315012)(77096005)(86152002)(512874002)(68736007)(15975445007)(89122001)(106356001)(86362001)(3846002)(8676002)(19580405001)(92566002)(50986999)(76176999)(6116002)(81156014)(81166006)(2950100001)(54356999)(586003)(19580395003)(7906003)(7059030)(104396002);
	DIR:OUT; SFP:1102; SCL:1; SRVR:BN6PR03MB2692; H:[192.168.1.17];
	FPR:; SPF:None; PTR:InfoNoRecords; A:1; MX:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?us-ascii?Q?1; BN6PR03MB2692;
	23:LAZbt2Ypc3kldeaGSkB4uz97Uc5mymvyC/wHB7944?=
	=?us-ascii?Q?sRzX/Ow1+QOF0zstA20poPX1pqcSBVI+42dyubQDfBxTLKEIaHGRCeEoa09i?=
	=?us-ascii?Q?FXOtLglCKj0ZxzzX4hvf1/zQR+kPH9s3WNyuNU8w/XrpWRhte07P8/54qDTv?=
	=?us-ascii?Q?ETAKKeGijFWd6U0GdhG66UhHaHRMPm9odht3Vl/852DPxhq7KOtVAbMH9as+?=
	=?us-ascii?Q?EW6gqgujGg8pS00AolP5Lqs4td4j4K6Il8aDzk/zj8mcBhFV6y6UR+xRTZIO?=
	=?us-ascii?Q?dAkawtPms/jc3HtAM6AFkr+WeMYZTTbWKmc9BiZpHyTnAw5x9go/nt6XZdw7?=
	=?us-ascii?Q?OZuBDi6HH+nKRhdVyh106RfTP/c4wleNGSiNal+gAvMQrbvN/YSsLmQwXCOU?=
	=?us-ascii?Q?5ZyjJCYK+jV0JGI0muCwnB5nBCPoN7VutyLICi1HHXqqngWiLVnmPk+d8ETr?=
	=?us-ascii?Q?Ti1Mj6GMXzEz/LUL6g6aYcHb9doR2VrKspJn3ZRjpFqsn+J9HtWSw++cqYJV?=
	=?us-ascii?Q?cQ93Z/nwCLN+xddKNR3Mu5zo4rOFNAMqxzBuMN9ic1huqexhw8PTTAfzx1PN?=
	=?us-ascii?Q?JO5sIzt+30OR9QolrRrZGlSqnLuwHlV98Q+bcGJMPMddAUtVqndSHLmdz8pt?=
	=?us-ascii?Q?ZesO4LKIQUdc9ar5CSjzBM7JC1VHujDdn5NfhyCC4wCw/SD0acGyQhEP0agY?=
	=?us-ascii?Q?kGc3P3LRKTtRsthhHPS0itA0LlqA6/h6Gzod/e7PF15pTQrmc08/PWbqu28l?=
	=?us-ascii?Q?g/GZDaX/jwjumsp0y6kduPpCzgWTVh+bnezV1WxGRMp1TsFCzhbpJhOty8r6?=
	=?us-ascii?Q?Se7t0hEcLkSWR52Eqr/VPHFy1NC+i6hspoNOJbVcJ1IeRNdD1iHxXIiLCcot?=
	=?us-ascii?Q?YVcxDArseUE4kWbMxcU+V8MfRc0pZTjv8zhCGVT4fevlUopYQybnzLOkDwpb?=
	=?us-ascii?Q?vK5T4SUSNH/23Xb55IIrnufCDSrCUy7micqvTwl77ho9/VBX/EIzOTM6c/Vc?=
	=?us-ascii?Q?WxMfgqDbFEXLZNlzTZgK5ZSwcIKkbLeatZOGgIMvq36S+uCmvqyO+OeF5Trc?=
	=?us-ascii?Q?go43Q2d8aXJuuopYXVgb3OLEmHNAOcX39eKIyqwRjIzMXNAAzhKwYP9K2EQ1?=
	=?us-ascii?Q?m6xbIShpFhCV33l4eRBHDJxm82QMzXav7+3ByC5khOi/+GlswNMTdKigJQKa?=
	=?us-ascii?Q?1B4RYmz9ic5ZUNKCpGBSVn1IaTYjhRdbWiZl9g7eqAobkdU0oNeAhOR08bHz?=
	=?us-ascii?Q?l6lAjHzW9yzqUH+slgV1c2wuA8sCcxq9eJKYRDLUxQ7i9/fRudc3TPqOhYwX?=
	=?us-ascii?Q?nmEe97mk0MYC5oFGM32nfqnpHkYDcxuFbN8GUmNmTiaqpphABDRRpejmsj0S?=
	=?us-ascii?Q?eVJwzumNRWme3+ExWgBD2isA1I=3D?=
X-Microsoft-Exchange-Diagnostics: 1; BN6PR03MB2692;
	6:BGEs1sbIL4i+oXaOYAV70oEH2RFOI3MuyDl20ND0SO4FJSxEWXZ+AkGh659UDXJz0yhzyevef2RAMdbI0BHlek0XH0lC1o2t+Q4nKX29rMAhtDJqqH0eNPPQx8vZIepS+KYqE1Oihqu8+U7yMolwdSa2OyWvPweaGdb5D3Z0xPuO88E1pt/bcaQYwmDJaO1UzRrIdwLt2H64NV/BAXqliIQYJH93pN81I1Uu3dUGkEwJFbCc6f57KxJgDPxK+VnQIlnKPM11cLN6ekMyCMFr5cFeTQ8pWybhudOVwFQ28ow=;
	5:yj40ot0ChnFRb2eTb9BTiRrYPiYUACLAEm8V5sZ2A43+1tY3tO+wdRoQ82DeoYO7PX7K52Ie2304iqiILpEsdmk+6n4smu3emHvkfl+HAJ/iozjepwkGyrR4iDtL4U3Y9aNgNzSEDhuio6cewknKPw==;
	24:vkso3cMz57v83q2lVQsR+/3CSaDYorGlAaVYcgOAk1cVxi2U9dKfLCnp+UIJa+aoS0RVORsoNnsUBVZ7EIKuUneuCKbD4tXQsB6OFghecQ8=;
	7:+sfJkhpfpW+le0vEfAUip6zjoy/MAXy8Ip9VXQXKMQm43vZnfUfHsku2F0/VIvDEAslTj55VTb4LTLr9Cy72VplWF0A7ZDoMn7Vp+3PrFjZBONGYcRymojZ64zviCBBSiSAe0Adi+EUC6z8fYI0hyjC0SZaXQrXwdTX77ZqIEGL4ubPD+nZT+DoSxxm9NKkiT5RPefmvImpJu8noZwo+N+F2rY8lNqySdaR3AsT7Mx4+V+i9TeMi5A2j5DCepiVO
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Aug 2016 02:58:39.7214 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN6PR03MB2692
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.42.100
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
X-List-Received-Date: Mon, 15 Aug 2016 03:31:16 -0000

------6GKLOCT14IXDV9ZZCBMN1YEKXEBYBX
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"

I think yours is in Linux user space while mine is grub boot time. I sent a=
 second concept patch based on feedback and suggestions for a small change =
to grub probe command to set environment variable to guid of partition. Gpt=
 partition guid is array of 16 uchar which is a bother. Do you access it di=
rectly too?

On August 14, 2016 9:43:14 PM CDT, Nick Vinson <nvinson@comcast.net> wrote:
>Steve,
>
>I'm not part of the mailing list and I only periodically check it.
>However, I was wondering if your request is the same as the code
>request
>that I made earlier this month
>(http://lists.gnu.org/archive/html/grub-devel/2016-08/msg00018.html).
>If not could you tell me how it's different?  If they're different, it
>might be worthwhile to combine our efforts into a single code change.
>
>Let me know what you think,
>Nicholas Vinson

--=20
Sent from my Android device with K-9 Mail. Please excuse my brevity.=

------6GKLOCT14IXDV9ZZCBMN1YEKXEBYBX
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<html><head></head><body>I think yours is in Linux user space while mine is=
 grub boot time. I sent a second concept patch based on feedback and sugges=
tions for a small change to grub probe command to set environment variable =
to guid of partition. Gpt partition guid is array of 16 uchar which is a bo=
ther. Do you access it directly too?<br><br><div class=3D"gmail_quote">On A=
ugust 14, 2016 9:43:14 PM CDT, Nick Vinson &lt;nvinson@comcast.net&gt; wrot=
e:<blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; bor=
der-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">
<pre class=3D"k9mail">Steve,<br /><br />I'm not part of the mailing list an=
d I only periodically check it.<br />However, I was wondering if your reque=
st is the same as the code request<br />that I made earlier this month<br /=
>(<a href=3D"http://lists.gnu.org/archive/html/grub-devel/2016-08/msg00018.=
html">http://lists.gnu.org/archive/html/grub-devel/2016-08/msg00018.html</a=
>).<br />If not could you tell me how it's different?  If they're different=
, it<br />might be worthwhile to combine our efforts into a single code cha=
nge.<br /><br />Let me know what you think,<br />Nicholas Vinson<br /></pre=
></blockquote></div><br>
-- <br>
Sent from my Android device with K-9 Mail. Please excuse my brevity.</body>=
</html>=

------6GKLOCT14IXDV9ZZCBMN1YEKXEBYBX--

