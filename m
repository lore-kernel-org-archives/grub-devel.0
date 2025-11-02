Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2BE59CCF9E3
	for <grub-devel@archiver.kernel.org>; Sun,  2 Nov 2025 14:57:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vFZWU-0003i6-5I; Sun, 02 Nov 2025 09:57:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZWS-0003hn-Lq
 for grub-devel@gnu.org; Sun, 02 Nov 2025 09:57:36 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZWQ-0006Uc-QQ
 for grub-devel@gnu.org; Sun, 02 Nov 2025 09:57:36 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A2BO3aC025742;
 Sun, 2 Nov 2025 14:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=UuiuQi
 SlFzQCtHgrxgGjAtV678Ke8GoKlfrcFnCOT3E=; b=XRNo0DntacwXt7MywDH7p6
 Zq16YmtinBoT+wo2/6r+Solc4qLjgpiiOFJvZAQWMob/OlrbQZZwegCf90YwrM0t
 DzMYAgIOyKKROtQA8jYK8h1n7O1BFhTgcmXgyop0+PZlrebnBqOOfvNbtgErlpe7
 PW1Sudmi0oqcuxsFHgg2YlzVJ0zMde/Tl5JRrr7yciCFvx73lTKqmdkyQyUPUc4H
 VFRT5vbhtFCI078/RJO+98VP7qkj3zbMC6GHicv/PN3P4L+MkWjR5BLSB+qBtc5x
 xz9wWNBODcLma6sm/15G5xPLgXD/m77T1HYurt1rKHsTxYZ2Qq2wtFSFtcH9gk5g
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a59v1khwg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 14:57:32 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5A2EoN4A009831;
 Sun, 2 Nov 2025 14:57:31 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4a5x1k1qbv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 14:57:31 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5A2EvR0b60490170
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 2 Nov 2025 14:57:27 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C1B0020049;
 Sun,  2 Nov 2025 14:57:27 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DD6A520040;
 Sun,  2 Nov 2025 14:57:21 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.31.69])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Sun,  2 Nov 2025 14:57:21 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH 2/4] Adding a grub_malloc failure check in msdos.c
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251028163202.63905-3-avnish@linux.ibm.com>
Date: Sun, 2 Nov 2025 20:27:00 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <3A86B153-1F91-49E5-BA33-0AC809AC2C9C@linux.ibm.com>
References: <20251028163202.63905-1-avnish@linux.ibm.com>
 <20251028163202.63905-3-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: a8IYF79ECS-fy6XYnS4J8jv7jAmN0XTW
X-Proofpoint-ORIG-GUID: a8IYF79ECS-fy6XYnS4J8jv7jAmN0XTW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTAxMDAyMSBTYWx0ZWRfX9ofbYXJKeFxC
 M0PKGjwwdicZ1ATe1NLT6VpvySwY5X6UqpNOU5l96XQI7/MWmr22TKo/UZTe9iI2n5/qVX2ikYA
 wySWlCrxJUR5D57UiNPll5gsvbb1vx+zprK/AzC7bt2iSutgpM1B/cieFOzQrzl0rXiEKuktz74
 QbuJUjJOffE3OlKiCYjkSv3u9lYHv1rdM02KJb4//AX5TcPAe5rsmaDVJcHIgE21Z385m6lbO66
 Sv4sVdXg71zlFC+bFLSpa7l6FxO74TR8Ip0OwhM7Ukpcv4rK/EXd2Vk4LciDvstll33Sk7p6nzB
 vqISk6kW1zIp1SJnwUyvyzkzDjKHm3kFvltuKSrzu876btsUB1Jv3zmUI0HvsMm/O+Kq+b4kOYg
 ttovyCyS6D3mgIAllfzFsvky79uCrQ==
X-Authority-Analysis: v=2.4 cv=H8HWAuYi c=1 sm=1 tr=0 ts=6907715c cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-02_02,2025-10-29_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 impostorscore=0 clxscore=1015 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511010021
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

Cj4gT24gMjggT2N0IDIwMjUsIGF0IDEwOjAy4oCvUE0sIEF2bmlzaCBDaG91aGFuIDxhdm5pc2hA
bGludXguaWJtLmNvbT4gd3JvdGU6Cj4gCj4gQWRkaW5nIGEgTlVMTCBjaGVjayBpbiBncnViX21h
bGxvYygpLiBNaXNzaW5nIGEgZmFpbHVyZSBjaGVjayBhZnRlciBjYWxsaW5nIGdydWJfbWFsbG9j
KCkgY2FuIGxlYWQgdG8KPiB1bmRlZmluZWQgYmVoYXZpb3IuIElmIHRoZSBhbGxvY2F0aW9uIGZh
aWxzIGFuZCByZXR1cm5zIE5VTEwsIHN1YnNlcXVlbnQKPiBkZXJlZmVyZW5jaW5nIG9yIHdyaXRp
bmcgdG8gdGhlIHBvaW50ZXIgd2lsbCBsaWtlbHkgcmVzdWx0IGluIGEgcnVudGltZQo+IGVycm9y
IHN1Y2ggYXMgYSBzZWdtZW50YXRpb24gZmF1bHQuCj4gCj4gU2lnbmVkLW9mZi1ieTogQXZuaXNo
IENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgoKUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1
cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4KClRoYW5rcywKU3VkaGFrYXIgIAo+IC0t
LQo+IGdydWItY29yZS9wYXJ0bWFwL21zZG9zLmMgfCAzICsrKwo+IDEgZmlsZSBjaGFuZ2VkLCAz
IGluc2VydGlvbnMoKykKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL3BhcnRtYXAvbXNkb3Mu
YyBiL2dydWItY29yZS9wYXJ0bWFwL21zZG9zLmMKPiBpbmRleCBjODViYjc0Li5iZjkyNjE3IDEw
MDY0NAo+IC0tLSBhL2dydWItY29yZS9wYXJ0bWFwL21zZG9zLmMKPiArKysgYi9ncnViLWNvcmUv
cGFydG1hcC9tc2Rvcy5jCj4gQEAgLTM0OCw2ICszNDgsOSBAQCBwY19wYXJ0aXRpb25fbWFwX2Vt
YmVkIChzdHJ1Y3QgZ3J1Yl9kaXNrICpkaXNrLCB1bnNpZ25lZCBpbnQgKm5zZWN0b3JzLAo+ICAg
ICAgICAqIGFyZWEuCj4gICAgICAgICovCj4gICAgICAgZW1iZWRfc2lnbmF0dXJlX2NoZWNrID0g
Z3J1Yl9tYWxsb2MgKEdSVUJfRElTS19TRUNUT1JfU0laRSk7Cj4gKyAgICAgIGlmIChlbWJlZF9z
aWduYXR1cmVfY2hlY2sgPT0gTlVMTCkKPiArICAgICAgICByZXR1cm4gZ3J1Yl9lcnJubzsKPiAr
Cj4gICAgICAgZm9yIChpID0gMDsgaSA8ICpuc2VjdG9yczsgaSsrKQo+IHsKPiAgaWYgKGdydWJf
ZGlza19yZWFkIChkaXNrLCAoKnNlY3RvcnMpW2ldLCAwLCBHUlVCX0RJU0tfU0VDVE9SX1NJWkUs
Cj4gLS0gCj4gMi40Ny4xCj4gCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251
Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
