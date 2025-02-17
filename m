Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 095E3C021AB
	for <grub-devel@archiver.kernel.org>; Mon, 17 Feb 2025 18:44:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tk65n-0005Hi-JC; Mon, 17 Feb 2025 13:43:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1tk65j-0005HR-NU
 for grub-devel@gnu.org; Mon, 17 Feb 2025 13:43:39 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.ibm.com>)
 id 1tk65h-0002Mi-M7
 for grub-devel@gnu.org; Mon, 17 Feb 2025 13:43:39 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 51HAGbZU029531;
 Mon, 17 Feb 2025 18:43:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pp1; bh=Ylf98hI/fEmYYl+ikI5AShReu9T8XY
 eyCpfPNkxgjJ4=; b=baRrVtsMP1lTckuwi+5M1+Ker76U/AYR+jiL2DC2Ujk1ga
 35fj2YuFEM0GzsTLtj0PxSBnwdl+qGpexyoUIbszYrKSOFxwRnHCJSFJhJMTJM+H
 AblEmokr6GGOtACd5jVo6ck0HdC2oO8mm4W4MjYrCqC0/cyNcc7kdi1wrib1IoHQ
 zoZ6RLbwKV4ytkxRTBeNxF4/OZ1RXoQ6rLox4zXq1WdfHJaatfi4GPyUoNxkDlQp
 zUThFPeHYbkLpHbKmmFrkyeNDCsGrK8RpZdIdM/Fy41G/NMh8NtMEPrG/kJOXLVr
 w/0Ddte4wAGadjuAv2xIo1RUvM1b2Gtzf9hLugsA==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 44us5a527x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 17 Feb 2025 18:43:33 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 51HIEc3X024883;
 Mon, 17 Feb 2025 18:43:32 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 44u7y1f3mf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 17 Feb 2025 18:43:32 +0000
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com
 [10.20.54.104])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 51HIhPZs20250996
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Feb 2025 18:43:25 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0B45020043;
 Mon, 17 Feb 2025 18:43:25 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A0C3120040;
 Mon, 17 Feb 2025 18:43:23 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com (unknown
 [9.39.28.23]) by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTPS;
 Mon, 17 Feb 2025 18:43:23 +0000 (GMT)
Date: Tue, 18 Feb 2025 00:13:15 +0530
From: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mamatha4@linux.ibm.com, Avnish Chouhan <avnish@linux.ibm.com>
Subject: Re: [PATCH] powerpc: increase MIN RMA size for CAS negotiation
Message-ID: <tsob76u4ecit2ymudi7srndqe5mvs7eqbxkjbgffiz7mg4jf4v@x3tkl4x3sfgn>
References: <20250115121605.56049-1-avnish@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250115121605.56049-1-avnish@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: U2rUWJHIH_6JmrWOlRTh5fhcqbdEuDSB
X-Proofpoint-GUID: U2rUWJHIH_6JmrWOlRTh5fhcqbdEuDSB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1057,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-02-17_08,2025-02-13_01,2024-11-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 malwarescore=0
 mlxlogscore=999 suspectscore=0 phishscore=0 impostorscore=0 bulkscore=0
 spamscore=0 mlxscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2501170000
 definitions=main-2502170146
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=mchauras@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBKYW4gMTUsIDIwMjUgYXQgMDU6NDY6MDVQTSArMDUzMCwgQXZuaXNoIENob3VoYW4g
d3JvdGU6Cj4gQ2hhbmdlIFJNQSBzaXplIGZyb20gNTEyIE1CIHRvIDc2OCBNQiB3aGljaCB3aWxs
IHJlc3VsdAo+IGluIG1vcmUgbWVtb3J5IGF0IGJvb3QgdGltZSBmb3IgUG93ZXJQQy4gV2hlbiBQ
b3dlclBDIExQQVIgdXNlL3VzZXMgdlRQTSwKPiBTZWN1cmUgQm9vdCBvciBGQUR1bXAsIHRoZSA1
MTIgTUIgUk1BIG1lbW9yeSBpcyBub3Qgc3VmZmljaWVudCBmb3IKPiBib290aW5nLiBXaXRoIHRo
aXMgNTEyIE1CIFJNQSwgR1JVQjIgcnVuIG91dCBvZiBtZW1vcnkgYW5kIHVuYWJsZSB0bwo+IGxv
YWQgdGhlIG5lY2Vzc2FyeS4gU29tZXRpbWVzIGV2ZW4gdXNhZ2Ugb2YgQ0RST00gd2hpY2ggcmVx
dWlyZXMgbW9yZQo+IG1lbW9yeSBmb3IgaW5zdGFsbGF0aW9uIGFsb25nIHdpdGggdGhlIG9wdGlv
bnMgbWVudGlvbmVkIGFib3ZlIHRyb3VibGVzCj4gdGhlIGJvb3QgbWVtb3J5IGFuZCByZXN1bHQg
aW4gYm9vdCBmYWlsdXJlcy4gSW5jcmVhc2luZyB0aGUgUk1BIHNpemUKPiB3aWxsIHJlc29sdmVz
IG11bHRpcGxlIG91dCBvZiBtZW1vcnkgaXNzdWVzIG9ic2VydmVkIGluIFBvd2VyUEMuCj4gCj4g
RmFpbHVyZSBkZXRhaWxzIChHUlVCMiBkZWJ1Z3MpOgo+IAo+IGtlcm4vaWVlZTEyNzUvaW5pdC5j
OjU1MDogbW0gcmVxdWVzdGVkIHJlZ2lvbiBvZiBzaXplIDg1MTMwMDAsIGZsYWdzIDEKPiBrZXJu
L2llZWUxMjc1L2luaXQuYzo1NjM6IENhbm5vdCBzYXRpc2Z5IGFsbG9jYXRpb24gYW5kIHJldGFp
biBtaW5pbXVtIHJ1bnRpbWUKPiBzcGFjZQo+IGtlcm4vaWVlZTEyNzUvaW5pdC5jOjU1MDogbW0g
cmVxdWVzdGVkIHJlZ2lvbiBvZiBzaXplIDg1MTMwMDAsIGZsYWdzIDAKPiBrZXJuL2llZWUxMjc1
L2luaXQuYzo1NjM6IENhbm5vdCBzYXRpc2Z5IGFsbG9jYXRpb24gYW5kIHJldGFpbiBtaW5pbXVt
IHJ1bnRpbWUKPiBzcGFjZQo+IGtlcm4vZmlsZS5jOjIxNTogQ2xvc2luZyBgL3BwYy9wcGM2NC9p
bml0cmQuaW1nJyAuLi4KPiBrZXJuL2Rpc2suYzoyOTc6IENsb3NpbmcKPiBgaWVlZTEyNzUvL3Zk
ZXZpY2Uvdi1zY3NpCj4gQDMwMDAwMDY3L2Rpc2tAODMwMDAwMDAwMDAwMDAwMCcuLi4KPiBrZXJu
L2Rpc2suYzozMTE6IENsb3NpbmcKPiBgaWVlZTEyNzUvL3ZkZXZpY2Uvdi1zY3NpCj4gQDMwMDAw
MDY3L2Rpc2tAODMwMDAwMDAwMDAwMDAwMCcgc3VjY2VlZGVkLgo+IGtlcm4vZmlsZS5jOjIyNTog
Q2xvc2luZyBgL3BwYy9wcGM2NC9pbml0cmQuaW1nJyBmYWlsZWQgd2l0aCAzLgo+IGtlcm4vZmls
ZS5jOjE0ODogT3BlbmluZyBgL3BwYy9wcGM2NC9pbml0cmQuaW1nJyBzdWNjZWVkZWQuCj4gZXJy
b3I6IC4uLy4uL2dydWItY29yZS9rZXJuL21tLmM6NTUyOm91dCBvZiBtZW1vcnkuCj4gCj4gU2ln
bmVkLW9mZi1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgo+IC0tLQo+
ICBncnViLWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMgfCAzMyArKysrKysrKysrKysrKysrKysr
KysrKysrKysrKy0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDI5IGluc2VydGlvbnMoKyksIDQgZGVs
ZXRpb25zKC0pCj4gCj4gZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQu
YyBiL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYwo+IGluZGV4IGRmYmQwYjguLjUwMmVi
ZjEgMTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCj4gKysrIGIv
Z3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCj4gQEAgLTg1Miw3ICs4NTIsNyBAQCBncnVi
X2llZWUxMjc1X2libV9jYXMgKHZvaWQpCj4gICAgICAudmVjMSA9IDB4ODAsIC8qIGlnbm9yZSAq
Lwo+ICAgICAgLnZlYzJfc2l6ZSA9IDEgKyBzaXplb2YgKHN0cnVjdCBvcHRpb25fdmVjdG9yMikg
LSAyLAo+ICAgICAgLnZlYzIgPSB7Cj4gLSAgICAgIDAsIDAsIC0xLCAtMSwgLTEsIC0xLCAtMSwg
NTEyLCAtMSwgMCwgNDgKPiArICAgICAgMCwgMCwgLTEsIC0xLCAtMSwgLTEsIC0xLCA3NjgsIC0x
LCAwLCA0OAo+ICAgICAgfSwKPiAgICAgIC52ZWMzX3NpemUgPSAyIC0gMSwKPiAgICAgIC52ZWMz
ID0gMHgwMGUwLCAvKiBhc2sgZm9yIEZQICsgVk1YICsgREZQIGJ1dCBkb24ndCBoYWx0IGlmIHVu
c2F0aXNmaWVkICovCj4gQEAgLTg4OSw2ICs4ODksMTAgQEAgZ3J1Yl9jbGFpbV9oZWFwICh2b2lk
KQo+ICB7Cj4gICAgZ3J1Yl9lcnJfdCBlcnI7Cj4gICAgZ3J1Yl91aW50MzJfdCB0b3RhbCA9IEhF
QVBfTUFYX1NJWkU7Cj4gKyNpZiBkZWZpbmVkKF9fcG93ZXJwY19fKQo+ICsgIGdydWJfdWludDMy
X3QgaWJtX2NhX3N1cHBvcnRfcmVib290Owo+ICsgIGdydWJfc3NpemVfdCBhY3R1YWw7Cj4gKyNl
bmRpZgo+ICAKPiAgICBlcnIgPSBncnViX2llZWUxMjc1X3RvdGFsX21lbSAoJnJtb190b3ApOwo+
ICAKPiBAQCAtOTAxLDExICs5MDUsMzIgQEAgZ3J1Yl9jbGFpbV9oZWFwICh2b2lkKQo+ICAgICAg
Z3J1Yl9tbV9hZGRfcmVnaW9uX2ZuID0gZ3J1Yl9pZWVlMTI3NV9tbV9hZGRfcmVnaW9uOwo+ICAK
PiAgI2lmIGRlZmluZWQoX19wb3dlcnBjX18pCj4gKyAgLyogQ2hlY2sgaWYgaXQncyBhIENBUyBy
ZWJvb3Qgd2l0aCBiZWxvdyBwcm9wZXJ0eS4gSWYgc28sIHdlIHdpbGwgc2tpcCBDQVMgY2FsbCAq
Lwo+ICsgIGlibV9jYV9zdXBwb3J0X3JlYm9vdCA9IDA7Cj4gKyAgaWYgKGdydWJfaWVlZTEyNzVf
Z2V0X2ludGVnZXJfcHJvcGVydHkgKGdydWJfaWVlZTEyNzVfY2hvc2VuLAo+ICsgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAiaWJtLGNsaWVudC1hcmNoaXRlY3R1cmUt
c3VwcG9ydC1yZWJvb3QiLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAmaWJtX2NhX3N1cHBvcnRfcmVib290LAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICBzaXplb2YgKGlibV9jYV9zdXBwb3J0X3JlYm9vdCksCj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZhY3R1YWwpID49IDApCj4gKyAg
ICBncnViX2RwcmludGYgKCJpZWVlMTI3NSIsICJpYm0sY2xpZW50LWFyY2hpdGVjdHVyZS1zdXBw
b3J0LXJlYm9vdDogJXVcbiIsCj4gKyAgICAgICAgICAgICAgICAgIGlibV9jYV9zdXBwb3J0X3Jl
Ym9vdCk7Cj4gKwo+ICAgIGlmIChncnViX2llZWUxMjc1X3Rlc3RfZmxhZyAoR1JVQl9JRUVFMTI3
NV9GTEFHX0NBTl9UUllfQ0FTX0ZPUl9NT1JFX01FTU9SWSkpCj4gICAgICB7Cj4gLSAgICAgIC8q
IGlmIHdlIGhhdmUgYW4gZXJyb3IsIGRvbid0IGNhbGwgQ0FTLCBqdXN0IGhvcGUgZm9yIHRoZSBi
ZXN0ICovCj4gLSAgICAgIGlmIChlcnIgPT0gR1JVQl9FUlJfTk9ORSAmJiBybW9fdG9wIDwgKDUx
MiAqIDEwMjQgKiAxMDI0KSkKPiAtCWdydWJfaWVlZTEyNzVfaWJtX2NhcyAoKTsKPiArICAgICAg
LyoKPiArICAgICAgICogSWYgd2UgaGF2ZSBhbiBlcnJvciBvciB0aGUgcmVib290IGlzIGRldGVj
dGVkIGFzIENBUyByZWJvb3QsCj4gKyAgICAgICAqIGRvbid0IGNhbGwgQ0FTLCBqdXN0IGhvcGUg
Zm9yIHRoZSBiZXN0Lgo+ICsgICAgICAgKiBBbG9uZyB3aXRoIHRoZSBhYm92ZSwgaWYgdGhlIHJt
b190b3AgaXMgNTEyIE1CIG9yIGFib3ZlLiBXZQo+ICsgICAgICAgKiB3aWxsIHNraXAgdGhlIENB
UyBjYWxsLiBUaG91Z2ggaWYgd2UgY2FsbCBDQVMsIHRoZSBybW9fdG9wIHdpbGwKPiArICAgICAg
ICogYmUgc2V0IHRvIDc2OCBNQiB2aWEgQ0FTIFZlY3RvcjIuIFRoaXMgY29uZGl0aW9uIGlzIHJl
cXVpcmVkIHRvIGF2b2lkIHRoZQo+ICsgICAgICAgKiBpc3N1ZSB3aGVyZSB0aGUgb2xkZXIgTGlu
dXgga2VybmVscyBhcmUgc3RpbGwgdXNpbmcgcm1vX3RvcCBhcyA1MTIgTUIuCj4gKyAgICAgICAq
IENhbGxpbmcgQ0FTIHdoZW4gcm1vX3RvcCBpcyBsZXNzIHRoZW4gNzY4IE1CIHdpbGwgcmVzdWx0
IGluIGEgaXNzdWUKPiArICAgICAgICogd2hlcmUgd2Ugd29uJ3QgYmUgYWJsZSB0byBib290IHRv
IGEgbmV3ZXIga2VybmVsIGFuZCBjb250aW51ZSB0bwo+ICsgICAgICAgKiBib290IHdpdGggb2xk
ZXIga2VybmVsIGhhdmluZyBybW9fdG9wIGFzIDUxMiBNQi4KPiArICAgICAgICovCj4gKyAgICAg
IGlmICghaWJtX2NhX3N1cHBvcnRfcmVib290ICYmIGVyciA9PSBHUlVCX0VSUl9OT05FCj4gKyAg
ICAgICAgICAmJiBybW9fdG9wIDwgKDUxMiAqIDEwMjQgKiAxMDI0KSkKPiArICAgICAgICBncnVi
X2llZWUxMjc1X2libV9jYXMgKCk7Cj4gICAgICB9Cj4gICNlbmRpZgo+ICAKPiAtLSAKPiAyLjM5
LjMKPiAKPgpMR1RNClJldmlld2VkLWJ5OiBNdWtlc2ggS3VtYXIgQ2hhdXJhc2l5YSA8bWNoYXVy
YXNAbGludXguaWJtLmNvbT4KPiBfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwo+IEdydWItZGV2ZWwgbWFpbGluZyBsaXN0Cj4gR3J1Yi1kZXZlbEBnbnUub3Jn
Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
