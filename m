Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 79292C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 21:03:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvO3J-0002VE-0g; Fri, 12 Apr 2024 17:03:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvO3G-0002Uh-Ry
 for grub-devel@gnu.org; Fri, 12 Apr 2024 17:03:14 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1rvO3D-0000fd-Jl
 for grub-devel@gnu.org; Fri, 12 Apr 2024 17:03:13 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CGvX86007554; Fri, 12 Apr 2024 21:03:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=OiEQ91evnr1T4sLJbXAju5F5bJH2atL3eZSAGPNSBzU=;
 b=PLwkLkSEGpSFMo1gKLA14KJYaKaXsLBWdz1x0ddwTZTiO8daBnQ6wLmXGMu1NX2wlC3i
 WQ4o/FC1ZGdGxsx18bd5D+3f1nRVWWu39FE6JrDeDU9ytPPwvYZl3yAd0RUe8Q1vXsVK
 Ye+HKYFbEE/GXWHTscAolAvNYc7fGjmuPwWky6P6LxgjmSh9i/pLerusVLb7A3zcN+oH
 AO3tnuEQi5rLbrws/GJ9K2p584H8hU4xjah0GbkqHjvHMXcnUUNBDGesuzNuU+MX8VwP
 3mpZuX/EHph24xHXLTgRL/kzukI47grVSWRPDoW5wl4u13t47gdJM0Umn+dYqQhotioe AQ== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf8wsgek0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 21:03:08 +0000
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 43CL38mO005500;
 Fri, 12 Apr 2024 21:03:08 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3xf8wsgejx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 21:03:07 +0000
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 43CIjg3r016990; Fri, 12 Apr 2024 21:03:07 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3xbke33tjq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 12 Apr 2024 21:03:07 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 43CL34OA30016238
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 12 Apr 2024 21:03:06 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 62FEF58068;
 Fri, 12 Apr 2024 21:03:04 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9B96E5806A;
 Fri, 12 Apr 2024 21:03:02 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 12 Apr 2024 21:03:02 +0000 (GMT)
Message-ID: <34e273a6-3470-4235-8b64-32fefeeeec73@linux.ibm.com>
Date: Fri, 12 Apr 2024 17:03:01 -0400
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 19/20] tpm2: Enable tpm2 module for grub-emu
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com,
 jaredz@redhat.com, development@efficientek.com, jejb@linux.ibm.com,
 mchang@suse.com, patrick.colp@oracle.com
References: <20240412084000.4864-1-glin@suse.com>
 <20240412084000.4864-20-glin@suse.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20240412084000.4864-20-glin@suse.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: _85NTx74PgHqUqtA8lbFKLW8CVbK_37r
X-Proofpoint-GUID: O_jpDLlsyJ4k6qU6g3riDhfW68S3FUyj
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.1011,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-04-12_17,2024-04-09_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 mlxlogscore=999
 phishscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0 impostorscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2404010000 definitions=main-2404120151
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

CgpPbiA0LzEyLzI0IDA0OjM5LCBHYXJ5IExpbiB2aWEgR3J1Yi1kZXZlbCB3cm90ZToKPiBBcyBh
IHByZXBhcmF0aW9uIHRvIHRlc3QgVFBNIDIuMCBUU1Mgc3RhY2sgd2l0aCBncnViLWVtdSwgdGhl
IG5ldwo+IG9wdGlvbiwgLS10cG0tZGV2aWNlLCBpcyBpbnRyb2R1Y2VkIHRvIHNwZWNpZnkgdGhl
IFRQTSBkZXZpY2UgZm9yCj4gZ3J1Yi1lbXUgc28gdGhhdCBncnViLWVtdSBjYW4gc2hhcmUgdGhl
IGVtdWxhdGVkIFRQTSBkZXZpY2Ugd2l0aAo+IHRoZSBob3N0Lgo+IAo+IFNpbmNlIGdydWItZW11
IGNhbiBkaXJlY3RseSBhY2Nlc3MgdGhlIGRldmljZSBub2RlIG9uIGhvc3QsIGl0J3MgZWFzeSB0
bwo+IGltcGxlbWVudCB0aGUgZXNzZW50aWFsIFRDRzIgY29tbWFuZCBzdWJtaXNzaW9uIGZ1bmN0
aW9uIHdpdGggdGhlCj4gcmVhZC93cml0ZSBmdW5jdGlvbnMgYW5kIGVuYWJsZSB0cG0yIG1vZHVs
ZSBmb3IgZ3J1Yi1lbXUsIHNvIHRoYXQgd2UgY2FuCj4gZnVydGhlciB0ZXN0IFRQTSBrZXkgdW5z
ZWFsaW5nIHdpdGggZ3J1Yi1lbXUuCj4gCj4gU2lnbmVkLW9mZi1ieTogR2FyeSBMaW4gPGdsaW5A
c3VzZS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5j
b20+Cgo+IC0tLQo+ICAgZ3J1Yi1jb3JlL01ha2VmaWxlLmNvcmUuZGVmIHwgIDIgKysKPiAgIGdy
dWItY29yZS9rZXJuL2VtdS9tYWluLmMgICB8IDExICsrKysrKystCj4gICBncnViLWNvcmUva2Vy
bi9lbXUvbWlzYy5jICAgfCA1MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysK
PiAgIGdydWItY29yZS90cG0yL3RjZzItZW11LmMgICB8IDUyICsrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysKPiAgIGluY2x1ZGUvZ3J1Yi9lbXUvbWlzYy5oICAgICB8ICA1ICsr
KysKPiAgIDUgZmlsZXMgY2hhbmdlZCwgMTIwIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkK
PiAgIGNyZWF0ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvdHBtMi90Y2cyLWVtdS5jCj4gCj4gZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiBiL2dydWItY29yZS9NYWtlZmls
ZS5jb3JlLmRlZgo+IGluZGV4IGU5MzdmNjUzOC4uOTYyMDkwZDJjIDEwMDY0NAo+IC0tLSBhL2dy
dWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgo+ICsrKyBiL2dydWItY29yZS9NYWtlZmlsZS5jb3Jl
LmRlZgo+IEBAIC0yNTY3LDcgKzI1NjcsOSBAQCBtb2R1bGUgPSB7Cj4gICAgIGNvbW1vbiA9IHRw
bTIvdHBtMmtleS5jOwo+ICAgICBjb21tb24gPSB0cG0yL3RwbTJrZXlfYXNuMV90YWIuYzsKPiAg
ICAgZWZpID0gdHBtMi90Y2cyLmM7Cj4gKyAgZW11ID0gdHBtMi90Y2cyLWVtdS5jOwo+ICAgICBl
bmFibGUgPSBlZmk7Cj4gKyAgZW5hYmxlID0gZW11Owo+ICAgfTsKPiAgIAo+ICAgbW9kdWxlID0g
ewo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9lbXUvbWFpbi5jIGIvZ3J1Yi1jb3JlL2tl
cm4vZW11L21haW4uYwo+IGluZGV4IDg1NWIxMWMzZC4uYzEwODM4NjEzIDEwMDY0NAo+IC0tLSBh
L2dydWItY29yZS9rZXJuL2VtdS9tYWluLmMKPiArKysgYi9ncnViLWNvcmUva2Vybi9lbXUvbWFp
bi5jCj4gQEAgLTU1LDcgKzU1LDcgQEAKPiAgIHN0YXRpYyBqbXBfYnVmIG1haW5fZW52Owo+ICAg
Cj4gICAvKiBTdG9yZSB0aGUgcHJlZml4IHNwZWNpZmllZCBieSBhbiBhcmd1bWVudC4gICovCj4g
LXN0YXRpYyBjaGFyICpyb290X2RldiA9IE5VTEwsICpkaXIgPSBOVUxMOwo+ICtzdGF0aWMgY2hh
ciAqcm9vdF9kZXYgPSBOVUxMLCAqZGlyID0gTlVMTCwgKnRwbV9kZXYgPSBOVUxMOwo+ICAgCj4g
ICBncnViX2FkZHJfdCBncnViX21vZGJhc2UgPSAwOwo+ICAgCj4gQEAgLTEwOCw2ICsxMDgsNyBA
QCBzdGF0aWMgc3RydWN0IGFyZ3Bfb3B0aW9uIG9wdGlvbnNbXSA9IHsKPiAgICAgeyJ2ZXJib3Nl
IiwgICAgICd2JywgMCwgICAgICAwLCBOXygicHJpbnQgdmVyYm9zZSBtZXNzYWdlcy4iKSwgMH0s
Cj4gICAgIHsiaG9sZCIsICAgICAnSCcsIE5fKCJTRUNTIiksICAgICAgT1BUSU9OX0FSR19PUFRJ
T05BTCwgTl8oIndhaXQgdW50aWwgYSBkZWJ1Z2dlciB3aWxsIGF0dGFjaCIpLCAwfSwKPiAgICAg
eyJrZXhlYyIsICAgICAgICdYJywgMCwgICAgICAwLCBOXygidXNlIGtleGVjIHRvIGJvb3QgTGlu
dXgga2VybmVscyB2aWEgc3lzdGVtY3RsIChwYXNzIHR3aWNlIHRvIGVuYWJsZSBkYW5nZXJvdXMg
ZmFsbGJhY2sgdG8gbm9uLXN5c3RlbWN0bCkuIiksIDB9LAo+ICsgIHsidHBtLWRldmljZSIsICAn
dCcsIE5fKCJERVYiKSwgMCwgTl8oIlNldCBUUE0gZGV2aWNlLiIpLCAwfSwKPiAgICAgeyAwLCAw
LCAwLCAwLCAwLCAwIH0KPiAgIH07Cj4gICAKPiBAQCAtMTY4LDYgKzE2OSwxMCBAQCBhcmdwX3Bh
cnNlciAoaW50IGtleSwgY2hhciAqYXJnLCBzdHJ1Y3QgYXJncF9zdGF0ZSAqc3RhdGUpCj4gICAg
ICAgY2FzZSAnWCc6Cj4gICAgICAgICBncnViX3V0aWxfc2V0X2tleGVjdXRlICgpOwo+ICAgICAg
ICAgYnJlYWs7Cj4gKyAgICBjYXNlICd0JzoKPiArICAgICAgZnJlZSAodHBtX2Rldik7Cj4gKyAg
ICAgIHRwbV9kZXYgPSB4c3RyZHVwIChhcmcpOwo+ICsgICAgICBicmVhazsKPiAgIAo+ICAgICAg
IGNhc2UgQVJHUF9LRVlfQVJHOgo+ICAgICAgICAgewo+IEBAIC0yNzYsNiArMjgxLDkgQEAgbWFp
biAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKPiAgIAo+ICAgICBkaXIgPSB4c3RyZHVwIChkaXIp
Owo+ICAgCj4gKyAgaWYgKHRwbV9kZXYpCj4gKyAgICBncnViX3V0aWxfdHBtX29wZW4gKHRwbV9k
ZXYpOwo+ICsKPiAgICAgLyogU3RhcnQgR1JVQiEgICovCj4gICAgIGlmIChzZXRqbXAgKG1haW5f
ZW52KSA9PSAwKQo+ICAgICAgIGdydWJfbWFpbiAoKTsKPiBAQCAtMjgzLDYgKzI5MSw3IEBAIG1h
aW4gKGludCBhcmdjLCBjaGFyICphcmd2W10pCj4gICAgIGdydWJfZmluaV9hbGwgKCk7Cj4gICAg
IGdydWJfaG9zdGZzX2ZpbmkgKCk7Cj4gICAgIGdydWJfaG9zdF9maW5pICgpOwo+ICsgIGdydWJf
dXRpbF90cG1fY2xvc2UgKCk7Cj4gICAKPiAgICAgZ3J1Yl9tYWNoaW5lX2ZpbmkgKEdSVUJfTE9B
REVSX0ZMQUdfTk9SRVRVUk4pOwo+ICAgCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2Vt
dS9taXNjLmMgYi9ncnViLWNvcmUva2Vybi9lbXUvbWlzYy5jCj4gaW5kZXggNTIxMjIwYjQ5Li4x
ZGIyNGZkZTcgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZW11L21pc2MuYwo+ICsrKyBi
L2dydWItY29yZS9rZXJuL2VtdS9taXNjLmMKPiBAQCAtMjgsNiArMjgsOCBAQAo+ICAgI2luY2x1
ZGUgPHN0cmluZy5oPgo+ICAgI2luY2x1ZGUgPHN5cy90aW1lLmg+Cj4gICAjaW5jbHVkZSA8c3lz
L3R5cGVzLmg+Cj4gKyNpbmNsdWRlIDxzeXMvc3RhdC5oPgo+ICsjaW5jbHVkZSA8ZmNudGwuaD4K
PiAgIAo+ICAgI2luY2x1ZGUgPGdydWIvbW0uaD4KPiAgICNpbmNsdWRlIDxncnViL2Vyci5oPgo+
IEBAIC00MSw2ICs0Myw4IEBACj4gICBpbnQgdmVyYm9zaXR5Owo+ICAgaW50IGtleGVjdXRlOwo+
ICAgCj4gK3N0YXRpYyBpbnQgZ3J1Yl91dGlsX3RwbV9mZCA9IC0xOwo+ICsKPiAgIHZvaWQKPiAg
IGdydWJfdXRpbF93YXJuIChjb25zdCBjaGFyICpmbXQsIC4uLikKPiAgIHsKPiBAQCAtMjMwLDMg
KzIzNCw1MCBAQCBncnViX3V0aWxfZ2V0X2tleGVjdXRlICh2b2lkKQo+ICAgewo+ICAgICByZXR1
cm4ga2V4ZWN1dGU7Cj4gICB9Cj4gKwo+ICtncnViX2Vycl90Cj4gK2dydWJfdXRpbF90cG1fb3Bl
biAoY29uc3QgY2hhciAqdHBtX2RldikKPiArewo+ICsgIGlmIChncnViX3V0aWxfdHBtX2ZkICE9
IC0xKQo+ICsgICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gKwo+ICsgIGdydWJfdXRpbF90cG1f
ZmQgPSBvcGVuICh0cG1fZGV2LCBPX1JEV1IpOwo+ICsgIGlmIChncnViX3V0aWxfdHBtX2ZkID09
IC0xKQo+ICsgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgb3BlbiBUUE0gZGV2aWNlICcl
cyc6ICVzIiksIHRwbV9kZXYsIHN0cmVycm9yIChlcnJubykpOwo+ICsKPiArICByZXR1cm4gR1JV
Ql9FUlJfTk9ORTsKPiArfQo+ICsKPiArZ3J1Yl9lcnJfdAo+ICtncnViX3V0aWxfdHBtX2Nsb3Nl
ICh2b2lkKQo+ICt7Cj4gKyAgaW50IGVycjsKPiArCj4gKyAgaWYgKGdydWJfdXRpbF90cG1fZmQg
PT0gLTEpCj4gKyAgICByZXR1cm4gR1JVQl9FUlJfTk9ORTsKPiArCj4gKyAgZXJyID0gY2xvc2Ug
KGdydWJfdXRpbF90cG1fZmQpOwo+ICsgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKPiArICAg
IGdydWJfdXRpbF9lcnJvciAoXygiY2Fubm90IGNsb3NlIFRQTSBkZXZpY2U6ICVzIiksIHN0cmVy
cm9yIChlcnJubykpOwo+ICsKPiArICBncnViX3V0aWxfdHBtX2ZkID0gLTE7Cj4gKyAgcmV0dXJu
IEdSVUJfRVJSX05PTkU7Cj4gK30KPiArCj4gK2dydWJfc2l6ZV90Cj4gK2dydWJfdXRpbF90cG1f
cmVhZCAodm9pZCAqb3V0cHV0LCBncnViX3NpemVfdCBzaXplKQo+ICt7Cj4gKyAgaWYgKGdydWJf
dXRpbF90cG1fZmQgPT0gLTEpCj4gKyAgICByZXR1cm4gLTE7Cj4gKwo+ICsgIHJldHVybiByZWFk
IChncnViX3V0aWxfdHBtX2ZkLCBvdXRwdXQsIHNpemUpOwo+ICt9Cj4gKwo+ICtncnViX3NpemVf
dAo+ICtncnViX3V0aWxfdHBtX3dyaXRlIChjb25zdCB2b2lkICppbnB1dCwgZ3J1Yl9zaXplX3Qg
c2l6ZSkKPiArewo+ICsgIGlmIChncnViX3V0aWxfdHBtX2ZkID09IC0xKQo+ICsgICAgcmV0dXJu
IC0xOwo+ICsKPiArICByZXR1cm4gd3JpdGUgKGdydWJfdXRpbF90cG1fZmQsIGlucHV0LCBzaXpl
KTsKPiArfQo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvdHBtMi90Y2cyLWVtdS5jIGIvZ3J1Yi1j
b3JlL3RwbTIvdGNnMi1lbXUuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAw
MDAwLi4wZDdiOGIxNmUKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvZ3J1Yi1jb3JlL3RwbTIvdGNn
Mi1lbXUuYwo+IEBAIC0wLDAgKzEsNTIgQEAKPiArLyoKPiArICogIEdSVUIgIC0tICBHUmFuZCBV
bmlmaWVkIEJvb3Rsb2FkZXIKPiArICogIENvcHlyaWdodCAoQykgMjAyNCBTVVNFIExMQwo+ICsg
Kgo+ICsgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlzdHJpYnV0ZSBpdCBh
bmQvb3IgbW9kaWZ5Cj4gKyAqICBpdCB1bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFs
IFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQo+ICsgKiAgdGhlIEZyZWUgU29mdHdhcmUg
Rm91bmRhdGlvbiwgZWl0aGVyIHZlcnNpb24gMyBvZiB0aGUgTGljZW5zZSwgb3IKPiArICogIChh
dCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCj4gKyAqCj4gKyAqICBHUlVCIGlzIGRp
c3RyaWJ1dGVkIGluIHRoZSBob3BlIHRoYXQgaXQgd2lsbCBiZSB1c2VmdWwsCj4gKyAqICBidXQg
V0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBv
Zgo+ICsgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElDVUxBUiBQVVJQ
T1NFLiAgU2VlIHRoZQo+ICsgKiAgR05VIEdlbmVyYWwgUHVibGljIExpY2Vuc2UgZm9yIG1vcmUg
ZGV0YWlscy4KPiArICoKPiArICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkgb2Yg
dGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlCj4gKyAqICBhbG9uZyB3aXRoIEdSVUIuICBJ
ZiBub3QsIHNlZSA8aHR0cDovL3d3dy5nbnUub3JnL2xpY2Vuc2VzLz4uCj4gKyAqLwo+ICsKPiAr
I2luY2x1ZGUgPGdydWIvZWZpL2FwaS5oPgo+ICsjaW5jbHVkZSA8Z3J1Yi9lZmkvZWZpLmg+Cj4g
KyNpbmNsdWRlIDxncnViL2VmaS90cG0uaD4KPiArI2luY2x1ZGUgPGdydWIvbW0uaD4KPiArI2lu
Y2x1ZGUgPGdydWIvdHBtMi9idWZmZXIuaD4KPiArI2luY2x1ZGUgPGdydWIvdHBtMi90Y2cyLmg+
Cj4gKyNpbmNsdWRlIDxncnViL2VtdS9taXNjLmg+Cj4gKwo+ICtncnViX2Vycl90Cj4gK2dydWJf
dGNnMl9nZXRfbWF4X291dHB1dF9zaXplIChncnViX3NpemVfdCAqc2l6ZSkKPiArewo+ICsgIGlm
IChzaXplID09IE5VTEwpCj4gKyAgICByZXR1cm4gR1JVQl9FUlJfQkFEX0FSR1VNRU5UOwo+ICsK
PiArICAqc2l6ZSA9IEdSVUJfVFBNMl9CVUZGRVJfQ0FQQUNJVFk7Cj4gKwo+ICsgIHJldHVybiBH
UlVCX0VSUl9OT05FOwo+ICt9Cj4gKwo+ICtncnViX2Vycl90Cj4gK2dydWJfdGNnMl9zdWJtaXRf
Y29tbWFuZCAoZ3J1Yl9zaXplX3QgaW5wdXRfc2l6ZSwgZ3J1Yl91aW50OF90ICppbnB1dCwKPiAr
CQkJICBncnViX3NpemVfdCBvdXRwdXRfc2l6ZSwgZ3J1Yl91aW50OF90ICpvdXRwdXQpCj4gK3sK
PiArICBzdGF0aWMgY29uc3QgZ3J1Yl9zaXplX3QgaGVhZGVyX3NpemUgPSBzaXplb2YgKGdydWJf
dWludDE2X3QpICsKPiArCQkJCQkgKDIgKiBzaXplb2YoZ3J1Yl91aW50MzJfdCkpOwo+ICsKPiAr
ICBpZiAoZ3J1Yl91dGlsX3RwbV93cml0ZSAoaW5wdXQsIGlucHV0X3NpemUpICE9IGlucHV0X3Np
emUpCj4gKyAgICByZXR1cm4gR1JVQl9FUlJfQkFEX0RFVklDRTsKPiArCj4gKyAgaWYgKGdydWJf
dXRpbF90cG1fcmVhZCAob3V0cHV0LCBvdXRwdXRfc2l6ZSkgPCBoZWFkZXJfc2l6ZSkKPiArICAg
IHJldHVybiBHUlVCX0VSUl9CQURfREVWSUNFOwo+ICsKPiArICByZXR1cm4gR1JVQl9FUlJfTk9O
RTsKPiArfQo+IGRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvZW11L21pc2MuaCBiL2luY2x1ZGUv
Z3J1Yi9lbXUvbWlzYy5oCj4gaW5kZXggMDEwNTY5NTRiLi4xYWI4MTUyYmUgMTAwNjQ0Cj4gLS0t
IGEvaW5jbHVkZS9ncnViL2VtdS9taXNjLmgKPiArKysgYi9pbmNsdWRlL2dydWIvZW11L21pc2Mu
aAo+IEBAIC03NSw0ICs3NSw5IEBAIGdydWJfdXRpbF9mb3BlbiAoY29uc3QgY2hhciAqcGF0aCwg
Y29uc3QgY2hhciAqbW9kZSk7Cj4gICAKPiAgIGludCBncnViX3V0aWxfZmlsZV9zeW5jIChGSUxF
ICpmKTsKPiAgIAo+ICtncnViX2Vycl90IGdydWJfdXRpbF90cG1fb3BlbiAoY29uc3QgY2hhciAq
dHBtX2Rldik7Cj4gK2dydWJfZXJyX3QgZ3J1Yl91dGlsX3RwbV9jbG9zZSAodm9pZCk7Cj4gK2dy
dWJfc2l6ZV90IEVYUE9SVF9GVU5DKGdydWJfdXRpbF90cG1fcmVhZCkgKHZvaWQgKm91dHB1dCwg
Z3J1Yl9zaXplX3Qgc2l6ZSk7Cj4gK2dydWJfc2l6ZV90IEVYUE9SVF9GVU5DKGdydWJfdXRpbF90
cG1fd3JpdGUpIChjb25zdCB2b2lkICppbnB1dCwgZ3J1Yl9zaXplX3Qgc2l6ZSk7Cj4gKwo+ICAg
I2VuZGlmIC8qIEdSVUJfRU1VX01JU0NfSCAqLwoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
