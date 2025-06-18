Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9036CC71157
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 05:07:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRl0R-0005uN-Dm; Wed, 18 Jun 2025 01:06:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uRl0P-0005u8-5v
 for grub-devel@gnu.org; Wed, 18 Jun 2025 01:06:37 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uRl0M-0003Qd-TT
 for grub-devel@gnu.org; Wed, 18 Jun 2025 01:06:36 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55I4MpTi010036;
 Wed, 18 Jun 2025 05:06:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=jKG6Kd
 HA1e65IB0/F0xUMXZhAtUi+twnoVgaBws2gsk=; b=Hm0ME7RB8NE3Vy2gsZEMiG
 hxb+yQqlT8+bTgl2jRb2tzrDRs523D/MV0Ro3c6SHQuxepKiqHgliVH64cbxyJMs
 334x7Pvoin2ONyG/4npk7x1nt58nBl0VVO0NvpDkMxByYgzqSksO/pglxO9vOkYv
 QlNwpa5/LhntlaUYc6ogWzgdXnt/7VLWuAnOjnA4OJKkLTAY2lJvabe7eLRZcUOD
 ba6osX+ynfgK90feEmbUmzlNrHZS7ZXzxr4RkkLBFwOnJb4n7y0s/Rln4INF7x7Q
 lxQu/C4DS5KFlkHRoB+k3ZDVWDESDDsUPymYolkyK+b+xANVtM74uypLI8n+8hrA
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4790r2441e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Jun 2025 05:06:31 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 55I56VjU004435;
 Wed, 18 Jun 2025 05:06:31 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4790r24419-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Jun 2025 05:06:31 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 55I1C5Tr014115;
 Wed, 18 Jun 2025 05:06:30 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 479p42ewhn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Jun 2025 05:06:30 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 55I56UgK64946664
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Jun 2025 05:06:30 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F06E95805E;
 Wed, 18 Jun 2025 05:06:29 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A153758051;
 Wed, 18 Jun 2025 05:06:29 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Jun 2025 05:06:29 +0000 (GMT)
MIME-Version: 1.0
Date: Wed, 18 Jun 2025 10:36:29 +0530
From: sudhakar <sudhakar@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, rudi@heitbaum.com, phcoder@gmail.com, Andrew
 Hamilton <adhamilt@gmail.com>
Subject: Re: [PATCH v2 1/2] gnulib: Add patch to allow GRUB w/GCC-15 compile
In-Reply-To: <20250618015826.270234-2-adhamilt@gmail.com>
References: <20250618015826.270234-1-adhamilt@gmail.com>
 <20250618015826.270234-2-adhamilt@gmail.com>
Message-ID: <fd48feeaf27da82f554d739697bd7b70@linux.ibm.com>
X-Sender: sudhakar@linux.ibm.com
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: CyZbUS0LVUqVOw6HNj6LNUVL9jI0_QVK
X-Proofpoint-ORIG-GUID: -staw3Uv5tv0x964QaxNuvX0V-3e350y
X-Authority-Analysis: v=2.4 cv=AqTu3P9P c=1 sm=1 tr=0 ts=68524957 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=6IFa9wvqVegA:10 a=mDV3o1hIAAAA:8 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=gubRBOOEG7LnJ0IbFgUA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjE4MDAzOCBTYWx0ZWRfX0xZt4AMcpXPe
 0G+Ck2+awP7sQHon+OZtjJ30GTbbdFduyNBXOGIfZVffJS7+ZhxUZWMwUhjvOj9o06XNL6QR+Bl
 7Kgob+Lxax16ijIbnifaiIanTrgHwIqO2wNWZHltmIcy7k3/ntmxO8by5NsIiSffyEjFN9LhVle
 hWc2PTirqVp4sCdZWaRbTX3+/xXlilh9Jeg0DGdnicE0eEpiUmXgTi7ige3mvxK2d1kxFcndNjD
 yO3MVRGciJKCltqR3xod0ReK3wyr5kyUh/SSTptbudvSbw8lFNI5Xc8N1/iIIIfb8fymUVQqfmD
 qo+jgQDgApt9FhVRAn8iMWkL87KFkasBIRCqUVWKLJLuNxEFLN5RAtzfPGbYMmdqAqZeVtsxK3Q
 dHh6t4UNP/WZPx/r0x0+UzrEnARLAaVVVM3c8yf2zSFwAEG4cnOZ2VoZLPEtEek6td4mIBPN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-18_01,2025-06-13_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015
 lowpriorityscore=0 suspectscore=0 adultscore=0 impostorscore=0
 priorityscore=1501 phishscore=0 mlxlogscore=999 mlxscore=0 spamscore=0
 bulkscore=0 malwarescore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2506180038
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gMjAyNS0wNi0xOCAwNzoyOCwgQW5kcmV3IEhhbWlsdG9uIHdyb3RlOgo+IFB1bGwgaW4gZ251
bGliIGZpeCB0byBhbGxvdyBiYXNlNjQuYyB0byBjb21waWxlIHVzaW5nIEdDQyAxNSBvciBuZXdl
ci4KPiAKPiBQdWxsZWQgZnJvbTogR05VTElCIGNvbW1pdCAyNWRmNmRjNDI1MzQ4MGEzNDNkZGUz
Mzc2Y2U2ZmQ5OWMzMTZhNTMyCj4gCj4gR0NDIDE1IGFkZHMgYSBuZXcgY29tcGlsZXIgd2Fybmlu
ZyAKPiAiLVd1bnRlcm1pbmF0ZWQtc3RyaW5nLWluaXRpYWxpemF0aW9uIgo+IHRoYXQgd2lsbCB0
cmlnZ2VyIHdoYXQgaXMgY29uc2lkZXJlZCBhIGZhbHNlLXBvc2l0aXZlIGluIGJhc2U2NC5jIGFz
IAo+IHRoaXMKPiBhcnJheSBpcyBub3QgdHJlYXRlZCBhcyBhIHN0cmluZyBidXQgYW4gYXJyYXkg
b2YgY2hhcmFjdGVycyBzbyB0aGUgbGFjawo+IG9mIE5VTEwgc3RyaW5nIHRlcm1pbmF0b3IgaXMg
ZXhwZWN0ZWQuCj4gCj4gR0NDIHRlYW0gaGFzIGFkZGVkIGFiaWxpdHkgdG8gZmxhZyBzdWNoIGlu
c3RhbmNlcyBvZiBhcnJheXMgdGhhdCB0aGUKPiBjb21waWxlciBtYXkgdGhpbmsgYXJlIHN0cmlu
Z3MgYXMgIm5vbnN0cmluZyIgYXJyYXlzIHRvIGF2b2lkIHRoaXMKPiB3YXJuaW5nOiBfYXR0cmli
dXRlXygobm9uc3RyaW5nKSkuCj4gCj4gRml4ZXM6IGh0dHBzOi8vc2F2YW5uYWguZ251Lm9yZy9i
dWdzLz82NjQ3MAo+IAo+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRA
Z21haWwuY29tPgoKUmV2aWV3ZWQtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGlu
dXguaWJtLmNvbT4KCj4gLS0tCj4gIGJvb3RzdHJhcC5jb25mICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIHwgIDMgKystCj4gIGdydWItY29yZS9saWIvZ251bGliLXBhdGNo
ZXMvZ2NjLTE1LWNvbXBpbGUtZml4LnBhdGNoIHwgMTEgKysrKysrKysrKysKPiAgMiBmaWxlcyBj
aGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4gIGNyZWF0ZSBtb2RlIDEw
MDY0NCAKPiBncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVzL2djYy0xNS1jb21waWxlLWZpeC5w
YXRjaAo+IAo+IGRpZmYgLS1naXQgYS9ib290c3RyYXAuY29uZiBiL2Jvb3RzdHJhcC5jb25mCj4g
aW5kZXggN2NkMzc1YmE5Li40NjU1YzIxMjggMTAwNjQ0Cj4gLS0tIGEvYm9vdHN0cmFwLmNvbmYK
PiArKysgYi9ib290c3RyYXAuY29uZgo+IEBAIC04Niw3ICs4Niw4IEBAIGJvb3RzdHJhcF9wb3N0
X2ltcG9ydF9ob29rICgpIHsKPiAgICAjIGFkZCBuZXcgcGF0Y2hlcyBoZXJlLgo+ICAgIGZvciBw
YXRjaG5hbWUgaW4gZml4LXdpZHRoIFwKPiAgICAgICAgZml4LXJlZ2NvbXAtcmVzb3VyY2UtbGVh
ayBcCj4gLSAgICAgIGZpeC1yZWdleGVjLXJlc291cmNlLWxlYWs7IGRvCj4gKyAgICAgIGZpeC1y
ZWdleGVjLXJlc291cmNlLWxlYWsgXAo+ICsgICAgICBnY2MtMTUtY29tcGlsZS1maXg7IGRvCj4g
ICAgICBwYXRjaCAtZCBncnViLWNvcmUvbGliL2dudWxpYiAtcDIgXAo+ICAgICAgICAgPCAiZ3J1
Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy8kcGF0Y2huYW1lLnBhdGNoIgo+ICAgIGRvbmUKPiBk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9nbnVsaWItcGF0Y2hlcy9nY2MtMTUtY29tcGlsZS1m
aXgucGF0Y2gKPiBiL2dydWItY29yZS9saWIvZ251bGliLXBhdGNoZXMvZ2NjLTE1LWNvbXBpbGUt
Zml4LnBhdGNoCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAuLjI4NzMz
MmVhMAo+IC0tLSAvZGV2L251bGwKPiArKysgYi9ncnViLWNvcmUvbGliL2dudWxpYi1wYXRjaGVz
L2djYy0xNS1jb21waWxlLWZpeC5wYXRjaAo+IEBAIC0wLDAgKzEsMTEgQEAKPiArLS0tIGEvbGli
L2Jhc2U2NC5jCj4gKysrKyBiL2xpYi9iYXNlNjQuYwo+ICtAQCAtNjEsNyArNjEsNyBAQAo+ICsg
ICByZXR1cm4gY2g7Cj4gKyB9Cj4gKwo+ICstc3RhdGljIGNvbnN0IGNoYXIgYjY0Y1s2NF0gPQo+
ICsrc3RhdGljIGNvbnN0IGNoYXIgYjY0Y1s2NF0gX0dMX0FUVFJJQlVURV9OT05TVFJJTkcgPQo+
ICsgICAiQUJDREVGR0hJSktMTU5PUFFSU1RVVldYWVphYmNkZWZnaGlqa2xtbm9wcXJzdHV2d3h5
ejAxMjM0NTY3ODkrLyI7Cj4gKwo+ICsgLyogQmFzZTY0IGVuY29kZSBJTiBhcnJheSBvZiBzaXpl
IElOTEVOIGludG8gT1VUIGFycmF5LiBPVVQgbmVlZHMKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
