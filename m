Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bb7fQ-00054a-H9
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2016 10:54:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37519)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bb7fO-000544-CV
	for grub-devel@gnu.org; Sat, 20 Aug 2016 10:54:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bb7fK-0000Ko-6b
	for grub-devel@gnu.org; Sat, 20 Aug 2016 10:54:33 -0400
Received: from mail-sn1nam02on0102.outbound.protection.outlook.com
	([104.47.36.102]:52492
	helo=NAM02-SN1-obe.outbound.protection.outlook.com)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skenton@ou.edu>) id 1bb7fJ-0000Ka-M7
	for grub-devel@gnu.org; Sat, 20 Aug 2016 10:54:30 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=sooners.onmicrosoft.com; s=selector1-ou-edu;
	h=From:Date:Subject:Message-ID:Content-Type:MIME-Version;
	bh=X8ONHIdfbeqceDUqr7keItvOZqjT1cMiT9VBLeEONGA=;
	b=CjQ1a2daHP0XgS6MIEOyGuH08TCLF1eYN1OWjuJa6/4Ss5T2bpGnTqXU9G8CBY7RBkiggHb5T2uhex8heddtCM72L/aS60TYmipUQVCymIb8bHuArLSwv8YBPXNQ9ttUqI0xZx2FbocdE5Z0ZN9eQATAoJxP6u5JB7wBtzZo7lA=
Authentication-Results: spf=none (sender IP is ) smtp.mailfrom=skenton@ou.edu; 
Received: from [192.168.1.18] (68.97.3.132) by
	MWHPR03MB2702.namprd03.prod.outlook.com (10.168.207.136) with Microsoft
	SMTP Server (version=TLS1_0,
	cipher=TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA_P384) id
	15.1.587.9; Sat, 20 Aug 2016 14:54:26 +0000
To: <grub-devel@gnu.org>
From: Steve Kenton <skenton@ou.edu>
Subject: New Maintainers and Release Plans?
Message-ID: <65a86559-e067-eba4-d784-2d91f859a350@ou.edu>
Date: Sat, 20 Aug 2016 14:54:21 +0000
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.2.0
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-IP: [68.97.3.132]
X-ClientProxiedBy: CO2PR04CA015.namprd04.prod.outlook.com (10.141.240.143) To
	MWHPR03MB2702.namprd03.prod.outlook.com (10.168.207.136)
X-MS-Office365-Filtering-Correlation-Id: bd8f7984-1832-4586-6778-08d3c909e1c9
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2702;
	2:tMjEV5nGUDoE8oeGoZ9tH+/f+HEwHamoOF4DqJ9ImV/xXBFOst60vzpLJ0mlKMaSAboKRXNexliLDMsdKNxHRnrfOagbG9h8U/hhW/RX96WD4i/KU6YR2xoW9PUKdo/ckprIP4d58RtlBS/Yf8XCawdBSv6R5AvFOKxN1we+AHV9u0kVb6taYJ8tiNAiHiKI;
	3:JZQ6UXKNKyot+IRDNwYjyrhClvf+XIM3M4yBpy4s1TnBvpMw50VxV7FUgHg/Hxs34AqxeZbNiKJoQa1R8at1VtxJh4Wjg6EWvtAJBkWIdp4kZprZ/T7yZBdu7qtZ9w63
X-Microsoft-Antispam: UriScan:;BCL:0;PCL:0;RULEID:;SRVR:MWHPR03MB2702;
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2702;
	25:rBwuZFleVXAGhk/p1S0U4ibe1SLMqwudTmqEG27jxwJiyVOA3Kd2TaJUTpw0jLfxUM7fwI0MRnso6w6uO3ChKfrfrQKBlQda/+oVHxbhKrlKFqBH5hDryQmsDOWX1dgWyHsmYd2q6q1ta+FEfDkbdFdMY0yxnwj1O0dzSftHinSgKlzQI1pxplAQIHcN+CnbCcJsXfzznPu4EWsCGCP6XQOVLpKHdach+id4KN8nTFeYK/+ZLDU6Cm/rVFsJK215S8QDnIx1ZNkeOamvEeL8eQMUjFwSphPtDUYwpm/RIegq6nv7Wcvy4qyVq2H2iPixy0Eho5dekvqHRX34K9UjmPN4l4t9UBB+eU0V8BZ5PBO8DYbDSwwgoJcdc/zwA3dNKcPY13E7P3fR8KzMKQYo02YvzFw2uTILHsBnvYFFbsCzI/FoLeVFA1Bv8vPckO7Cz7MSOdTA7ZFT6rPpfdd3YKeCdmoZxmly+1FPqItPCNgxEySCwELUIEM/stLPrRZpEvM+xW50r6QdDhFsyua3NJA29y8GEm9leo86mRRT8M5/sv2eriuankBzDkrhPhvXNDLqQhITzk5Pjn9ZVRGI74GGVfO+Y7C95qLI0EyLbRE4irLipShBEaDiz6seakakT7QlYTSuB4MK5HyqutKKlCX52wduoWjD7nBiBfPjnPMVTnSmHG9OZq5Q7UFooPP3vt0uCmlrvhi8g7tZFUUctUXdkodvi3lbGKpy+pGnqcA=
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2702;
	31:Hym1lCYapsKDiLHkxu6j/IkcNxQs0ZYrL8m37dAASfNgVYUCRN2oV+1J4SXTA0VWDW7O/Mn7G6riAhrYHR0i8o+1NL9RvhbsuJs6fYnSjpwAv3fGKKDLrxtEMIe7F+tI9eVUcs7lY8YmTArL63Q6kStWtMwQj7OugijL8Bvg37um6W4L/Rk0dCp5U0ZrNGGSvjdcglMfbmMLKMb8KLDg8TomIcVvGDS6Vur+WboU/B0=;
	20:WizBVSFmL8aDoGG9uE4pLoRh+LE/jUxjGMXvucrP0kSuA0btGKLR+mWYQpI4x9KiDhssVMKKob4Ej8JRAl1sppOiSicPZxIsmZ8cHWmGLmXRHyUyPK/NfM8QN7y5KfBbJoa9SPVg44vbVUg61198J9XS+7xWwDu1yiu2HbfvVbBZ6SzMUlSosWFJrNejK6OvkY6bDAcQG9ujY8hu4RYRWBKFjviR8LAmg7MtPzWIiQpt1qC4y6aH5EPGWWEx6yhQGktuSIokDYlGCHoeJI07MDDberPicjCv0vn1cv5s03X3ThRCQuO53zkIzIgkQYGvXVZiPZozRkJgdEYM8fOwYURlcb0JIB4ovimVabESKbS8+vTXoJ2nXlfrPfK6yH/BG9bR53w7jww2ch5UStJsSt+PfFHro24YJIiv1wggKUSSTXpGsmwEAteZg4O4o55BuJmsqs+TfihDzDPx5+m2ahYdNfvDxNQ9dpAbJh1E6/49vD0inChnl3O8t92OX68t
X-Microsoft-Antispam-PRVS: <MWHPR03MB2702AA41399B4DF3E8BC6B24DC170@MWHPR03MB2702.namprd03.prod.outlook.com>
X-Exchange-Antispam-Report-Test: UriScan:;
X-Exchange-Antispam-Report-CFA-Test: BCL:0; PCL:0;
	RULEID:(6040176)(601004)(2401047)(8121501046)(5005006)(3002001)(10201501046);
	SRVR:MWHPR03MB2702; BCL:0; PCL:0; RULEID:; SRVR:MWHPR03MB2702; 
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2702;
	4:5iU0L3HcMfeZ5gsA8uKiG0FBhUajudXy3FO1KKTysf62Trdp89S7DM5v8N4jdEEaFK7Ob6oX585wp2yO3RkxUF6HktoRAh3OOevHHcfyAPCjqqPYOxuvJC8l0YyGRtPCGWppIZ4x1gWfZjoG1X03khk7528ZaIN6lMXIkRpSfxjgVTPSyv5qlVVJGGpSwZunSdW4gzIGI9V32SZLqtFUtyQGqNwg7Hu4XQKJ7lb9S6E9DoNSPYE1Cs+q2Y+HLtCcGtQvCBmfzi7dg7EtE+KjOOlLuuVHAK21thsLbXdOfah0noKXWSOw5X9DXOQvsmz9Um29SsRMgIy36MWJycUAxlDmqzYfTGH3U22+XMBJwQ4sDOPz3fY1xhqEiOVzdHE00F96RuTHJRxXScl8CQfDAw==
X-Forefront-PRVS: 0040126723
X-Forefront-Antispam-Report: SFV:NSPM;
	SFS:(10019020)(4630300001)(6049001)(6009001)(7916002)(199003)(189002)(107886002)(81166006)(189998001)(101416001)(65806001)(2351001)(83506001)(33646002)(66066001)(450100001)(65956001)(47776003)(89122001)(97736004)(117156001)(110136002)(86362001)(31696002)(4001350100001)(106356001)(68736007)(81156014)(229853001)(50986999)(7846002)(54356999)(77096005)(64126003)(75432002)(88552002)(8676002)(3846002)(90282001)(230700001)(42186005)(2906002)(586003)(305945005)(7736002)(36756003)(6116002)(105586002)(92566002)(31686004)(5880100001)(50466002)(23676002)(5660300001)(65826006);
	DIR:OUT; SFP:1102; SCL:1; SRVR:MWHPR03MB2702; H:[192.168.1.18];
	FPR:; SPF:None; PTR:InfoNoRecords; A:1; MX:1; LANG:en; 
Received-SPF: None (protection.outlook.com: ou.edu does not designate
	permitted sender hosts)
X-Microsoft-Exchange-Diagnostics: =?utf-8?B?MTtNV0hQUjAzTUIyNzAyOzIzOkI4ZDBEMUx1QUxiU3RZd0tzV1Q4TXdaN2xr?=
	=?utf-8?B?dENYdTJjZC9Gc0hPbkx4eEZKNnkwY0Q5dTh3VXFLaXFtYm43QkZnMzU2bk0w?=
	=?utf-8?B?elN6aFp2MGVsamQ2TDJOalFsSjlWd3V4am1mWkMrQzNNZU41L2JTYXZpOXc1?=
	=?utf-8?B?NHJ6cG53SE1QMmVsanNScDRPa3lkVmNpSDcrN2NJVitFWHpuQmd0WTVadk1n?=
	=?utf-8?B?TkJhZkYwL3N6Y1U4YTV1QmRpUUo0SUVRa2s5elZVNDZnZHJUbWNhTHRKRjdr?=
	=?utf-8?B?M1RQcWFYVmE3NVFMOU1GWnQzRlBWRFd0Z3dmbUQyNEQ0bjVBOWI3aEs5dWlz?=
	=?utf-8?B?aEtFZm9ZdGtIeHhSUVVZZ1V3ejUyTUMrWGg3dVJhUDhsYVdGZlJ1ekFTSm1o?=
	=?utf-8?B?bTQvL0pYUnRTbVUxSVN3MHR1UXhZV2Q0dUJ3U3VjcUpHRDhIMUlVaTNUbjFp?=
	=?utf-8?B?YnAvR1FWazJZUDM4aUlpWUtEV1JnbXVpTEFqSUJHTFFzQWlIVE02amNHNDBs?=
	=?utf-8?B?WGJiUGZXMFlBcnFIaTBIL05qcmpVQTdTMTRzZ1luZWVRcllEVVg2K3F3Y1RS?=
	=?utf-8?B?eXk2L0lsV0tSRFJvNWgvQlhaK3B6QThzN1ppcVBVaWl0dzFYdVdJNVV6TTEy?=
	=?utf-8?B?am9WOVFEekhacFhPWE5GckRGK2FZa2RDb2x0ZHBtaWRoVS9sNU91UGFwa1Fy?=
	=?utf-8?B?RjhwTTk3WE85R2d6a202SmdGeGNhbHFjdEh1YWpmNjNKRGRSelQ3czdjVlpl?=
	=?utf-8?B?MmhWdWVDVko3ZkZkdzM2NGhRNE8rdHhzOXVSem00MHEvMXdsRk1RVEdQa1Fv?=
	=?utf-8?B?QzZicU94SHZyMkV3RzM3bkRLQWx5VEEzWVE2bEQ2akp5ZTRmWEZuMmxIaTd0?=
	=?utf-8?B?NkNhemI1V2ZmT1dVL0xoY3NBZWtQdXFVWFhvRlB5dDRWQ3JKMFNkUEtWNnln?=
	=?utf-8?B?WmdDRzZUbmNtRUVBT0RQeGRaY2lxVHhlTUZpWW5nNXZPMUZVSHNWblROTmtX?=
	=?utf-8?B?a3R3b3pHd0FkOXFMbjVRak0zQmxpTGxlOTNlRzdWb3AvU2szaHl5dUJKbzM4?=
	=?utf-8?B?V3ZCSW1sZERNZ3RPRGUwcDJBd3UveGQ4MS9TbFJOQjh3VEh3M0hBS01wSk4r?=
	=?utf-8?B?YUhGM0ZreUtaMEtkL0pQLzRieHpuekR0V2RDNUErVFFRbml3S1pmWkxZWXBt?=
	=?utf-8?B?WU10cTNsdFkwalk4RENRVjNmY2djUVFpQ2hHbW9YZkpkK21zWXBZSUd0Q0lv?=
	=?utf-8?B?YllyMy9OT3RCT2Y0UE91cFMwckhoM1lkWGIyWko4Z21Nbll5bEVGNXI1RlVs?=
	=?utf-8?B?U1RmUEp3TThtMFBuaU1iRkxQRXdPVkx3UFBmRzJqZkhrSG9CbndYTlJCQWhr?=
	=?utf-8?B?cnhMMW1RZXNrNzVuV3hkUWlHK1dRdEU5MlZjaFNGVjVyamFoMWZ2MFFSNC9E?=
	=?utf-8?B?cFE3akZjRlBDRzVvbHRySVR5eFdMUDRqYVRlWGlXUVZMRTlWVExoL2xnbXho?=
	=?utf-8?B?Mno4NlJrMHUvYWkxRkxWeFd4Zyt5N2JDMkk3ek9EbXdQeHlvTUtMc2xkcE0y?=
	=?utf-8?B?VlJRNzBETU9iUkJkVVRiM0FMQnhQY0ZkSE9YRnB1MytRL3p4d0UvNElLOEQ1?=
	=?utf-8?B?eGxFckJUOWp1aFBuNVp6OGFmYnJHVU1lN1JBNXZGdzNpYTdhOWVoczVkV2JM?=
	=?utf-8?B?NDlLbm9nQTVOSUZVSjg0Nks5M1M3aUFwRmhVaGJmN05wWTh6b2RzbjB6alVQ?=
	=?utf-8?Q?OLW0kG1iaS/YnhAlOkY8kUxnD8BAP6y82a9tM=3D?=
X-Microsoft-Exchange-Diagnostics: 1; MWHPR03MB2702;
	6:I83FDZEngHyUUE/JHxJz08KayOViEMYxVWb9O1UquKA1fz7lcA5/OKISkrnIJn1AGvAeA6v52VMWc3slz8pGIY1audannM7e6Flb6K1Pst87h5vV/ichcsO5bxBqPSCv1WD97d+3dvjz532WhW8vMM0htsi59FnXViyoqDnXXIrXKjD5pk+cLprsmbM/AYwPLta5M1PUPwOFBba1w3hh5FdfTnuru9kSZCnqijXTmuXnllPzfIB7L/meXBjfkrfngeKg5F2sgAOiVj5hlDvHpMlzxXqZ8vNqoj0eJLlWFrY=;
	5:9HueUVCEYa3PETntJg970XRr9DcyB2EXDGxSzl5pxBg/65IgWLcVeTXdFyrdeZHuPnSAV4pnW5+sHupC+DqEMo2C5Doe2sXhYUypEBkR1J/cyJn4oi5rdRldvaczeaAQ28za1Ja1t9vqpFHMYVaBzg==;
	24:NkzjrGdWH4iJ8Vak47d6T2OfbZ/b49ipOwEKSUINhz7MyVksMzo4wT6+++nHdqamL11lR2dy5jjcZLh9FuZUvXacso0AMowX6dC+elclpK4=;
	7:xg9jnLg5ypOnbrWRI3TojNZLunZ9e2HTJ9jRqzQXG4d5q5BqycOrPP3z0ukZlsIO8MIH3ASo438oDPdpJQaS15pSwE58yeks6S5jg8DWOg1tg0pdO97vgEF8SfGf28+g6Z+Rihd3NLzYpU3mHDkWirbvi2250dAtRfIFEmmRdtnOjGlelFkzbrEbKKnP1xL3RXBEYsXvmHIXCD1gw7z0I0DE+gRY75xWGVFvGZABLDA1iLGxn63VuN3glicQWjY1
SpamDiagnosticOutput: 1:99
SpamDiagnosticMetadata: NSPM
X-OriginatorOrg: ou.edu
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Aug 2016 14:54:26.6270 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MWHPR03MB2702
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8 [fuzzy]
X-Received-From: 104.47.36.102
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
X-List-Received-Date: Sat, 20 Aug 2016 14:54:35 -0000

Congratulations to the new maintainers!

It's been 4 years since 2.0 was released and packages such as buildroot 
(which I use) generally include "official" releases which has me 
wondering about release plans.  And from a personal point of view 
whether my "add --partuuid to probe" patch would be considered for it 
:-) since Nick Vinson understandably wants to know if it is acceptable 
before possibly changing his "Add PARTUUID detection support to 
grub-probe" patch set to use it.

So, Wazzup with that?

Steve Kenton



