Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 450E7CF258E
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 06:36:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLbn5-0004Xg-LO; Wed, 19 Nov 2025 01:35:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1vLbmt-0004XN-Mh
 for grub-devel@gnu.org; Wed, 19 Nov 2025 01:35:31 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ssrish@linux.ibm.com>)
 id 1vLbmq-00081I-6u
 for grub-devel@gnu.org; Wed, 19 Nov 2025 01:35:30 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ5bafT007914
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 06:35:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=thTwA9
 7rbpAhSBbm3guZ5gMX5EmeeMu04rda474WXsU=; b=dujs071w/ff6tBx4W09564
 QOh14iF2w4Cy+31yIxLY9mDFKehaGCWlnKcYvqwg8GNxEEcirrPMXPZQCoxJjRR/
 2LQ6Yp7/LMS2ja9hs/tAuOR24fwjfYCsLDn/U/sIHEYaD4LgaNCCreHodhCOEN71
 +btND/sqjai9DwTkY7zkRRwOqjSfFBBhYYPxU+OhO4TtvqOrJiqRtqEjdbD81Knt
 8CqyR5/Y1rDxwZWEW3B5KYB4tGKs7c3VE5CwnPu5EGdy8NsEy4LNNRjBlCgR/Lb7
 NiQcMg4aoOJYzYVFBhOM5cagQqCq/8ylPUA0nJjp2GC0Uv/+mwLp+WWS+7B28qoQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejk1exkn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 06:35:23 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ54nAO017317
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 06:35:22 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4af6j1px31-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 06:35:22 +0000
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com
 [10.39.53.233])
 by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AJ6ZMAu30016240
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 06:35:22 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E9F3158055
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 06:35:21 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1B3915803F
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 06:35:21 +0000 (GMT)
Received: from [9.98.107.249] (unknown [9.98.107.249])
 by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP
 for <grub-devel@gnu.org>; Wed, 19 Nov 2025 06:35:20 +0000 (GMT)
Message-ID: <97303379-324a-4536-84f1-b01a0ef82105@linux.ibm.com>
Date: Wed, 19 Nov 2025 12:05:18 +0530
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux/ofpath: Add missing strdup failure checks
To: grub-devel@gnu.org
References: <20251118142539.38467-1-sudhakar@linux.ibm.com>
Content-Language: en-US
From: Srish Srinivasan <ssrish@linux.ibm.com>
In-Reply-To: <20251118142539.38467-1-sudhakar@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=C/nkCAP+ c=1 sm=1 tr=0 ts=691d652b cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=VnNF1IyMAAAA:8 a=vHzsIk2pX6H6XGHdfxUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: KvLgDrNUHtmZCqAI8a-j9S2SaYynp8Z0
X-Proofpoint-ORIG-GUID: KvLgDrNUHtmZCqAI8a-j9S2SaYynp8Z0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfX/mXY5oSq5jkg
 CE8s8dsCVyZcTLPYgWR7koWidrY1Kkse3Oih/4Ws/rYWIcaV8b9HFt+JtXWIme2jj+lyYWKL7y6
 iErXEPZeCaU9RuXKCw/oNJg3s7TsR65T/YJynSRvNgDRmpkFwZuMPTgYAbIdIKzmSNnS7uvhHdB
 +dko+r90kAgfA3ASN72vEEC7NXwqK6fjBld4YSKPv/3U07LRe9btavB1EiE58A0HBur5jDUEdxE
 +t0AUfoEiiACppj0HS5gTz+yq4nx91IBuMw4ZnqQyV7xl6/QFIS+mRTHaDmrqhRmwmeBAkyBea2
 yStALt8EcksHoet5gzu/qEljmtGrQ6MBvcVy+FEXbCP7w95OyX8QWEiWJ+uOlm8X51POQIQjyQU
 9rlVrW59GaasafwY3vvrixWSaBm3rg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_01,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 spamscore=0 impostorscore=0 bulkscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.156.1; envelope-from=ssrish@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Ck9uIDExLzE4LzI1IDc6NTUgUE0sIFN1ZGhha2FyIEt1cHB1c2FteSB3cm90ZToKPiBTZWdtZW50
YXRpb24gZmF1bHRzIG9yIHVuZGVmaW5lZCBiZWhhdmlvdXIgbWF5IHJlc3VsdCBmcm9tIGEgbnVs
bCBwb2ludGVyCj4gZGVyZWZlcmVuY2UgaW4gc3RyaXBfdHJhaWxpbmdfZGlnaXRzIGFuZCBncnVi
X3V0aWxfZGV2bmFtZV90b19vZnBhdGggaWYKPiBzdHJkdXAoKSBmYWlscy4gVGhlcmVmb3JlLCBJ
IGFkZGVkIGEgTlVMTCBjaGVjayB0byBmaXggdGhpcy4KPgo+IFNpZ25lZC1vZmYtYnk6IFN1ZGhh
a2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KPiAtLS0KPiAgIGdydWItY29y
ZS9vc2RlcC9saW51eC9vZnBhdGguYyB8IDExICsrKysrKysrKysrCj4gICAxIGZpbGUgY2hhbmdl
ZCwgMTEgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9vc2RlcC9saW51
eC9vZnBhdGguYyBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwo+IGluZGV4IGE2MTUz
ZDM1OS4uYWRlNTIyMGRiIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBh
dGguYwo+ICsrKyBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwo+IEBAIC02OTUsNiAr
Njk1LDkgQEAgc3RyaXBfdHJhaWxpbmdfZGlnaXRzIChjb25zdCBjaGFyICpwKQo+ICAgICBjaGFy
ICpuZXcsICplbmQ7Cj4gICAKPiAgICAgbmV3ID0gc3RyZHVwIChwKTsKPiArICBpZiAobmV3ID09
IE5VTEwpCj4gKyAgICByZXR1cm4gTlVMTDsKPiArCj4gICAgIGVuZCA9IG5ldyArIHN0cmxlbihu
ZXcpIC0gMTsKPiAgICAgd2hpbGUgKGVuZCA+PSBuZXcpCj4gICAgICAgewo+IEBAIC03MTUsNyAr
NzE4LDE1IEBAIGdydWJfdXRpbF9kZXZuYW1lX3RvX29mcGF0aCAoY29uc3QgY2hhciAqc3lzX2Rl
dm5hbWUpCj4gICAKPiAgICAgZGV2aWNlID0gZ2V0X2Jhc2VuYW1lIChuYW1lX2J1Zik7Cj4gICAg
IGRldm5vZGUgPSBzdHJpcF90cmFpbGluZ19kaWdpdHMgKG5hbWVfYnVmKTsKPiArICBpZiAoZGV2
bm9kZSA9PSBOVUxMKQo+ICsgICAgcmV0dXJuIE5VTEw7Cj4gKwo+ICAgICBkZXZpY2Vub2RlID0g
c3RyaXBfdHJhaWxpbmdfZGlnaXRzIChkZXZpY2UpOwo+ICsgIGlmIChkZXZpY2Vub2RlID09IE5V
TEwpCj4gKyAgICB7Cj4gKyAgICAgIGZyZWUgKGRldm5vZGUpOwo+ICsgICAgICByZXR1cm4gTlVM
TDsKPiArICAgIH0KPiAgIAo+ICAgICBpZiAoZGV2aWNlWzBdID09ICdoJyAmJiBkZXZpY2VbMV0g
PT0gJ2QnKQo+ICAgICAgIG9mcGF0aCA9IG9mX3BhdGhfb2ZfaWRlKG5hbWVfYnVmLCBkZXZpY2Us
IGRldm5vZGUsIGRldmljZW5vZGUpOwoKClJldmlld2VkLWJ5OiBTcmlzaCBTcmluaXZhc2FuIDxz
c3Jpc2hAbGludXguaWJtLmNvbT4KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
