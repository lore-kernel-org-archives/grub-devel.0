Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6F1E5CF3195
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 11:05:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLfzA-0000Tc-TO; Wed, 19 Nov 2025 06:04:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLfz1-0000Qb-N8
 for grub-devel@gnu.org; Wed, 19 Nov 2025 06:04:21 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vLfyz-0002JD-Om
 for grub-devel@gnu.org; Wed, 19 Nov 2025 06:04:19 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJ7Hqs9005925;
 Wed, 19 Nov 2025 11:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=5m4+Y/
 LWkzn9wAZtd5JWSGWSv5rZ3hR9RejAqYx/Iy4=; b=o1lr23kf901EQtpoaElbXv
 jotIFKvJdOb15Vnz3b1AXCrsTT44CkKa3OjGunhThUc/rOdj50MOmO8BbQlRZeS8
 gmKHSZ6KAq6sNBMX4dsEZHDPxXAINH2SL38lMDx6qKXC6zwpYAYXlFQKni11qaeh
 VFtTG4ZpwxMzO3dgUressoSozWCtnQ2zgZLj4Rc0FSLdwXVcMaHp6queed7M46ys
 YgxFp1FGdWYaeDMusD9QI4JZ6tygbS1m8s3MUwwClwrYxlgctXo1/y54kjeIADR+
 f4375TKUSVULseX6jrzG+k44tQyDteDrDtWLkVO9mtgBC3LeLdAL+KJUuBgXOnsA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejmsq988-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 11:04:15 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.1.12/8.18.0.8) with ESMTP id 5AJAULxG014525;
 Wed, 19 Nov 2025 11:04:15 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4aejmsq986-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 11:04:15 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 5AJB3iiT030837;
 Wed, 19 Nov 2025 11:04:14 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4af47y0a5s-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 19 Nov 2025 11:04:14 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 5AJB4Ct344368184
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 11:04:12 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 87F492004B;
 Wed, 19 Nov 2025 11:04:12 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6621920043;
 Wed, 19 Nov 2025 11:04:11 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.26.40])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Wed, 19 Nov 2025 11:04:11 +0000 (GMT)
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.200.81.1.6\))
Subject: Re: [PATCH] lib/relocator: Fix dereference after NULL check
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
In-Reply-To: <20251119063732.467175-1-alec.r.brown@oracle.com>
Date: Wed, 19 Nov 2025 16:33:59 +0530
Cc: Alec Brown <alec.r.brown@oracle.com>, daniel.kiper@oracle.com,
 lidong.chen@oracle.com, ross.philipson@oracle.com, phcoder@gmail.com
Message-Id: <4C9CF7C7-543D-45C0-9D77-EE0A4BCE6683@linux.ibm.com>
References: <20251119063732.467175-1-alec.r.brown@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3864.200.81.1.6)
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Bp3KPS9iUKuofbjBTsgYK6Y_B1AUu9WY
X-Authority-Analysis: v=2.4 cv=Rv3I7SmK c=1 sm=1 tr=0 ts=691da42f cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8 a=VnNF1IyMAAAA:8
 a=0GdBCyrhyD04rentdpsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: zG4KXsXnLIfG-lRpLcZ5Fi_xCXtZ93MD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMiBTYWx0ZWRfXwGtPMTcq+M4a
 kBTay1IXaybwkN+LYaSkBkA5QbvobS/tD/jdUdtwu0lPY3KnGgd2HZhAPU89iFw25nPL7wxWnqV
 XzBf8KGMdikkuWOX2WcWHlyCosMJNAAk8qvoIxY+P2aO5HFKSJt+3fUiqSbaFazMk0dvc4S9GNO
 iDLAoBSafGExmyYmdZtDHsqPyy9vObbE5tOYfI8QluMlwGFsXlXa5VVDghuYe9p2JOBJ+m8wLPX
 nFdOGFbdMIAuhtzETlewA8fIYaWqtrJPwfmlvpSv2AOwMH93GAL7kk56E1DTff1REK6965lKE/7
 7c2YPRFy0Ayx8M2TcuFMJFVWMgyLsOegzSlC+ZmLwjSDCOSqDhkOMGuEA2GT691U/rTMhBWkQCX
 mnPSUYSoD55+FntqmczmKxMVQsACuw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_03,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 clxscore=1015 phishscore=0 priorityscore=1501
 spamscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2510240000 definitions=main-2511150032
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

Cgo+IE9uIDE5IE5vdiAyMDI1LCBhdCAxMjowN+KAr1BNLCBBbGVjIEJyb3duIHZpYSBHcnViLWRl
dmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyb3RlOgo+IAo+IEluIHRoZSBmdW5jdGlvbiBmcmVl
X3N1YmNodW5rKCksIGFmdGVyIGNoZWNraW5nIHRoYXQgc3ViY2h1LT5wb3N0IGlzbid0IE5VTEws
Cj4gZ3J1Yl9tZW1zZXQoKSBpcyBjYWxsZWQgb24gc3ViY2h1LT5wcmUtPmZyZWVieXRlcyBidXQg
aXQgc2hvdWxkIGJlIGNhbGxlZCBvbgo+IHN1YmNodS0+cG9zdC0+ZnJlZWJ5dGVzLiBJZiBzdWJj
aHUtPnByZSBpcyBOVUxMIGJ1dCBzdWJjaHUtPnBvc3QgaXNuJ3QgTlVMTCwKPiB0aGVuIHRoaXMg
Y291bGQgbGVhZCB0byBhIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5jZS4KPiAKPiBGaXhlczogQ0lE
IDQ3Mzg4Mgo+IAo+IFNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJA
Z21haWwuY29tPgo+IFNpZ25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFj
bGUuY29tPgoKClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4
LmlibS5jb20+CgpUaGFua3MsClN1ZGhha2FyCj4gLS0tCj4gZ3J1Yi1jb3JlL2xpYi9yZWxvY2F0
b3IuYyB8IDYgKysrLS0tCj4gMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxl
dGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9yZWxvY2F0b3IuYyBiL2dy
dWItY29yZS9saWIvcmVsb2NhdG9yLmMKPiBpbmRleCAxZTFlMDk3MDQuLjM3ZGEwYzZkYiAxMDA2
NDQKPiAtLS0gYS9ncnViLWNvcmUvbGliL3JlbG9jYXRvci5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xp
Yi9yZWxvY2F0b3IuYwo+IEBAIC0zOTgsOSArMzk4LDkgQEAgZnJlZV9zdWJjaHVuayAoY29uc3Qg
c3RydWN0IGdydWJfcmVsb2NhdG9yX3N1YmNodW5rICpzdWJjaHUpCj4gaWYgKHN1YmNodS0+cG9z
dCkKPiAgewo+ICAgIGludCBvZmYgPSBzdWJjaHUtPnN0YXJ0ICsgc3ViY2h1LT5zaXplIC0gZmVu
ZDsKPiAtICAgIGdydWJfbWVtc2V0IChzdWJjaHUtPnByZS0+ZnJlZWJ5dGVzLAo+IC0gMHhmZiwg
c2l6ZW9mIChzdWJjaHUtPnByZS0+ZnJlZWJ5dGVzKSAtIG9mZiAvIDgpOwo+IC0gICAgc3ViY2h1
LT5wcmUtPmZyZWVieXRlc1tvZmYgLyA4XSB8PSAoKDEgPDwgKDggLSAob2ZmICUgOCkpKSAtIDEp
Owo+ICsgICAgZ3J1Yl9tZW1zZXQgKHN1YmNodS0+cG9zdC0+ZnJlZWJ5dGVzLAo+ICsgMHhmZiwg
c2l6ZW9mIChzdWJjaHUtPnBvc3QtPmZyZWVieXRlcykgLSBvZmYgLyA4IC0gMSk7Cj4gKyAgICBz
dWJjaHUtPnBvc3QtPmZyZWVieXRlc1tzaXplb2YgKHN1YmNodS0+cG9zdC0+ZnJlZWJ5dGVzKSAt
IG9mZiAvIDggLSAxXSB8PSAoKDEgPDwgKDggLSAob2ZmICUgOCkpKSAtIDEpOwo+ICAgIGNoZWNr
X2xlZnRvdmVyIChzdWJjaHUtPnBvc3QpOwo+ICB9Cj4gI2VuZGlmCj4gLS0gCj4gMi4yNy4wCj4g
Cj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KPiBH
cnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
