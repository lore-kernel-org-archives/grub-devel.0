Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB37DE77197
	for <grub-devel@archiver.kernel.org>; Thu,  9 Jan 2025 19:13:41 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tVxxu-0003Ni-CG; Thu, 09 Jan 2025 14:13:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tVxxs-0003Mn-8C
 for grub-devel@gnu.org; Thu, 09 Jan 2025 14:13:08 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tVxxq-0000vY-5b
 for grub-devel@gnu.org; Thu, 09 Jan 2025 14:13:07 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 509Fr48L009161;
 Thu, 9 Jan 2025 19:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=dkroVD
 3LbY9D5SwImE0qk3+CaUclBhLAYTQRihagmOA=; b=EOg1BZX7uXPRjJ8ewnhN1M
 pv0mixwHEIDjIUmq64E+T2o20AyQ4l7amH0cG/Q+O3NdAO9ZhBfmu32z9jGvFJkr
 jyd/o/3aFhIzzXOgn8pHeGifUNd/9f+YDs/smwyvCQarI1cRe+8YZfz8VOOB58Fo
 XBntiqIRZijRnxI0LNgz5TswYMF5EizKWh7PuQ7AaoTqVXMFW3wLIuI+MZ3A+tRO
 I+88qBMVX2j1A0SCAeTcVF3gzptHH/b+icrH3vbyo2OEhzfYpL0C20ngUdA1qiIi
 91366AlS7O/AynECtlyj3v2Z7RmAhktQ80jy7UHgRXrmxBvWQ7QKwki1M8nPZ4tg
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4426xcbx9w-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 09 Jan 2025 19:13:04 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 509GWkY8013659;
 Thu, 9 Jan 2025 19:13:03 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43ygap6mxp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 09 Jan 2025 19:13:03 +0000
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 509JD2A130933582
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 9 Jan 2025 19:13:02 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1692B5805D;
 Thu,  9 Jan 2025 19:13:03 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7B0905805A;
 Thu,  9 Jan 2025 19:13:02 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  9 Jan 2025 19:13:02 +0000 (GMT)
Message-ID: <c44a8b7e-7a6d-488d-ac9b-fd5fd7998360@linux.ibm.com>
Date: Thu, 9 Jan 2025 14:13:02 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/10] tests/tpm2_key_protector_test: Amend the NV
 index mode test
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com, jejb@linux.ibm.com
References: <20250109035835.22002-1-glin@suse.com>
 <20250109035835.22002-10-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250109035835.22002-10-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: -PdRlmCXDSERtGG6hluDXuM93GkoZMO0
X-Proofpoint-ORIG-GUID: -PdRlmCXDSERtGG6hluDXuM93GkoZMO0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015
 priorityscore=1501 phishscore=0 suspectscore=0 adultscore=0
 impostorscore=0 mlxscore=0 malwarescore=0 spamscore=0 bulkscore=0
 mlxlogscore=999 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.19.0-2411120000 definitions=main-2501090151
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

CgpPbiAxLzgvMjUgMTA6NTggUE0sIEdhcnkgTGluIHdyb3RlOgo+IFNpbmNlICdncnViLXByb3Rl
Y3QnIGFscmVhZHkgc3VwcG9ydHMgTlYgaW5kZXggbW9kZSwgdHBtMl9zZWFsX252KCkgaXMKPiBy
ZXBsYWNlZCB3aXRoIG9uZSAnZ3J1Yi1wcm90ZWN0JyBjb21tYW5kIHRvIHNpbXBsaWZ5IHRoZSB0
ZXN0IHNjcmlwdC4KPiAKPiBUd28gbW9yZSBOViBpbmRleCB0ZXN0IGNhc2VzIGFyZSBhbHNvIGFk
ZGVkIHRvIHRlc3Qga2V5IHNlYWxpbmcgYW5kCj4gdW5zZWFsaW5nIHdpdGggdGhlIE5WIGluZGV4
IGhhbmRsZSAweDEwMDAwMDAuCj4gCj4gQWxzbywgdGhlcmUgaXMgYSBtaW5vciBmaXggdG8gcmVz
ZXQgJ3JldCcgdG8gMCB3aGVuIGEgdGVzdCBjYXNlIGZhaWxzIHNvCj4gdGhhdCB0aGUgb3RoZXIg
dGVzdCBjYXNlcyBjb3VsZCBjb250aW51ZS4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8
Z2xpbkBzdXNlLmNvbT4KPiAtLS0KPiAgIHRlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0Lmlu
IHwgMTU1ICsrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLS0KPiAgIDEgZmlsZSBjaGFuZ2Vk
LCA1MSBpbnNlcnRpb25zKCspLCAxMDQgZGVsZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL3Rl
c3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluIGIvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9y
X3Rlc3QuaW4KPiBpbmRleCBhOTJlNWY0OTguLjlmNDE0ZTM1NiAxMDA2NDQKPiAtLS0gYS90ZXN0
cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgo+ICsrKyBiL3Rlc3RzL3RwbTJfa2V5X3Byb3Rl
Y3Rvcl90ZXN0LmluCj4gQEAgLTIyNSwxMTIgKzIyNSw0NSBAQCBFT0YKPiAgICAgICBmaQo+ICAg
fQo+ICAgCj4gLXRwbTJfc2VhbF9udiAoKSB7Cj4gLSAgICBrZXlmaWxlPSIkMSIKPiAtICAgIG52
X2luZGV4PSIkMiIKPiAtICAgIHBjcl9saXN0PSIkMyIKPiAtCj4gLSAgICBwcmltYXJ5X2ZpbGU9
JHt0cG0ydGVzdGRpcn0vcHJpbWFyeS5jdHgKPiAtICAgIHNlc3Npb25fZmlsZT0ke3RwbTJ0ZXN0
ZGlyfS9zZXNzaW9uLmRhdAo+IC0gICAgcG9saWN5X2ZpbGU9JHt0cG0ydGVzdGRpcn0vcG9saWN5
LmRhdAo+IC0gICAga2V5cHViX2ZpbGU9JHt0cG0ydGVzdGRpcn0va2V5LnB1Ygo+IC0gICAga2V5
cHJpdl9maWxlPSR7dHBtMnRlc3RkaXJ9L2tleS5wcml2Cj4gLSAgICBuYW1lX2ZpbGU9JHt0cG0y
dGVzdGRpcn0vc2VhbGluZy5uYW1lCj4gLSAgICBzZWFsaW5nX2N0eF9maWxlPSR7dHBtMnRlc3Rk
aXJ9L3NlYWxpbmcuY3R4Cj4gLQo+IC0gICAgIyBTaW5jZSB3ZSBkb24ndCBydW4gYSByZXNvdXJj
ZSBtYW5hZ2VyIG9uIG91ciBzd3RwbSBpbnN0YW5jZSwgaXQgaGFzCj4gLSAgICAjIHRvIGZsdXNo
IHRoZSB0cmFuc2llbnQgaGFuZGxlcyBhZnRlciB0cG0yX2NyZWF0ZXByaW1hcnksIHRwbTJfY3Jl
YXRlCj4gLSAgICAjIGFuZCB0cG0yX2xvYWQgdG8gYXZvaWQgdGhlIHBvdGVudGlhbCBvdXQtb2Yt
bWVtb3J5ICgweDkwMikgZXJyb3JzLgo+IC0gICAgIyBSZWY6IGh0dHBzOi8vZ2l0aHViLmNvbS90
cG0yLXNvZnR3YXJlL3RwbTItdG9vbHMvaXNzdWVzLzEzMzgjaXNzdWVjb21tZW50LTQ2OTY4OTM5
OAo+IC0KPiAtICAgICMgQ3JlYXRlIHRoZSBwcmltYXJ5IG9iamVjdAo+IC0gICAgdHBtMl9jcmVh
dGVwcmltYXJ5IC1RIC1DIG8gLWcgc2hhMjU2IC1HIGVjYyAtYyAiJHtwcmltYXJ5X2ZpbGV9IiB8
fCByZXQ9JD8KPiAtICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgo+IC0JZWNobyAiRmFp
bGVkIHRvIGNyZWF0ZSB0aGUgcHJpbWFyeSBvYmplY3Q6ICR7cmV0fSIgPiYyCj4gLQlyZXR1cm4g
MQo+IC0gICAgZmkKPiAtICAgIHRwbTJfZmx1c2hjb250ZXh0IC10IHx8IHJldD0kPwo+IC0gICAg
aWYgWyAiJHtyZXR9IiAtbmUgMCBdOyB0aGVuCj4gLQllY2hvICJGYWlsZWQgdG8gZmx1c2ggdGhl
IHRyYW5zaWVudCBoYW5kbGVzOiAke3JldH0iID4mMgo+IC0JcmV0dXJuIDEKPiAtICAgIGZpCj4g
LQo+IC0gICAgIyBDcmVhdGUgdGhlIHBvbGljeSBvYmplY3QKPiAtICAgIHRwbTJfc3RhcnRhdXRo
c2Vzc2lvbiAtUyAiJHtzZXNzaW9uX2ZpbGV9IiB8fCByZXQ9JD8KPiAtICAgIGlmIFsgIiR7cmV0
fSIgLW5lIDAgXTsgdGhlbgo+IC0JZWNobyAiRmFpbGVkIHRvIHN0YXJ0IGF1dGggc2Vzc2lvbjog
JHtyZXR9IiA+JjIKPiAtCXJldHVybiAxCj4gLSAgICBmaQo+IC0gICAgdHBtMl9wb2xpY3lwY3Ig
LVEgLVMgIiR7c2Vzc2lvbl9maWxlfSIgLWwgIiR7cGNyX2xpc3R9IiAtTCAiJHtwb2xpY3lfZmls
ZX0iIHx8IHJldD0kPwo+IC0gICAgaWYgWyAiJHtyZXR9IiAtbmUgMCBdOyB0aGVuCj4gLQllY2hv
ICJGYWlsZWQgdG8gY3JlYXRlIHRoZSBwb2xpY3kgb2JqZWN0OiAke3JldH0iID4mMgo+IC0JcmV0
dXJuIDEKPiAtICAgIGZpCj4gLSAgICB0cG0yX2ZsdXNoY29udGV4dCAiJHtzZXNzaW9uX2ZpbGV9
IiB8fCByZXQ9JD8KPiAtICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgo+IC0JZWNobyAi
RmFpbGVkIHRvIGZsdXNoIHRoZSB0cmFuc2llbnQgaGFuZGxlczogJHtyZXR9IiA+JjIKPiAtCXJl
dHVybiAxCj4gLSAgICBmaQo+ICt0cG0yX3NlYWxfdW5zZWFsX252KCkgewo+ICsgICAgaGFuZGxl
X3R5cGU9IiQxIgo+ICsgICAga2V5X3R5cGU9IiQyIgo+ICAgCj4gLSAgICAjIFNlYWwgdGhlIGtl
eSBpbnRvIFRQTQo+IC0gICAgdHBtMl9jcmVhdGUgLVEgXAo+IC0JLUMgIiR7cHJpbWFyeV9maWxl
fSIgXAo+IC0JLXUgIiR7a2V5cHViX2ZpbGV9IiBcCj4gLQktciAiJHtrZXlwcml2X2ZpbGV9IiBc
Cj4gLQktTCAiJHtwb2xpY3lfZmlsZX0iIFwKPiAtCS1pICIke2tleWZpbGV9IiB8fCByZXQ9JD8K
PiAtICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsgdGhlbgo+IC0JZWNobyAiRmFpbGVkIHRvIHNl
YWwgXCIke2tleWZpbGV9XCI6ICR7cmV0fSIgPiYyCj4gLQlyZXR1cm4gMQo+IC0gICAgZmkKPiAt
ICAgIHRwbTJfZmx1c2hjb250ZXh0IC10IHx8IHJldD0kPwo+IC0gICAgaWYgWyAiJHtyZXR9IiAt
bmUgMCBdOyB0aGVuCj4gLQllY2hvICJGYWlsZWQgdG8gZmx1c2ggdGhlIHRyYW5zaWVudCBoYW5k
bGVzOiAke3JldH0iID4mMgo+IC0JcmV0dXJuIDEKPiAtICAgIGZpCj4gKyAgICBleHRyYV9vcHQ9
IiIKPiArICAgIGV4dHJhX2dydWJfb3B0PSIiCj4gICAKPiAtICAgIHRwbTJfbG9hZCAtUSBcCj4g
LQktQyAiJHtwcmltYXJ5X2ZpbGV9IiBcCj4gLQktdSAiJHtrZXlwdWJfZmlsZX0iIFwKPiAtCS1y
ICIke2tleXByaXZfZmlsZX0iIFwKPiAtCS1uICIke25hbWVfZmlsZX0iIFwKPiAtCS1jICIke3Nl
YWxpbmdfY3R4X2ZpbGV9IiB8fCByZXQ9JD8KPiAtICAgIGlmIFsgIiR7cmV0fSIgLW5lIDAgXTsg
dGhlbgo+IC0JZWNobyAiRmFpbGVkIHRvIGxvYWQgdGhlIHNlYWxlZCBrZXkgaW50byBUUE06ICR7
cmV0fSIgPiYyCj4gLQlyZXR1cm4gMQo+IC0gICAgZmkKPiAtICAgIHRwbTJfZmx1c2hjb250ZXh0
IC10IHx8IHJldD0kPwo+IC0gICAgaWYgWyAiJHtyZXR9IiAtbmUgMCBdOyB0aGVuCj4gLQllY2hv
ICJGYWlsZWQgdG8gZmx1c2ggdGhlIHRyYW5zaWVudCBoYW5kbGVzOiAke3JldH0iID4mMgo+IC0J
cmV0dXJuIDEKPiArICAgIGlmIFsgIiRoYW5kbGVfdHlwZSIgPT0gIm52aW5kZXgiIF07IHRoZW4K
PiArCW52X2luZGV4PSIweDEwMDAwMDAiCj4gKyAgICBlbHNlCj4gKwludl9pbmRleD0iMHg4MTAw
MDAwMCIKPiAgICAgICBmaQo+ICAgCj4gLSAgICB0cG0yX2V2aWN0Y29udHJvbCAtUSAtQyBvIC1j
ICIke3NlYWxpbmdfY3R4X2ZpbGV9IiAke252X2luZGV4fSB8fCByZXQ9JD8KPiAtICAgIGlmIFsg
IiR7cmV0fSIgLW5lIDAgXTsgdGhlbgo+IC0JZWNobyAiRmFpbGVkIHRvIHN0b3JlIHRoZSBzZWFs
ZWQga2V5IGludG8gJHtudl9pbmRleH06ICR7cmV0fSIgPiYyCj4gLQlyZXR1cm4gMQo+ICsgICAg
aWYgWyAiJGtleV90eXBlIiA9PSAidHBtMmtleSIgXTsgdGhlbgo+ICsJZXh0cmFfb3B0PSItLXRw
bTJrZXkiCj4gKyAgICBlbHNlCj4gKwlleHRyYV9ncnViX29wdD0iLS1wY3JzPTAsMSIKPiAgICAg
ICBmaQo+ICAgCj4gLSAgICByZXR1cm4gMAo+IC19Cj4gLQo+IC10cG0yX3NlYWxfdW5zZWFsX252
KCkgewo+IC0gICAgbnZfaW5kZXg9IjB4ODEwMDAwMDAiCj4gLSAgICBwY3JfbGlzdD0ic2hhMjU2
OjAsMSIKPiAtCj4gICAgICAgZ3J1Yl9jZmc9JHt0cG0ydGVzdGRpcn0vdGVzdGNhc2UuY2ZnCj4g
ICAKPiAgICAgICAjIFNlYWwgdGhlIGtleSBpbnRvIGEgTlYgaW5kZXggZ3VhcmRlZCBieSBQQ1Ig
MCBhbmQgMQo+IC0gICAgdHBtMl9zZWFsX252ICIke2x1a3NrZXlmaWxlfSIgJHtudl9pbmRleH0g
JHtwY3JfbGlzdH0gfHwgcmV0PSQ/Cj4gKyAgICBncnViLXByb3RlY3QgJHtleHRyYV9vcHR9IFwK
PiArCS0tdHBtMi1kZXZpY2U9IiR7dHBtMmRldn0iIFwKPiArCS0tYWN0aW9uPWFkZCBcCj4gKwkt
LXByb3RlY3Rvcj10cG0yIFwKPiArCS0tdHBtMi1iYW5rPXNoYTI1NiBcCj4gKwktLXRwbTItcGNy
cz0wLDEgXAo+ICsJLS10cG0yLWtleWZpbGU9IiR7bHVrc2tleWZpbGV9IiBcCj4gKwktLXRwbTIt
bnZpbmRleD0iJHtudl9pbmRleH0iIHx8IHJldD0kPwo+ICAgICAgIGlmIFsgIiR7cmV0fSIgLW5l
IDAgXTsgdGhlbgo+IC0JZWNobyAiRmFpbGVkIHRvIHNlYWwgdGhlIHNlY3JldCBrZXkgaW50byAk
e252X2luZGV4fSIgPiYyCj4gKwllY2hvICJGYWlsZWQgdG8gc2VhbCB0aGUgc2VjcmV0IGtleSBp
bnRvICR7bnZfaW5kZXh9OiAke3JldH0iID4mMgo+ICAgCXJldHVybiA5OQo+ICAgICAgIGZpCj4g
ICAKPiAgICAgICAjIFdyaXRlIHRoZSBUUE0gdW5zZWFsaW5nIHNjcmlwdAo+ICAgICAgIGNhdCA+
ICR7Z3J1Yl9jZmd9IDw8RU9GCj4gICBsb29wYmFjayBsdWtzIChob3N0KSR7bHVrc2ZpbGV9Cj4g
LXRwbTJfa2V5X3Byb3RlY3Rvcl9pbml0IC0tbW9kZT1udiAtLW52aW5kZXg9JHtudl9pbmRleH0g
LS1wY3JzPTAsMQo+ICt0cG0yX2tleV9wcm90ZWN0b3JfaW5pdCAtLW1vZGU9bnYgLS1udmluZGV4
PSR7bnZfaW5kZXh9ICR7ZXh0cmFfZ3J1Yl9vcHR9Cj4gICBpZiBjcnlwdG9tb3VudCAtYSAtLXBy
b3RlY3RvciB0cG0yOyB0aGVuCj4gICAgICAgY2F0IChjcnlwdG8wKSsxCj4gICBmaQo+IEBAIC0z
NDAsNyArMjczLDEyIEBAIEVPRgo+ICAgICAgICR7Z3J1YnNoZWxsfSAtLXRpbWVvdXQ9JHt0aW1l
b3V0fSAtLWVtdS1vcHRzPSItdCAke3RwbTJkZXZ9IiA8ICIke2dydWJfY2ZnfSIgPiAiJHt0ZXN0
b3V0cHV0fSIgfHwgcmV0PSQ/Cj4gICAKPiAgICAgICAjIFJlbW92ZSB0aGUgb2JqZWN0IGZyb20g
dGhlIE5WIGluZGV4Cj4gLSAgICB0cG0yX2V2aWN0Y29udHJvbCAtUSAtQyBvIC1jICIke252X2lu
ZGV4fSIgfHwgOgo+ICsgICAgZ3J1Yi1wcm90ZWN0IFwKPiArCS0tdHBtMi1kZXZpY2U9IiR7dHBt
MmRldn0iIFwKPiArCS0tcHJvdGVjdG9yPXRwbTIgXAo+ICsJLS1hY3Rpb249cmVtb3ZlIFwKPiAr
CS0tdHBtMi1udmluZGV4PSR7bnZfaW5kZXh9IFwKPiArCS0tdHBtMi1ldmljdCB8fCA6Cj4gICAK
PiAgICAgICBpZiBbICIke3JldH0iIC1lcSAwIF07IHRoZW4KPiAgIAlpZiAhIGdyZXAgLXEgIl4k
e3Z0ZXh0fSQiICIke3Rlc3RvdXRwdXR9IjsgdGhlbgo+IEBAIC0zNjYsMjQgKzMwNCwzMyBAQCBz
cmt0ZXN0cys9KCJFQ0MgdHJhbnNpZW50IGZhbGxiYWNrX3NyayIpCj4gICBmb3IgaSBpbiAiJHsh
c3JrdGVzdHNbQF19IjsgZG8KPiAgICAgICB0cG0yX3NlYWxfdW5zZWFsICR7c3JrdGVzdHNbJGld
fSB8fCByZXQ9JD8KPiAgICAgICBpZiBbICIke3JldH0iIC1lcSAwIF07IHRoZW4KPiAtICAgICAg
ICBlY2hvICJUUE0yIFske3Nya3Rlc3RzWyRpXX1dOiBQQVNTIgo+ICsgICAgICAgIGVjaG8gIlRQ
TTIgW1NSS11bJHtzcmt0ZXN0c1skaV19XTogUEFTUyIKClRoaXMgc2hvdWxkIHVzZSBhIFx0LgoK
PiAgICAgICBlbGlmIFsgIiR7cmV0fSIgLWVxIDEgXTsgdGhlbgo+IC0gICAgICAgIGVjaG8gIlRQ
TTIgWyR7c3JrdGVzdHNbJGldfV06IEZBSUwiCj4gKyAgICAgICAgZWNobyAiVFBNMiBbU1JLXVsk
e3Nya3Rlc3RzWyRpXX1dOiBGQUlMIgo+ICsJcmV0PTAKClNhbWUgaGVyZS4KCldpdGggdGhlc2Ug
MiBuaXRzIGZpeGVkOgoKUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXgu
aWJtLmNvbT4KCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlz
dHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
