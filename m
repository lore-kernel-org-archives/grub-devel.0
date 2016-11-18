Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c7kVj-0001Ko-4C
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2016 09:51:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36978)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=0130b04d51=jbacik@fb.com>) id 1c7kVh-0001IG-99
	for grub-devel@gnu.org; Fri, 18 Nov 2016 09:51:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=0130b04d51=jbacik@fb.com>) id 1c7kVe-0005CN-5a
	for grub-devel@gnu.org; Fri, 18 Nov 2016 09:51:25 -0500
Received: from mx0b-00082601.pphosted.com ([67.231.153.30]:43180
	helo=mx0a-00082601.pphosted.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=0130b04d51=jbacik@fb.com>)
	id 1c7kVd-0005Bf-V7
	for grub-devel@gnu.org; Fri, 18 Nov 2016 09:51:22 -0500
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.16.0.17/8.16.0.17) with SMTP id uAIEktjC001409;
	Fri, 18 Nov 2016 06:51:20 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fb.com;
	h=subject : to : references
	: cc : from : message-id : date : mime-version : in-reply-to :
	content-type : content-transfer-encoding; s=facebook;
	bh=h4yiZ76Bpqc8YHvbM3XKrlmlxVK6c9zXzeZ2SMWxIQk=;
	b=qnl307emVJiCOr75gyVcxqgDtxsfg/CRGpk0namQ+xB8JU6TjUv1lS0/gM8TuWWMfGdA
	hiWloArLJdjWLytOsDqBr1M8bjP30pgxs1jzbw0oAWxjj54q/PeEp8YF99UQ2d1diif9
	7hD0kWaF2dfLMZwLswygqXYWeqH0s/RR2Us= 
Received: from maileast.thefacebook.com ([199.201.65.23])
	by m0001303.ppops.net with ESMTP id 26skr4cwn8-1
	(version=TLSv1 cipher=ECDHE-RSA-AES256-SHA bits=256 verify=NOT);
	Fri, 18 Nov 2016 06:51:20 -0800
Received: from NAM03-DM3-obe.outbound.protection.outlook.com (192.168.183.28)
	by o365-in.thefacebook.com (192.168.177.30) with Microsoft SMTP
	Server (TLS) id 14.3.294.0; Fri, 18 Nov 2016 09:51:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fb.onmicrosoft.com;
	s=selector1-fb-com;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version; 
	bh=PGItFfZXLuHAdJBkW+EyPRc6gDmQL8oVUwDma96gc2U=;
	b=Kf9VWdoFNsAMcmg5e5aBGj3iwuzejegguxi3ERJo+6Eb1i2YanLHIxaYCWGXigER08AwqbMwpQ77d0DGW7d3a02rN4O9lku5fPJEwAs8KmXLlFiH+rzQ5o8goX+fOVY/67Itn+z6B8nI+6ab6BKSHpCM2+kCBdjcGXXkO4chBWI=
Received: from localhost.localdomain (2606:a000:4381:1201:6e88:14ff:fe1b:6164)
	by MWHPR15MB1328.namprd15.prod.outlook.com (10.175.3.142) with
	Microsoft SMTP Server (version=TLS1_2,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384_P384) id
	15.1.721.10; Fri, 18 Nov 2016 14:51:15 +0000
Subject: Re: [PATCH 1/3] push/pop errno in initrd read file path
To: Daniel Kiper <dkiper@net-space.pl>
References: <1457713715-31708-1-git-send-email-jbacik@fb.com>
	<20161110124948.GB8924@router-fw-old.local.net-space.pl>
CC: <kernel-team@fb.com>, <grub-devel@gnu.org>
From: Josef Bacik <jbacik@fb.com>
Message-ID: <f1d98a16-1681-0706-eeed-0fa7d753fdda@fb.com>
Date: Fri, 18 Nov 2016 09:51:12 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
In-Reply-To: <20161110124948.GB8924@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset="windows-1252"; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-IP: [2606:a000:4381:1201:6e88:14ff:fe1b:6164]
X-ClientProxiedBy: BN6PR16CA0002.namprd16.prod.outlook.com (10.172.212.140) To
	MWHPR15MB1328.namprd15.prod.outlook.com (10.175.3.142)
X-Microsoft-Exchange-Diagnostics: 1; MWHPR15MB1328;
	2:Vg2Rz5l4rrOG9G+F9JP+M6IxjV7rmq+O4OyKn2GeNFspcXGKXOcfpz8n4AFueMal23k5U5v/6OU32FeVzuR4i8KHagYL+JqiVGmK9e22LV/EgRvaVuqn0R8p7wGKEsQf69loFxsMMGs5VDkyc+BFm1f4NNRPDcY2KGB0bNKnF3E=;
	3:7pQ7sB4up9MaCqRxxmtKuQ9souluUTs9pZ1Q6e6kVNoZFANNzJqDfdIMqSGpAG6HIaiPNHKfpENmRPrR0WNccVtX4zbmZAkt9GGVAVogATmE4PyvRMiawzy6qUVMyJQJCC70fzFNzcdvgbjwURaz/cXxbvx1LYFMnkVzLdMnR6o=
X-MS-Office365-Filtering-Correlation-Id: 336836db-ff70-43c3-c712-08d40fc25973
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:(22001);SRVR:MWHPR15MB1328;
X-Microsoft-Exchange-Diagnostics: 1; MWHPR15MB1328;
	25:wRZrGT5qxyc0QiZ8CSS4X59vk5EnqLAf2C2p5yKsTsjlCliuvupYl0gVTm4W81aVMAQ0T6fqfrqf5CUos6S5FqN9KLsCS3Mm0/jEIO7cGDZ3T33bD+tnDrVVYuENr5q/U7mkXlHlfP234YoR5lzAl6LzsrDfwdjJy+5ahoYvBilV/79kAoVviYhP+/XkYbPsbokNDFHg/C82Xw5/yH8eXqvmrdFr7UvpClV7lrodSsPSkR4aqcPV0xCvbyNV9KwS0hdyr4OomqHa5W+REKKd0Yn/+edIiHXsWL2nBGkSDmWPeU0TG0xvs+FO1PyHTA75In466meMZyiBButhccPKndgrssnYoNOYVxGA8uocLEbP3P2lHufTHCzE0c6DgJ2asYzMcBBRE4T3Xb9mj+gB8bBq8bcAZ95W1Za5eH8P2/qhOhtnji7dAaZdNedD8cqzPUsI6ERpxamA3tEcdJRIOv/WOu4i1SFJBqepK6qTb5Ozre8mNtHkHy0WUFDxNv6TmLRze1sZUYKGWwDprK1flevfFTVZW4oWlFTyvMXRlpE9dxB9/LBWo6noSEvjoXbQIOznDdw1Hm+Ww/MjZdap1d5G7wG8Dj27TtE2e9QEGfv5hOiUxXmZEXY8rGbpDoGqV2W3XAgN6jg5aBzqY6h53ihfCEHH8Fpc3c4gH2fZkpag58Q+dOtxoDKWP3jWbShG+9kHExMW1iBqbPvMRmMqSZ7z+LgJ061tSH4nl92ivxjSFBolfuUOPD+DwtLovFEF6+x9rFInil595f2JmOAtaB8FeUOEYpnRu2D1UPAgP/8=
X-Microsoft-Exchange-Diagnostics: 1; MWHPR15MB1328;
	31:VHEIalqvdrudECca4DY7Nf3F1vL2DAuG0fZKxZaKj/fav61Pgq+FGKzXxTMwQz9BNi23IddUGaKvh/U6zDShLxeZSWHLMJp23+nju/3nGVMVd6pNGRSq+eZQtPqs6OiBiLVK88wyaVkRB3jDosP3uPWc25JKbZVDU2KBTd7PSNn0XdyDlxQxJM9FfgD0Ri6md/fUjqqaR9DwQs6WTZvRcDJSli/DM0xAQl2fNl7KAMsgp1apERuEyWVwP4KRXOl3;
	20:MrydgIxrJRr0X1TgMlChCTYwTNUb1CUohMmiz8rCcEc0uczvQJ5rAq1eFVNmPuZRpIraXk5K0QMDwIsPHVc5y538zbT8IDebeQO9y9Bgs658CmBunkzyRyMTAyCfRn2RyB5kum0oyaNytz1t28GU4KFfnidYk1S6YUqjqUXfQteWJSKzYDKC/m47fJXJrUrI76etNxf8aamTyVR5knOBhZnHvUjWRXdhFeV3MugQM+kMMbXFLdbsFJxaN5ysyszr
X-Microsoft-Antispam-PRVS: <MWHPR15MB132850DFE5BA642E94D570D9B9B00@MWHPR15MB1328.namprd15.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:(67672495146484);
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040281)(6060326)(601004)(2401047)(5005006)(8121501046)(10201501046)(3002001)(6041223)(6061324);
	SRVR:MWHPR15MB1328; BCL:0; PCL:0; RULEID:; SRVR:MWHPR15MB1328; 
X-Microsoft-Exchange-Diagnostics: 1; MWHPR15MB1328;
	4:fQQ5bEisNV3+/nGRYVLvsJ6yRWP3bbrh6kqhqx3ZFjv7qqOZxvtfUq3oFyYriqa2+dGUqtYb/WgPXXSEWHKxEZqhfv2Zi7JTXn9w9uXwWb1w6i0hOXvcBWV66b/gdsMMlvaCTuB+yYVPcS1PtAFlLBsPcKm4XlUtN/5CvkWna80p2Rtj5l93IaCIHeHvkHHzxvwxOpMaNaX3+Bw4Hz45p1jrVEKk9XLS2ggCQ0anRM/fY6B43yD6Zd6rmfFvkmkcX0E4c2KZgGVXb1xtMGqf7odrH1i4vsV90SsUT+dcjJbgLYKqmxr4Y8Jfh2iDy0KOFFiMiIZUh/8HBMUkXLj1ApGcpVhGlwpEZHDb/LZc4y3T+YyaJI6Esqctou2K5BnZ+JEVOOnH82KteRvErhSO+LBob5eb0ZUI5jNnR01srJtBfMmHI+x4NwVBsQm4zyFv0abjlNMvHzvlegAlZd5emO9wkCKKLymbQNUZni1/sc6gzBAnGpBOnu+50+9CjlrZ
X-Forefront-PRVS: 01304918F3
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6009001)(6069001)(7916002)(24454002)(199003)(189002)(377454003)(97736004)(65826007)(4001350100001)(23746002)(106356001)(42186005)(229853002)(31696002)(64126003)(68736007)(105586002)(31686004)(7736002)(86362001)(305945005)(7846002)(76176999)(54356999)(83506001)(65956001)(47776003)(50986999)(33646002)(101416001)(50466002)(6916009)(6666003)(2950100002)(230700001)(65806001)(8676002)(4326007)(36756003)(77096005)(189998001)(110136003)(5660300001)(2906002)(81156014)(81166006)(92566002)(6116002)(38730400001);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR15MB1328;
	H:localhost.localdomain; FPR:; SPF:None; PTR:InfoNoRecords; A:1;
	MX:1; LANG:en; 
Received-SPF: None (protection.outlook.com: fb.com does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?Windows-1252?Q?1; MWHPR15MB1328;
	23:7j8LeyuiSrpabR+nneAiiPL+g+aPkG1Lwq2QI?=
	=?Windows-1252?Q?gSgAY71xKY5Fwx6pWFPEoA3pTw60sUShg0bZsxebUCVIhrvFylNYXQxK?=
	=?Windows-1252?Q?7cAKx8xT7IbRLYp3KistJjhlpNeI5lisxi8lOP7k1IRhSh9Y2w7Vw8cy?=
	=?Windows-1252?Q?F8i9iaHFqBsUBNJxdRd0tcHP19W314+czPG9fIhdXSKxBLj2Er+z8qvG?=
	=?Windows-1252?Q?ai/hKuufFSEQi0xae+RaSiJIoGa3ZzZ5o7fcHoBboS7GmE0F/1Cved8a?=
	=?Windows-1252?Q?/1FnWpd6ci67pMwL6heIiJEW00O9IMWUZkfhnPNdHgkGebXn04iI7oAh?=
	=?Windows-1252?Q?uJvpgxt3zW4c0NHsq50Y4iJfKnBMPPJhCoMIdsd/09DH8QJ1C9+ugUt1?=
	=?Windows-1252?Q?zBmzS2JNJemGxVIQDVIoK9Avoj92+QdnDFIefznaXqqGWrdmPjLdAFuS?=
	=?Windows-1252?Q?2GFP0+q0G0TCoyNUO+l2ZdWW0z2C/fRLCGUUVVtnpfO0c4T2KtrGCOwM?=
	=?Windows-1252?Q?tbGJfpTnsdoxeV+K48aLxcLJ7FFFK40IBrLABvH55MZxHg4kNvWClHY+?=
	=?Windows-1252?Q?a++tS89AeyYw9YsfKzV+8CUANyTXJkK8OjbgfGBEFuR3prYlsNVd5B0F?=
	=?Windows-1252?Q?HS74D15/g9WmnZCgUNRDufqjy2wEQHN+yjKyRaSd6QARGf6ZKWMHMeiA?=
	=?Windows-1252?Q?j44JEdh1GJpmmPFMLTctBmRBbTY74G1xmoXPuue0djXRhS/g6c8CPMPT?=
	=?Windows-1252?Q?hHK/WAoKld19K7K37yTs+Ikpr5m9+hKyA91Mjx6U9O9GOt0YSsi4L150?=
	=?Windows-1252?Q?aeN0slL59AZuSmZaDJPcwukZP6tE//SaLzoQJIc9UzQpycdnn6A1PuMq?=
	=?Windows-1252?Q?yKQ/JRr3ZVyppP13uO7Qi+l40aDA2sJ2r8mEiJjSQvYszKkCw59Ahswo?=
	=?Windows-1252?Q?z4Y/PPqqIAtqQfhOwpzm2gCwrhFntwKJg9YsWuCaoYFUzeg9eZVbq4HZ?=
	=?Windows-1252?Q?9G5NFsldkRZS1wRsqXGMOTl713Rjx7ciElzYGBsoT5k6zi+Yl1VAtcqh?=
	=?Windows-1252?Q?flcXpsVZLG9S44XtjB08OyzP6MArQdJxS0WUdWEkBXkPJuKzr2w1kJ9X?=
	=?Windows-1252?Q?8VWVKy7OQW/67natVAXHU97FW5HQ2j/msbdRDg2IjGnXpWEIhR16qWD1?=
	=?Windows-1252?Q?4Rnmg2Eb1HbIIcGk7QkDyzuQXxJWRXW6XAbLZociFrpoen92DqD44dFy?=
	=?Windows-1252?Q?YBg5LZT3FO1zKwhtiMagXVo4UZtULcTtYoSqfy0Ok0BaLlmCgZEmEDKK?=
	=?Windows-1252?Q?tka4tCzLEQ083CbLnrwI5TVeUz5IQM75WFRX0VgZDOHOq8Y/uANL3FJS?=
	=?Windows-1252?Q?OsL5J8Jq7Yp?=
X-Microsoft-Exchange-Diagnostics: 1; MWHPR15MB1328;
	6:e9KSDyx+JG5Utp6HgP/TK154w4fRD6A2PCtaQtff7SJNtx8fF7eykXP2+XBxTrzwuXlvocWBlhKIku5yWaV9wORtp3yN4rq6JaF0q4xPH4i+ps4zddK9O4q+jAPmAHBV5JW5dklIhLZ15bZPGDvDqTpjLtnDd4Hk3wNKFpKUd7b+nfhEhrZ2XHq5Giw2op7v5WDPi7ug3Kmreosoh4ojfRy0yo5PF9hgYIdYoojrKtMR4NfilPcyftmf1X9hRNlN+jJw8PsNE1IBzgvRj2xGFUbZDMEWvhpfU1RG5HVGJb15LUA76/CSr98eJWUDjof0VrgwgptM5ZaZQgJ3g3/8XaSDNl3BIB/ZoUlHECQ53nQ=;
	5:fA93GAADzUr9IbNi/Z4RaCtLwfPsy6udQ+Sefg/hzI6AQUarc58LLVl+dCdklZCTTbBR12dXc4a6rkOzGKI0TFinGZ1URHkLK6BUk0vvIpeXFB3HT50Swsh0P1WPFcLWKMmKJCf68hjWv8wiK9Y+Bg==;
	24:Dd+WvbVw1P14nl7fQvQA3Z/F7/3ii8kpXebTu1vQccRge7agK7jGCIAbnpWvKXPRiNdz7tH/t/+U9nbWo98N1KyFLV3ooU1UqSP9sizMAOg=
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-Microsoft-Exchange-Diagnostics: 1; MWHPR15MB1328;
	7:U3CRSBtJ8leoD1blcG/5X6PRQWK8Eiu+RRDm2E+XoZcH0yzchbCPugXJpP6kUJGFaOHpINCeOn1WmYyMeb1vJQIDfZk539qTI8H3RE/giJ7FXDvUGhCSOanS3nd1u/q9iFBPz6yNvL+OKGflPuPy5BvgTkS+E2YQmrbMimz5PbD6WTSyL6qWedIwKzcnRUDrVVVd7KWXWnwoD+PzLsOtm96EeISCgUICiUgHrgCumIS4zcGNsBrDnkHIjrpvFhtRlSKwN2w2jXCh/iu0IgT1v67mxsSVtTcPqwuSwZ3QSfLwgDSqbjNlpMagjvtR1gsAVLKfRxNwL83yjP1nJ3lJE6HAc2HSiVcFjbQuGMmspnE=;
	20:P7nzF4QS8RpuwZmxpp807EXgASc9EWcbep1bFHZld8iLuvWxNVAA046Y47ScxvGIyIoyNT6To6tOhJaEzYj1bD5DEv9iAh9c3SWFmlq3ordIOuVfNb5xpTxHiPCwjxBo/YWRxnHJbZq9J9Ag0lddIe7twOt79M/JNipY6/86kcM=
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Nov 2016 14:51:15.9539 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR15MB1328
X-OriginatorOrg: fb.com
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2016-11-18_09:, , signatures=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 67.231.153.30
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
X-List-Received-Date: Fri, 18 Nov 2016 14:51:26 -0000

On 11/10/2016 07:49 AM, Daniel Kiper wrote:
> On Fri, Mar 11, 2016 at 11:28:33AM -0500, Josef Bacik wrote:
>> If you try to load an initrd from http and it errors out we will free the initrd
>> context but continue on because net_tcp_socket_close() will reset the grub_errno
>> as will grub_initrd_close().  So we'll lose the errno and return GRUB_ERR_NONE
>> instead of the original error.  Add push/pulls to the appropriate places so we
>> don't lose our errno.  Thanks,
>>
>> Signed-off-by: Josef Bacik <jbacik@fb.com>
>
> Josef, could you repost whole patch series taking into account Andrei and
> Vladimir comments? We would like to have it in upcoming release.
>

We stopped using grub2 internally, if you want to update them go ahead but I'm 
not working on grub2 anymore.  Thanks,

Josef


