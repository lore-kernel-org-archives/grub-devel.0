Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 14A27CCF9E3
	for <grub-devel@archiver.kernel.org>; Mon, 10 Nov 2025 13:45:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vISCB-0006xj-9x; Mon, 10 Nov 2025 08:44:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vIS3n-0007yn-5c
 for grub-devel@gnu.org; Mon, 10 Nov 2025 08:35:58 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vIS3l-0003sa-IR
 for grub-devel@gnu.org; Mon, 10 Nov 2025 08:35:54 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A9KougM002505;
 Mon, 10 Nov 2025 13:35:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=4Or5kr
 VSEs64pkVnw6vwmq0xxn4E4235p5ifKfX3SeU=; b=rGHBOKrUQz5Do48wXsRsfw
 spu8RGzc/BDu4zp9lkFzoJWjkkaz+FF879XKzntKEfvSunclQSKRPfKLmDejFeXZ
 3DHbtkwyA4BwVLuvL8eZtYV0YkQeDXbc/FrTMYK2/65II42CtLyLlfP7j5G7H3RG
 Y+2xxwcw/I2ecNWd4sczxwSuwtkWImR/rJ71hmz6AZZsDWjxryneD9FGj9ASeCDK
 XmFQuBusLNJJLvZybn+UMpBoT2B7XxAcRsHw5ejN2KmPsB2irvNJnoeLx0CodSXz
 EAJsPGcdCmEhYu+stdncBP4ccmIrbuine3j9PCXVMQ/SqhtqKCL6GDLFabvQbQVw
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aa5chy5qm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 13:35:49 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AAD8xli011428;
 Mon, 10 Nov 2025 13:35:48 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4aajw15gy3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 10 Nov 2025 13:35:48 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AADZldP42205620
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 10 Nov 2025 13:35:47 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 11E0120043;
 Mon, 10 Nov 2025 13:35:47 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 630952004B;
 Mon, 10 Nov 2025 13:35:46 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.19.246])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 10 Nov 2025 13:35:46 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH] INSTALL: Fix a grammatical error
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251110030448.3826278-2-development@efficientek.com>
Date: Mon, 10 Nov 2025 19:05:36 +0530
Cc: Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Message-Id: <639F666D-10E8-4690-B7B5-B0C4D351415B@linux.ibm.com>
References: <20251110030448.3826278-1-development@efficientek.com>
 <20251110030448.3826278-2-development@efficientek.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Ss+dKfO0 c=1 sm=1 tr=0 ts=6911ea35 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=mDawjr_wAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9
 a=QEXdDO2ut3YA:10 a=PQcbNEmgcmiE31l78FTG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTA4MDA5NSBTYWx0ZWRfXwshHH6K9jNB6
 ggxxMCY5etEyJ/LG4QB3QZLlVSqPQPelw1PWVb8hvxRS8xdPDzoJDy6uCLMfhgAa07Yz0KWRZXc
 TBkZWcyqssA+mcNMV+X9T22nhS3NgfP1OqTIXK4irsy5oaLrtxEo3E+lW1hEIpuQCwaM5Xktb1o
 L5z4/H+Fv5hokXZCnqZFmLEZInpsBpwNSlFufx69vj14KY8MWKVM8LPVRgeBn8qQPlt+rgX/JBH
 0DkVMAtRjJRs8+DnwVCASSQNW3CRnPanyQ7J5SfOHNoK+awciIqx55hnKKjnU3vuas5bLt3ZCfm
 v80GHq4xxig2qnCU/J3chHcsAsr83teAaltpGPtJoJyv4PGdMBVmaFnebA3ataXUGRCfY2cln6r
 80PBtBlX5KCLWk5nMPicnKIgXDtuAA==
X-Proofpoint-GUID: aMyX3VKx4YcnRbysYdV0icF_mQbRiK22
X-Proofpoint-ORIG-GUID: aMyX3VKx4YcnRbysYdV0icF_mQbRiK22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-10_05,2025-11-10_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511080095
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

Cgo+IE9uIDEwIE5vdiAyMDI1LCBhdCA4OjM04oCvQU0sIEdsZW5uIFdhc2hidXJuIDxkZXZlbG9w
bWVudEBlZmZpY2llbnRlay5jb20+IHdyb3RlOgo+IAo+IEFsc28sIGFkZCBtb3JlIGRvY3VtZW50
YXRpb24gbWVudGlvbmluZyB0aGF0IHRoZSB0ZXN0cyByZXF1aXJlIGEKPiAic3BlY2lhbGx5IGNy
YWZ0ZWQgZW52aXJvbm1lbnQiIHRvIHJ1bi4gSnVzdCBydW5uaW5nIGFzIHJvb3QgaXMgbm90Cj4g
ZW5vdWdoLgo+IAo+IFNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBl
ZmZpY2llbnRlay5jb20+CgpSZXZpZXdlZC1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWth
ckBsaW51eC5pYm0uY29tPgoKVGhhbmtzLApTdWRoYWthciAgCj4gLS0tCj4gSU5TVEFMTCB8IDgg
KysrKy0tLS0KPiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygt
KQo+IAo+IGRpZmYgLS1naXQgYS9JTlNUQUxMIGIvSU5TVEFMTAo+IGluZGV4IDJiNDBjYzU5MjI3
Yi4uYTNiYjFlMzY1YjM2IDEwMDY0NAo+IC0tLSBhL0lOU1RBTEwKPiArKysgYi9JTlNUQUxMCj4g
QEAgLTEzOCw4ICsxMzgsOCBAQCBUaGUgc2ltcGxlc3Qgd2F5IHRvIGNvbXBpbGUgdGhpcyBwYWNr
YWdlIGlzOgo+IAo+ICAgMi4gVHlwZSBgLi9ib290c3RyYXAnLgo+IAo+IC0gICAgIFRoZSBhdXRv
Z2VuLnNoIChjYWxsZWQgYnkgYm9vdHN0cmFwKSB1c2VzIHB5dGhvbi4gQnkgZGVmYXVsdCBhdXRv
ZGV0ZWN0Cj4gLSAgICAgaXQsIGJ1dCBpdCBjYW4gYmUgb3ZlcnJpZGRlbiBieSBzZXR0aW5nIHRo
ZSBQWVRIT04gdmFyaWFibGUuCj4gKyAgICAgVGhlIGF1dG9nZW4uc2ggKGNhbGxlZCBieSBib290
c3RyYXApIHVzZXMgcHl0aG9uLiBCeSBkZWZhdWx0IGl0IGlzCj4gKyAgICAgYXV0b2RldGVjdGVk
LCBidXQgaXQgY2FuIGJlIG92ZXJyaWRkZW4gYnkgc2V0dGluZyB0aGUgUFlUSE9OIHZhcmlhYmxl
Lgo+IAo+ICAgMy4gVHlwZSBgLi9jb25maWd1cmUnIHRvIGNvbmZpZ3VyZSB0aGUgcGFja2FnZSBm
b3IgeW91ciBzeXN0ZW0uCj4gICAgICBJZiB5b3UncmUgdXNpbmcgYGNzaCcgb24gYW4gb2xkIHZl
cnNpb24gb2YgU3lzdGVtIFYsIHlvdSBtaWdodAo+IEBAIC0xNTIsOCArMTUyLDggQEAgVGhlIHNp
bXBsZXN0IHdheSB0byBjb21waWxlIHRoaXMgcGFja2FnZSBpczoKPiAgIDQuIFR5cGUgYG1ha2Un
IHRvIGNvbXBpbGUgdGhlIHBhY2thZ2UuCj4gCj4gICA1LiBPcHRpb25hbGx5LCB0eXBlIGBtYWtl
IGNoZWNrJyB0byBydW4gYW55IHNlbGYtdGVzdHMgdGhhdCBjb21lIHdpdGgKPiAtICAgICB0aGUg
cGFja2FnZS4gTm90ZSB0aGF0IG1hbnkgb2YgdGhlIHRlc3RzIHJlcXVpcmUgcm9vdCBwcml2aWxl
Z2VzIGluCj4gLSAgICAgb3JkZXIgdG8gcnVuLgo+ICsgICAgIHRoZSBwYWNrYWdlLiBOb3RlIHRo
YXQgbWFueSBvZiB0aGUgdGVzdHMgcmVxdWlyZSByb290IHByaXZpbGVnZXMgYW5kCj4gKyAgICAg
YSBzcGVjaWFsbHkgY3JhZnRlZCBlbnZpcm9ubWVudCBpbiBvcmRlciB0byBydW4uCj4gCj4gICA2
LiBUeXBlIGBtYWtlIGluc3RhbGwnIHRvIGluc3RhbGwgdGhlIHByb2dyYW1zIGFuZCBhbnkgZGF0
YSBmaWxlcyBhbmQKPiAgICAgIGRvY3VtZW50YXRpb24uCj4gLS0gCj4gMi4zNC4xCj4gCj4gCj4g
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRl
dmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
