Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 52AADFA3747
	for <grub-devel@archiver.kernel.org>; Fri, 13 Sep 2024 11:19:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sp4KA-0007vM-3q; Fri, 13 Sep 2024 07:18:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sp4K7-0007uj-SN
 for grub-devel@gnu.org; Fri, 13 Sep 2024 07:18:47 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sp4K5-0001fl-1U
 for grub-devel@gnu.org; Fri, 13 Sep 2024 07:18:47 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48DA6af3015231;
 Fri, 13 Sep 2024 11:18:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=pp1; bh=I93ukEZ346Aw9
 nK+6GjIjEEEmdS9SJH32sepRzR5Ce4=; b=Yuk5zCVrutky8bz5UpEA1JCYzenbV
 3+crN+HA5Rky5Y9r0HQneJerAhYletGwkCS1GK38114z0tBQKaLT+uUc6tByo0Z2
 Yzo0xn0gQXw+LBaUN6f78b+ZbJYzwn8JNdPmcy3MTOQ+yzyVPrtg8/mcBJm1IXb4
 gbGqvVEPMyqPwETBhirH/FRyfwwRybQbaPrc8oIY1/nLr8fkn1BYW4j/lvRD2eej
 IelVMYOvP1z+h//YtQ/c24fS7D+0jan+4mesIHWdKmt5MZlMDHlnSYgwtsVnDk+/
 FleMIYi3vM6sb6lMx9GClaN+FsgBpsc/BgEalbYYX439J+chy4zFrGCLw==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41gegx9j78-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 11:18:41 +0000 (GMT)
Received: from m0353729.ppops.net (m0353729.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48DBIedD030706;
 Fri, 13 Sep 2024 11:18:40 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41gegx9j76-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 11:18:40 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48D9cdvO027328;
 Fri, 13 Sep 2024 11:18:39 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 41h3v3nev9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 11:18:39 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48DBIYI355902658
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Sep 2024 11:18:34 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5237120043;
 Fri, 13 Sep 2024 11:18:34 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DABFD20040;
 Fri, 13 Sep 2024 11:18:31 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.67.105])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 13 Sep 2024 11:18:31 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org, maroon@lists.linux.ibm.com
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, ltcgcw@linux.vnet.ibm.com,
 stefanb@linux.ibm.com, rnsastry@linux.ibm.com
Subject: [PATCH V3 INTERNAL 1/2] mkimage: create new ELF Note for SBAT
Date: Fri, 13 Sep 2024 16:48:22 +0530
Message-ID: <20240913111823.3053587-2-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20240913111823.3053587-1-sudhakar@linux.ibm.com>
References: <20240913111823.3053587-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: G8nwoMRM2Dzja4SaoRmPor10SEwwzeGA
X-Proofpoint-ORIG-GUID: KjDXuYkHj_wYJc3Y9-z7hzNAcJHA91Rz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-13_09,2024-09-13_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 mlxlogscore=999
 lowpriorityscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 adultscore=0 impostorscore=0 clxscore=1015 malwarescore=0 mlxscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2408220000 definitions=main-2409130076
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

SW4gb3JkZXIgdG8gc3RvcmUgdGhlIFNCQVQgZGF0YSwgd2UgY3JlYXRlIGEgbmV3IEVMRiBub3Rl
LiBUaGUgc3RyaW5nICJTZWN1cmUtQm9vdC1BZHZhbmNlZC1UYXJnZXRpbmciLAp6ZXJvLXBhZGRl
ZCB0byA0IGJ5dGUgYWxpZ25tZW50LCBzaGFsbCBiZSBlbnRlcmVkIGluIHRoZSBuYW1lIGZpZWxk
LiBUaGUgc3RyaW5nICJzYmF0IidzIEFTQ0lJIHZhbHVlcywKMHg0MTUzNjk2Nywgc2hvdWxkIGJl
IGVudGVyZWQgaW4gdGhlIHR5cGUgZmllbGQuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+CkNvLWF1dGhvcmVkLWJ5OiBEYW5pZWwgQXh0
ZW5zIDxkamFAYXh0ZW5zLm5ldD4KLS0tCiBpbmNsdWRlL2dydWIvdXRpbC9ta2ltYWdlLmggfCAg
NCArLS0KIHV0aWwvZ3J1Yi1ta2ltYWdleHguYyAgICAgICB8IDUxICsrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrLS0KIHV0aWwvbWtpbWFnZS5jICAgICAgICAgICAgICB8ICA1ICsr
LS0KIDMgZmlsZXMgY2hhbmdlZCwgNTQgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS9pbmNsdWRlL2dydWIvdXRpbC9ta2ltYWdlLmggYi9pbmNsdWRlL2dydWIvdXRp
bC9ta2ltYWdlLmgKaW5kZXggMzgxOWE2NzQ0Li45ZDc0ZjgyYzUgMTAwNjQ0Ci0tLSBhL2luY2x1
ZGUvZ3J1Yi91dGlsL21raW1hZ2UuaAorKysgYi9pbmNsdWRlL2dydWIvdXRpbC9ta2ltYWdlLmgK
QEAgLTUxLDEyICs1MSwxMiBAQCBncnViX21raW1hZ2VfbG9hZF9pbWFnZTY0IChjb25zdCBjaGFy
ICprZXJuZWxfcGF0aCwKIAkJCSAgIGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFy
Z2V0X2Rlc2MgKmltYWdlX3RhcmdldCk7CiB2b2lkCiBncnViX21raW1hZ2VfZ2VuZXJhdGVfZWxm
MzIgKGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MgKmltYWdlX3Rh
cmdldCwKLQkJCSAgICAgaW50IG5vdGUsIGNoYXIgKipjb3JlX2ltZywgc2l6ZV90ICpjb3JlX3Np
emUsCisJCQkgICAgIGludCBub3RlLCBjaGFyICpzYmF0LCBjaGFyICoqY29yZV9pbWcsIHNpemVf
dCAqY29yZV9zaXplLAogCQkJICAgICBFbGYzMl9BZGRyIHRhcmdldF9hZGRyLAogCQkJICAgICBz
dHJ1Y3QgZ3J1Yl9ta2ltYWdlX2xheW91dCAqbGF5b3V0KTsKIHZvaWQKIGdydWJfbWtpbWFnZV9n
ZW5lcmF0ZV9lbGY2NCAoY29uc3Qgc3RydWN0IGdydWJfaW5zdGFsbF9pbWFnZV90YXJnZXRfZGVz
YyAqaW1hZ2VfdGFyZ2V0LAotCQkJICAgICBpbnQgbm90ZSwgY2hhciAqKmNvcmVfaW1nLCBzaXpl
X3QgKmNvcmVfc2l6ZSwKKwkJCSAgICAgaW50IG5vdGUsIGNoYXIgKnNiYXQsIGNoYXIgKipjb3Jl
X2ltZywgc2l6ZV90ICpjb3JlX3NpemUsCiAJCQkgICAgIEVsZjY0X0FkZHIgdGFyZ2V0X2FkZHIs
CiAJCQkgICAgIHN0cnVjdCBncnViX21raW1hZ2VfbGF5b3V0ICpsYXlvdXQpOwogCmRpZmYgLS1n
aXQgYS91dGlsL2dydWItbWtpbWFnZXh4LmMgYi91dGlsL2dydWItbWtpbWFnZXh4LmMKaW5kZXgg
ZTUwYjI5NTMzLi45OWY2YWIwNWUgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta2ltYWdleHguYwor
KysgYi91dGlsL2dydWItbWtpbWFnZXh4LmMKQEAgLTEwNyw2ICsxMDcsMTQgQEAgc3RydWN0IHNl
Y3Rpb25fbWV0YWRhdGEKICAgY29uc3QgY2hhciAqc3RydGFiOwogfTsKIAorI2RlZmluZSBHUlVC
X1NCQVRfTk9URV9OQU1FICJTZWN1cmUtQm9vdC1BZHZhbmNlZC1UYXJnZXRpbmciCisjZGVmaW5l
IEdSVUJfU0JBVF9OT1RFX1RZUEUgMHg3MzYyNjE3NCAvKiAic2JhdCIgKi8KKworc3RydWN0IGdy
dWJfc2JhdF9ub3RlIHsKKyAgRWxmMzJfTmhkciBoZWFkZXI7CisgIGNoYXIgbmFtZVtBTElHTl9V
UChzaXplb2YoR1JVQl9TQkFUX05PVEVfTkFNRSksIDQpXTsKK307CisKIHN0YXRpYyBpbnQKIGlz
X3JlbG9jYXRhYmxlIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0YWxsX2ltYWdlX3RhcmdldF9kZXNj
ICppbWFnZV90YXJnZXQpCiB7CkBAIC0yMDgsNyArMjE2LDcgQEAgZ3J1Yl9hcm1fcmVsb2NfanVt
cDI0IChncnViX3VpbnQzMl90ICp0YXJnZXQsIEVsZjMyX0FkZHIgc3ltX2FkZHIpCiAKIHZvaWQK
IFNVRkZJWCAoZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZikgKGNvbnN0IHN0cnVjdCBncnViX2lu
c3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MgKmltYWdlX3RhcmdldCwKLQkJCQkgICAgaW50IG5vdGUs
IGNoYXIgKipjb3JlX2ltZywgc2l6ZV90ICpjb3JlX3NpemUsCisJCQkJICAgIGludCBub3RlLCBj
aGFyICpzYmF0LCBjaGFyICoqY29yZV9pbWcsIHNpemVfdCAqY29yZV9zaXplLAogCQkJCSAgICBF
bGZfQWRkciB0YXJnZXRfYWRkciwKIAkJCQkgICAgc3RydWN0IGdydWJfbWtpbWFnZV9sYXlvdXQg
KmxheW91dCkKIHsKQEAgLTIxNywxMCArMjI1LDE3IEBAIFNVRkZJWCAoZ3J1Yl9ta2ltYWdlX2dl
bmVyYXRlX2VsZikgKGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MK
ICAgRWxmX0VoZHIgKmVoZHI7CiAgIEVsZl9QaGRyICpwaGRyOwogICBFbGZfU2hkciAqc2hkcjsK
LSAgaW50IGhlYWRlcl9zaXplLCBmb290ZXJfc2l6ZSA9IDA7CisgIGludCBoZWFkZXJfc2l6ZSwg
Zm9vdGVyX3NpemUgPSAwLCBmb290ZXJfb2Zmc2V0ID0gMDsKICAgaW50IHBobnVtID0gMTsKICAg
aW50IHNobnVtID0gNDsKICAgaW50IHN0cmluZ19zaXplID0gc2l6ZW9mICgiLnRleHQiKSArIHNp
emVvZiAoIm1vZHMiKSArIDE7CisgIGNoYXIgKmZvb3RlcjsKKworICBpZiAoc2JhdCkKKyAgICB7
CisgICAgICBwaG51bSsrOworICAgICAgZm9vdGVyX3NpemUgKz0gQUxJR05fVVAgKHNpemVvZiAo
c3RydWN0IGdydWJfc2JhdF9ub3RlKSArIGxheW91dC0+c2JhdF9zaXplLCA0KTsKKyAgICB9CiAK
ICAgaWYgKGltYWdlX3RhcmdldC0+aWQgIT0gSU1BR0VfTE9PTkdTT05fRUxGKQogICAgIHBobnVt
ICs9IDI7CkBAIC0yNDgsNiArMjYzLDcgQEAgU1VGRklYIChncnViX21raW1hZ2VfZ2VuZXJhdGVf
ZWxmKSAoY29uc3Qgc3RydWN0IGdydWJfaW5zdGFsbF9pbWFnZV90YXJnZXRfZGVzYwogICBlaGRy
ID0gKHZvaWQgKikgZWxmX2ltZzsKICAgcGhkciA9ICh2b2lkICopIChlbGZfaW1nICsgc2l6ZW9m
ICgqZWhkcikpOwogICBzaGRyID0gKHZvaWQgKikgKGVsZl9pbWcgKyBzaXplb2YgKCplaGRyKSAr
IHBobnVtICogc2l6ZW9mICgqcGhkcikpOworICBmb290ZXIgPSBlbGZfaW1nICsgcHJvZ3JhbV9z
aXplICsgaGVhZGVyX3NpemU7CiAgIG1lbWNweSAoZWhkci0+ZV9pZGVudCwgRUxGTUFHLCBTRUxG
TUFHKTsKICAgZWhkci0+ZV9pZGVudFtFSV9DTEFTU10gPSBFTEZDTEFTU1hYOwogICBpZiAoIWlt
YWdlX3RhcmdldC0+YmlnZW5kaWFuKQpAQCAtNDIwLDYgKzQzNiw4IEBAIFNVRkZJWCAoZ3J1Yl9t
a2ltYWdlX2dlbmVyYXRlX2VsZikgKGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFy
Z2V0X2Rlc2MKICAgICAgIHBoZHItPnBfZmlsZXN6ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChY
RU5fTk9URV9TSVpFKTsKICAgICAgIHBoZHItPnBfbWVtc3ogPSAwOwogICAgICAgcGhkci0+cF9v
ZmZzZXQgPSBncnViX2hvc3RfdG9fdGFyZ2V0MzIgKGhlYWRlcl9zaXplICsgcHJvZ3JhbV9zaXpl
KTsKKyAgICAgIGZvb3RlciA9IHB0cjsKKyAgICAgIGZvb3Rlcl9vZmZzZXQgPSBYRU5fTk9URV9T
SVpFOwogICAgIH0KIAogICBpZiAoaW1hZ2VfdGFyZ2V0LT5pZCA9PSBJTUFHRV9YRU5fUFZIKQpA
QCAtNDUzLDYgKzQ3MSw4IEBAIFNVRkZJWCAoZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZikgKGNv
bnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MKICAgICAgIHBoZHItPnBf
ZmlsZXN6ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChYRU5fUFZIX05PVEVfU0laRSk7CiAgICAg
ICBwaGRyLT5wX21lbXN6ID0gMDsKICAgICAgIHBoZHItPnBfb2Zmc2V0ID0gZ3J1Yl9ob3N0X3Rv
X3RhcmdldDMyIChoZWFkZXJfc2l6ZSArIHByb2dyYW1fc2l6ZSk7CisgICAgICBmb290ZXIgPSBw
dHI7CisgICAgICBmb290ZXJfb2Zmc2V0ID0gWEVOX1BWSF9OT1RFX1NJWkU7CiAgICAgfQogCiAg
IGlmIChub3RlKQpAQCAtNDgzLDYgKzUwMywzMyBAQCBTVUZGSVggKGdydWJfbWtpbWFnZV9nZW5l
cmF0ZV9lbGYpIChjb25zdCBzdHJ1Y3QgZ3J1Yl9pbnN0YWxsX2ltYWdlX3RhcmdldF9kZXNjCiAg
ICAgICBwaGRyLT5wX2ZpbGVzeiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAobm90ZV9zaXplKTsK
ICAgICAgIHBoZHItPnBfbWVtc3ogPSAwOwogICAgICAgcGhkci0+cF9vZmZzZXQgPSBncnViX2hv
c3RfdG9fdGFyZ2V0MzIgKGhlYWRlcl9zaXplICsgcHJvZ3JhbV9zaXplKTsKKyAgICAgIGZvb3Rl
ciA9IChlbGZfaW1nICsgcHJvZ3JhbV9zaXplICsgaGVhZGVyX3NpemUgKyBub3RlX3NpemUpOwor
ICAgICAgZm9vdGVyX29mZnNldCArPSBub3RlX3NpemU7CisgICAgfQorCisgIGlmIChzYmF0KQor
ICAgIHsKKyAgICAgIGludCBub3RlX3NpemUgPSBBTElHTl9VUChzaXplb2YgKHN0cnVjdCBncnVi
X3NiYXRfbm90ZSkgKyBsYXlvdXQtPnNiYXRfc2l6ZSwgNCk7CisgICAgICBzdHJ1Y3QgZ3J1Yl9z
YmF0X25vdGUgKm5vdGVfcHRyID0gKHN0cnVjdCBncnViX3NiYXRfbm90ZSAqKWZvb3RlcjsKKwor
ICAgICAgbm90ZV9wdHItPmhlYWRlci5uX25hbWVzeiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAo
c2l6ZW9mIChHUlVCX1NCQVRfTk9URV9OQU1FKSk7CisgICAgICBub3RlX3B0ci0+aGVhZGVyLm5f
ZGVzY3N6ID0gZ3J1Yl9ob3N0X3RvX3RhcmdldDMyIChBTElHTl9VUChsYXlvdXQtPnNiYXRfc2l6
ZSwgNCkpOworICAgICAgbm90ZV9wdHItPmhlYWRlci5uX3R5cGUgPSBncnViX2hvc3RfdG9fdGFy
Z2V0MzIgKEdSVUJfU0JBVF9OT1RFX1RZUEUpOworICAgICAgbWVtY3B5IChub3RlX3B0ci0+bmFt
ZSwgR1JVQl9TQkFUX05PVEVfTkFNRSwgc2l6ZW9mIChHUlVCX1NCQVRfTk9URV9OQU1FKSk7Cisg
ICAgICBtZW1jcHkgKChjaGFyICopKG5vdGVfcHRyICsgMSksIHNiYXQsIGxheW91dC0+c2JhdF9z
aXplKTsKKworICAgICAgcGhkcisrOworICAgICAgcGhkci0+cF90eXBlID0gZ3J1Yl9ob3N0X3Rv
X3RhcmdldDMyIChQVF9OT1RFKTsKKyAgICAgIHBoZHItPnBfZmxhZ3MgPSBncnViX2hvc3RfdG9f
dGFyZ2V0MzIgKFBGX1IpOworICAgICAgcGhkci0+cF9hbGlnbiA9IGdydWJfaG9zdF90b190YXJn
ZXQzMiAoaW1hZ2VfdGFyZ2V0LT52b2lkcF9zaXplb2YpOworICAgICAgcGhkci0+cF92YWRkciA9
IDA7CisgICAgICBwaGRyLT5wX3BhZGRyID0gMDsKKyAgICAgIHBoZHItPnBfZmlsZXN6ID0gZ3J1
Yl9ob3N0X3RvX3RhcmdldDMyIChub3RlX3NpemUpOworICAgICAgcGhkci0+cF9tZW1zeiA9IDA7
CisgICAgICBwaGRyLT5wX29mZnNldCA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoaGVhZGVyX3Np
emUgKyBwcm9ncmFtX3NpemUgKyBmb290ZXJfb2Zmc2V0KTsKKworICAgICAgZm9vdGVyICs9IG5v
dGVfc2l6ZTsKKyAgICAgIGZvb3Rlcl9vZmZzZXQgKz0gbm90ZV9zaXplOwogICAgIH0KIAogICB7
CmRpZmYgLS1naXQgYS91dGlsL21raW1hZ2UuYyBiL3V0aWwvbWtpbWFnZS5jCmluZGV4IDhjNTY2
MDgyNS4uZTY3ZjdjZTczIDEwMDY0NAotLS0gYS91dGlsL21raW1hZ2UuYworKysgYi91dGlsL21r
aW1hZ2UuYwpAQCAtMTgxMyw2ICsxODEzLDcgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdl
IChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKICAgICBjYXNlIElNQUdFX0kz
ODZfSUVFRTEyNzU6CiAgICAgICB7CiAJZ3J1Yl91aW50NjRfdCB0YXJnZXRfYWRkcjsKKwljaGFy
ICpzYmF0ID0gTlVMTDsKIAlpZiAoaW1hZ2VfdGFyZ2V0LT5pZCA9PSBJTUFHRV9MT09OR1NPTl9F
TEYpCiAJICB7CiAJICAgIGlmIChjb21wID09IEdSVUJfQ09NUFJFU1NJT05fTk9ORSkKQEAgLTE4
MjQsMTAgKzE4MjUsMTAgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFy
ICpkaXIsIGNvbnN0IGNoYXIgKnByZWZpeCwKIAllbHNlCiAJICB0YXJnZXRfYWRkciA9IGltYWdl
X3RhcmdldC0+bGlua19hZGRyOwogCWlmIChpbWFnZV90YXJnZXQtPnZvaWRwX3NpemVvZiA9PSA0
KQotCSAgZ3J1Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZjMyIChpbWFnZV90YXJnZXQsIG5vdGUsICZj
b3JlX2ltZywgJmNvcmVfc2l6ZSwKKwkgIGdydWJfbWtpbWFnZV9nZW5lcmF0ZV9lbGYzMiAoaW1h
Z2VfdGFyZ2V0LCBub3RlLCBzYmF0LCAmY29yZV9pbWcsICZjb3JlX3NpemUsCiAJCQkJICAgICAg
IHRhcmdldF9hZGRyLCAmbGF5b3V0KTsKIAllbHNlCi0JICBncnViX21raW1hZ2VfZ2VuZXJhdGVf
ZWxmNjQgKGltYWdlX3RhcmdldCwgbm90ZSwgJmNvcmVfaW1nLCAmY29yZV9zaXplLAorCSAgZ3J1
Yl9ta2ltYWdlX2dlbmVyYXRlX2VsZjY0IChpbWFnZV90YXJnZXQsIG5vdGUsIHNiYXQsICZjb3Jl
X2ltZywgJmNvcmVfc2l6ZSwKIAkJCQkgICAgICAgdGFyZ2V0X2FkZHIsICZsYXlvdXQpOwogICAg
ICAgfQogICAgICAgYnJlYWs7Ci0tIAoyLjQzLjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
