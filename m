Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2FE66C27C55
	for <grub-devel@archiver.kernel.org>; Thu,  6 Jun 2024 16:15:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sFFlH-0003Ml-3H; Thu, 06 Jun 2024 12:14:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sFFlF-0003M7-Fe
 for grub-devel@gnu.org; Thu, 06 Jun 2024 12:14:45 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sFFlD-00052u-Hr
 for grub-devel@gnu.org; Thu, 06 Jun 2024 12:14:45 -0400
Received: from pps.filterd (m0353727.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 456G7Ldo030542; Thu, 6 Jun 2024 16:14:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc :
 content-transfer-encoding : date : from : in-reply-to : message-id :
 mime-version : references : subject : to; s=pp1;
 bh=GLvHXRgk6HAaVuEwaJZvrdCq+/LcxcbEvns+a4CNwcs=;
 b=f214xInMP+SO31dR9m/+7RJ2mP8Wj2RJ5zUEpbdBj6+f7mJjCOUG+gIp/2fh9XBXhV7+
 kEA6yEyoYOl51SqsXUAy7YpzvspSdcnwfAPoYZ6s0V0LvrTahR0aCMmwmjkSKEDc6H1G
 avLcU/+aclDYQuzfX/qvWjemCT8NsgwkwuKwTuE1xW4SS0J4eBS1pSPtZCFPlJbc9P6N
 upDt07+UCy/p9x3XjNzrit9LhKIeWRLUemhHyK3iwFUIOpz7pfOmPS6y624wCh54SYgt
 OBy1clcpd80GfYxo9l4M72GYBGvacPd5YMUg+apHAwrloCWA2gtygMGSMEAv8CwCwd8t AQ== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ykgbq80hw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 16:14:38 +0000
Received: from m0353727.ppops.net (m0353727.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 456GEcSX007397;
 Thu, 6 Jun 2024 16:14:38 GMT
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ykgbq80hk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 16:14:38 +0000
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 456F48HH008479; Thu, 6 Jun 2024 16:14:37 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 3ygec13phm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 06 Jun 2024 16:14:37 +0000
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com
 [10.20.54.102])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 456GEXLg30147276
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 6 Jun 2024 16:14:35 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 03E502004F;
 Thu,  6 Jun 2024 16:14:33 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D1F7F2004B;
 Thu,  6 Jun 2024 16:14:30 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.17.221])
 by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  6 Jun 2024 16:14:30 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 1/2] mkimage: create new ELF Note for SBAT
Date: Thu,  6 Jun 2024 21:44:09 +0530
Message-Id: <20240606161410.2396187-2-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240606161410.2396187-1-sudhakar@linux.ibm.com>
References: <20240606161410.2396187-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: pQNpMIFuZ3gfZTUUd6E68hVp0M_E1Nd5
X-Proofpoint-ORIG-GUID: GfZSNyJY6_KgXX6YjtpAMLCFv6ixIO-3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-06_01,2024-06-06_02,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0
 suspectscore=0 clxscore=1015 mlxlogscore=999 lowpriorityscore=0
 phishscore=0 mlxscore=0 bulkscore=0 spamscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2405010000 definitions=main-2406060117
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H3=0.001,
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

d2UgYWRkIGEgbmV3IEVMRiBub3RlIGZvciBTQkFUIHdoaWNoIHN0b3JlIHRoZSBTQkFUIGRhdGEu
ClRoZSBuYW1lIGZpZWxkIG9mIHNoYWxsIGJlIHRoZSBzdHJpbmcgIlNlY3VyZS1Cb290LUFkdmFu
Y2VkLVRhcmdldGluZyIsIHplcm8tcGFkZGVkCnRvIDQgYnl0ZSBhbGlnbm1lbnQuIFRoZSB0eXBl
IGZpZWxkIHNoYWxsIGJlIDB4NDE1MzY5NjcgKHRoZSBBU0NJSSB2YWx1ZXMKZm9yIHRoZSBzdHJp
bmcgInNiYXQiKS4KClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJA
bGludXguaWJtLmNvbT4KQ28tYXV0aG9yZWQtYnk6IERhbmllbCBBeHRlbnMgPGRqYUBheHRlbnMu
bmV0PgotLS0KIGluY2x1ZGUvZ3J1Yi91dGlsL21raW1hZ2UuaCB8ICA0ICstLQogdXRpbC9ncnVi
LW1raW1hZ2V4eC5jICAgICAgIHwgNTkgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKyst
LS0tLQogMiBmaWxlcyBjaGFuZ2VkLCA1MyBpbnNlcnRpb25zKCspLCAxMCBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdXRpbC9ta2ltYWdlLmggYi9pbmNsdWRlL2dydWIv
dXRpbC9ta2ltYWdlLmgKaW5kZXggNmYxZGE4OWI5Li44ODFlMzAzMWYgMTAwNjQ0Ci0tLSBhL2lu
Y2x1ZGUvZ3J1Yi91dGlsL21raW1hZ2UuaAorKysgYi9pbmNsdWRlL2dydWIvdXRpbC9ta2ltYWdl
LmgKQEAgLTUxLDEyICs1MSwxMiBAQCBncnViX21raW1hZ2VfbG9hZF9pbWFnZTY0IChjb25zdCBj
aGFyICprZXJuZWxfcGF0aCwKIAkJCSAgIGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2Vf
dGFyZ2V0X2Rlc2MgKmltYWdlX3RhcmdldCk7CiB2b2lkCiBncnViX21raW1hZ2VfZ2VuZXJhdGVf
ZWxmMzIgKGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MgKmltYWdl
X3RhcmdldCwKLQkJCSAgICAgaW50IG5vdGUsIHNpemVfdCBhcHBzaWdfc2l6ZSwgY2hhciAqKmNv
cmVfaW1nLCBzaXplX3QgKmNvcmVfc2l6ZSwKKwkJCSAgICAgaW50IG5vdGUsIHNpemVfdCBhcHBz
aWdfc2l6ZSwgY2hhciAqc2JhdCwgY2hhciAqKmNvcmVfaW1nLCBzaXplX3QgKmNvcmVfc2l6ZSwK
IAkJCSAgICAgRWxmMzJfQWRkciB0YXJnZXRfYWRkciwKIAkJCSAgICAgc3RydWN0IGdydWJfbWtp
bWFnZV9sYXlvdXQgKmxheW91dCk7CiB2b2lkCiBncnViX21raW1hZ2VfZ2VuZXJhdGVfZWxmNjQg
KGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MgKmltYWdlX3Rhcmdl
dCwKLQkJCSAgICAgaW50IG5vdGUsIHNpemVfdCBhcHBzaWdfc2l6ZSwgY2hhciAqKmNvcmVfaW1n
LCBzaXplX3QgKmNvcmVfc2l6ZSwKKwkJCSAgICAgaW50IG5vdGUsIHNpemVfdCBhcHBzaWdfc2l6
ZSwgY2hhciAqc2JhdCwgY2hhciAqKmNvcmVfaW1nLCBzaXplX3QgKmNvcmVfc2l6ZSwKIAkJCSAg
ICAgRWxmNjRfQWRkciB0YXJnZXRfYWRkciwKIAkJCSAgICAgc3RydWN0IGdydWJfbWtpbWFnZV9s
YXlvdXQgKmxheW91dCk7CiAKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2ltYWdleHguYyBiL3V0
aWwvZ3J1Yi1ta2ltYWdleHguYwppbmRleCA3YjZmNDNmNzcuLjM0ZjVmZGZiNiAxMDA2NDQKLS0t
IGEvdXRpbC9ncnViLW1raW1hZ2V4eC5jCisrKyBiL3V0aWwvZ3J1Yi1ta2ltYWdleHguYwpAQCAt
ODUsNiArODUsMTQgQEAgc3RydWN0IGdydWJfaWVlZTEyNzVfbm90ZQogICBzdHJ1Y3QgZ3J1Yl9p
ZWVlMTI3NV9ub3RlX2Rlc2MgZGVzY3JpcHRvcjsKIH07CiAKKyNkZWZpbmUgR1JVQl9TQkFUX05P
VEVfTkFNRSAiU2VjdXJlLUJvb3QtQWR2YW5jZWQtVGFyZ2V0aW5nIgorI2RlZmluZSBHUlVCX1NC
QVRfTk9URV9UWVBFIDB4NzM2MjYxNzQgLyogInNiYXQiICovCisKK3N0cnVjdCBncnViX3NiYXRf
bm90ZSB7CisgIEVsZjMyX05oZHIgaGVhZGVyOworICBjaGFyIG5hbWVbQUxJR05fVVAoc2l6ZW9m
KEdSVUJfU0JBVF9OT1RFX05BTUUpLCA0KV07Cit9OworCiAjZGVmaW5lIEdSVUJfQVBQRU5ERURf
U0lHTkFUVVJFX05PVEVfTkFNRSAiQXBwZW5kZWQtU2lnbmF0dXJlIgogI2RlZmluZSBHUlVCX0FQ
UEVOREVEX1NJR05BVFVSRV9OT1RFX1RZUEUgMHg0MTUzNjk2NyAvKiAiQVNpZyIgKi8KIApAQCAt
MjE3LDcgKzIyNSw3IEBAIGdydWJfYXJtX3JlbG9jX2p1bXAyNCAoZ3J1Yl91aW50MzJfdCAqdGFy
Z2V0LCBFbGYzMl9BZGRyIHN5bV9hZGRyKQogCiB2b2lkCiBTVUZGSVggKGdydWJfbWtpbWFnZV9n
ZW5lcmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0YWxsX2ltYWdlX3RhcmdldF9kZXNj
ICppbWFnZV90YXJnZXQsCi0JCQkJICAgIGludCBub3RlLCBzaXplX3QgYXBwc2lnX3NpemUsIGNo
YXIgKipjb3JlX2ltZywgc2l6ZV90ICpjb3JlX3NpemUsCisJCQkJICAgIGludCBub3RlLCBzaXpl
X3QgYXBwc2lnX3NpemUsIGNoYXIgKnNiYXQsIGNoYXIgKipjb3JlX2ltZywgc2l6ZV90ICpjb3Jl
X3NpemUsCiAJCQkJICAgIEVsZl9BZGRyIHRhcmdldF9hZGRyLAogCQkJCSAgICBzdHJ1Y3QgZ3J1
Yl9ta2ltYWdlX2xheW91dCAqbGF5b3V0KQogewpAQCAtMjI2LDEwICsyMzQsMTcgQEAgU1VGRklY
IChncnViX21raW1hZ2VfZ2VuZXJhdGVfZWxmKSAoY29uc3Qgc3RydWN0IGdydWJfaW5zdGFsbF9p
bWFnZV90YXJnZXRfZGVzYwogICBFbGZfRWhkciAqZWhkcjsKICAgRWxmX1BoZHIgKnBoZHI7CiAg
IEVsZl9TaGRyICpzaGRyOwotICBpbnQgaGVhZGVyX3NpemUsIGZvb3Rlcl9zaXplID0gMDsKKyAg
aW50IGhlYWRlcl9zaXplLCBmb290ZXJfc2l6ZSA9IDAsIGZvb3Rlcl9vZmZzZXQgPSAwOwogICBp
bnQgcGhudW0gPSAxOwogICBpbnQgc2hudW0gPSA0OwogICBpbnQgc3RyaW5nX3NpemUgPSBzaXpl
b2YgKCIudGV4dCIpICsgc2l6ZW9mICgibW9kcyIpICsgMTsKKyAgY2hhciAqZm9vdGVyOworCisg
IGlmIChzYmF0KQorICAgIHsKKyAgICAgIHBobnVtKys7CisgICAgICBmb290ZXJfc2l6ZSArPSBB
TElHTl9VUCAoc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9zYmF0X25vdGUpICsgbGF5b3V0LT5zYmF0X3Np
emUsIDQpOworICAgIH0KIAogICBpZiAoYXBwc2lnX3NpemUpCiAgICAgewpAQCAtMjYzLDYgKzI3
OCw3IEBAIFNVRkZJWCAoZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZikgKGNvbnN0IHN0cnVjdCBn
cnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MKICAgZWhkciA9ICh2b2lkICopIGVsZl9pbWc7
CiAgIHBoZHIgPSAodm9pZCAqKSAoZWxmX2ltZyArIHNpemVvZiAoKmVoZHIpKTsKICAgc2hkciA9
ICh2b2lkICopIChlbGZfaW1nICsgc2l6ZW9mICgqZWhkcikgKyBwaG51bSAqIHNpemVvZiAoKnBo
ZHIpKTsKKyAgZm9vdGVyID0gZWxmX2ltZyArIHByb2dyYW1fc2l6ZSArIGhlYWRlcl9zaXplOwog
ICBtZW1jcHkgKGVoZHItPmVfaWRlbnQsIEVMRk1BRywgU0VMRk1BRyk7CiAgIGVoZHItPmVfaWRl
bnRbRUlfQ0xBU1NdID0gRUxGQ0xBU1NYWDsKICAgaWYgKCFpbWFnZV90YXJnZXQtPmJpZ2VuZGlh
bikKQEAgLTQzNSw2ICs0NTEsOCBAQCBTVUZGSVggKGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYp
IChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0YWxsX2ltYWdlX3RhcmdldF9kZXNjCiAgICAgICBwaGRy
LT5wX2ZpbGVzeiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoWEVOX05PVEVfU0laRSk7CiAgICAg
ICBwaGRyLT5wX21lbXN6ID0gMDsKICAgICAgIHBoZHItPnBfb2Zmc2V0ID0gZ3J1Yl9ob3N0X3Rv
X3RhcmdldDMyIChoZWFkZXJfc2l6ZSArIHByb2dyYW1fc2l6ZSk7CisgICAgICBmb290ZXIgPSBw
dHI7CisgICAgICBmb290ZXJfb2Zmc2V0ID0gWEVOX05PVEVfU0laRTsKICAgICB9CiAKICAgaWYg
KGltYWdlX3RhcmdldC0+aWQgPT0gSU1BR0VfWEVOX1BWSCkKQEAgLTQ2OCw2ICs0ODYsOCBAQCBT
VUZGSVggKGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0
YWxsX2ltYWdlX3RhcmdldF9kZXNjCiAgICAgICBwaGRyLT5wX2ZpbGVzeiA9IGdydWJfaG9zdF90
b190YXJnZXQzMiAoWEVOX1BWSF9OT1RFX1NJWkUpOwogICAgICAgcGhkci0+cF9tZW1zeiA9IDA7
CiAgICAgICBwaGRyLT5wX29mZnNldCA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoaGVhZGVyX3Np
emUgKyBwcm9ncmFtX3NpemUpOworICAgICAgZm9vdGVyID0gcHRyOworICAgICAgZm9vdGVyX29m
ZnNldCA9IFhFTl9QVkhfTk9URV9TSVpFOwogICAgIH0KIAogICBpZiAobm90ZSkKQEAgLTQ5OCwx
NSArNTE4LDM5IEBAIFNVRkZJWCAoZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZikgKGNvbnN0IHN0
cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MKICAgICAgIHBoZHItPnBfZmlsZXN6
ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChub3RlX3NpemUpOwogICAgICAgcGhkci0+cF9tZW1z
eiA9IDA7CiAgICAgICBwaGRyLT5wX29mZnNldCA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoaGVh
ZGVyX3NpemUgKyBwcm9ncmFtX3NpemUpOworICAgICAgZm9vdGVyID0gKGVsZl9pbWcgKyBwcm9n
cmFtX3NpemUgKyBoZWFkZXJfc2l6ZSArIG5vdGVfc2l6ZSk7CisgICAgICBmb290ZXJfb2Zmc2V0
ICs9IG5vdGVfc2l6ZTsKKyAgICB9CisKKyAgaWYgKHNiYXQpCisgICAgeworICAgICAgaW50IG5v
dGVfc2l6ZSA9IEFMSUdOX1VQKHNpemVvZiAoc3RydWN0IGdydWJfc2JhdF9ub3RlKSArIGxheW91
dC0+c2JhdF9zaXplLCA0KTsKKyAgICAgIHN0cnVjdCBncnViX3NiYXRfbm90ZSAqbm90ZV9wdHIg
PSAoc3RydWN0IGdydWJfc2JhdF9ub3RlICopZm9vdGVyOworCisgICAgICBub3RlX3B0ci0+aGVh
ZGVyLm5fbmFtZXN6ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChzaXplb2YgKEdSVUJfU0JBVF9O
T1RFX05BTUUpKTsKKyAgICAgIG5vdGVfcHRyLT5oZWFkZXIubl9kZXNjc3ogPSBncnViX2hvc3Rf
dG9fdGFyZ2V0MzIgKEFMSUdOX1VQKGxheW91dC0+c2JhdF9zaXplLCA0KSk7CisgICAgICBub3Rl
X3B0ci0+aGVhZGVyLm5fdHlwZSA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoR1JVQl9TQkFUX05P
VEVfVFlQRSk7CisgICAgICBtZW1jcHkgKG5vdGVfcHRyLT5uYW1lLCBHUlVCX1NCQVRfTk9URV9O
QU1FLCBzaXplb2YgKEdSVUJfU0JBVF9OT1RFX05BTUUpKTsKKyAgICAgIG1lbWNweSAoKGNoYXIg
Kikobm90ZV9wdHIgKyAxKSwgc2JhdCwgbGF5b3V0LT5zYmF0X3NpemUpOworCisgICAgICBwaGRy
Kys7CisgICAgICBwaGRyLT5wX3R5cGUgPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIgKFBUX05PVEUp
OworICAgICAgcGhkci0+cF9mbGFncyA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoUEZfUik7Cisg
ICAgICBwaGRyLT5wX2FsaWduID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChpbWFnZV90YXJnZXQt
PnZvaWRwX3NpemVvZik7CisgICAgICBwaGRyLT5wX3ZhZGRyID0gMDsKKyAgICAgIHBoZHItPnBf
cGFkZHIgPSAwOworICAgICAgcGhkci0+cF9maWxlc3ogPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIg
KG5vdGVfc2l6ZSk7CisgICAgICBwaGRyLT5wX21lbXN6ID0gMDsKKyAgICAgIHBoZHItPnBfb2Zm
c2V0ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChoZWFkZXJfc2l6ZSArIHByb2dyYW1fc2l6ZSAr
IGZvb3Rlcl9vZmZzZXQpOworCisgICAgICBmb290ZXIgKz0gbm90ZV9zaXplOworICAgICAgZm9v
dGVyX29mZnNldCArPSBub3RlX3NpemU7CiAgICAgfQogCiAgIGlmIChhcHBzaWdfc2l6ZSkKICAg
ICB7CiAgICAgICBpbnQgbm90ZV9zaXplID0gQUxJR05fVVAgKHNpemVvZiAoc3RydWN0IGdydWJf
YXBwZW5kZWRfc2lnbmF0dXJlX25vdGUpICsgYXBwc2lnX3NpemUsIDQpOwotICAgICAgc3RydWN0
IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25vdGUgKm5vdGVfcHRyID0gKHN0cnVjdCBncnViX2Fw
cGVuZGVkX3NpZ25hdHVyZV9ub3RlICopCi0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAoZWxmX2ltZyArIHByb2dyYW1fc2l6ZSArIGhlYWRlcl9z
aXplICsKLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIChub3RlID8gc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9pZWVlMTI3NV9ub3RlKSA6IDApKTsKLQor
ICAgICAgc3RydWN0IGdydWJfYXBwZW5kZWRfc2lnbmF0dXJlX25vdGUgKm5vdGVfcHRyID0gKHN0
cnVjdCBncnViX2FwcGVuZGVkX3NpZ25hdHVyZV9ub3RlICopZm9vdGVyOwogICAgICAgbm90ZV9w
dHItPmhlYWRlci5uX25hbWVzeiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoc2l6ZW9mIChHUlVC
X0FQUEVOREVEX1NJR05BVFVSRV9OT1RFX05BTUUpKTsKICAgICAgIC8qIG5lZWRzIHRvIHNpdCBh
dCB0aGUgZW5kLCBzbyB3ZSByb3VuZCB0aGlzIHVwIGFuZCBzaWduIHNvbWUgemVybyBwYWRkaW5n
ICovCiAgICAgICBub3RlX3B0ci0+aGVhZGVyLm5fZGVzY3N6ID0gZ3J1Yl9ob3N0X3RvX3Rhcmdl
dDMyIChBTElHTl9VUCAoYXBwc2lnX3NpemUsIDQpKTsKQEAgLTUyMSw4ICs1NjUsNyBAQCBTVUZG
SVggKGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0YWxs
X2ltYWdlX3RhcmdldF9kZXNjCiAgICAgICBwaGRyLT5wX3BhZGRyID0gMDsKICAgICAgIHBoZHIt
PnBfZmlsZXN6ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChub3RlX3NpemUpOwogICAgICAgcGhk
ci0+cF9tZW1zeiA9IDA7Ci0gICAgICBwaGRyLT5wX29mZnNldCA9IGdydWJfaG9zdF90b190YXJn
ZXQzMiAoaGVhZGVyX3NpemUgKyBwcm9ncmFtX3NpemUgKwotICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIChub3RlID8gc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9pZWVl
MTI3NV9ub3RlKSA6IDApKTsKKyAgICAgIHBoZHItPnBfb2Zmc2V0ID0gZ3J1Yl9ob3N0X3RvX3Rh
cmdldDMyIChoZWFkZXJfc2l6ZSArIHByb2dyYW1fc2l6ZSArIGZvb3Rlcl9vZmZzZXQpOwogICAg
IH0KIAogICB7Ci0tIAoyLjM5LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
