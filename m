Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0C634C072A2
	for <grub-devel@archiver.kernel.org>; Wed, 15 Nov 2023 18:16:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r3KQS-0007BJ-VP; Wed, 15 Nov 2023 13:15:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3KQG-00079q-Ml
 for grub-devel@gnu.org; Wed, 15 Nov 2023 13:15:34 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r3KQE-0004W7-2Q
 for grub-devel@gnu.org; Wed, 15 Nov 2023 13:15:31 -0500
Received: from pps.filterd (m0353724.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFHrx2K016158; Wed, 15 Nov 2023 18:15:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=0yMi81Bc/hNxHRcpg/nPOcudzxh8JsrbI31hrMhVmSw=;
 b=Ok9p/kUsuVK/zRbekCOEWXuU9CWAyOIeKmVmpV6fLsS1+8TGHbYH0aYpMDHNP+CuWmBq
 3eubT/B1C6EtOrkpj/c5Vu73aC5QB4POV/HMc9ugw8tnk6i/BPPhLSS8w35IOna2Ge+V
 mleOUYgBo8I0JwDu6VOlFkWnqMvTrA3QJWp4twJDWrjjABKEg7Ok3Y9LsJnckEbEUTxD
 Cr6aLZX75H0QM7GeJAl3wV37TbeYcMT2SFyE3QRUZYUQ5vd2n+ojit2a/OYU6Xh6Y9E+
 fHTbYm3WYlGV+ppHUjE1sQWzj656iZdBSC75D3pjBCtg9Os+FOWoXN0Tz91VJyT5KtNy CA== 
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ud25f1w44-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 18:15:23 +0000
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AFICW6n016754; Wed, 15 Nov 2023 18:15:22 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3uakxt1m6p-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 15 Nov 2023 18:15:22 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AFIFKPW23069230
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 15 Nov 2023 18:15:21 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DED3E5805C;
 Wed, 15 Nov 2023 18:15:20 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5A1C758051;
 Wed, 15 Nov 2023 18:15:20 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 15 Nov 2023 18:15:20 +0000 (GMT)
Message-ID: <39eeb8a5-9d56-48f0-97d9-69dea3692368@linux.ibm.com>
Date: Wed, 15 Nov 2023 13:15:19 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/10] ppc64: Restrict memory allocations for kernel
 and initrd
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com
References: <20231115155941.638232-1-stefanb@linux.ibm.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20231115155941.638232-1-stefanb@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: A9xQUpWjhCNptQ0x8yYHHE0nTR0IY_dK
X-Proofpoint-GUID: A9xQUpWjhCNptQ0x8yYHHE0nTR0IY_dK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-15_17,2023-11-15_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 bulkscore=0
 impostorscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 priorityscore=1501 adultscore=0 mlxlogscore=999 malwarescore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311150142
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

RGFuaWVsLAoKICBwbGVhc2UgZG8gbm90IG1lcmdlIHRoaXMgc2VyaWVzIHlldC4KClJlZ2FyZHMs
CiAgICBTdGVmYW4KCk9uIDExLzE1LzIzIDEwOjU5LCBTdGVmYW4gQmVyZ2VyIHdyb3RlOgo+IFRo
aXMgc2VyaWVzIG9mIHBhdGNoZXMgY29udmVydHMgdGhlIFBvd2VyUEMgaWVlZTEyNzUgbWVtb3J5
IGFsbG9jYXRvcgo+IGZvciBrZXJuZWwgYW5kIGluaXRyZCB0byB1c2UgdGhlIChQb3dlclBDKSBy
ZWdpb25zX2NsYWltIG1lbW9yeSBhbGxvY2F0b3IKPiB0aGF0IHRha2VzIGludG8gYWNjb3VudCBt
ZW1vcnkgcmVnaW9ucyB0aGF0IGFyZSBub3QgYWxsb3dlZCB0byBiZSB1c2VkLAo+IHN1Y2ggYXMg
dGhlIGdhcCBiZXR3ZWVuIDY0ME1CIGFuZCA3NjhNQiBhcyB3ZWxsIGFzIG1lbW9yeSByZWdpb25z
IGJleW9uZAo+IGFuIGFkZHJlc3MgaW4gY2FzZSBhbiBmYWR1bXAgaXMgcHJlc2VudC4gT3RoZXJ3
aXNlIHRob3NlIHR3byBjb3VsZCBiZQo+IGxvYWRlZCBpbnRvIHJlc3RyaWN0ZWQgbWVtb3J5IHJl
Z2lvbnMgYW5kIGVpdGhlciBjYXVzZSBhIGNyYXNoIG9yCj4gY29ycnVwdGlvbiBvZiB0aGUgZmFk
dW1wLgo+IAo+IEkgYWRqdXN0ZWQgdGhlIGtlcm5lbCBhbmQgaW5pdHJkIGxvYWQgaW4gbG9hZGVy
L3Bvd2VycGMvaWVlZTEyNzUgdG8gdXNlIHRoZQo+IG5ldyBtZW1vcnkgYWxsb2NhdG9yIG9ubHkg
b24gUG93ZXJWTSBhbmQgUG93ZXJLVk0gc2luY2UgdGhpcyBjb2RlIGlzIHNoYXJlZAo+IHdpdGgg
b3RoZXIgcGxhdGZvcm1zLCBzdWNoIGFzIG9sZCBQb3dlck1BQ3MuCj4gCj4gUmVnYXJkcywKPiAg
ICAgU3RlZmFuCj4gCj4gdjU6Cj4gICAgLSBSZXBsYWNlZCBncnViIHdpdGggR1JVQiBpbiBjb21t
aXQgbWVzc2FnZXMKPiAgICAtIEZpeGVkIGNvcHlyaWdodCBob2xkZXJzIGluIGFsbG9jLmgKPiAK
PiB2NDoKPiAgICAtIEZpeGVkIHR5cG9zIGluIGNvbW1pdCBtZXNzYWdlcyBmb3VuZCBieSBIYXJp
Cj4gICAgLSBFeHBvcnRpbmcgZ3J1Yl9yZWdpb25zX2NsYWltKCkgYXMgc3VnZ2VzdGVkIGJ5IEhh
cmkKPiAKPiB2MzoKPiAgICAtIEFkZHJlc3NlZCBpc3N1ZXMgcmFpc2VkIGJ5IERhbmllbCBhbmQg
YWRkZWQgaGlzIFItQiB0YWdzCj4gICAgLSBBZGRlZCBvbmUgY29tbWVudCBmaXggcGF0Y2ggYW5k
IG9uZSBmb3IgZGVidWdnaW5nIG91dHB1dAo+ICAgIC0gUmVtb3ZlZCBsZW4gcmV0dXJuIHBhcmFt
ZXRlciBmcm9tIHJlcXVlc3Qgc3RydWN0IHNpbmNlIHVudXNlZAo+IAo+IAo+IFN0ZWZhbiBCZXJn
ZXIgKDEwKToKPiAgICBrZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBJbnRyb2R1Y2UgYSByZXF1
ZXN0IGZvciByZWdpb25zX2NsYWltCj4gICAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogRGVj
aWRlIGJ5IHJlcXVlc3Qgd2hldGhlciB0byBpbml0aWFsaXplCj4gICAgICByZWdpb24KPiAgICBr
ZXJuL2llZWUxMjc1L2luaXQ6IHBwYzY0OiBSZXR1cm4gYWxsb2NhdGVkIGFkZHJlc3MgdXNpbmcg
Y29udGV4dAo+ICAgIGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IEFkZCBzdXBwb3J0IGZvciBh
bGlnbm1lbnQgcmVxdWlyZW1lbnRzCj4gICAga2Vybi9pZWVlMTI3NS9pbml0OiBwcGM2NDogUmVu
YW1lIHJlZ2lvbnNfY2xhaW0gdG8gZ3J1Yl9yZWdpb25zX2NsYWltCj4gICAga2Vybi9pZWVlMTI3
NS9jbWFpbjogcHBjNjQ6IEludHJvZHVjZSBmbGFncyB0byBpZGVudGlmeSBLVk0gYW5kIFBvd2Vy
Cj4gICAgICBWTQo+ICAgIGxvYWRlci9wb3dlcnBjL2llZWUxMjc1OiBVc2UgbmV3IGFsbG9jYXRp
b24gZnVuY3Rpb24gZm9yIGtlcm5lbCBhbmQKPiAgICAgIGluaXRyZAo+ICAgIGtlcm4vaWVlZTEy
NzUvaWVlZTEyNzU6IGRlYnVnOiBEaXNwbGF5IHN1Y2Nlc3NmdWwgbWVtb3J5IGNsYWltcwo+ICAg
IGtlcm4vaWVlZTEyNzUvaW5pdDogcHBjNjQ6IEZpeCBhIGNvbW1lbnQKPiAgICBrZXJuL2llZWUx
Mjc1L2luaXQ6IHBwYzY0OiBEaXNwbGF5IHVwcGVyX21lbV9saW1pdCBmb3IgZGVidWdnaW5nCj4g
Cj4gICBncnViLWNvcmUvTWFrZWZpbGUuYW0gICAgICAgICAgICAgICAgICAgICB8ICAxICsKPiAg
IGdydWItY29yZS9rZXJuL2llZWUxMjc1L2NtYWluLmMgICAgICAgICAgIHwgIDYgKy0KPiAgIGdy
dWItY29yZS9rZXJuL2llZWUxMjc1L2llZWUxMjc1LmMgICAgICAgIHwgIDIgKwo+ICAgZ3J1Yi1j
b3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jICAgICAgICAgICAgfCA3MyArKysrKysrKysrKysrKysr
KystLS0tLQo+ICAgZ3J1Yi1jb3JlL2xvYWRlci9wb3dlcnBjL2llZWUxMjc1L2xpbnV4LmMgfCA1
MCArKysrKysrKysrKysrLS0tCj4gICBpbmNsdWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaCAg
ICAgICAgICB8ICA0ICsrCj4gICBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5o
ICAgICB8IDM5ICsrKysrKysrKysrKwo+ICAgNyBmaWxlcyBjaGFuZ2VkLCAxNTIgaW5zZXJ0aW9u
cygrKSwgMjMgZGVsZXRpb25zKC0pCj4gICBjcmVhdGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ncnVi
L3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaAo+IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
