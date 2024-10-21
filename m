Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7DCEAD17143
	for <grub-devel@archiver.kernel.org>; Mon, 21 Oct 2024 23:11:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t31YQ-0001qP-0l; Mon, 21 Oct 2024 19:11:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1t31YO-0001pQ-Kd
 for grub-devel@gnu.org; Mon, 21 Oct 2024 19:11:12 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1t31YL-0007VQ-RN
 for grub-devel@gnu.org; Mon, 21 Oct 2024 19:11:12 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49LEY0Bx026067;
 Mon, 21 Oct 2024 23:11:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=LQa6/z
 oMi10MHyPl0VQeTOYpAeu2CvHHXSPEwLf1EKI=; b=p5oICNsGOk2IPTYNoLBMpT
 BUtVA4e9hXEWBHU0sDrmhkmVYu2TsaWAynrUlmfHs08G7mnvKpXfCKGNaL/65ZfE
 wtYoVpb/jnuY5BxGrnVGWNIdKeFmUS0derFz72ukef8JpiZeAIxN0siBtXtOKFyZ
 cLP/c/8JlfCEz3+TEtA0rI8YFf2ZrYW259RX88v0yyrmoJaxFv2jO/ml2wJ0Q1Ny
 snjoZFIlza1BzbaO3UM466j5DsGtbabBA1iiR+FvVeDrDqC6ZdXO/802NDxFph8o
 IrVy++l+3PFiq3YJX6+NgGpUedkvbKqek+QG1Z3cdSXlK125cQIH6jE/0y9uF7Dw
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42c5eub7nb-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Oct 2024 23:11:04 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 49LNB3cb007968;
 Mon, 21 Oct 2024 23:11:03 GMT
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42c5eub7n7-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Oct 2024 23:11:03 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 49LJ3qH2009312;
 Mon, 21 Oct 2024 23:11:02 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 42cr3mrn19-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Oct 2024 23:11:02 +0000
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 49LNB2UN35324542
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Oct 2024 23:11:02 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2863958058;
 Mon, 21 Oct 2024 23:11:02 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4B03C58057;
 Mon, 21 Oct 2024 23:11:01 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Oct 2024 23:11:01 +0000 (GMT)
Message-ID: <0067dcfa-2084-452f-994c-d1371cfe0694@linux.ibm.com>
Date: Mon, 21 Oct 2024 19:11:00 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v20 25/33] util/grub-protect: Add new tool
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20241021080712.14138-1-glin@suse.com>
 <20241021080712.14138-26-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241021080712.14138-26-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: U7wmiuLsl3pWc_-3T0vKP1z6aNgaOuFH
X-Proofpoint-ORIG-GUID: nLxuYkIIcY1knMLIz7FI5F3GqLShmJKE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 adultscore=0 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0
 mlxlogscore=999 mlxscore=0 bulkscore=0 priorityscore=1501 malwarescore=0
 clxscore=1011 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2410210164
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

CgpPbiAxMC8yMS8yNCA0OjA3IEFNLCBHYXJ5IExpbiB3cm90ZToKPiBGcm9tOiBIZXJuYW4gR2F0
dGEgPGhlZ2F0dGFAbGludXgubWljcm9zb2Z0LmNvbT4KPiAKPiBUbyB1dGlsaXplIHRoZSBrZXkg
cHJvdGVjdG9ycyBmcmFtZXdvcmssIHRoZXJlIG11c3QgYmUgYSB3YXkgdG8gcHJvdGVjdAo+IGZ1
bGwtZGlzayBlbmNyeXB0aW9uIGtleXMgaW4gdGhlIGZpcnN0IHBsYWNlLiBUaGUgZ3J1Yi1wcm90
ZWN0IHRvb2wKPiBpbmNsdWRlcyBzdXBwb3J0IGZvciB0aGUgVFBNMiBrZXkgcHJvdGVjdG9yIGJ1
dCBvdGhlciBwcm90ZWN0b3JzIHRoYXQKPiByZXF1aXJlIHNldHVwIGFoZWFkIG9mIHRpbWUgY2Fu
IGJlIHN1cHBvcnRlZCBpbiB0aGUgZnV0dXJlLgo+IAo+IEZvciB0aGUgVFBNMiBrZXkgcHJvdGVj
dG9yLCB0aGUgaW50ZW5kZWQgZmxvdyBpcyBmb3IgYSB1c2VyIHRvIGhhdmUgYQo+IExVS1MgMSBv
ciBMVUtTIDItcHJvdGVjdGVkIGZ1bGx5LWVuY3J5cHRlZCBkaXNrLiBUaGUgdXNlciB0aGVuIGNy
ZWF0ZXMgYQo+IG5ldyBMVUtTIGtleSBmaWxlLCBzYXkgYnkgcmVhZGluZyAvZGV2L3VyYW5kb20g
aW50byBhIGZpbGUsIGFuZCBjcmVhdGVzCj4gYSBuZXcgTFVLUyBrZXkgc2xvdCBmb3IgdGhpcyBr
ZXkuIFRoZW4sIHRoZSB1c2VyIGludm9rZXMgdGhlIGdydWItcHJvdGVjdAo+IHRvb2wgdG8gc2Vh
bCB0aGlzIGtleSBmaWxlIHRvIGEgc2V0IG9mIFBDUnMgdXNpbmcgdGhlIHN5c3RlbSdzIFRQTSAy
LjAuCj4gVGhlIHJlc3VsdGluZyBzZWFsZWQga2V5IGZpbGUgaXMgc3RvcmVkIGluIGFuIHVuZW5j
cnlwdGVkIHBhcnRpdGlvbiBzdWNoCj4gYXMgdGhlIEVGSSBTeXN0ZW0gUGFydGl0aW9uIChFU1Ap
IHNvIHRoYXQgR1JVQiBtYXkgcmVhZCBpdC4gVGhlIHVzZXIgYWxzbwo+IGhhcyB0byBlbnN1cmUg
dGhlIGNyeXB0b21vdW50IGNvbW1hbmQgaXMgaW5jbHVkZWQgaW4gR1JVQidzIGJvb3Qgc2NyaXB0
Cj4gYW5kIHRoYXQgaXQgY2FycmllcyB0aGUgcmVxdWlzaXRlIGtleSBwcm90ZWN0b3IgKC1QKSBw
YXJhbWV0ZXIuCj4gCj4gU2FtcGxlIHVzYWdlOgo+IAo+ICQgZGQgaWY9L2Rldi91cmFuZG9tIG9m
PWx1a3Mta2V5IGJzPTEgY291bnQ9MzIKPiAkIHN1ZG8gY3J5cHRzZXR1cCBsdWtzQWRkS2V5IC9k
ZXYvc2RiMSBsdWtzLWtleSAtLXBia2RmPXBia2RmMiAtLWhhc2g9c2hhNTEyCj4gCj4gVG8gc2Vh
bCB0aGUga2V5IHdpdGggVFBNIDIuMCBLZXkgRmlsZSAocmVjb21tZW5kZWQpOgo+IAo+ICQgc3Vk
byBncnViLXByb3RlY3QgLS1hY3Rpb249YWRkIFwKPiAgICAgICAgICAgICAgICAgICAgICAtLXBy
b3RlY3Rvcj10cG0yIFwKPiAgICAgICAgICAgICAgICAgICAgICAtLXRwbTItcGNycz0wLDIsNCw3
LDkgXAo+ICAgICAgICAgICAgICAgICAgICAgIC0tdHBtMmtleSBcCj4gICAgICAgICAgICAgICAg
ICAgICAgLS10cG0yLWtleWZpbGU9bHVrcy1rZXkgXAo+ICAgICAgICAgICAgICAgICAgICAgIC0t
dHBtMi1vdXRmaWxlPS9ib290L2VmaS9lZmkvZ3J1Yi9zZWFsZWQudHBtCj4gCj4gT3IsIHRvIHNl
YWwgdGhlIGtleSB3aXRoIHRoZSByYXcgc2VhbGVkIGtleToKPiAKPiAkIHN1ZG8gZ3J1Yi1wcm90
ZWN0IC0tYWN0aW9uPWFkZCBcCj4gICAgICAgICAgICAgICAgICAgICAgLS1wcm90ZWN0b3I9dHBt
MiBcCj4gICAgICAgICAgICAgICAgICAgICAgLS10cG0yLXBjcnM9MCwyLDQsNyw5IFwKPiAgICAg
ICAgICAgICAgICAgICAgICAtLXRwbTIta2V5ZmlsZT1sdWtzLWtleSBcCj4gICAgICAgICAgICAg
ICAgICAgICAgLS10cG0yLW91dGZpbGU9L2Jvb3QvZWZpL2VmaS9ncnViL3NlYWxlZC5rZXkKPiAK
Cj4gK3N0YXRpYyBncnViX2Vycl90Cj4gK3Byb3RlY3RfcmVhZF9maWxlIChjb25zdCBjaGFyICpm
aWxlcGF0aCwgdm9pZCAqKmJ1ZmZlciwgc2l6ZV90ICpidWZmZXJfc2l6ZSkKPiArewo+ICsgIGdy
dWJfZXJyX3QgZXJyOwo+ICsgIEZJTEUgKmY7Cj4gKyAgbG9uZyBsZW47Cj4gKyAgdm9pZCAqYnVm
Owo+ICsKPiArICBmID0gZm9wZW4gKGZpbGVwYXRoLCAicmIiKTsKPiArICBpZiAoZiA9PSBOVUxM
KQoKQW4gZXJyb3IgbWVzc2FnZSBzaG91bGQgYmUgZWl0aGVyIHByaW50ZWQgaGVyZSBvciB0aGUg
Y2FsbGVyIHNob3VsZCAKcHJpbnQgb3V0IGFuIGVycm9yLiBPdGhlcndpc2Ugbm8gZXJyb3IgbWVz
c2FnZSBhcHBlYXJzIGF0IGFsbC4KCj4gKyAgICByZXR1cm4gR1JVQl9FUlJfRklMRV9OT1RfRk9V
TkQ7Cj4gKwo+ICsgIGlmIChmc2VlayAoZiwgMCwgU0VFS19FTkQpKQo+ICsgICAgewo+ICsgICAg
ICAgZXJyID0gR1JVQl9FUlJfRklMRV9SRUFEX0VSUk9SOwo+ICsgICAgICAgZ290byBleGl0MTsK
PiArICAgIH0KPiArCj4gKyAgbGVuID0gZnRlbGwgKGYpOwo+ICsgIGlmIChsZW4gPD0gMCkKPiAr
ICAgIHsKPiArICAgICAgIGVyciA9IEdSVUJfRVJSX0ZJTEVfUkVBRF9FUlJPUjsKPiArICAgICAg
IGdvdG8gZXhpdDE7Cj4gKyAgICB9Cj4gKwo+ICsgIHJld2luZCAoZik7Cj4gKwo+ICsgIGJ1ZiA9
IGdydWJfbWFsbG9jIChsZW4pOwo+ICsgIGlmIChidWYgPT0gTlVMTCkKPiArICAgIHsKPiArICAg
ICAgIGVyciA9IEdSVUJfRVJSX09VVF9PRl9NRU1PUlk7Cj4gKyAgICAgICBnb3RvIGV4aXQxOwo+
ICsgICAgfQo+ICsKPiArICBpZiAoZnJlYWQgKGJ1ZiwgbGVuLCAxLCBmKSAhPSAxKQo+ICsgICAg
ewo+ICsgICAgICAgZXJyID0gR1JVQl9FUlJfRklMRV9SRUFEX0VSUk9SOwo+ICsgICAgICAgZ290
byBleGl0MjsKPiArICAgIH0KPiArCj4gKyAgKmJ1ZmZlciA9IGJ1ZjsKPiArICAqYnVmZmVyX3Np
emUgPSBsZW47Cj4gKwo+ICsgIGJ1ZiA9IE5VTEw7Cj4gKyAgZXJyID0gR1JVQl9FUlJfTk9ORTsK
PiArCj4gKyBleGl0MjoKPiArICBncnViX2ZyZWUgKGJ1Zik7Cj4gKwo+ICsgZXhpdDE6Cgpwcm9i
YWJseSBhbHNvIHByaW50IGFuIGVycm9yIG1lc3NhZ2UgaGVyZSB0aGF0IHNvbWV0aGluZyB3aXRo
IHRoZSBmaWxlIAp3ZW50IHdyb25nLgoKPiArICBmY2xvc2UgKGYpOwo+ICsKPiArICByZXR1cm4g
ZXJyOwo+ICt9Cj4gKwo+ICtzdGF0aWMgZ3J1Yl9lcnJfdAo+ICtwcm90ZWN0X3dyaXRlX2ZpbGUg
KGNvbnN0IGNoYXIgKmZpbGVwYXRoLCB2b2lkICpidWZmZXIsIHNpemVfdCBidWZmZXJfc2l6ZSkK
PiArewo+ICsgIGdydWJfZXJyX3QgZXJyOwo+ICsgIEZJTEUgKmY7Cj4gKwo+ICsgIGYgPSBmb3Bl
biAoZmlsZXBhdGgsICJ3YiIpOwo+ICsgIGlmIChmID09IE5VTEwpCgpIZXJlIHRoZSBjYWxsZXIg
cHJpbnRzIG91dCBlcnIuIEdvb2QuCgo+ICsgICAgcmV0dXJuIEdSVUJfRVJSX0ZJTEVfTk9UX0ZP
VU5EOwo+ICsKPiArICBpZiAoZndyaXRlIChidWZmZXIsIGJ1ZmZlcl9zaXplLCAxLCBmKSAhPSAx
KQo+ICsgIHsKPiArICAgIGVyciA9IEdSVUJfRVJSX1dSSVRFX0VSUk9SOwo+ICsgICAgZ290byBl
eGl0Owo+ICsgIH0KPiArCj4gKyAgZXJyID0gR1JVQl9FUlJfTk9ORTsKPiArCj4gKyBleGl0Ogo+
ICsgIGZjbG9zZSAoZik7Cj4gKwo+ICsgIHJldHVybiBlcnI7Cj4gK30KPiArCj4gK2dydWJfZXJy
X3QKPiArZ3J1Yl90Y2cyX2dldF9tYXhfb3V0cHV0X3NpemUgKGdydWJfc2l6ZV90ICpzaXplKQo+
ICt7Cj4gKyAgaWYgKHNpemUgPT0gTlVMTCkKPiArICAgIHJldHVybiBHUlVCX0VSUl9CQURfQVJH
VU1FTlQ7Cj4gKwo+ICsgICpzaXplID0gR1JVQl9UUE0yX0JVRkZFUl9DQVBBQ0lUWTsKPiArCj4g
KyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gK30KPiArCj4gK2dydWJfZXJyX3QKPiArZ3J1Yl90
Y2cyX3N1Ym1pdF9jb21tYW5kIChncnViX3NpemVfdCBpbnB1dF9zaXplLCBncnViX3VpbnQ4X3Qg
KmlucHV0LAo+ICsJCQkgIGdydWJfc2l6ZV90IG91dHB1dF9zaXplLCBncnViX3VpbnQ4X3QgKm91
dHB1dCkKPiArewo+ICsgIHN0YXRpYyBjb25zdCBncnViX3NpemVfdCBoZWFkZXJfc2l6ZSA9IHNp
emVvZiAoZ3J1Yl91aW50MTZfdCkgKwo+ICsJCQkJCSAoMiAqIHNpemVvZihncnViX3VpbnQzMl90
KSk7Cj4gKwo+ICsgIGlmICh3cml0ZSAocHJvdGVjdG9yX3RwbTJfZmQsIGlucHV0LCBpbnB1dF9z
aXplKSAhPSBpbnB1dF9zaXplKQoKQWxzbyBoZXJlIC4uLgoKPiArICAgIHJldHVybiBHUlVCX0VS
Ul9CQURfREVWSUNFOwo+ICsKPiArICBpZiAocmVhZCAocHJvdGVjdG9yX3RwbTJfZmQsIG91dHB1
dCwgb3V0cHV0X3NpemUpIDwgaGVhZGVyX3NpemUpCgouLi4gYW5kIGhlcmUgc2luY2UgdGhlIChz
aW5nbGUpIGNhbGxlciBkb2VzIG5vdCBwcmludCBhbiBlcnJvci4KCj4gKyAgICByZXR1cm4gR1JV
Ql9FUlJfQkFEX0RFVklDRTsKPiArCj4gKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gK30KPiAr
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
