Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 820ECC83F09
	for <grub-devel@archiver.kernel.org>; Tue,  8 Jul 2025 21:01:08 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZFI0-0003wh-Rw; Tue, 08 Jul 2025 16:51:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uZE9b-0004LG-4N
 for grub-devel@gnu.org; Tue, 08 Jul 2025 15:38:59 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1uZE9W-0005FG-Fc
 for grub-devel@gnu.org; Tue, 08 Jul 2025 15:38:56 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5688XSsF013192;
 Tue, 8 Jul 2025 15:52:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=TZvDIi
 8LcrLzEdvLaag0z7EnWeXQqqPmCF+wzP5q5Zo=; b=M56SIfy99pkcWsTaByMXwd
 Kbu0jUuH8qbKRqtIHt11mP0E8rLCAkZELOTagmbuHOm682d19rlp1wQvhMwcDASV
 I5Vu8JJ+d6M+D3c4bNG8QgIjmc9/ICtm51AM/SQ7c+6sBqWbdntEbf+jqTvKAl4v
 UgvEnepihIdkJUb8KabN2NJmvOH8LfRqXRe701FDBcwzz/AiHJbhLB9g3m+BZa8V
 sm84rABdKwdGfgJJZvCovkDOCYScXhKB4hQb+7vJc2d5GSMJno88gDj4QG87e8xi
 LO0FtpsdjE7+gKJ/6HnfDhP0QXHa/YcQgDYlTWcZj73ixKIBLJOrmJZzELXyitJg
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puss0yja-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Jul 2025 15:52:50 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 568EDSld021525;
 Tue, 8 Jul 2025 15:52:49 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 47qectkvay-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Jul 2025 15:52:49 +0000
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 568Fqn8M27394564
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 8 Jul 2025 15:52:49 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EF5515805A;
 Tue,  8 Jul 2025 15:52:48 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A70615803F;
 Tue,  8 Jul 2025 15:52:48 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  8 Jul 2025 15:52:48 +0000 (GMT)
Message-ID: <d17fc06c-8cfa-4be3-8235-0178bd2a96c2@linux.ibm.com>
Date: Tue, 8 Jul 2025 11:52:48 -0400
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/7] tss2: Implement grub_tcg2_cap_pcr() for ieee1275
To: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, mchang@suse.com,
 patrick.colp@oracle.com
References: <20250708083135.14809-1-glin@suse.com>
 <20250708083135.14809-5-glin@suse.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20250708083135.14809-5-glin@suse.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Vaj3PEp9 c=1 sm=1 tr=0 ts=686d3ed2 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=Wb1JkmetP80A:10 a=iox4zFpeAAAA:8 a=OsIOnMl3jNzeOhcxBUMA:9
 a=QEXdDO2ut3YA:10 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-GUID: 2YYbbDR2W-p39ZqaQPWImDfNVKUOqjDa
X-Proofpoint-ORIG-GUID: 2YYbbDR2W-p39ZqaQPWImDfNVKUOqjDa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA4MDEzMyBTYWx0ZWRfX4hD5AtMYorZ1
 ZsnwSl4cmY15mbijlMaSYLkfQh7cYHhB5JIuYRGpmY0FD92M2CyZh7oxUckq24/0XR+yTHk/7AY
 Pr9KGusD7MhK8Sy6DX22WGATqBfHjjyxv6LvPmz3CdkynpfhVAm+4rUHLp62YAioPOa5pLuaOfP
 umSAU2zD/B1RmMeDrtYT7UGlP3I5GsDYBo0fw8Zur/CCaCx8A31n7xLsCRDv3ITw5BT4wXR1vSU
 A5kjj+Vg2MScqp6E91CgsuYO0zduQFY0z44KgfrkGB/1t0JGJILWcnZDSLtl3ZIVsSTzKm2+mbX
 NPv1csh3C/MjdzYgP1tXz752paqHetoIGRS55rIR3a2ynUXbEDBGXZlxMtde7wLX9TNJPXVLlCE
 ECOamR6sJVDML+aeliAnpx99VmPCDXUFA9GB8ocwgCLahT6e6UBgfzPaGPhWJQsH0eIWfKh7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-08_04,2025-07-07_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 mlxlogscore=999 suspectscore=0 clxscore=1015 adultscore=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 mlxscore=0
 spamscore=0 phishscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507080133
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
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

CgpPbiA3LzgvMjUgNDozMSBBTSwgR2FyeSBMaW4gd3JvdGU6Cj4gVGhpcyBjb21taXQgaW1wbGVt
ZW50cyBncnViX3RjZzJfY2FwX3BjcigpIGZvciBpZWVlMTI3NSB3aXRoIHRoZQo+IGZpcm13YXJl
IGZ1bmN0aW9uLCAyaGFzaC1leHQtbG9nLCB0byBleHRlbmQgdGhlIHRhcmdldCBQQ1Igd2l0aCBh
Cj4gU0VQQVJBVE9SIGV2ZW50IGFuZCByZWNvcmQgdGhlIGV2ZW50IGludG8gdGhlIFRQTSBldmVu
dCBsb2cuCj4gCj4gVG8gYXZvaWQgZHVwbGljYXRlIGNvZGUsIGlibXZ0cG1fMmhhc2hfZXh0X2xv
ZygpIGlzIG1vdmVkIHRvIHRjZzIuYwo+IGFuZCBleHBvcnRlZCBhcyBhIGdsb2JhbCBmdW5jdGlv
bi4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KPiAtLS0KPiAg
IGdydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12dHBtLmMgfCA1MiArKy0tLS0tLS0tLS0t
LS0tLS0tLS0KPiAgIGdydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jICAgICAgICAgfCA2NiAr
KysrKysrKysrKysrKysrKysrKysrKysrKysKPiAgIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS90cG0u
aCAgICAgICAgICAgfCAgNSArKwo+ICAgMyBmaWxlcyBjaGFuZ2VkLCA3NCBpbnNlcnRpb25zKCsp
LCA0OSBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2ll
ZWUxMjc1L2libXZ0cG0uYyBiL2dydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12dHBtLmMK
PiBpbmRleCA0OTU4YjA0YTkuLmQwZGRjMDZiMCAxMDA2NDQKPiAtLS0gYS9ncnViLWNvcmUvY29t
bWFuZHMvaWVlZTEyNzUvaWJtdnRwbS5jCj4gKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2llZWUx
Mjc1L2libXZ0cG0uYwo+IEBAIC0yNyw1MiArMjcsNiBAQAo+ICAgI2luY2x1ZGUgPGdydWIvbW0u
aD4KPiAgICNpbmNsdWRlIDxncnViL21pc2MuaD4KPiAgIAo+IC1zdGF0aWMgaW50Cj4gLWlibXZ0
cG1fMmhhc2hfZXh0X2xvZyAoZ3J1Yl91aW50OF90IHBjcmluZGV4LAo+IC0JCSAgICAgICBncnVi
X3VpbnQzMl90IGV2ZW50dHlwZSwKPiAtCQkgICAgICAgY29uc3QgY2hhciAqZGVzY3JpcHRpb24s
Cj4gLQkJICAgICAgIGdydWJfc2l6ZV90IGRlc2NyaXB0aW9uX3NpemUsCj4gLQkJICAgICAgIHZv
aWQgKmJ1ZiwgZ3J1Yl9zaXplX3Qgc2l6ZSkKPiAtewo+IC0gIHN0cnVjdCB0cG1fMmhhc2hfZXh0
X2xvZwo+IC0gIHsKPiAtICAgIHN0cnVjdCBncnViX2llZWUxMjc1X2NvbW1vbl9oZHIgY29tbW9u
Owo+IC0gICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgbWV0aG9kOwo+IC0gICAgZ3J1Yl9pZWVlMTI3
NV9jZWxsX3QgaWhhbmRsZTsKPiAtICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHNpemU7Cj4gLSAg
ICBncnViX2llZWUxMjc1X2NlbGxfdCBidWY7Cj4gLSAgICBncnViX2llZWUxMjc1X2NlbGxfdCBk
ZXNjcmlwdGlvbl9zaXplOwo+IC0gICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgZGVzY3JpcHRpb247
Cj4gLSAgICBncnViX2llZWUxMjc1X2NlbGxfdCBldmVudHR5cGU7Cj4gLSAgICBncnViX2llZWUx
Mjc1X2NlbGxfdCBwY3JpbmRleDsKPiAtICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGNhdGNoX3Jl
c3VsdDsKPiAtICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IHJjOwo+IC0gIH07Cj4gLSAgc3RydWN0
IHRwbV8yaGFzaF9leHRfbG9nIGFyZ3M7Cj4gLQo+IC0gIElOSVRfSUVFRTEyNzVfQ09NTU9OICgm
YXJncy5jb21tb24sICJjYWxsLW1ldGhvZCIsIDgsIDIpOwo+IC0gIGFyZ3MubWV0aG9kID0gKGdy
dWJfaWVlZTEyNzVfY2VsbF90KSAiMmhhc2gtZXh0LWxvZyI7Cj4gLSAgYXJncy5paGFuZGxlID0g
Z3J1Yl9pZWVlMTI3NV90cG1faWhhbmRsZTsKPiAtICBhcmdzLnBjcmluZGV4ID0gcGNyaW5kZXg7
Cj4gLSAgYXJncy5ldmVudHR5cGUgPSBldmVudHR5cGU7Cj4gLSAgYXJncy5kZXNjcmlwdGlvbiA9
IChncnViX2llZWUxMjc1X2NlbGxfdCkgZGVzY3JpcHRpb247Cj4gLSAgYXJncy5kZXNjcmlwdGlv
bl9zaXplID0gZGVzY3JpcHRpb25fc2l6ZTsKPiAtICBhcmdzLmJ1ZiA9IChncnViX2llZWUxMjc1
X2NlbGxfdCkgYnVmOwo+IC0gIGFyZ3Muc2l6ZSA9IChncnViX2llZWUxMjc1X2NlbGxfdCkgc2l6
ZTsKPiAtCj4gLSAgaWYgKElFRUUxMjc1X0NBTExfRU5UUllfRk4gKCZhcmdzKSA9PSAtMSkKPiAt
ICAgIHJldHVybiAtMTsKPiAtCj4gLSAgLyoKPiAtICAgKiBjYXRjaF9yZXN1bHQgaXMgc2V0IGlm
IGZpcm13YXJlIGRvZXMgbm90IHN1cHBvcnQgMmhhc2gtZXh0LWxvZwo+IC0gICAqIHJjIGlzIEdS
VUJfSUVFRTEyNzVfQ0VMTF9GQUxTRSAoMCkgb24gZmFpbHVyZQo+IC0gICAqLwo+IC0gIGlmICgo
YXJncy5jYXRjaF9yZXN1bHQpIHx8IGFyZ3MucmMgPT0gR1JVQl9JRUVFMTI3NV9DRUxMX0ZBTFNF
KQo+IC0gICAgcmV0dXJuIC0xOwo+IC0KPiAtICByZXR1cm4gMDsKPiAtfQo+IC0KPiAgIHN0YXRp
YyBncnViX2Vycl90Cj4gICB0cG0yX2xvZ19ldmVudCAodW5zaWduZWQgY2hhciAqYnVmLCBncnVi
X3NpemVfdCBzaXplLCBncnViX3VpbnQ4X3QgcGNyLAo+ICAgCQljb25zdCBjaGFyICpkZXNjcmlw
dGlvbikKPiBAQCAtODAsOSArMzQsOSBAQCB0cG0yX2xvZ19ldmVudCAodW5zaWduZWQgY2hhciAq
YnVmLCBncnViX3NpemVfdCBzaXplLCBncnViX3VpbnQ4X3QgcGNyLAo+ICAgICBzdGF0aWMgaW50
IGVycm9yX2Rpc3BsYXllZCA9IDA7Cj4gICAgIGludCByYzsKPiAgIAo+IC0gIHJjID0gaWJtdnRw
bV8yaGFzaF9leHRfbG9nIChwY3IsIEVWX0lQTCwKPiAtCQkJICAgICAgZGVzY3JpcHRpb24sIGdy
dWJfc3RybGVuKGRlc2NyaXB0aW9uKSArIDEsCj4gLQkJCSAgICAgIGJ1Ziwgc2l6ZSk7Cj4gKyAg
cmMgPSBncnViX2llZWUxMjc1X2libXZ0cG1fMmhhc2hfZXh0X2xvZyAocGNyLCBFVl9JUEwsCj4g
KwkJCQkJICAgIGRlc2NyaXB0aW9uLCBncnViX3N0cmxlbihkZXNjcmlwdGlvbikgKyAxLAo+ICsJ
CQkJCSAgICBidWYsIHNpemUpOwo+ICAgICBpZiAocmMgJiYgIWVycm9yX2Rpc3BsYXllZCkKPiAg
ICAgICB7Cj4gICAgICAgICBlcnJvcl9kaXNwbGF5ZWQrKzsKPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMgYi9ncnViLWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYwo+
IGluZGV4IDQwMTYxYzJmOS4uOTQ1YTM0NjliIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9saWIv
aWVlZTEyNzUvdGNnMi5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMKPiBA
QCAtNTYsNiArNTYsNTIgQEAgZ3J1Yl9pZWVlMTI3NV90cG1faW5pdCAodm9pZCkKPiAgICAgcmV0
dXJuIEdSVUJfRVJSX05PTkU7Cj4gICB9Cj4gICAKPiAraW50Cj4gK2dydWJfaWVlZTEyNzVfaWJt
dnRwbV8yaGFzaF9leHRfbG9nIChncnViX3VpbnQ4X3QgcGNyaW5kZXgsCj4gKwkJCQkgICAgIGdy
dWJfdWludDMyX3QgZXZlbnR0eXBlLAo+ICsJCQkJICAgICBjb25zdCBjaGFyICpkZXNjcmlwdGlv
biwKPiArCQkJCSAgICAgZ3J1Yl9zaXplX3QgZGVzY3JpcHRpb25fc2l6ZSwKPiArCQkJCSAgICAg
dm9pZCAqYnVmLCBncnViX3NpemVfdCBzaXplKQo+ICt7Cj4gKyAgc3RydWN0IHRwbV8yaGFzaF9l
eHRfbG9nCj4gKyAgewo+ICsgICAgc3RydWN0IGdydWJfaWVlZTEyNzVfY29tbW9uX2hkciBjb21t
b247Cj4gKyAgICBncnViX2llZWUxMjc1X2NlbGxfdCBtZXRob2Q7Cj4gKyAgICBncnViX2llZWUx
Mjc1X2NlbGxfdCBpaGFuZGxlOwo+ICsgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3Qgc2l6ZTsKPiAr
ICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGJ1ZjsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90
IGRlc2NyaXB0aW9uX3NpemU7Cj4gKyAgICBncnViX2llZWUxMjc1X2NlbGxfdCBkZXNjcmlwdGlv
bjsKPiArICAgIGdydWJfaWVlZTEyNzVfY2VsbF90IGV2ZW50dHlwZTsKPiArICAgIGdydWJfaWVl
ZTEyNzVfY2VsbF90IHBjcmluZGV4Owo+ICsgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgY2F0Y2hf
cmVzdWx0Owo+ICsgICAgZ3J1Yl9pZWVlMTI3NV9jZWxsX3QgcmM7Cj4gKyAgfTsKPiArICBzdHJ1
Y3QgdHBtXzJoYXNoX2V4dF9sb2cgYXJnczsKPiArCj4gKyAgSU5JVF9JRUVFMTI3NV9DT01NT04g
KCZhcmdzLmNvbW1vbiwgImNhbGwtbWV0aG9kIiwgOCwgMik7Cj4gKyAgYXJncy5tZXRob2QgPSAo
Z3J1Yl9pZWVlMTI3NV9jZWxsX3QpICIyaGFzaC1leHQtbG9nIjsKPiArICBhcmdzLmloYW5kbGUg
PSBncnViX2llZWUxMjc1X3RwbV9paGFuZGxlOwo+ICsgIGFyZ3MucGNyaW5kZXggPSBwY3JpbmRl
eDsKPiArICBhcmdzLmV2ZW50dHlwZSA9IGV2ZW50dHlwZTsKPiArICBhcmdzLmRlc2NyaXB0aW9u
ID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSBkZXNjcmlwdGlvbjsKPiArICBhcmdzLmRlc2NyaXB0
aW9uX3NpemUgPSBkZXNjcmlwdGlvbl9zaXplOwo+ICsgIGFyZ3MuYnVmID0gKGdydWJfaWVlZTEy
NzVfY2VsbF90KSBidWY7Cj4gKyAgYXJncy5zaXplID0gKGdydWJfaWVlZTEyNzVfY2VsbF90KSBz
aXplOwo+ICsKPiArICBpZiAoSUVFRTEyNzVfQ0FMTF9FTlRSWV9GTiAoJmFyZ3MpID09IC0xKQo+
ICsgICAgcmV0dXJuIC0xOwo+ICsKPiArICAvKgo+ICsgICAqIGNhdGNoX3Jlc3VsdCBpcyBzZXQg
aWYgZmlybXdhcmUgZG9lcyBub3Qgc3VwcG9ydCAyaGFzaC1leHQtbG9nCj4gKyAgICogcmMgaXMg
R1JVQl9JRUVFMTI3NV9DRUxMX0ZBTFNFICgwKSBvbiBmYWlsdXJlCj4gKyAgICovCj4gKyAgaWYg
KChhcmdzLmNhdGNoX3Jlc3VsdCkgfHwgYXJncy5yYyA9PSBHUlVCX0lFRUUxMjc1X0NFTExfRkFM
U0UpCj4gKyAgICByZXR1cm4gLTE7CgpOb3cgdGhlcmUgYXJlIHR3byBjYWxsZXJzIG9mIHRoaXMg
ZnVuY3Rpb24gdGhhdCBlYWNoIHdvdWxkIGNyZWF0ZSBhbiAKZXJyb3IgaGludGluZyBhdCB0aGUg
ZmlybXdhcmUgYmVpbmcgdG9vIG9sZCBpZiB0aGUgZmlybXdhcmUgY2FsbCBmYWlscy4gCkl0J3Mg
cHJvYmFibHkgd29ydGggcHV0dGluZyB0aGUgZ3J1Yl9lcnJvciBjYWxsIGludG8gdGhpcyBmdW5j
dGlvbiBoZXJlIAp0byBhdm9pZCByZXBsaWNhdGlvbi4KClRoZSByZXN0IGxvb2tzIGdvb2QuCgo+
ICsKPiArICByZXR1cm4gMDsKPiArfQo+ICsKPiAgIGdydWJfZXJyX3QKPiAgIGdydWJfdGNnMl9n
ZXRfbWF4X291dHB1dF9zaXplIChncnViX3NpemVfdCAqc2l6ZSkKPiAgIHsKPiBAQCAtMTU1LDMg
KzIwMSwyMyBAQCBncnViX3RjZzJfc3VibWl0X2NvbW1hbmQgKGdydWJfc2l6ZV90IGlucHV0X3Np
emUsCj4gICAKPiAgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gICB9Cj4gKwo+ICtncnViX2Vy
cl90Cj4gK2dydWJfdGNnMl9jYXBfcGNyIChncnViX3VpbnQ4X3QgcGNyKQo+ICt7Cj4gKyAgZ3J1
Yl91aW50OF90IHNlcGFyYXRvcls0XSA9IHswfTsKPiArICBzdGF0aWMgaW50IGVycm9yX2Rpc3Bs
YXllZCA9IDA7Cj4gKyAgaW50IHJjOwo+ICsKPiArICByYyA9IGdydWJfaWVlZTEyNzVfaWJtdnRw
bV8yaGFzaF9leHRfbG9nIChwY3IsIEVWX1NFUEFSQVRPUiwKPiArCQkJCQkgICAgc2VwYXJhdG9y
LCBzaXplb2Yoc2VwYXJhdG9yKSwKPiArCQkJCQkgICAgc2VwYXJhdG9yLCBzaXplb2Yoc2VwYXJh
dG9yKSk7Cj4gKyAgaWYgKHJjICYmICFlcnJvcl9kaXNwbGF5ZWQpCj4gKyAgICB7Cj4gKyAgICAg
IGVycm9yX2Rpc3BsYXllZCsrOwo+ICsgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJf
QkFEX0RFVklDRSwKPiArCQkJICIySEFTSC1FWFQtTE9HIGZhaWxlZDogRmlybXdhcmUgaXMgbGlr
ZWx5IHRvbyBvbGQuXG4iKTsKPiArICAgIH0KPiArCj4gKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7
Cj4gK30KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L3RwbS5oIGIvaW5jbHVk
ZS9ncnViL2llZWUxMjc1L3RwbS5oCj4gaW5kZXggZmU1Y2I0NzEzLi4wMTA2NTA3MWIgMTAwNjQ0
Cj4gLS0tIGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L3RwbS5oCj4gKysrIGIvaW5jbHVkZS9ncnVi
L2llZWUxMjc1L3RwbS5oCj4gQEAgLTI3LDQgKzI3LDkgQEAgZXh0ZXJuIGdydWJfaWVlZTEyNzVf
aWhhbmRsZV90IGdydWJfaWVlZTEyNzVfdHBtX2loYW5kbGU7Cj4gICAKPiAgIGV4dGVybiBncnVi
X2Vycl90IGdydWJfaWVlZTEyNzVfdHBtX2luaXQgKHZvaWQpOwo+ICAgCj4gK2V4dGVybiBpbnQg
Z3J1Yl9pZWVlMTI3NV9pYm12dHBtXzJoYXNoX2V4dF9sb2cgKGdydWJfdWludDhfdCBwY3JpbmRl
eCwKPiArCQkJCQkJZ3J1Yl91aW50MzJfdCBldmVudHR5cGUsCj4gKwkJCQkJCWNvbnN0IGNoYXIg
KmRlc2NyaXB0aW9uLAo+ICsJCQkJCQlncnViX3NpemVfdCBkZXNjcmlwdGlvbl9zaXplLAo+ICsJ
CQkJCQl2b2lkICpidWYsIGdydWJfc2l6ZV90IHNpemUpOwo+ICAgI2VuZGlmCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
