Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75347CFD376
	for <grub-devel@archiver.kernel.org>; Tue,  2 Dec 2025 06:06:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vQJWP-0004gp-VF; Tue, 02 Dec 2025 01:06:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vQJWK-0004gC-4x
 for grub-devel@gnu.org; Tue, 02 Dec 2025 01:05:52 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vQJWH-0004c4-Bb
 for grub-devel@gnu.org; Tue, 02 Dec 2025 01:05:51 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5B25hdfj008240;
 Tue, 2 Dec 2025 06:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=FlMVyk
 pgOsM5+Jg02PnyUPULU6WJidoqLRnYT6rgn9E=; b=UHdYQDgFiD0zCI+/GKp0LJ
 59F2m7ZDSKyhChagCZek/o4NIAF160qX4BsJuO6IKw4NMwEZewEDNDJCjHY0f5kv
 aOZnb4JgSF+KGmTZOCbO5wfmzEEAzsNPxPsvWZRpEgOuf0k9GCMzBMfXVldCM7bL
 rOgyQ3hFojzrARfqzvd47yAfFvKddt/zWJh0rAQMHEt7o8LRzTbOmmA4e2MxVnc0
 ldM1u41aqnwKAmaKH00qjm8lQQ49IPlW6zLmv42Ko77KXSfeNgrkC64MfedjRK7U
 jRIo2va+YlceuQ6FGVm9CwJgIBzerrMrB8YG2omwobYm4IFH/wyM2/XSWMjhTOIg
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqrbg3dek-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 06:05:45 +0000 (GMT)
Received: from m0360083.ppops.net (m0360083.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5B265jdq028459;
 Tue, 2 Dec 2025 06:05:45 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aqrbg3def-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 06:05:45 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5B236F9U010292;
 Tue, 2 Dec 2025 06:05:44 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4arcnk2js0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 02 Dec 2025 06:05:44 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5B265enN57606440
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 2 Dec 2025 06:05:40 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 25FC02004B;
 Tue,  2 Dec 2025 06:05:40 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DD6A620040;
 Tue,  2 Dec 2025 06:05:38 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.124.221.72])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Tue,  2 Dec 2025 06:05:38 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] normal/menu_entry: Add grub_calloc failure check
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251201151431.31860-1-sridharm@linux.ibm.com>
Date: Tue, 2 Dec 2025 11:35:27 +0530
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com,
 stefanb@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com
Message-Id: <3CE52D54-85C3-4E54-BA0D-E106D8368E07@linux.ibm.com>
References: <20251201151431.31860-1-sridharm@linux.ibm.com>
To: Sridhar Markonda <sridharm@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: e31dS0GcYDw6RjnrNul7qNNgsKu-9DBm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTI5MDAxNiBTYWx0ZWRfX+WegkSfjxMdH
 Z0ffRKChf6XJHlzILvOLPihmR9oI4gwkI7Cbe2Hd86ArEZ8XVkOOniuyvSSonZLvEJaduOF4dH8
 mrrOGmFUdQY3Zn5GuU5JHJaQaHAUGEWmg09nJXTQ7Ss15reqcDQoHsguhGtvFvJZzSRh1osQkbi
 6c3LYfZBJhq9tvSWmQaTGIAC18bNROWxOIAkx7TixlkMG7TDkoCtquMITxpmtc7AuwOqkQvR/QA
 U56h97s4TSJBTqojLVwEfZUWaqu0tQVmfTpCFneI2ntUIWEPNZJl7Vh52GKUdsKqxw0fAnlyinp
 piqdF+82um7PcQxx8bvxbnry00awE4NwriEB5vzfwpRpWklOiScbDzAS1OjGSclZIABIyovxFBC
 L1QsKtM9FFRhNX6tp6HPHrYVIFFgGw==
X-Authority-Analysis: v=2.4 cv=UO7Q3Sfy c=1 sm=1 tr=0 ts=692e81b9 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=wP3pNCr1ah4A:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=hmiIZPdVZjZYRgFsByMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: PDumpqQ5xVDWWi6sL_KXPIae7F7IaieQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-28_08,2025-11-27_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0 priorityscore=1501
 impostorscore=0 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511290016
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Cgo+IE9uIDEgRGVjIDIwMjUsIGF0IDg6NDTigK9QTSwgU3JpZGhhciBNYXJrb25kYSA8c3JpZGhh
cm1AbGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gQWRkIGEgTlVMTCBjaGVjayB0byBwcmV2ZW50
IGZhaWx1cmUgZnJvbSBncnViX2NhbGxvYyBpbiB1cGRhdGVfc2NyZWVuLgo+IFRoaXMgc3RvcHMg
cG9zc2libGUgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlIGFuZCBhdm9pZHMgdW5leHBlY3RlZCBi
ZWhhdmlvci4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBTcmlkaGFyIE1hcmtvbmRhIDxzcmlkaGFybUBs
aW51eC5pYm0uY29tPgo+IC0tLQo+IGdydWItY29yZS9ub3JtYWwvbWVudV9lbnRyeS5jIHwgNiAr
KysrKy0KPiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4g
Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9ub3JtYWwvbWVudV9lbnRyeS5jIGIvZ3J1Yi1jb3Jl
L25vcm1hbC9tZW51X2VudHJ5LmMKPiBpbmRleCA4YjBkMTdlM2YuLmRmYmEyMGNiOSAxMDA2NDQK
PiAtLS0gYS9ncnViLWNvcmUvbm9ybWFsL21lbnVfZW50cnkuYwo+ICsrKyBiL2dydWItY29yZS9u
b3JtYWwvbWVudV9lbnRyeS5jCj4gQEAgLTI5Niw3ICsyOTYsMTEgQEAgdXBkYXRlX3NjcmVlbiAo
c3RydWN0IHNjcmVlbiAqc2NyZWVuLCBzdHJ1Y3QgcGVyX3Rlcm1fc2NyZWVuICp0ZXJtX3NjcmVl
biwKPiAgcG9zID0gbGluZXAtPnBvcyArICh0ZXJtX3NjcmVlbiAtIHNjcmVlbi0+dGVybXMpOwo+
IAo+ICBpZiAoISpwb3MpCj4gLSAgICAqcG9zID0gZ3J1Yl9jYWxsb2MgKGxpbmVwLT5sZW4gKyAx
LCBzaXplb2YgKCoqcG9zKSk7Cj4gKyAgICB7IAo+ICsgICAgICAqcG9zID0gZ3J1Yl9jYWxsb2Mg
KGxpbmVwLT5sZW4gKyAxLCBzaXplb2YgKCoqcG9zKSk7Cj4gKyAgICAgIGlmICghKnBvcykKCnVz
ZSBpZiAoKnBvcyA9PSBOVUxMKSBpbnN0ZWFkIG9mIGlmICghKnBvcykKClRoYW5rcywKU3VkaGFr
YXIKCgo+ICsgICAgICAgIHJldHVybjsKPiArICAgIH0KPiAKPiAgaWYgKGkgPT0gcmVnaW9uX3N0
YXJ0IHx8IGxpbmVwID09IHNjcmVlbi0+bGluZXMgKyBzY3JlZW4tPmxpbmUKPiAgICAgIHx8IChp
ID4gcmVnaW9uX3N0YXJ0ICYmIG1vZGUgPT0gQUxMX0xJTkVTKSkKPiAtLSAKPiAyLjQ3LjMKPiAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
