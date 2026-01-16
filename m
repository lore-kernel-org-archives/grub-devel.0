Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A83A1D4A5F6
	for <grub-devel@archiver.kernel.org>; Fri, 16 Jan 2026 03:22:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vgaP6-0003vw-DA; Thu, 15 Jan 2026 22:21:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vgaP2-0003oX-AS
 for grub-devel@gnu.org; Thu, 15 Jan 2026 22:21:37 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1vgaOz-0008SU-V8
 for grub-devel@gnu.org; Thu, 15 Jan 2026 22:21:35 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 60FMmZAM020817
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 03:21:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=xe+WFO
 bUTZpFHnLCvJYtOIUzvs1esKGINtH/6FopJSU=; b=ZVBn6fg7voQ2CTIJrJE9IQ
 1STeaHxoe9LwV4d/osAd11f6VGXqF/boKoOW020Dxqn67Epy/0rREvme9pEa6xqt
 H5qoY3FPsAMC0jm50dfUEJje/bx7bNcuIwoIcpsgPUctbYe3e1OrudmtR7DrjvTH
 naG1tQkOBDqKW7KVhQIF7rdqRdbOVVEPq9zClzMLIzJK+YyI1OKD+FkRHQ6ditdv
 z36I1mYI+S6VnCOFsRsKq9rNkvM7jfK47l04DZNebrfVCFtVP2+69OktWFUAIMQs
 4d816bKc/tdmj3yjgew19sB5RHlwWgFE8lzu10JEc6Zrtw++kzV78QNMC5VzLhAg
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4bq9bn8pm0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 03:21:29 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 60G02KR9025534
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 03:21:28 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4bm23nktws-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 03:21:28 +0000
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com
 [10.20.54.103])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 60G3LQmB17301820
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 03:21:26 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3A4C22004B
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 03:21:26 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D814B20043
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 03:21:25 +0000 (GMT)
Received: from smtpclient.apple (unknown [9.39.19.115])
 by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS
 for <grub-devel@gnu.org>; Fri, 16 Jan 2026 03:21:25 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.300.41.1.7\))
Subject: Re: [PATCH] mmap/mmap: Fix integer overflow in binary search
Date: Fri, 16 Jan 2026 08:51:13 +0530
References: <4cc24526-8cbd-4b32-a68b-63982fc0058c@phinode.net>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4cc24526-8cbd-4b32-a68b-63982fc0058c@phinode.net>
Message-Id: <79A7F858-183C-445E-A5E5-880838EBC25E@linux.ibm.com>
X-Mailer: Apple Mail (2.3864.300.41.1.7)
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=JvH8bc4C c=1 sm=1 tr=0 ts=6969aeb9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=vUbySO9Y5rIA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Ye9q-bpsAAAA:8 a=mDV3o1hIAAAA:8 a=qxumQYpiAAAA:8 a=VnNF1IyMAAAA:8
 a=RdS7Gtq4YuF7gJuGRSwA:9 a=QEXdDO2ut3YA:10 a=u7UG7AnjDAt5ut2D4zby:22
X-Proofpoint-ORIG-GUID: 9sFVBySXBritMl2-akGmXzJkGxDLqQMb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYwMTE2MDAyMiBTYWx0ZWRfX2MvgqVkOizfE
 m3wL6rnfZr+ozgu2QPi9fKV5gBMcrsF4y7AJz0CaFbR2Pp6JKdEkpyszBED02w46bYrvZCX0ZHJ
 RVrzwENTmaq63tsqDe5BNld2U9xs2aTcB8udoYrnSU2fsqHfLOh9Z9Wt7shflqVbPAqXSBOKlZq
 m3SQBjRuXbbSi6zAtII8Yp6JAW5+dMygJxRLrABBb/pUh9XC7tPDshrHpJxNxFy//OBxMA5D7zq
 4RkekHdvgROHCyJL62K64bj3JeYrCoAQqwNeUltiGigUe3/69dkTZYdRxYa8ZDJ0dHFbjNT9qvO
 ieNjZGxJnV489a6vxqhK6CUPC6Xz+q1RUD7rbWQRGehiXPVEEnUacoAT4X3JGdL/hNMY1rtvXlt
 486DrzCZvb1PECNiNyPxgfAOZmpnWcVCePB1oKUNwy0BgqKuRBP5sVa41Vqm/RjXuldlKl+h+26
 R43zV9wsI5/OFGWbcjg==
X-Proofpoint-GUID: 9sFVBySXBritMl2-akGmXzJkGxDLqQMb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2026-01-16_01,2026-01-15_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2512120000 definitions=main-2601160022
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

Cgo+IE9uIDE1IEphbiAyMDI2LCBhdCA1OjUy4oCvQU0sIFdhbmRhIFBoaW5vZGUgPHdhbmRhQHBo
aW5vZGUubmV0PiB3cm90ZToKPiAKPiBUaGUgaW50ZWdlciBvdmVyZmxvdyB0cmlnZ2VyZWQgZm9y
IHNpbXBsZSBtYXNrcyBpbiB0aGUgImJhZHJhbSIKPiBjb21tYW5kLCBzdWNoIGFzICJiYWRyYW0g
MHgwMDAwMDAwMDEyMzQwMDAwLDB4ZmZmZmZmZmZmZmZmZmZmOCIuCj4gVGhpcyByZXN1bHRlZCBp
biBhbiBpbmZpbml0ZSBsb29wLCBsb2NraW5nIHVwIHRoZSBtYWNoaW5lLgo+IAo+IFNpZ25lZC1v
ZmYtYnk6IFdhbmRhIFBoaW5vZGUgPHdhbmRhQHBoaW5vZGUubmV0PgoKClJldmlld2VkLWJ5OiBT
dWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CgpUaGFua3MsClN1ZGhh
a2FyCj4gLS0tCj4gSXQgc2VlbXMgdGhpcyBvbmUgaGFzIGJlZW4ga25vd24gZm9yIGEgd2hpbGU6
IHNlZSBlZy4KPiBodHRwczovL3VuaXguc3RhY2tleGNoYW5nZS5jb20vcXVlc3Rpb25zLzc0NjE2
NC9ncnViLWhhbmdzLWl0c2VsZi13aXRoLTY0Yml0LW1lbXRlc3Q4Ni1iYWRyYW0tcGF0dGVybgo+
IAo+ICBncnViLWNvcmUvbW1hcC9tbWFwLmMgfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQo+IAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvbW1h
cC9tbWFwLmMgYi9ncnViLWNvcmUvbW1hcC9tbWFwLmMKPiBpbmRleCA3YzdkMzkxMWMuLmQzNDhm
M2UwZCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvbW1hcC9tbWFwLmMKPiArKysgYi9ncnViLWNv
cmUvbW1hcC9tbWFwLmMKPiBAQCAtNDA5LDcgKzQwOSw3IEBAIGJhZHJhbV9pdGVyIChncnViX3Vp
bnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3Qgc2l6ZSwKPiAgICAgICAgKi8KPiAgICAgICAgd2hp
bGUgKGhpZ2ggLSBsb3cgPiAxKQo+ICAgICAgICAgewo+IC0gICAgICAgICBjdXIgPSAobG93ICsg
aGlnaCkgLyAyOwo+ICsgICAgICAgICBjdXIgPSBsb3cgKyAoaGlnaCAtIGxvdykgLyAyOwo+ICAg
ICAgICAgICBpZiAoZmlsbF9tYXNrIChlbnRyeSwgY3VyKSA+PSBhZGRyKQo+ICAgICAgICAgICAg
IGhpZ2ggPSBjdXI7Cj4gICAgICAgICAgIGVsc2UKPiAtLSAKPiAyLjUyLjAKPiAKPiBfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFp
bGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3JnCj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
