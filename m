Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 23E4AC2BBCA
	for <grub-devel@archiver.kernel.org>; Tue, 25 Jun 2024 22:36:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sMDuL-0005Rf-Ou; Tue, 25 Jun 2024 17:41:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sMDu0-0005O1-T4
 for grub-devel@gnu.org; Tue, 25 Jun 2024 17:40:40 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sMDtG-0001dt-HY
 for grub-devel@gnu.org; Tue, 25 Jun 2024 17:40:27 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45PKxHYm013037;
 Tue, 25 Jun 2024 21:06:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=pp1; bh=/n32tkPfsDooQ
 qtSX4Qfaydi/p+5t6QTBvDrjecsp7M=; b=R6tGHDES8S5iGrMmMHW03+/61DkQt
 P/j25wQg/Z4HxRI+2iibUfBNRdsrPaO8F3uC5+wGwMr+w64COWhLGXIsFpLfz0Qf
 oRvtkm8LkENUzTDCE00CFW38ewrlY+O18i2zD2Fi6iTLTesnFFLY7zvywiNa6B9w
 gKgf3A+pWDMS6gFntdnc6dA80C6SUqjnhyFaPiUUEh6wsYiYLbEttc9sz8kHMMkA
 +cTs02bVbdWWUzSDKyl5K39N1BTb4BHvZUxoFhmwyW8BtoL1eymWd6vXHatKX9hw
 kdH5DRocnPZJWLUgA1a2ZRe7+bfIGQz0PKlfmKMQ625XoGGgBr1Wz8lJg==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4005d900mc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 25 Jun 2024 21:06:55 +0000 (GMT)
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 45PL6tc7024077;
 Tue, 25 Jun 2024 21:06:55 GMT
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4005d900m9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 25 Jun 2024 21:06:55 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 45PJeQ27000388; Tue, 25 Jun 2024 21:06:54 GMT
Received: from smtprelay01.fra02v.mail.ibm.com ([9.218.2.227])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 3yxbn388rq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 25 Jun 2024 21:06:54 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay01.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 45PL6o5m55050672
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 Jun 2024 21:06:52 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id A473720043;
 Tue, 25 Jun 2024 21:06:50 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D380320040;
 Tue, 25 Jun 2024 21:06:48 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.126.222])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 25 Jun 2024 21:06:48 +0000 (GMT)
To: grub-devel@gnu.org
Subject: [PATCH v2 1/2] mkimage: create new ELF Note for SBAT
Date: Wed, 26 Jun 2024 02:36:33 +0530
Message-Id: <20240625210634.563653-2-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240625210634.563653-1-sudhakar@linux.ibm.com>
References: <20240625210634.563653-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 5T-dm7WtiPBjzNyGRZce3QHUCBK6g5y1
X-Proofpoint-ORIG-GUID: 6ZFjFF1-VvFjF7yNLkBe9I5YKWA4r0DA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-25_15,2024-06-25_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 mlxlogscore=999
 suspectscore=0 mlxscore=0 bulkscore=0 adultscore=0 spamscore=0
 clxscore=1015 phishscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2406140001 definitions=main-2406250155
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 T_SPF_HELO_TEMPERROR=0.01,
 T_SPF_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
From: Sudhakar Kuppusamy via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, dja@axtens.net,
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com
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
ICAgfQogICAgICAgYnJlYWs7Ci0tIAoyLjM5LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVs
QGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZl
bAo=
