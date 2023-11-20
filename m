Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B05FC2BB3F
	for <grub-devel@archiver.kernel.org>; Mon, 20 Nov 2023 14:51:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1r55c0-0001PL-EW; Mon, 20 Nov 2023 09:50:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bc-0000yF-Hu
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:34 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1r55bX-0008Lg-F6
 for grub-devel@gnu.org; Mon, 20 Nov 2023 09:50:30 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKEBKml032194; Mon, 20 Nov 2023 14:50:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : cc : subject
 : date : message-id : in-reply-to : references : content-transfer-encoding
 : mime-version; s=pp1; bh=mrLhxuF5AbwQQG5MYXceG8dg5QMBuaQtxIheO65Tc8M=;
 b=De31OxoRHvvyE1dWoww5urENcWuiYYggvGWjeR9xkCa/6o0LXofIW3FA1ol5RLB1XrAU
 o6LbfNbX4hnY4gi1Sy6pkfwgWrfJikkjA4mi2tWcKe0RGCxCLcZ1PCfHsXCkP/iENl78
 ekB693JOFvAd6IrqFB5wY8X0n50vBtj9Ilj4p6FbqgK2bZy4uT0erDAoypRqSaomTDSE
 dOnvbNvY/SE0qwMInJfy8PxUVUehTDoY6rRnbpX4ioEdCEZagCamUpOyjwiaSUaqRwie
 TdBG3A5aLEdfkqEAexrvnubr5t3BbDDlxnlcMrbvI10QRsetYCHocxzxa7VTlQld13/O JQ== 
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ug8752hmm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:16 +0000
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 3AKDRTYh010117; Mon, 20 Nov 2023 14:50:15 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3uf8knhsh0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 20 Nov 2023 14:50:15 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3AKEoC8v65143262
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 20 Nov 2023 14:50:12 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F361658043;
 Mon, 20 Nov 2023 14:50:11 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6267558055;
 Mon, 20 Nov 2023 14:50:11 +0000 (GMT)
Received: from sbct-2.pok.ibm.com?044watson.ibm.com (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 20 Nov 2023 14:50:11 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, hbathini@linux.ibm.com, pavrampu@in.ibm.com,
 mpe@ellerman.id.au, cpscherr@us.ibm.com, mahesh@linux.ibm.com,
 sourabhjain@linux.ibm.com, avnish.chouhan@ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 01/10] kern/ieee1275/init: ppc64: Introduce a request for
 regions_claim
Date: Mon, 20 Nov 2023 09:49:58 -0500
Message-ID: <20231120145007.2428394-2-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20231120145007.2428394-1-stefanb@linux.ibm.com>
References: <20231120145007.2428394-1-stefanb@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 79OrINY-_jHLp-EF1Rz3LWnywDsGTMLD
X-Proofpoint-ORIG-GUID: 79OrINY-_jHLp-EF1Rz3LWnywDsGTMLD
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.987,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-11-20_14,2023-11-20_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 mlxlogscore=999 adultscore=0
 impostorscore=0 spamscore=0 phishscore=0 malwarescore=0 mlxscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2311060000 definitions=main-2311200103
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIHJlZ2lvbnNfY2xhaW0oKSBmdW5jdGlvbiBsaW1pdHMgdGhlIGFsbG9jYXRpb24gb2YgbWVt
b3J5IHJlZ2lvbnMKYnkgZXhjbHVkaW5nIGNlcnRhaW4gbWVtb3J5IGFyZWFzIGZyb20gYmVpbmcg
dXNlZCBieSBHUlVCLiBUaGlzIGZvcgpleGFtcGxlIGluY2x1ZGVzIGEgZ2FwIGJldHdlZW4gNjQw
TUIgYW5kIDc2OE1CIGFzIHdlbGwgYXMgYW4gdXBwZXIKbGltaXQgYmV5b25kIHdoaWNoIG5vIG1l
bW9yeSBtYXkgYmUgdXNlZCB3aGVuIGFuIGZhZHVtcCBpcyBwcmVzZW50LgpIb3dldmVyLCB0aGUg
aWVlZTEyNzUgbG9hZGVyIGZvciBrZXJuZWwgYW5kIGluaXRyZCBjdXJyZW50bHkgZG9lcyBub3QK
dXNlIHJlZ2lvbnNfY2xhaW0oKSBmb3IgbWVtb3J5IGFsbG9jYXRpb24gb24gUG93ZXJWTSBhbmQg
S1ZNIG9uIFBvd2VyCmFuZCB0aGVyZWZvcmUgbWF5IGFsbG9jYXRlIG1lbW9yeSBpbiB0aG9zZSBh
cmVhcyB0aGF0IGl0IHNob3VsZCBub3QgdXNlLgoKVG8gbWFrZSB0aGUgcmVnaW9uc19jbGFpbSgp
IGZ1bmN0aW9uIG1vcmUgZmxleGlibGUgYW5kIHVsaW1hdGVseSB1c2FibGUKZm9yIHRoZSBpZWVl
MTI3NSBsb2FkZXIsIGludHJvZHVjZSBhIHJlcXVlc3Qgc3RydWN0dXJlIHRvIHBhc3MgdmFyaW91
cwpwYXJhbWV0ZXJzIHRvIHRoZSByZWdpb25zX2NsYWltKCkgZnVuY3Rpb24gdGhhdCBkZXNjcmli
ZSB0aGUgcHJvcGVydGllcwpvZiByZXF1ZXN0ZWQgbWVtb3J5IGNodW5rcy4gSW4gYSBmaXJzdCBz
dGVwLCBtb3ZlIHRoZSB0b3RhbCBhbmQgZmxhZ3MKdmFyaWFibGVzIGludG8gdGhpcyBzdHJ1Y3R1
cmUuCgpTaWduZWQtb2ZmLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+
ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgpDYzog
SGFyaSBCYXRoaW5pIDxoYmF0aGluaUBsaW51eC5pYm0uY29tPgpDYzogUGF2aXRocmEgUHJha2Fz
aCA8cGF2cmFtcHVAaW4uaWJtLmNvbT4KQ2M6IE1pY2hhZWwgRWxsZXJtYW4gPG1wZUBlbGxlcm1h
bi5pZC5hdT4KQ2M6IENhcm9seW4gU2NoZXJyZXIgPGNwc2NoZXJyQHVzLmlibS5jb20+CkNjOiBN
YWhlc2ggU2FsZ2FvbmthciA8bWFoZXNoQGxpbnV4LmlibS5jb20+CkNjOiBTb3VyYWJoIEphaW4g
PHNvdXJhYmhqYWluQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL01ha2VmaWxlLmFtICAg
ICAgICAgICAgICAgICB8ICAxICsKIGdydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyAgICAg
ICAgfCA0MyArKysrKysrKysrKysrKysrKysrKy0tLS0tLS0KIGluY2x1ZGUvZ3J1Yi9wb3dlcnBj
L2llZWUxMjc1L2FsbG9jLmggfCAzMSArKysrKysrKysrKysrKysrKysrCiAzIGZpbGVzIGNoYW5n
ZWQsIDY1IGluc2VydGlvbnMoKyksIDEwIGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0
IGluY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUvTWFrZWZpbGUuYW0gYi9ncnViLWNvcmUvTWFrZWZpbGUuYW0KaW5kZXggZjBjYjJmMmNj
Li40ZjlmM2Y5NjMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5hbQorKysgYi9ncnVi
LWNvcmUvTWFrZWZpbGUuYW0KQEAgLTI0MCw2ICsyNDAsNyBAQCBlbmRpZgogCiBpZiBDT05EX3Bv
d2VycGNfaWVlZTEyNzUKIEtFUk5FTF9IRUFERVJfRklMRVMgKz0gJCh0b3Bfc3JjZGlyKS9pbmNs
dWRlL2dydWIvaWVlZTEyNzUvaWVlZTEyNzUuaAorS0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRv
cF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKIEtFUk5FTF9I
RUFERVJfRklMRVMgKz0gJCh0b3Bfc3JjZGlyKS9pbmNsdWRlL2dydWIvdGVybWluZm8uaAogS0VS
TkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9leHRjbWQuaAog
S0VSTkVMX0hFQURFUl9GSUxFUyArPSAkKHRvcF9zcmNkaXIpL2luY2x1ZGUvZ3J1Yi9saWIvYXJn
LmgKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUxMjc1L2luaXQuYyBiL2dydWItY29y
ZS9rZXJuL2llZWUxMjc1L2luaXQuYwppbmRleCBkNmM5YzkwNDkuLjA2MWMyOGM5OCAxMDA2NDQK
LS0tIGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jCisrKyBiL2dydWItY29yZS9rZXJu
L2llZWUxMjc1L2luaXQuYwpAQCAtNDYsNiArNDYsOSBAQAogI2lmZGVmIF9fc3BhcmNfXwogI2lu
Y2x1ZGUgPGdydWIvbWFjaGluZS9rZXJuZWwuaD4KICNlbmRpZgorI2lmZGVmIF9fcG93ZXJwY19f
CisjaW5jbHVkZSA8Z3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmg+CisjZW5kaWYKIAogLyog
VGhlIG1heGltdW0gaGVhcCBzaXplIHdlJ3JlIGdvaW5nIHRvIGNsYWltIGF0IGJvb3QuIE5vdCB1
c2VkIGJ5IHNwYXJjLiAqLwogI2lmZGVmIF9faTM4Nl9fCkBAIC0zMTcsOSArMzIwLDkgQEAgY291
bnRfZnJlZSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3VpbnQ2NF90IGxlbiwgZ3J1Yl9tZW1v
cnlfdHlwZV90IHR5cGUsCiAKIHN0YXRpYyBpbnQKIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0
X3QgYWRkciwgZ3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAotCSAg
ICAgIHVuc2lnbmVkIGludCBmbGFncywgdm9pZCAqZGF0YSkKKwkgICAgICAgdm9pZCAqZGF0YSkK
IHsKLSAgZ3J1Yl91aW50MzJfdCB0b3RhbCA9ICooZ3J1Yl91aW50MzJfdCAqKSBkYXRhOworICBz
dHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0ICpyY3IgPSBkYXRhOwogICBncnViX3VpbnQ2NF90
IGxpbnV4X3Jtb19zYXZlOwogCiAgIGlmICh0eXBlICE9IEdSVUJfTUVNT1JZX0FWQUlMQUJMRSkK
QEAgLTQ5OSwxMSArNTAyLDExIEBAIHJlZ2lvbnNfY2xhaW0gKGdydWJfdWludDY0X3QgYWRkciwg
Z3J1Yl91aW50NjRfdCBsZW4sIGdydWJfbWVtb3J5X3R5cGVfdCB0eXBlLAogICAgICAgICAgICAg
fQogICAgICAgICB9CiAgICAgfQotICBpZiAoZmxhZ3MgJiBHUlVCX01NX0FERF9SRUdJT05fQ09O
U0VDVVRJVkUgJiYgbGVuIDwgdG90YWwpCisgIGlmIChyY3ItPmZsYWdzICYgR1JVQl9NTV9BRERf
UkVHSU9OX0NPTlNFQ1VUSVZFICYmIGxlbiA8IHJjci0+dG90YWwpCiAgICAgcmV0dXJuIDA7CiAK
LSAgaWYgKGxlbiA+IHRvdGFsKQotICAgIGxlbiA9IHRvdGFsOworICBpZiAobGVuID4gcmNyLT50
b3RhbCkKKyAgICBsZW4gPSByY3ItPnRvdGFsOwogCiAgIGlmIChsZW4pCiAgICAgewpAQCAtNTEz
LDEyICs1MTYsMTIgQEAgcmVnaW9uc19jbGFpbSAoZ3J1Yl91aW50NjRfdCBhZGRyLCBncnViX3Vp
bnQ2NF90IGxlbiwgZ3J1Yl9tZW1vcnlfdHlwZV90IHR5cGUsCiAgICAgICBpZiAoZXJyKQogCXJl
dHVybiBlcnI7CiAgICAgICBncnViX21tX2luaXRfcmVnaW9uICgodm9pZCAqKSAoZ3J1Yl9hZGRy
X3QpIGFkZHIsIGxlbik7Ci0gICAgICB0b3RhbCAtPSBsZW47CisgICAgICByY3ItPnRvdGFsIC09
IGxlbjsKICAgICB9CiAKLSAgKihncnViX3VpbnQzMl90ICopIGRhdGEgPSB0b3RhbDsKKyAgKihn
cnViX3VpbnQzMl90ICopIGRhdGEgPSByY3ItPnRvdGFsOwogCi0gIGlmICh0b3RhbCA9PSAwKQor
ICBpZiAocmNyLT50b3RhbCA9PSAwKQogICAgIHJldHVybiAxOwogCiAgIHJldHVybiAwOwpAQCAt
NTI4LDE0ICs1MzEsMzQgQEAgc3RhdGljIGludAogaGVhcF9pbml0IChncnViX3VpbnQ2NF90IGFk
ZHIsIGdydWJfdWludDY0X3QgbGVuLCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKIAkgICB2b2lk
ICpkYXRhKQogewotICByZXR1cm4gcmVnaW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCBHUlVC
X01NX0FERF9SRUdJT05fTk9ORSwgZGF0YSk7CisgIHN0cnVjdCByZWdpb25zX2NsYWltX3JlcXVl
c3QgcmNyID0geworICAgIC5mbGFncyA9IEdSVUJfTU1fQUREX1JFR0lPTl9OT05FLAorICAgIC50
b3RhbCA9ICooZ3J1Yl91aW50MzJfdCAqKSBkYXRhLAorICB9OworICBpbnQgcmV0OworCisgIHJl
dCA9IHJlZ2lvbnNfY2xhaW0gKGFkZHIsIGxlbiwgdHlwZSwgJnJjcik7CisKKyAgKihncnViX3Vp
bnQzMl90ICopIGRhdGEgPSByY3IudG90YWw7CisKKyAgcmV0dXJuIHJldDsKIH0KIAogc3RhdGlj
IGludAogcmVnaW9uX2NsYWltIChncnViX3VpbnQ2NF90IGFkZHIsIGdydWJfdWludDY0X3QgbGVu
LCBncnViX21lbW9yeV90eXBlX3QgdHlwZSwKIAkgICB2b2lkICpkYXRhKQogewotICByZXR1cm4g
cmVnaW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCBHUlVCX01NX0FERF9SRUdJT05fQ09OU0VD
VVRJVkUsIGRhdGEpOworICBzdHJ1Y3QgcmVnaW9uc19jbGFpbV9yZXF1ZXN0IHJjciA9IHsKKyAg
ICAuZmxhZ3MgPSBHUlVCX01NX0FERF9SRUdJT05fQ09OU0VDVVRJVkUsCisgICAgLnRvdGFsID0g
KihncnViX3VpbnQzMl90ICopIGRhdGEsCisgIH07CisgIGludCByZXQ7CisKKyAgcmV0ID0gcmVn
aW9uc19jbGFpbSAoYWRkciwgbGVuLCB0eXBlLCAmcmNyKTsKKworICAqKGdydWJfdWludDMyX3Qg
KikgZGF0YSA9IHJjci50b3RhbDsKKworICByZXR1cm4gcmV0OwogfQogCiBzdGF0aWMgZ3J1Yl9l
cnJfdApkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvYWxsb2MuaCBi
L2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L2FsbG9jLmgKbmV3IGZpbGUgbW9kZSAxMDA2
NDQKaW5kZXggMDAwMDAwMDAwLi5mZGU1MmZmMjAKLS0tIC9kZXYvbnVsbAorKysgYi9pbmNsdWRl
L2dydWIvcG93ZXJwYy9pZWVlMTI3NS9hbGxvYy5oCkBAIC0wLDAgKzEsMzEgQEAKKy8qIGFsbG9j
LmggLSBNZW1vcnkgYWxsb2NhdGlvbiBmb3IgUG93ZXJWTS9LVk0gKi8KKy8qCisgKiAgR1JVQiAg
LS0gIEdSYW5kIFVuaWZpZWQgQm9vdGxvYWRlcgorICogIENvcHlyaWdodCAoQykgMjAyMyAgRnJl
ZSBTb2Z0d2FyZSBGb3VuZGF0aW9uLCBJbmMuCisgKiAgQ29weXJpZ2h0IChDKSAyMDIzICBJQk0g
Q29ycG9yYXRpb24KKyAqCisgKiAgR1JVQiBpcyBmcmVlIHNvZnR3YXJlOiB5b3UgY2FuIHJlZGlz
dHJpYnV0ZSBpdCBhbmQvb3IgbW9kaWZ5CisgKiAgaXQgdW5kZXIgdGhlIHRlcm1zIG9mIHRoZSBH
TlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBhcyBwdWJsaXNoZWQgYnkKKyAqICB0aGUgRnJlZSBT
b2Z0d2FyZSBGb3VuZGF0aW9uLCBlaXRoZXIgdmVyc2lvbiAzIG9mIHRoZSBMaWNlbnNlLCBvcgor
ICogIChhdCB5b3VyIG9wdGlvbikgYW55IGxhdGVyIHZlcnNpb24uCisgKgorICogIEdSVUIgaXMg
ZGlzdHJpYnV0ZWQgaW4gdGhlIGhvcGUgdGhhdCBpdCB3aWxsIGJlIHVzZWZ1bCwKKyAqICBidXQg
V0lUSE9VVCBBTlkgV0FSUkFOVFk7IHdpdGhvdXQgZXZlbiB0aGUgaW1wbGllZCB3YXJyYW50eSBv
ZgorICogIE1FUkNIQU5UQUJJTElUWSBvciBGSVRORVNTIEZPUiBBIFBBUlRJQ1VMQVIgUFVSUE9T
RS4gIFNlZSB0aGUKKyAqICBHTlUgR2VuZXJhbCBQdWJsaWMgTGljZW5zZSBmb3IgbW9yZSBkZXRh
aWxzLgorICoKKyAqICBZb3Ugc2hvdWxkIGhhdmUgcmVjZWl2ZWQgYSBjb3B5IG9mIHRoZSBHTlUg
R2VuZXJhbCBQdWJsaWMgTGljZW5zZQorICogIGFsb25nIHdpdGggR1JVQi4gIElmIG5vdCwgc2Vl
IDxodHRwOi8vd3d3LmdudS5vcmcvbGljZW5zZXMvPi4KKyAqLworCisjaWZuZGVmIEdSVUJfUE9X
RVJQQ19JRUVFMTI3NV9BTExPQ19IRUFERVIKKyNkZWZpbmUgR1JVQl9QT1dFUlBDX0lFRUUxMjc1
X0FMTE9DX0hFQURFUgkxCisKKyNpbmNsdWRlIDxncnViL21lbW9yeS5oPgorCitzdHJ1Y3QgcmVn
aW9uc19jbGFpbV9yZXF1ZXN0IHsKKyAgdW5zaWduZWQgaW50IGZsYWdzOyAgICAgLyogR1JVQl9N
TV9BRERfUkVHSU9OXyhOT05FfENPTlNFQ1VUSVZFKSAqLworICBncnViX3VpbnQzMl90IHRvdGFs
OyAgICAvKiBudW1iZXIgb2YgcmVxdWVzdGVkIGJ5dGVzICovCit9OworCisjZW5kaWYgLyogR1JV
Ql9QT1dFUlBDX0lFRUUxMjc1X0FMTE9DX0hFQURFUiAqLwotLSAKMi4yNS4xCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
