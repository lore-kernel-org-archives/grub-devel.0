Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D3565D3ABD0
	for <grub-devel@archiver.kernel.org>; Mon, 11 Nov 2024 16:39:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tAXRi-0007lR-2Z; Mon, 11 Nov 2024 11:39:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tAXRg-0007lD-Tq
 for grub-devel@gnu.org; Mon, 11 Nov 2024 11:39:20 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tAXRe-000516-UY
 for grub-devel@gnu.org; Mon, 11 Nov 2024 11:39:20 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4ABDe2Ir024967;
 Mon, 11 Nov 2024 16:39:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=FPx7sf
 6R9mRU+Tfyb8lNh/OphNcAezAvj3/WVPEzUJI=; b=HeJ3IrgyoXSCbeLzCsC9kP
 +5jaxsjgTYWo8HJwsbUORbHEvkzdf0im94nTfXbaQPIu4/nlJR8a23xHlh5LkAFe
 bHumOUkoHVhwLrnLm8J42U8Bpe9EGjauD9ubCuZxWt+DuriVFWXO+bdvcdFW5VVW
 kNogaDVucZRg5Nf5Lh3OrHbk2cZQfYl3RE4y1U2bFgs0V8uKPWMBcXSRCLsCQ8Mi
 dPRys/KseWShzqe+NOJHPbCum1h1moDvi68wg+pm/mDoAoBJmfkEPyNH4X3szRbv
 i4kVk1DI8Wjddr7HMXeSP3UU9vHqVHcXz2jhxmw0h2EhQUb6j95rwIw7XV+c6H8A
 ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42uk0rgrsj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 11 Nov 2024 16:39:16 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 4ABGdFRO014171;
 Mon, 11 Nov 2024 16:39:15 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42uk0rgrsg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 11 Nov 2024 16:39:15 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4ABCHFee027901;
 Mon, 11 Nov 2024 16:39:14 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 42tj2s2n1e-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 11 Nov 2024 16:39:14 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4ABGdDqe49218230
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 11 Nov 2024 16:39:14 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B4EAA58052;
 Mon, 11 Nov 2024 16:39:13 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 586B058056;
 Mon, 11 Nov 2024 16:39:12 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 11 Nov 2024 16:39:12 +0000 (GMT)
Message-ID: <09da660b-917a-4a0c-ad24-fc0c34c88d0c@linux.ibm.com>
Date: Mon, 11 Nov 2024 11:39:11 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v22 33/33] docs: Document TPM2 key protector
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, shkhisti@microsoft.com,
 jaskaran.khurana@microsoft.com, christopher.co@microsoft.com,
 daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
References: <20241111074508.32285-1-glin@suse.com>
 <20241111074508.32285-34-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241111074508.32285-34-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: GOCZxSLLZzOsyNxVAfIiMvHJqjnN7WAp
X-Proofpoint-ORIG-GUID: 0ti1gAApx-N82XlHYm2I3aLP5To4DCb2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999
 malwarescore=0 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 mlxscore=0 priorityscore=1501 phishscore=0 clxscore=1015 adultscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411110135
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAxMS8xMS8yNCAyOjQ1IEFNLCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBV
cGRhdGUgdGhlIHVzZXIgbWFudWFsIHRvIGFkZHJlc3MgVFBNMiBrZXkgcHJvdGVjdG9yIGluY2x1
ZGluZyB0aGUgdHdvCj4gcmVsYXRlZCBjb21tYW5kcywgdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQg
YW5kIHRwbTJfa2V5X3Byb3RlY3Rvcl9jbGVhciwKPiBhbmQgdGhlIHVzZXItc3BhY2UgdXRpbGl0
eTogZ3J1Yi1wcm90ZWN0Lgo+IAo+IFNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2Uu
Y29tPgo+IFJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29t
PgoKUmV2aWV3ZWQtYnk6IFN0ZWZhbiAgQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+Cgo+
IC0tLQo+ICAgZG9jcy9ncnViLnRleGkgfCA1MjUgKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKwo+ICAgMSBmaWxlIGNoYW5nZWQsIDUyNSBpbnNlcnRpb25z
KCspCj4gCj4gZGlmZiAtLWdpdCBhL2RvY3MvZ3J1Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKPiBp
bmRleCBmZGQ0OWQ2MmUuLjcxYmQ2ZDkzMiAxMDA2NDQKPiAtLS0gYS9kb2NzL2dydWIudGV4aQo+
ICsrKyBiL2RvY3MvZ3J1Yi50ZXhpCj4gQEAgLTY0NDMsNiArNjQ0Myw4IEBAIHlvdSBmb3JnZXQg
YSBjb21tYW5kLCB5b3UgY2FuIHJ1biB0aGUgY29tbWFuZCBAY29tbWFuZHtoZWxwfQo+ICAgKiBz
bWJpb3M6OiAgICAgICAgICAgICAgICAgICAgICBSZXRyaWV2ZSBTTUJJT1MgaW5mb3JtYXRpb24K
PiAgICogc291cmNlOjogICAgICAgICAgICAgICAgICAgICAgUmVhZCBhIGNvbmZpZ3VyYXRpb24g
ZmlsZSBpbiBzYW1lIGNvbnRleHQKPiAgICogdGVzdDo6ICAgICAgICAgICAgICAgICAgICAgICAg
Q2hlY2sgZmlsZSB0eXBlcyBhbmQgY29tcGFyZSB2YWx1ZXMKPiArKiB0cG0yX2tleV9wcm90ZWN0
b3JfaW5pdDo6ICAgICBJbml0aWFsaXplIHRoZSBUUE0yIGtleSBwcm90ZWN0b3IKPiArKiB0cG0y
X2tleV9wcm90ZWN0b3JfY2xlYXI6OiAgICBDbGVhciB0aGUgVFBNMiBrZXkgcHJvdGVjdG9yCj4g
ICAqIHRydWU6OiAgICAgICAgICAgICAgICAgICAgICAgIERvIG5vdGhpbmcsIHN1Y2Nlc3NmdWxs
eQo+ICAgKiB0cnVzdDo6ICAgICAgICAgICAgICAgICAgICAgICBBZGQgcHVibGljIGtleSB0byBs
aXN0IG9mIHRydXN0ZWQga2V5cwo+ICAgKiB1bnNldDo6ICAgICAgICAgICAgICAgICAgICAgICBV
bnNldCBhbiBlbnZpcm9ubWVudCB2YXJpYWJsZQo+IEBAIC04MDAxLDYgKzgwMDMsNTggQEAgZWl0
aGVyIEB2YXJ7ZXhwcmVzc2lvbjF9IG9yIEB2YXJ7ZXhwcmVzc2lvbjJ9IGlzIHRydWUKPiAgIEBl
bmQgdGFibGUKPiAgIEBlbmQgZGVmZm4KPiAgIAo+ICtAbm9kZSB0cG0yX2tleV9wcm90ZWN0b3Jf
aW5pdAo+ICtAc3Vic2VjdGlvbiB0cG0yX2tleV9wcm90ZWN0b3JfaW5pdAo+ICsKPiArQGRlZmZu
IENvbW1hbmQgdHBtMl9rZXlfcHJvdGVjdG9yX2luaXQgW0BvcHRpb257LW19IG1vZGVdIHwgW0Bv
cHRpb257LXB9IHBjcmxpc3RdIHwgW0BvcHRpb257LWJ9IHBjcmJhbmtdIHwgWyBbQG9wdGlvbnst
VH0gdHBtMmtleV9maWxlXSB8IFtAb3B0aW9uey1rfSBrZXlmaWxlXSBdIHwgW0BvcHRpb257LXN9
IGhhbmRsZV0gfCBbQG9wdGlvbnstYX0gc3JrX3R5cGVdIHwgW0BvcHRpb257LW59IG52X2luZGV4
XQo+ICtJbml0aWFsaXplIHRoZSBUUE0yIGtleSBwcm90ZWN0b3IgdG8gdW5zZWFsIHRoZSBrZXkg
Zm9yIHRoZSBAY29tbWFuZHtjcnlwdG9tb3VudH0KPiArKEBweHJlZntjcnlwdG9tb3VudH0pIGNv
bW1hbmQuIFRoZXJlIGFyZSB0d28gc3VwcG9ydGVkIG1vZGVzLAo+ICtTUksoQGtiZHtzcmt9KSBh
bmQgTlYgaW5kZXgoQGtiZHtudn0pLCB0byBiZSBzcGVjaWZpZWQgYnkgdGhlIG9wdGlvbgo+ICtA
b3B0aW9uey1tfS4gVGhlIGRlZmF1bHQgbW9kZSBpcyBTUksuIFRoZSBtYWluIGRpZmZlcmVuY2Ug
YmV0d2VlbiBTUksgbW9kZQo+ICthbmQgTlYgaW5kZXggbW9kZSBpcyB0aGUgc3RvcmFnZSBvZiB0
aGUgc2VhbGVkIGtleS4gRm9yIFNSSyBtb2RlLCB0aGUgc2VhbGVkCj4gK2tleSBpcyBzdG9yZWQg
aW4gYSBmaWxlIHdoaWxlIE5WIGluZGV4IG1vZGUgc3RvcmVzIHRoZSBzZWFsZWQga2V5IGluIHRo
ZQo+ICtub24tdm9sYXRpbGUgbWVtb3J5IGluc2lkZSBUUE0gd2l0aCBhIGdpdmVuIE5WIGluZGV4
Lgo+ICsKPiArVGhlIEBvcHRpb257LXB9IGFuZCBAb3B0aW9uey1ifSBvcHRpb25zIGFyZSB1c2Vk
IHRvIHN1cHBseSB0aGUgUENSIGxpc3QgYW5kCj4gK2JhbmsgdGhhdCB0aGUga2V5IGlzIHNlYWxl
ZCB3aXRoLiBUaGUgUENSIGxpc3QgaXMgYSBjb21tYS1zZXBhcmF0ZWQgbGlzdCwgZS5nLiwKPiAr
JzAsMiw0LDcsOScsIHRvIHJlcHJlc2VudCB0aGUgaW52b2x2ZWQgUENScywgYW5kIHRoZSBkZWZh
dWx0IGlzICc3Jy4gVGhlIFBDUgo+ICtiYW5rIGlzIGNob3NlbiBieSBzZWxlY3RpbmcgYSBoYXNo
IGFsZ29yaXRobS4gVGhlIGN1cnJlbnQgc3VwcG9ydGVkIFBDUiBiYW5rcwo+ICthcmUgU0hBMSwg
U0hBMjU2LCBTSEEzODQsIGFuZCBTSEE1MTIsIGFuZCB0aGUgZGVmYXVsdCBpcyBTSEEyNTYuCj4g
Kwo+ICtTb21lIG9wdGlvbnMgYXJlIG9ubHkgYXZhaWxhYmxlIGZvciB0aGUgc3BlY2lmaWMgbW9k
ZS4gVGhlIFNSSy1zcGVjaWZpYwo+ICtvcHRpb25zIGFyZSBAb3B0aW9uey1UfSwgQG9wdGlvbnst
a30sIEBvcHRpb257LWF9LCBhbmQgQG9wdGlvbnstc30uIE9uIHRoZQo+ICtvdGhlciBoYW5kLCB0
aGUgTlYgaW5kZXgtc3BlY2lmaWMgb3B0aW9uIGlzIEBvcHRpb257LW59Lgo+ICsKPiArVGhlIGtl
eSBmaWxlIGZvciBTUksgbW9kZSBjYW4gYmUgc3VwcGxpZWQgd2l0aCBlaXRoZXIgQG9wdGlvbnst
VH0gb3IKPiArQG9wdGlvbnsta30uIFRoZSBAb3B0aW9uey1UfSBvcHRpb24gaXMgZm9yIHRoZSBw
YXRoIHRvIHRoZSBrZXkgZmlsZSBpbgo+ICtUUE0gMi4wIEtleSBGaWxlIGZvcm1hdC4gU2luY2Ug
dGhlIHBhcmFtZXRlcnMgZm9yIHRoZSBUUE0gY29tbWFuZHMgYXJlIHdyaXR0ZW4KPiAraW4gdGhl
IGZpbGUsIHRoZXJlIGlzIG5vIG5lZWQgdG8gc2V0IHRoZSBQQ1IgbGlzdChAb3B0aW9uey1wfSkg
YW5kCj4gK2JhbmsoQG9wdGlvbnstYn0pIHdoZW4gdXNpbmcgdGhlIEBvcHRpb257LVR9IG9wdGlv
bi4gVGhlIEBvcHRpb257LWt9IG9wdGlvbgo+ICtpcyBmb3IgdGhlIGtleSBmaWxlIGluIHRoZSBy
YXcgZm9ybWF0LCBhbmQgdGhlIEBvcHRpb257LXB9IGFuZCBAb3B0aW9uey1ifQo+ICtvcHRpb25z
IGFyZSBuZWNlc3NhcnkgZm9yIHRoZSBub24tZGVmYXVsdCBQQ1IgbGlzdCBvciBiYW5rLiBJbiBn
ZW5lcmFsLAo+ICtUUE0gMi4wIEtleSBGaWxlIGZvcm1hdCBpcyBwcmVmZXJyZWQgZHVlIHRvIHRo
ZSBzaW1wbGlmaWVkIEdSVUIgY29tbWFuZAo+ICtvcHRpb25zIGFuZCB0aGUgYXV0aG9yaXplZCBw
b2xpY3kgc3VwcG9ydAo+ICsKPiArQmVzaWRlcyB0aGUga2V5IGZpbGUsIHRoZXJlIGFyZSB0d28g
b3B0aW9ucywgQG9wdGlvbnstYX0gYW5kIEBvcHRpb257LXN9LCB0bwo+ICt0d2VhayB0aGUgVFBN
IFN0b3JhZ2UgUm9vdCBLZXkgKFNSSykuIFRoZSBTUksgY2FuIGJlIGVpdGhlciBjcmVhdGVkIGF0
Cj4gK3J1bnRpbWUgb3Igc3RvcmVkIGluIHRoZSBub24tdm9sYXRpbGUgbWVtb3J5LiBXaGVuIGNy
ZWF0aW5nIFNSSyBhdCBydW50aW1lLAo+ICtHUlVCIHByb3ZpZGVzIHRoZSBTUksgdGVtcGxhdGUg
dG8gdGhlIFRQTSB0byBjcmVhdGUgdGhlIGtleS4gVGhlcmUgYXJlIHR3byBTUksKPiArdGVtcGxh
dGVzIGZvciB0aGUgQG9wdGlvbnstYX0gb3B0aW9uLCBFQ0MgYW5kIFJTQSwgYW5kIHRoZSBkZWZh
dWx0IGlzIEVDQy4KPiArSWYgdGhlIFNSSyBpcyBzdG9yZWQgaW4gYSBzcGVjaWZpYyBoYW5kbGUs
IGUuZy4gQGNvZGV7MHg4MTAwMDAwMX0sIHRoZQo+ICtAb3B0aW9uey1zfSBvcHRpb24gY2FuIGJl
IHVzZWQgdG8gc2V0IHRoZSBoYW5kbGUgdG8gbm90aWZ5IEdSVUIgdG8gbG9hZAo+ICt0aGUgU1JL
IGZyb20gdGhlIGdpdmVuIGhhbmRsZS4KPiArCj4gK1RoZSBvbmx5IE5WIGluZGV4LXNwZWNpZmlj
IG9wdGlvbiBpcyB0aGUgQG9wdGlvbnstbn0gb3B0aW9uIHdoaWNoIGlzIHVzZWQgdG8KPiArc2V0
IHRoZSBOViBpbmRleCBjb250YWluaW5nIHRoZSBzZWFsZWQga2V5LiBUaGVuIEdSVUIgY2FuIGxv
YWQgdGhlIHNlYWxlZAo+ICtrZXkgYW5kIHVuc2VhbCBpdCB3aXRoIHRoZSBnaXZlbiBQQ1IgbGlz
dCBhbmQgYmFuay4KPiArQGVuZCBkZWZmbgo+ICsKPiArQG5vZGUgdHBtMl9rZXlfcHJvdGVjdG9y
X2NsZWFyCj4gK0BzdWJzZWN0aW9uIHRwbTJfa2V5X3Byb3RlY3Rvcl9jbGVhcgo+ICsKPiArQGRl
ZmZuIENvbW1hbmQgdHBtMl9rZXlfcHJvdGVjdG9yX2NsZWFyCj4gK0NsZWFyIHRoZSBUUE0yIGtl
eSBwcm90ZWN0b3IgaWYgcHJldmlvdXNseSBpbml0aWFsaXplZC4KPiArQGVuZCBkZWZmbgo+ICAg
Cj4gICBAbm9kZSB0cnVlCj4gICBAc3Vic2VjdGlvbiB0cnVlCj4gQEAgLTg1MjksNiArODU4Myw3
IEBAIGVudmlyb25tZW50IHZhcmlhYmxlcyBhbmQgY29tbWFuZHMgYXJlIGxpc3RlZCBpbiB0aGUg
c2FtZSBvcmRlci4KPiAgICogU2VjdXJlIEJvb3QgQWR2YW5jZWQgVGFyZ2V0aW5nOjogICBFbWJl
ZGRlZCBpbmZvcm1hdGlvbiBmb3IgZ2VuZXJhdGlvbiBudW1iZXIgYmFzZWQgcmV2b2NhdGlvbgo+
ICAgKiBNZWFzdXJlZCBCb290OjogICAgICAgICAgICAgICAgICAgIE1lYXN1cmluZyBib290IGNv
bXBvbmVudHMKPiAgICogTG9ja2Rvd246OiAgICAgICAgICAgICAgICAgICAgICAgICBMb2NrZG93
biB3aGVuIGJvb3Rpbmcgb24gYSBzZWN1cmUgc2V0dXAKPiArKiBUUE0yIGtleSBwcm90ZWN0b3I6
OiAgICAgICAgICAgICAgIE1hbmFnaW5nIGRpc2sga2V5IHdpdGggVFBNMiBrZXkgcHJvdGVjdG9y
Cj4gICBAZW5kIG1lbnUKPiAgIAo+ICAgQG5vZGUgQXV0aGVudGljYXRpb24gYW5kIGF1dGhvcmlz
YXRpb24KPiBAQCAtODc3Miw2ICs4ODI3LDMxMCBAQCBiZSByZXN0cmljdGVkIGFuZCBzb21lIG9w
ZXJhdGlvbnMvY29tbWFuZHMgY2Fubm90IGJlIGV4ZWN1dGVkLgo+ICAgVGhlIEBzYW1we2xvY2tk
b3dufSB2YXJpYWJsZSBpcyBzZXQgdG8gQHNhbXB7eX0gd2hlbiB0aGUgR1JVQiBpcyBsb2NrZWQg
ZG93bi4KPiAgIE90aGVyd2lzZSBpdCBkb2VzIG5vdCBleGl0Lgo+ICAgCj4gK0Bub2RlIFRQTTIg
a2V5IHByb3RlY3Rvcgo+ICtAc2VjdGlvbiBUUE0yIGtleSBwcm90ZWN0b3IgaW4gR1JVQgo+ICsK
PiArVFBNMiBrZXkgcHJvdGVjdG9yIGV4dGVuZHMgbWVhc3VyZWQgYm9vdCB0byB1bmxvY2sgdGhl
IGVuY3J5cHRlZCBwYXJ0aXRpb24KPiArd2l0aG91dCB1c2VyIGludGVydmVudGlvbi4gSXQgdXNl
cyB0aGUgVFBNIFN0b3JhZ2UgUm9vdCBLZXkgKFNSSykgdG8gc2VhbAo+ICt0aGUgZGlzayBrZXkg
d2l0aCBhIGdpdmVuIHNldCBvZiBQQ1IgdmFsdWVzLiBJZiB0aGUgc3lzdGVtIHN0YXRlIG1hdGNo
ZXMsCj4gK2kuZS4gUENSIHZhbHVlcyBtYXRjaCB0aGUgc2VhbGVkIFBDUiBzZXQsIFRQTTIga2V5
IHByb3RlY3RvciB1bnNlYWxzIHRoZQo+ICtkaXNrIGtleSBmb3IgQGNvbW1hbmR7Y3J5cHRvbW91
bnR9IChAcHhyZWZ7Y3J5cHRvbW91bnR9KSB0byB1bmxvY2sgdGhlCj4gK2VuY3J5cHRlZCBwYXJ0
aXRpb24uIEluIGNhc2UgdGhlIHVuc2VhbGVkIGtleSBmYWlscyB0byB1bmxvY2sgdGhlCj4gK3Bh
cnRpdGlvbiwgQGNvbW1hbmR7Y3J5cHRvbW91bnR9IGZhbGxzIGJhY2sgdG8gdGhlIHBhc3NwaHJh
c2UgcHJvbXB0Lgo+ICsKPiArUGxlYXNlIG5vdGUgdGhhdCBUUE0yIGtleSBwcm90ZWN0b3IgdXNl
cyB0aGUgU1JLIGluIHRoZSBvd25lciBoaWVyYXJjaHkKPiArQGVtcGh7d2l0aG91dH0gYXV0aG9y
aXphdGlvbi4gSWYgdGhlIG93bmVyIGhpZXJhcmNoeSBpcyBwYXNzd29yZC1wcm90ZWN0ZWQsCj4g
K1RQTTIga2V5IHByb3RlY3RvciBtYXkgZmFpbCB0byB1bnNlYWwgdGhlIGtleSBkdWUgdG8gdGhl
IGFic2VuY2Ugb2YgdGhlCj4gK3Bhc3N3b3JkLiBGb3IgdGhlIHN5c3RlbXMgdGhhdCBhbHJlYWR5
IGVuYWJsZSB0aGUgcGFzc3dvcmQgcHJvdGVjdGlvbiBmb3IgdGhlCj4gK293bmVyIGhpZXJhcmNo
eSwgdGhlIGZvbGxvd2luZyBjb21tYW5kIHJlbW92ZXMgdGhlIHBhc3N3b3JkIHByb3RlY3Rpb24g
d2l0aAo+ICt0aGUgZXhpc3RpbmcgcGFzc3dvcmQgc3RvcmVkIGluIEBmaWxle3Bhc3NmaWxlfS4K
CkF0IGxlYXN0IGluIHRoZSB2ZXJzaW9uIEkgdXNlZCB0aGVyZSBhcmUgbm8gZmlsZXMgd2l0aCBw
YXNzd29yZHMgaW4gdGhlbSAKaW52b2x2ZWQgYnV0IHBhc3N3b3JkcyBhcmUgb24gdGhlIGNvbW1h
bmQgbGluZSBkaXJlY3RseToKCnRwbTJfY2hhbmdlYXV0aCAtYyBvd25lciBuZXdwYXNzICAgLS0g
c2V0IHRoZSBvd25lciBoaWVyYWNoeSBwYXNzd29yZCB0byAKJ25ld3Bhc3MnCgp0cG0yX2NoYW5n
ZWF1dGggLWMgb3duZXIgLXAgbmV3cGFzcyAtLSByZW1vdmUgcGFzc3dvcmQgZnJvbSBvd25lciAK
aGllcmFyY2h5IGN1cnJlbnQgcGFzc3dvcmQgaXMgJ25ld3Bhc3MnCgp0cG0yX2NoYW5nZWF1dGgg
LWMgb3duZXIgLXAgbmV3cGFzcyBuZXdwYXNzMiAtLSBjaGFuZ2UgcGFzc3dvcmQgZnJvbQonbmV3
cGFzcycgdG8gJ25ld3Bhc3MyJwoKCldpdGggeW91ciB0ZXh0IGFkYXB0ZWQ6CgpSZXZpZXdlZC1i
eTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
