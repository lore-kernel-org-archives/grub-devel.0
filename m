Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8640ACCFA02
	for <grub-devel@archiver.kernel.org>; Sun,  2 Nov 2025 15:01:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vFZZa-0004fW-7a; Sun, 02 Nov 2025 10:00:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZZV-0004cs-Ln
 for grub-devel@gnu.org; Sun, 02 Nov 2025 10:00:47 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vFZZT-0007yC-DW
 for grub-devel@gnu.org; Sun, 02 Nov 2025 10:00:45 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5A2AFhk5020151;
 Sun, 2 Nov 2025 15:00:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=UOjbx6
 hCcZIfhtB7bRfaR0tLP/xRdsYzJIMpJbd34Cg=; b=i5wLvSf1e3qEc3XVmnwgPj
 ABOoytMYxTFLrCror4e6AGYLtsMcuUOfVZKN9CtztSASmnnMrDl3pNAi/pWuYzn6
 eSo+fdUw13g29Tc37wADZ6wTuvrvxi64ksysxPEJp+nD6vqwsmoHVkoyU29o5mNU
 t9QvBEAKk97fDVnkO7NU5cXlLUo8wUo8Wpv8hrXZV9KuSC1URFmdcUnL2qtb2q4W
 bcN03JreWCcni8ErOoS3FhEbKYRA5gVEFjLQbuUug5ZdaXBtRUPAlKzizf3YB0oG
 PzPZfbu+qXrbUs/fCFtEI9wakrYNrJTSxROqaFLR1p8EcU1CthymVvkaL2bxlN/A
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4a59q8kmbt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 15:00:40 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5A28XaLc009822;
 Sun, 2 Nov 2025 15:00:39 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4a5x1k1qpd-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Sun, 02 Nov 2025 15:00:39 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5A2F0ZvK51446100
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Sun, 2 Nov 2025 15:00:35 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 04B832004D;
 Sun,  2 Nov 2025 15:00:35 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 57C8F20040;
 Sun,  2 Nov 2025 15:00:34 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.31.69])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Sun,  2 Nov 2025 15:00:34 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.100.1.1.5\))
Subject: Re: [PATCH 4/4] Adding a grub_malloc failure check in legacy_parse.c
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251028163202.63905-5-avnish@linux.ibm.com>
Date: Sun, 2 Nov 2025 20:30:22 +0530
Cc: daniel.kiper@oracle.com, Avnish Chouhan <avnish@linux.ibm.com>
Message-Id: <698EF5E8-D25F-41B2-87F0-DF4C4D69653B@linux.ibm.com>
References: <20251028163202.63905-1-avnish@linux.ibm.com>
 <20251028163202.63905-5-avnish@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.100.1.1.5)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=StmdKfO0 c=1 sm=1 tr=0 ts=69077218 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=VnNF1IyMAAAA:8 a=9yYhPW_kftiLtjSqpYwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: -G5lwmSonAC5CzcAmiSzxtvgLBHtCN1u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTAxMDAxOCBTYWx0ZWRfX2jm6qtZ+H7e5
 Ma9emx6LOdT1dMWJdlCwGJ0tKtpAOj7gvmwIEWltEONO8ycHv2tY8KqQlCsD2XC5TrcdCjCrJAA
 gVDLFWxcZOtKSmKWl1sEdajrmlnv7KlT5KCxgLemiuVM+k0//9IfKAyDJpQKQ17lIK4VGFueeQh
 qspb6X5TLo667IOCld2PLNHH0Zx5wFlzTNheZhPdJbo4U1oCBLW0myBST9bdRyZ0+hJXTUJi42d
 MFmG0BN4oZJSbVVIrCHd9ioUjIs729VkLPnYFL0NqkFum1+ydXU7XCBFz83zw2ETBVIeRRfZJbT
 dAj2e8G++shHAol7KLXBmHVbtvehNAkewMWgZWo4pOEty9GQU2mv5MM+3xkJJD0IUJhT6Cf0MXp
 BmgLjdSS00Z82C7rDCP5wobJx8ii2g==
X-Proofpoint-GUID: -G5lwmSonAC5CzcAmiSzxtvgLBHtCN1u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-02_02,2025-10-29_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 adultscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511010018
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

Cgo+IE9uIDI4IE9jdCAyMDI1LCBhdCAxMDowMuKAr1BNLCBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNo
QGxpbnV4LmlibS5jb20+IHdyb3RlOgo+IAo+IEFkZGluZyBhIGZhaWx1cmUgY2hlY2sgYWZ0ZXIg
Y2FsbGluZyBncnViX21hbGxvYygpIGFzIGl0IGNhbiBsZWFkIHRvCj4gdW5kZWZpbmVkIGJlaGF2
aW9yLiBJZiB0aGUgYWxsb2NhdGlvbiBmYWlscyBhbmQgcmV0dXJucyBOVUxMLCBzdWJzZXF1ZW50
Cj4gZGVyZWZlcmVuY2luZyBvciB3cml0aW5nIHRvIHRoZSBwb2ludGVyIHdpbGwgbGlrZWx5IHJl
c3VsdCBpbiBhIHJ1bnRpbWUKPiBlcnJvciBzdWNoIGFzIGEgc2VnbWVudGF0aW9uIGZhdWx0Lgo+
IAo+IFNpZ25lZC1vZmYtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4K
ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+
CgpUaGFua3MsClN1ZGhha2FyICAKPiAtLS0KPiBncnViLWNvcmUvbGliL2xlZ2FjeV9wYXJzZS5j
IHwgMyArKysKPiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspCj4gCj4gZGlmZiAtLWdp
dCBhL2dydWItY29yZS9saWIvbGVnYWN5X3BhcnNlLmMgYi9ncnViLWNvcmUvbGliL2xlZ2FjeV9w
YXJzZS5jCj4gaW5kZXggZmEwMTMxYS4uODk5NTMwOSAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUv
bGliL2xlZ2FjeV9wYXJzZS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9sZWdhY3lfcGFyc2UuYwo+
IEBAIC01MDgsNiArNTA4LDkgQEAgZ3J1Yl9sZWdhY3lfcGFyc2UgKGNvbnN0IGNoYXIgKmJ1Ziwg
Y2hhciAqKmVudHJ5bmFtZSwgY2hhciAqKnN1ZmZpeCkKPiAgICAgICBjaGFyICpyZXQ7Cj4gICAg
ICAgaW50IGxlbiA9IGdydWJfc3RybGVuIChidWYpOwo+ICAgICAgIHJldCA9IGdydWJfbWFsbG9j
IChsZW4gKyAyKTsKPiArICAgICAgaWYgKHJldCA9PSBOVUxMKQo+ICsgICAgICAgIHJldHVybiBO
VUxMOwo+ICsKPiAgICAgICBncnViX21lbWNweSAocmV0LCBidWYsIGxlbik7Cj4gICAgICAgaWYg
KGxlbiAmJiByZXRbbGVuIC0gMV0gPT0gJ1xuJykKPiByZXRbbGVuXSA9IDA7Cj4gLS0gCj4gMi40
Ny4xCj4gCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
