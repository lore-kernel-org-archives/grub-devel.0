Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3F021C83F09
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 11:51:17 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZTI6-0006Bd-IR; Wed, 09 Jul 2025 07:48:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTHZ-00065Q-ME
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:48:24 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTHU-0006pp-NV
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:48:13 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5696VMnw032075;
 Wed, 9 Jul 2025 11:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=deIu7KIpGFP2+uq/L
 fQ0npAiz1uNp0rjSZ+2dxEOIcI=; b=SLjfObQDk89YwJoDc2vEt4DDuJhrtnmJC
 i9B7+PFvO0NOd5wAkWrN1BHT1eNe+vU3IIVL0JFlIBU85p1vYgiSR9dgqFamEqoM
 27zyaEutGnUMPEH7QQmsQRyzxlT+aBmoX4ILC24ehR7JQW1JExmtk28W4UpfnAJ5
 dpawaoKYVRwEY51K4ht95NSMm14Qcw2nrv4/ZGAABeJMTbKszHz0DO+xliycQc8s
 A9M8jE8f8oeANxYbedGH4SyP0rh9Td2Axby4cHQm8D9Pc8GGNjCwRd5uKMxP6D11
 BhLfq2KsJVUNIocj7EBdLAIuIArR9959RuZMvG+KFDkYhTQMuxkNg==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47ptjr589c-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:48:05 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 569AIoih010807;
 Wed, 9 Jul 2025 11:48:04 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47qes0854a-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:48:04 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 569Bm09X47710658
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Jul 2025 11:48:00 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B60692004D;
 Wed,  9 Jul 2025 11:48:00 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 26BD82004B;
 Wed,  9 Jul 2025 11:47:58 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.9])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Jul 2025 11:47:57 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com,
 ssrish@linux.ibm.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Daniel Axtens <dja@axtens.net>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v4 04/23] pgp: Factor out rsa_pad
Date: Wed,  9 Jul 2025 17:15:21 +0530
Message-Id: <20250709114540.58608-5-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250709114540.58608-1-sudhakar@linux.ibm.com>
References: <20250709114540.58608-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=GL8IEvNK c=1 sm=1 tr=0 ts=686e56f5 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=Wb1JkmetP80A:10 a=mDV3o1hIAAAA:8 a=JuTF4qcAAAAA:8 a=VnNF1IyMAAAA:8
 a=yPCof4ZbAAAA:8 a=-OJN7PVaO9ptXKvOWUAA:9
 a=WlT8qwTXB_Kj6um4hl3b:22
X-Proofpoint-ORIG-GUID: GgSjnd1_dAXCH1ozAh0lZWU6v31uO8X9
X-Proofpoint-GUID: GgSjnd1_dAXCH1ozAh0lZWU6v31uO8X9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA5MDEwNiBTYWx0ZWRfX7nAgpTTK+jWt
 DIun4kibL8Klt7DEMiy0HLmmcEymQfHcgVRB6dN4dIEZkliA5mZuNmk3Sg9hQWynbyxB2UYZVMX
 1sCPZKJ8CNE0CTEa4M8IQEzN/6FEfxVYR7XWUjmpvPw5x7CgMGXRrcg+F6IoybuYWN6WThHMPxm
 cjNQgvmEWlBQAgOw7mQJL1ETLwD8bX89Jc/cFMbM5aTefyYCkC/O1njJxq5ALHs2eeqMzzJzlyW
 oVSdWbp3aIolTWDvz/UQv8Ad5YbTFRdFuFQdPu4KR84Y+QEXiu7Rzdj3d5wedsdsD1yC8t9kiba
 zEoVd7lHgrmkN/ewPIihJRUUsN2VtDv6VR+KWs2xWsUZ5uS2fkESH1neVAagPqYQ7Y2bfMeKYM+
 41g62c3GPS0UjAHah3LEgCVnsedJZdC/OmYIyfY9FJrcmryln9iqhCK12OT5Fv9XiK9mhRUv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-09_02,2025-07-08_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0
 clxscore=1015 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0
 priorityscore=1501 mlxscore=0 spamscore=0 mlxlogscore=999
 lowpriorityscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507090106
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cgpyc2FfcGFkIGRvZXMgdGhlIFBL
Q1MjMSB2MS41IHBhZGRpbmcgZm9yIHRoZSBSU0Egc2lnbmF0dXJlIHNjaGVtZS4KV2Ugd2FudCB0
byB1c2UgaXQgaW4gb3RoZXIgUlNBIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24gYXBwbGljYXRpb25z
LgoKSSBjb25zaWRlcmVkIGFuZCByZWplY3RlZCBwdXR0aW5nIGl0IGluIGxpYi9jcnlwdG8uYy4g
VGhhdCBmaWxlIGRvZXNuJ3QKY3VycmVudGx5IHJlcXVpcmUgYW55IE1QSSBmdW5jdGlvbnMsIGJ1
dCByc2FfcGFkIGRvZXMuIFRoYXQncyBub3Qgc28KbXVjaCBvZiBhIHByb2JsZW0gZm9yIHRoZSBn
cnViIGtlcm5lbCBhbmQgbW9kdWxlcywgYnV0IGNyeXB0by5jIGFsc28KZ2V0cyBidWlsdCBpbnRv
IGFsbCB0aGUgZ3J1YiB1dGlsaXRpZXMuIFNvIC0gZGVzcGl0ZSB0aGUgdXRpbHMgbm90CnVzaW5n
IGFueSBhc3ltbWV0cmljIGNpcGhlcnMgLSAgd2Ugd291bGQgbmVlZCB0byBidWlsdCB0aGUgZW50
aXJlIE1QSQppbmZyYXN0cnVjdHVyZSBpbiB0byB0aGVtLgoKQSBiZXR0ZXIgYW5kIHNpbXBsZXIg
c29sdXRpb24gaXMganVzdCB0byBzcGluIHJzYV9wYWQgb3V0IGludG8gaXRzIG93bgpQS0NTIzEg
djEuNSBtb2R1bGUuCgpTaWduZWQtb2ZmLWJ5OiBEYW5pZWwgQXh0ZW5zIDxkamFAYXh0ZW5zLm5l
dD4KU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0u
Y29tPgpSZXZpZXdlZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpS
ZXZpZXdlZC1ieTogQXZuaXNoIENob3VoYW4gPGF2bmlzaEBsaW51eC5pYm0uY29tPgpSZXZpZXdl
ZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNv
cmUvTWFrZWZpbGUuY29yZS5kZWYgfCAgOSArKysrKysKIGdydWItY29yZS9jb21tYW5kcy9wZ3Au
YyAgICB8IDI4ICsrLS0tLS0tLS0tLS0tLS0KIGdydWItY29yZS9saWIvcGtjczFfdjE1LmMgICB8
IDY0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysKIGluY2x1ZGUvZ3J1Yi9w
a2NzMV92MTUuaCAgICB8IDI3ICsrKysrKysrKysrKysrKysKIDQgZmlsZXMgY2hhbmdlZCwgMTAy
IGluc2VydGlvbnMoKyksIDI2IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWIt
Y29yZS9saWIvcGtjczFfdjE1LmMKIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2dydWIvcGtj
czFfdjE1LmgKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvTWFrZWZpbGUuY29yZS5kZWYgYi9ncnVi
LWNvcmUvTWFrZWZpbGUuY29yZS5kZWYKaW5kZXggMjRlOGM4NDM3Li5mMTkwNzFlMjIgMTAwNjQ0
Ci0tLSBhL2dydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZgorKysgYi9ncnViLWNvcmUvTWFrZWZp
bGUuY29yZS5kZWYKQEAgLTI1NDUsNiArMjU0NSwxNSBAQCBtb2R1bGUgPSB7CiAgIGNwcGZsYWdz
ID0gJyQoQ1BQRkxBR1NfR0NSWSknOwogfTsKIAorbW9kdWxlID0geworICBuYW1lID0gcGtjczFf
djE1OworICBjb21tb24gPSBsaWIvcGtjczFfdjE1LmM7CisKKyAgY2ZsYWdzID0gJyQoQ0ZMQUdT
X0dDUlkpIC1Xbm8tcmVkdW5kYW50LWRlY2xzIC1Xbm8tc2lnbi1jb21wYXJlJzsKKyAgY3BwZmxh
Z3MgPSAnJChDUFBGTEFHU19HQ1JZKSc7CisgIGRlcGVuZHMgPSBtcGk7Cit9OworCiBtb2R1bGUg
PSB7CiAgIG5hbWUgPSBhbGxfdmlkZW87CiAgIGNvbW1vbiA9IGxpYi9mYWtlX21vZHVsZS5jOwpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRz
L3BncC5jCmluZGV4IDVmYWRjMzNjNC4uYzgwZjZjYmFkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUv
Y29tbWFuZHMvcGdwLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL3BncC5jCkBAIC0yNCw2ICsy
NCw3IEBACiAjaW5jbHVkZSA8Z3J1Yi9maWxlLmg+CiAjaW5jbHVkZSA8Z3J1Yi9jb21tYW5kLmg+
CiAjaW5jbHVkZSA8Z3J1Yi9jcnlwdG8uaD4KKyNpbmNsdWRlIDxncnViL3BrY3MxX3YxNS5oPgog
I2luY2x1ZGUgPGdydWIvaTE4bi5oPgogI2luY2x1ZGUgPGdydWIvZ2NyeXB0L2djcnlwdC5oPgog
I2luY2x1ZGUgPGdydWIvcHVia2V5Lmg+CkBAIC00MTEsMzIgKzQxMiw3IEBAIHN0YXRpYyBpbnQK
IHJzYV9wYWQgKGdjcnlfbXBpX3QgKmhtcGksIGdydWJfdWludDhfdCAqaHZhbCwKIAkgY29uc3Qg
Z2NyeV9tZF9zcGVjX3QgKmhhc2gsIHN0cnVjdCBncnViX3B1YmxpY19zdWJrZXkgKnNrKQogewot
ICBncnViX3NpemVfdCB0bGVuLCBlbWxlbiwgZmZsZW47Ci0gIGdydWJfdWludDhfdCAqZW0sICpl
bXB0cjsKLSAgdW5zaWduZWQgbmJpdHMgPSBnY3J5X21waV9nZXRfbmJpdHMgKHNrLT5tcGlzWzBd
KTsKLSAgaW50IHJldDsKLSAgdGxlbiA9IGhhc2gtPm1kbGVuICsgaGFzaC0+YXNubGVuOwotICBl
bWxlbiA9IChuYml0cyArIDcpIC8gODsKLSAgaWYgKGVtbGVuIDwgdGxlbiArIDExKQotICAgIHJl
dHVybiAxOwotCi0gIGVtID0gZ3J1Yl9tYWxsb2MgKGVtbGVuKTsKLSAgaWYgKCFlbSkKLSAgICBy
ZXR1cm4gMTsKLQotICBlbVswXSA9IDB4MDA7Ci0gIGVtWzFdID0gMHgwMTsKLSAgZmZsZW4gPSBl
bWxlbiAtIHRsZW4gLSAzOwotICBmb3IgKGVtcHRyID0gZW0gKyAyOyBlbXB0ciA8IGVtICsgMiAr
IGZmbGVuOyBlbXB0cisrKQotICAgICplbXB0ciA9IDB4ZmY7Ci0gICplbXB0cisrID0gMHgwMDsK
LSAgZ3J1Yl9tZW1jcHkgKGVtcHRyLCBoYXNoLT5hc25vaWQsIGhhc2gtPmFzbmxlbik7Ci0gIGVt
cHRyICs9IGhhc2gtPmFzbmxlbjsKLSAgZ3J1Yl9tZW1jcHkgKGVtcHRyLCBodmFsLCBoYXNoLT5t
ZGxlbik7Ci0KLSAgcmV0ID0gZ2NyeV9tcGlfc2NhbiAoaG1waSwgR0NSWU1QSV9GTVRfVVNHLCBl
bSwgZW1sZW4sIDApOwotICBncnViX2ZyZWUgKGVtKTsKLSAgcmV0dXJuIHJldDsKKyAgcmV0dXJu
IGdydWJfY3J5cHRvX3JzYV9wYWQgKGhtcGksIGh2YWwsIGhhc2gsIHNrLT5tcGlzWzBdKTsKIH0K
IAogc3RydWN0IGdydWJfcHVia2V5X2NvbnRleHQKZGlmZiAtLWdpdCBhL2dydWItY29yZS9saWIv
cGtjczFfdjE1LmMgYi9ncnViLWNvcmUvbGliL3BrY3MxX3YxNS5jCm5ldyBmaWxlIG1vZGUgMTAw
NjQ0CmluZGV4IDAwMDAwMDAwMC4uNjY4MGY4ODY2Ci0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1j
b3JlL2xpYi9wa2NzMV92MTUuYwpAQCAtMCwwICsxLDY0IEBACisvKgorICogIEdSVUIgIC0tICBH
UmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKKyAqICBDb3B5cmlnaHQgKEMpIDIwMTMgIEZyZWUgU29m
dHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICoKKyAqICBHUlVCIGlzIGZyZWUgc29mdHdhcmU6IHlv
dSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKKyAqICBpdCB1bmRlciB0aGUgdGVy
bXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxpc2hlZCBieQorICog
IHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9uIDMgb2YgdGhlIExp
Y2Vuc2UsIG9yCisgKiAgKGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVyc2lvbi4KKyAqCisg
KiAgR1JVQiBpcyBkaXN0cmlidXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdpbGwgYmUgdXNlZnVs
LAorICogIGJ1dCBXSVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVuIHRoZSBpbXBsaWVk
IHdhcnJhbnR5IG9mCisgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1MgRk9SIEEgUEFSVElD
VUxBUiBQVVJQT1NFLiAgU2VlIHRoZQorICogIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGZv
ciBtb3JlIGRldGFpbHMuCisgKgorICogIFlvdSBzaG91bGQgaGF2ZSByZWNlaXZlZCBhIGNvcHkg
b2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlCisgKiAgYWxvbmcgd2l0aCBHUlVCLiAg
SWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+LgorICovCisKKyNpbmNs
dWRlIDxncnViL2RsLmg+CisjaW5jbHVkZSA8Z3J1Yi9nY3J5cHQvZ2NyeXB0Lmg+CisjaW5jbHVk
ZSA8Z3J1Yi9wa2NzMV92MTUuaD4KKworR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIpOworCisv
KgorICogR2l2ZW4gYSBoYXNoIHZhbHVlICdodmFsJywgb2YgaGFzaCBzcGVjaWZpY2F0aW9uICdo
YXNoJywgcGVyZm9ybQorICogdGhlIEVNU0EtUEtDUzEtdjFfNSBwYWRkaW5nIHN1aXRhYmxlIGZv
ciBhIGtleSB3aXRoIG1vZHVsdXMgJ21vZCcKKyAqIChzZWUgUkZDIDgwMTcgcyA5LjIpIGFuZCBw
bGFjZSB0aGUgcmVzdWx0IGluICdobXBpJy4KKyAqLworZ2NyeV9lcnJfY29kZV90CitncnViX2Ny
eXB0b19yc2FfcGFkIChnY3J5X21waV90ICpobXBpLCBncnViX3VpbnQ4X3QgKmh2YWwsCisgICAg
ICAgICAgICAgICAgICAgICBjb25zdCBnY3J5X21kX3NwZWNfdCAqaGFzaCwgZ2NyeV9tcGlfdCBt
b2QpCit7CisgIGdydWJfc2l6ZV90IHRsZW4sIGVtbGVuLCBmZmxlbjsKKyAgZ3J1Yl91aW50OF90
ICplbSwgKmVtcHRyOworICB1bnNpZ25lZCBuYml0cyA9IGdjcnlfbXBpX2dldF9uYml0cyAobW9k
KTsKKyAgaW50IHJldDsKKworICB0bGVuID0gaGFzaC0+bWRsZW4gKyBoYXNoLT5hc25sZW47Cisg
IGVtbGVuID0gKG5iaXRzICsgNykgLyA4OworICBpZiAoZW1sZW4gPCB0bGVuICsgMTEpCisgICAg
cmV0dXJuIEdQR19FUlJfVE9PX1NIT1JUOworCisgIGVtID0gZ3J1Yl9tYWxsb2MgKGVtbGVuKTsK
KyAgaWYgKGVtID09IE5VTEwpCisgICAgcmV0dXJuIEdQR19FUlJfT1VUX09GX01FTU9SWTsKKwor
ICBlbVswXSA9IDB4MDA7CisgIGVtWzFdID0gMHgwMTsKKyAgZmZsZW4gPSBlbWxlbiAtIHRsZW4g
LSAzOworCisgIGZvciAoZW1wdHIgPSBlbSArIDI7IGVtcHRyIDwgZW0gKyAyICsgZmZsZW47IGVt
cHRyKyspCisgICAgKmVtcHRyID0gMHhmZjsKKworICAqZW1wdHIrKyA9IDB4MDA7CisgIGdydWJf
bWVtY3B5IChlbXB0ciwgaGFzaC0+YXNub2lkLCBoYXNoLT5hc25sZW4pOworICBlbXB0ciArPSBo
YXNoLT5hc25sZW47CisgIGdydWJfbWVtY3B5IChlbXB0ciwgaHZhbCwgaGFzaC0+bWRsZW4pOwor
CisgIHJldCA9IGdjcnlfbXBpX3NjYW4gKGhtcGksIEdDUllNUElfRk1UX1VTRywgZW0sIGVtbGVu
LCAwKTsKKyAgZ3J1Yl9mcmVlIChlbSk7CisKKyAgcmV0dXJuIHJldDsKK30KZGlmZiAtLWdpdCBh
L2luY2x1ZGUvZ3J1Yi9wa2NzMV92MTUuaCBiL2luY2x1ZGUvZ3J1Yi9wa2NzMV92MTUuaApuZXcg
ZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAwMDAuLjg0NDUyYjBlMwotLS0gL2Rldi9udWxs
CisrKyBiL2luY2x1ZGUvZ3J1Yi9wa2NzMV92MTUuaApAQCAtMCwwICsxLDI3IEBACisvKgorICog
IEdSVUIgIC0tICBHUmFuZCBVbmlmaWVkIEJvb3Rsb2FkZXIKKyAqICBDb3B5cmlnaHQgKEMpIDIw
MTMgIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorICoKKyAqICBHUlVCIGlzIGZyZWUg
c29mdHdhcmU6IHlvdSBjYW4gcmVkaXN0cmlidXRlIGl0IGFuZC9vciBtb2RpZnkKKyAqICBpdCB1
bmRlciB0aGUgdGVybXMgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlIGFzIHB1Ymxp
c2hlZCBieQorICogIHRoZSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIGVpdGhlciB2ZXJzaW9u
IDMgb2YgdGhlIExpY2Vuc2UsIG9yCisgKiAgKGF0IHlvdXIgb3B0aW9uKSBhbnkgbGF0ZXIgdmVy
c2lvbi4KKyAqCisgKiAgR1JVQiBpcyBkaXN0cmlidXRlZCBpbiB0aGUgaG9wZSB0aGF0IGl0IHdp
bGwgYmUgdXNlZnVsLAorICogIGJ1dCBXSVRIT1VUIEFOWSBXQVJSQU5UWTsgd2l0aG91dCBldmVu
IHRoZSBpbXBsaWVkIHdhcnJhbnR5IG9mCisgKiAgTUVSQ0hBTlRBQklMSVRZIG9yIEZJVE5FU1Mg
Rk9SIEEgUEFSVElDVUxBUiBQVVJQT1NFLiAgU2VlIHRoZQorICogIEdOVSBHZW5lcmFsIFB1Ymxp
YyBMaWNlbnNlIGZvciBtb3JlIGRldGFpbHMuCisgKgorICogIFlvdSBzaG91bGQgaGF2ZSByZWNl
aXZlZCBhIGNvcHkgb2YgdGhlIEdOVSBHZW5lcmFsIFB1YmxpYyBMaWNlbnNlCisgKiAgYWxvbmcg
d2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+Lgor
ICovCisKKy8qCisgKiBHaXZlbiBhIGhhc2ggdmFsdWUgJ2h2YWwnLCBvZiBoYXNoIHNwZWNpZmlj
YXRpb24gJ2hhc2gnLCBwZXJmb3JtCisgKiB0aGUgRU1TQS1QS0NTMS12MV81IHBhZGRpbmcgc3Vp
dGFibGUgZm9yIGEga2V5IHdpdGggbW9kdWx1cyAnbW9kJworICogKFNlZSBSRkMgODAxNyBzIDku
MikuCisgKi8KK2V4dGVybiBnY3J5X2Vycl9jb2RlX3QKK2dydWJfY3J5cHRvX3JzYV9wYWQgKGdj
cnlfbXBpX3QgKmhtcGksIGdydWJfdWludDhfdCAqaHZhbCwKKyAgICAgICAgICAgICAgICAgICAg
IGNvbnN0IGdjcnlfbWRfc3BlY190ICpoYXNoLCBnY3J5X21waV90IG1vZCk7CisKLS0gCjIuMzku
NSAoQXBwbGUgR2l0LTE1NCkKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
