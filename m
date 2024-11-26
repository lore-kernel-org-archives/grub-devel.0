Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0FD9CD65538
	for <grub-devel@archiver.kernel.org>; Tue, 26 Nov 2024 17:55:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tFzmm-0005OI-7x; Tue, 26 Nov 2024 12:55:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFzml-0005O2-67
 for grub-devel@gnu.org; Tue, 26 Nov 2024 12:55:39 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFzmj-0004Iu-6Y
 for grub-devel@gnu.org; Tue, 26 Nov 2024 12:55:38 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQEAlTg021082;
 Tue, 26 Nov 2024 17:55:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=+o8JTa
 n/lk/hgpXqgGC19F1CxT/JBQJX1DJJaI//TaY=; b=H1ydS4VltELWtdGiRlq1XR
 f7qzcHvi8iIq/qhOPgNh2fSQvLLbe47eQYsU47plTZeqjyRMt3fyg/W6jPHzCvOT
 /WXuRZLvnsZOLDc+n+tUzhQDg2Lul4OgQMzBXMjiIHjYNV8MH8EpGKeR4Gh+44Ac
 qR7f4blfCLHV8dygbszi4g7gvZLwyk0hbxRhl2RUR7CluRDOY1JdQm7Hcr5dPyvg
 SFeY1N9BFccGqEca+l8zPAPZGz82m5UM5QSSfd1T5mbpNYFb90VLss/ULprbvbJb
 ut3ukFO3wAVU5s9iqyPcgxItVW7QWh0awhaaX5kctf540vAtboTnJVN4X49pFMwg
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43387byf9b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 17:55:35 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4AQH3fOH000843;
 Tue, 26 Nov 2024 17:55:33 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 433sryde0h-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 26 Nov 2024 17:55:33 +0000
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com
 [10.241.53.103])
 by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4AQHtX7f29360784
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 26 Nov 2024 17:55:33 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2F9F358056;
 Tue, 26 Nov 2024 17:55:33 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DCC6258052;
 Tue, 26 Nov 2024 17:55:32 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 26 Nov 2024 17:55:32 +0000 (GMT)
Message-ID: <51420a76-1fc8-4f05-b86b-f5eb94137534@linux.ibm.com>
Date: Tue, 26 Nov 2024 12:55:32 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/5] ieee1275/tcg2: Refactor grub_ieee1275_tpm_init
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>
Cc: glin@suse.com, avnish@linux.ibm.com
References: <20241125224142.1531174-1-stefanb@linux.ibm.com>
 <20241125224142.1531174-4-stefanb@linux.ibm.com>
 <20241126144455.hajghpmveqladhtb@tomti.i.net-space.pl>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20241126144455.hajghpmveqladhtb@tomti.i.net-space.pl>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: a4Kw2eexUoMuEsTI_VhexbIbQhxKH3ll
X-Proofpoint-ORIG-GUID: a4Kw2eexUoMuEsTI_VhexbIbQhxKH3ll
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 mlxlogscore=999 impostorscore=0 mlxscore=0 lowpriorityscore=0 phishscore=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 bulkscore=0
 clxscore=1015 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2411260139
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.931, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiAxMS8yNi8yNCA5OjQ0IEFNLCBEYW5pZWwgS2lwZXIgd3JvdGU6Cj4gT24gTW9uLCBOb3Yg
MjUsIDIwMjQgYXQgMDU6NDE6NDBQTSAtMDUwMCwgU3RlZmFuIEJlcmdlciB3cm90ZToKPj4gTW92
ZSB0cG1fZ2V0X3RwbV92ZXJzaW9uIGludG8gZ3J1Yl9pZWVlMTI3NV90cG1faW5pdCBhbmQgaW52
YWxpZGF0ZQo+IAo+IHMvdHBtX2dldF90cG1fdmVyc2lvbi90cG1fZ2V0X3RwbV92ZXJzaW9uKCkv
Cj4gcy9ncnViX2llZWUxMjc1X3RwbV9pbml0L2dydWJfaWVlZTEyNzVfdHBtX2luaXQoKS8KPiAK
Pj4gZ3J1Yl9pZWVlMTI3NV90cG1faWhhbmRsZSBpbiBjYXNlIG5vIFRQTSAyIGNvdWxkIGJlIGRl
dGVjdGVkLiBUcnkgdGhlCj4+IGluaXRpYWxpemF0aW9uIG9ubHkgb25jZS4gVXNlIHRoZSBncnVi
X2llZWUxMjc1X3RwbV9paGFuZGxlIGFzCj4gCj4gQ291bGQgeW91IGV4cGxhaW4gd2h5IHlvdSBj
aGFuZ2UgbG9naWMgaGVyZT8gSSBhbSBub3QgYWdhaW5zdCB0aGF0IGJ1dAo+IEkgdGhpbmsgaXQg
c2hvdWxkIGJlIGNsYXJpZmllZCB3aHkuLi4KCk9rLCB3aWxsIGRvLiBJdCdzIGJhc2ljYWxseSB0
byBlbnN1cmUgdGhhdCBncnViX3RwbV9wcmVzZW50KCkgYWx3YXlzIApyZXR1cm5zIHRoZSBzYW1l
IHJlc3VsdCBmb3IgdGhpcyBoZXJlOgoKR1JVQl9NT0RfSU5JVCAodHBtKQp7CiAgIC8qCiAgICAq
IEV2ZW4gdGhvdWdoIHRoaXMgbm93IGNhbGxzIGlibXZ0cG0ncyBncnViX3RwbV9wcmVzZW50KCkg
ZnJvbSAKR1JVQl9NT0RfSU5JVCgpLAogICAgKiBpdCBkb2VzIHNlZW0gdG8gY2FsbCBpdCBsYXRl
IGVub3VnaCBpbiB0aGUgaW5pdGlhbGl6YXRpb24gc2VxdWVuY2Ugc28KICAgICogdGhhdCB3aGF0
ZXZlciBkaXNjb3ZlcmVkICJkZXZpY2Ugbm9kZXMiIGJlZm9yZSB0aGlzIEdSVUJfTU9EX0lOSVQo
KSBpcwogICAgKiBjYWxsZWQsIGVuYWJsZXMgdGhlIGlibXZ0cG0gZHJpdmVyIHRvIHNlZSB0aGUg
ZGV2aWNlIG5vZGVzLgogICAgKi8KICAgaWYgKCFncnViX3RwbV9wcmVzZW50KCkpCiAgICAgcmV0
dXJuOwogICBncnViX3ZlcmlmaWVyX3JlZ2lzdGVyICgmZ3J1Yl90cG1fdmVyaWZpZXIpOwp9CgpH
UlVCX01PRF9GSU5JICh0cG0pCnsKICAgaWYgKCFncnViX3RwbV9wcmVzZW50KCkpCiAgICAgcmV0
dXJuOwogICBncnViX3ZlcmlmaWVyX3VucmVnaXN0ZXIgKCZncnViX3RwbV92ZXJpZmllcik7Cn0K
Cgo+IAo+PiBpbmRpY2F0b3IgZm9yIGFuIGF2YWlsYWJsZSBUUE0gaW5zdGVhZCBvZiBncnViX2ll
ZWUxMjc1X3RwbV92ZXJzaW9uLAo+PiB3aGljaCBjYW4gbm93IGJlIHJlbW92ZWQuCj4+Cj4+IFNp
Z25lZC1vZmYtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KPj4gLS0t
Cj4+ICAgZ3J1Yi1jb3JlL2NvbW1hbmRzL2llZWUxMjc1L2libXZ0cG0uYyB8ICAyICstCj4+ICAg
Z3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMgICAgICAgICB8IDQzICsrKysrKysrKysrLS0t
LS0tLS0tLS0tLS0tLQo+PiAgIGluY2x1ZGUvZ3J1Yi9pZWVlMTI3NS90cG0uaCAgICAgICAgICAg
fCAgMSAtCj4+ICAgMyBmaWxlcyBjaGFuZ2VkLCAxOCBpbnNlcnRpb25zKCspLCAyOCBkZWxldGlv
bnMoLSkKPj4KPj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12
dHBtLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvaWVlZTEyNzUvaWJtdnRwbS5jCj4+IGluZGV4IDI4
NDY3MzIxNy4uMTY1NTJiMTM2IDEwMDY0NAo+PiAtLS0gYS9ncnViLWNvcmUvY29tbWFuZHMvaWVl
ZTEyNzUvaWJtdnRwbS5jCj4+ICsrKyBiL2dydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12
dHBtLmMKPj4gQEAgLTEwMCw3ICsxMDAsNyBAQCBncnViX3RwbV9tZWFzdXJlICh1bnNpZ25lZCBj
aGFyICpidWYsIGdydWJfc2l6ZV90IHNpemUsIGdydWJfdWludDhfdCBwY3IsCj4+ICAgICBncnVi
X2RwcmludGYgKCJ0cG0iLCAibG9nX2V2ZW50LCBwY3IgPSAlZCwgc2l6ZSA9IDB4JSIgUFJJeEdS
VUJfU0laRSAiLCAlc1xuIiwKPj4gICAJCXBjciwgc2l6ZSwgZGVzY3JpcHRpb24pOwo+Pgo+PiAt
ICBpZiAoZ3J1Yl9pZWVlMTI3NV90cG1fdmVyc2lvbiA9PSAyKQo+PiArICBpZiAoZ3J1Yl9pZWVl
MTI3NV90cG1faWhhbmRsZSAhPSBJRUVFMTI3NV9JSEFORExFX0lOVkFMSUQpCj4+ICAgICAgIHJl
dHVybiB0cG0yX2xvZ19ldmVudCAoYnVmLCBzaXplLCBwY3IsIGRlc2NyaXB0aW9uKTsKPj4KPj4g
ICAgIHJldHVybiBHUlVCX0VSUl9OT05FOwo+PiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9p
ZWVlMTI3NS90Y2cyLmMgYi9ncnViLWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYwo+PiBpbmRleCA4
YzQzMDZhZTguLjhmMjliM2MxZSAxMDA2NDQKPj4gLS0tIGEvZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3
NS90Y2cyLmMKPj4gKysrIGIvZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMKPj4gQEAgLTIz
LDM5ICsyMywzMCBAQAo+PiAgICNpbmNsdWRlIDxncnViL21tLmg+Cj4+ICAgI2luY2x1ZGUgPGdy
dWIvbWlzYy5oPgo+Pgo+PiAtZ3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QgZ3J1Yl9pZWVlMTI3NV90
cG1faWhhbmRsZTsKPj4gLWdydWJfdWludDhfdCBncnViX2llZWUxMjc1X3RwbV92ZXJzaW9uOwo+
PiAtCj4+IC1zdGF0aWMgdm9pZAo+PiAtdHBtX2dldF90cG1fdmVyc2lvbiAodm9pZCkKPj4gLXsK
Pj4gLSAgZ3J1Yl9pZWVlMTI3NV9waGFuZGxlX3QgdnRwbTsKPj4gLSAgY2hhciBidWZmZXJbMjBd
Owo+PiAtCj4+IC0gIGlmICghZ3J1Yl9pZWVlMTI3NV9maW5kZGV2aWNlICgiL3ZkZXZpY2UvdnRw
bSIsICZ2dHBtKSAmJgo+PiAtICAgICAgIWdydWJfaWVlZTEyNzVfZ2V0X3Byb3BlcnR5ICh2dHBt
LCAiY29tcGF0aWJsZSIsIGJ1ZmZlciwKPj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBzaXplb2YgKGJ1ZmZlciksIE5VTEwpICYmCj4+IC0gICAgICAhZ3J1Yl9zdHJjbXAgKGJ1
ZmZlciwgIklCTSx2dHBtMjAiKSkKPj4gLSAgICBncnViX2llZWUxMjc1X3RwbV92ZXJzaW9uID0g
MjsKPj4gLX0KPj4gK2dydWJfaWVlZTEyNzVfaWhhbmRsZV90IGdydWJfaWVlZTEyNzVfdHBtX2lo
YW5kbGUgPSBJRUVFMTI3NV9JSEFORExFX0lOVkFMSUQ7Cj4+Cj4+ICAgZ3J1Yl9lcnJfdAo+PiAg
IGdydWJfaWVlZTEyNzVfdHBtX2luaXQgKHZvaWQpCj4+ICAgewo+PiAtICBzdGF0aWMgaW50IGlu
aXRfc3VjY2VzcyA9IDA7Cj4+ICsgIGdydWJfaWVlZTEyNzVfcGhhbmRsZV90IHZ0cG07Cj4+ICsg
IHN0YXRpYyBpbnQgaW5pdF90cmllZCA9IDA7Cj4gCj4gV2UgaGF2ZSBhIGJvb2wgaW4gdGhlIEdS
VUIuIFBsZWFzZSB1c2UgaXQuLi4KPiAKPj4gKyAgY2hhciBidWZmZXJbMjBdOwo+Pgo+PiAtICBp
ZiAoIWluaXRfc3VjY2VzcykKPj4gKyAgaWYgKCFpbml0X3RyaWVkKQo+PiAgICAgICB7Cj4+IC0g
ICAgICBpZiAoZ3J1Yl9pZWVlMTI3NV9vcGVuICgiL3ZkZXZpY2UvdnRwbSIsICZncnViX2llZWUx
Mjc1X3RwbV9paGFuZGxlKSA8IDApCj4+IC0Jewo+PiAtCSAgZ3J1Yl9pZWVlMTI3NV90cG1faWhh
bmRsZSA9IElFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRDsKPj4gLQkgIHJldHVybiBHUlVCX0VSUl9V
TktOT1dOX0RFVklDRTsKPj4gLQl9Cj4+IC0KPj4gLSAgICAgIGluaXRfc3VjY2VzcyA9IDE7Cj4+
IC0KPj4gLSAgICAgIHRwbV9nZXRfdHBtX3ZlcnNpb24gKCk7Cj4+ICsgICAgICBpbml0X3RyaWVk
ID0gMTsKPj4gKwo+PiArICAgICAgaWYgKGdydWJfaWVlZTEyNzVfb3BlbiAoIi92ZGV2aWNlL3Z0
cG0iLAo+PiArCQkJICAgICAgJmdydWJfaWVlZTEyNzVfdHBtX2loYW5kbGUpIDwgMCB8fAo+IAo+
IFlvdSBkbyBub3QgbmVlZCB3cmFwIHRoaXMgbGluZS4uLgo+IAo+PiArCSAgZ3J1Yl9pZWVlMTI3
NV9maW5kZGV2aWNlICgiL3ZkZXZpY2UvdnRwbSIsICZ2dHBtKSB8fAo+PiArCSAgZ3J1Yl9pZWVl
MTI3NV9nZXRfcHJvcGVydHkgKHZ0cG0sICJjb21wYXRpYmxlIiwgYnVmZmVyLAo+PiArCQkJCSAg
ICAgIHNpemVvZiAoYnVmZmVyKSwgTlVMTCkgfHwKPiAKPiBTYW1lIGhlcmUuLi4KPiAKPj4gKwkg
IGdydWJfc3RyY21wIChidWZmZXIsICJJQk0sdnRwbTIwIikpCj4gCj4gU2hvdWxkIG5vdCB5b3Ug
Y2FsbCBncnViX2llZWUxMjc1X2Nsb3NlKCkgYmVmb3JlIGludmFsaWRhdGluZwo+IGdydWJfaWVl
ZTEyNzVfdHBtX2loYW5kbGU/Cj4gCj4+ICsJZ3J1Yl9pZWVlMTI3NV90cG1faWhhbmRsZSA9IElF
RUUxMjc1X0lIQU5ETEVfSU5WQUxJRDsKPj4gICAgICAgfQo+Pgo+PiArICBpZiAoZ3J1Yl9pZWVl
MTI3NV90cG1faWhhbmRsZSA9PSBJRUVFMTI3NV9JSEFORExFX0lOVkFMSUQpCj4+ICsgICAgcmV0
dXJuIEdSVUJfRVJSX1VOS05PV05fREVWSUNFOwo+PiArCj4+ICAgICByZXR1cm4gR1JVQl9FUlJf
Tk9ORTsKPj4gICB9Cj4gCj4gRGFuaWVsCj4gCj4gX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KPiBHcnViLWRldmVsIG1haWxpbmcgbGlzdAo+IEdydWItZGV2
ZWxAZ251Lm9yZwo+IGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWIt
ZGV2ZWwKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
