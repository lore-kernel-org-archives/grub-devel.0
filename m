Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86ABDD59D7F
	for <grub-devel@archiver.kernel.org>; Mon, 25 Nov 2024 22:43:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tFhmI-0002xH-Sq; Mon, 25 Nov 2024 17:41:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmG-0002wO-3H
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:56 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1tFhmE-0004iM-8y
 for grub-devel@gnu.org; Mon, 25 Nov 2024 17:41:55 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4APDlUcZ012447;
 Mon, 25 Nov 2024 22:41:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=m/wnAvfdlsdsdioXg
 Xv+Zn/DLCElfNW/Wk5cF9jufus=; b=HxhsA0V7/W4PY/X/ohX4MpfDdY3zBtN6x
 BcnRYkQvjKlFvMPamtz+X2OoctiLeQRxBjc0fcmso5W3gb6tJs6Um9KoVVI7k8Ek
 jwl1m/NTqRw4+aOEeZZdk3QzEEpU9W93bx5YLBkNfDl02T2JA+ZqAKzWLA9ahQYa
 F7ux79vT6AypkRCTtEMXyh0mjoIkohcgm4UCDHdeejDSFBaGr4sjlW0tfoAS55iO
 +sL6F8ca1UmPAu3uDG4/a6/X13kDAU4294G0+L4ngG/b9l654xTZjJ0C5vs6owWB
 tt3fAmJxTUshX9WfOxwQUrv55cgf5I7i3XXkb1QfCf1MtF9yJz5gw==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43386navgv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:52 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4APFN5VA008861;
 Mon, 25 Nov 2024 22:41:51 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 433scrubqw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 25 Nov 2024 22:41:51 +0000
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4APMfoRM56951234
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Nov 2024 22:41:50 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0E7CC58059;
 Mon, 25 Nov 2024 22:41:50 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7564058058;
 Mon, 25 Nov 2024 22:41:49 +0000 (GMT)
Received: from sbct-3.pok.ibm.com (unknown [9.47.158.153])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 25 Nov 2024 22:41:49 +0000 (GMT)
From: Stefan Berger <stefanb@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl, glin@suse.com, avnish@linux.ibm.com,
 Stefan Berger <stefanb@linux.ibm.com>
Subject: [PATCH v2 3/5] ieee1275/tcg2: Refactor grub_ieee1275_tpm_init
Date: Mon, 25 Nov 2024 17:41:40 -0500
Message-ID: <20241125224142.1531174-4-stefanb@linux.ibm.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20241125224142.1531174-1-stefanb@linux.ibm.com>
References: <20241125224142.1531174-1-stefanb@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: mqziAKTrKB-eLQLIcmtguTLjL0m9ElAe
X-Proofpoint-ORIG-GUID: mqziAKTrKB-eLQLIcmtguTLjL0m9ElAe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 mlxscore=0
 mlxlogscore=999 suspectscore=0 impostorscore=0 malwarescore=0 spamscore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.19.0-2409260000
 definitions=main-2411250187
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.93, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

TW92ZSB0cG1fZ2V0X3RwbV92ZXJzaW9uIGludG8gZ3J1Yl9pZWVlMTI3NV90cG1faW5pdCBhbmQg
aW52YWxpZGF0ZQpncnViX2llZWUxMjc1X3RwbV9paGFuZGxlIGluIGNhc2Ugbm8gVFBNIDIgY291
bGQgYmUgZGV0ZWN0ZWQuIFRyeSB0aGUKaW5pdGlhbGl6YXRpb24gb25seSBvbmNlLiBVc2UgdGhl
IGdydWJfaWVlZTEyNzVfdHBtX2loYW5kbGUgYXMKaW5kaWNhdG9yIGZvciBhbiBhdmFpbGFibGUg
VFBNIGluc3RlYWQgb2YgZ3J1Yl9pZWVlMTI3NV90cG1fdmVyc2lvbiwKd2hpY2ggY2FuIG5vdyBi
ZSByZW1vdmVkLgoKU2lnbmVkLW9mZi1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5p
Ym0uY29tPgotLS0KIGdydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12dHBtLmMgfCAgMiAr
LQogZ3J1Yi1jb3JlL2xpYi9pZWVlMTI3NS90Y2cyLmMgICAgICAgICB8IDQzICsrKysrKysrKysr
LS0tLS0tLS0tLS0tLS0tLQogaW5jbHVkZS9ncnViL2llZWUxMjc1L3RwbS5oICAgICAgICAgICB8
ICAxIC0KIDMgZmlsZXMgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKSwgMjggZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2llZWUxMjc1L2libXZ0cG0uYyBiL2dy
dWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12dHBtLmMKaW5kZXggMjg0NjczMjE3Li4xNjU1
MmIxMzYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9pZWVlMTI3NS9pYm12dHBtLmMK
KysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2llZWUxMjc1L2libXZ0cG0uYwpAQCAtMTAwLDcgKzEw
MCw3IEBAIGdydWJfdHBtX21lYXN1cmUgKHVuc2lnbmVkIGNoYXIgKmJ1ZiwgZ3J1Yl9zaXplX3Qg
c2l6ZSwgZ3J1Yl91aW50OF90IHBjciwKICAgZ3J1Yl9kcHJpbnRmICgidHBtIiwgImxvZ19ldmVu
dCwgcGNyID0gJWQsIHNpemUgPSAweCUiIFBSSXhHUlVCX1NJWkUgIiwgJXNcbiIsCiAJCXBjciwg
c2l6ZSwgZGVzY3JpcHRpb24pOwogCi0gIGlmIChncnViX2llZWUxMjc1X3RwbV92ZXJzaW9uID09
IDIpCisgIGlmIChncnViX2llZWUxMjc1X3RwbV9paGFuZGxlICE9IElFRUUxMjc1X0lIQU5ETEVf
SU5WQUxJRCkKICAgICByZXR1cm4gdHBtMl9sb2dfZXZlbnQgKGJ1Ziwgc2l6ZSwgcGNyLCBkZXNj
cmlwdGlvbik7CiAKICAgcmV0dXJuIEdSVUJfRVJSX05PTkU7CmRpZmYgLS1naXQgYS9ncnViLWNv
cmUvbGliL2llZWUxMjc1L3RjZzIuYyBiL2dydWItY29yZS9saWIvaWVlZTEyNzUvdGNnMi5jCmlu
ZGV4IDhjNDMwNmFlOC4uOGYyOWIzYzFlIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL2llZWUx
Mjc1L3RjZzIuYworKysgYi9ncnViLWNvcmUvbGliL2llZWUxMjc1L3RjZzIuYwpAQCAtMjMsMzkg
KzIzLDMwIEBACiAjaW5jbHVkZSA8Z3J1Yi9tbS5oPgogI2luY2x1ZGUgPGdydWIvbWlzYy5oPgog
Ci1ncnViX2llZWUxMjc1X2loYW5kbGVfdCBncnViX2llZWUxMjc1X3RwbV9paGFuZGxlOwotZ3J1
Yl91aW50OF90IGdydWJfaWVlZTEyNzVfdHBtX3ZlcnNpb247Ci0KLXN0YXRpYyB2b2lkCi10cG1f
Z2V0X3RwbV92ZXJzaW9uICh2b2lkKQotewotICBncnViX2llZWUxMjc1X3BoYW5kbGVfdCB2dHBt
OwotICBjaGFyIGJ1ZmZlclsyMF07Ci0KLSAgaWYgKCFncnViX2llZWUxMjc1X2ZpbmRkZXZpY2Ug
KCIvdmRldmljZS92dHBtIiwgJnZ0cG0pICYmCi0gICAgICAhZ3J1Yl9pZWVlMTI3NV9nZXRfcHJv
cGVydHkgKHZ0cG0sICJjb21wYXRpYmxlIiwgYnVmZmVyLAotICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHNpemVvZiAoYnVmZmVyKSwgTlVMTCkgJiYKLSAgICAgICFncnViX3N0cmNt
cCAoYnVmZmVyLCAiSUJNLHZ0cG0yMCIpKQotICAgIGdydWJfaWVlZTEyNzVfdHBtX3ZlcnNpb24g
PSAyOwotfQorZ3J1Yl9pZWVlMTI3NV9paGFuZGxlX3QgZ3J1Yl9pZWVlMTI3NV90cG1faWhhbmRs
ZSA9IElFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRDsKIAogZ3J1Yl9lcnJfdAogZ3J1Yl9pZWVlMTI3
NV90cG1faW5pdCAodm9pZCkKIHsKLSAgc3RhdGljIGludCBpbml0X3N1Y2Nlc3MgPSAwOworICBn
cnViX2llZWUxMjc1X3BoYW5kbGVfdCB2dHBtOworICBzdGF0aWMgaW50IGluaXRfdHJpZWQgPSAw
OworICBjaGFyIGJ1ZmZlclsyMF07CiAKLSAgaWYgKCFpbml0X3N1Y2Nlc3MpCisgIGlmICghaW5p
dF90cmllZCkKICAgICB7Ci0gICAgICBpZiAoZ3J1Yl9pZWVlMTI3NV9vcGVuICgiL3ZkZXZpY2Uv
dnRwbSIsICZncnViX2llZWUxMjc1X3RwbV9paGFuZGxlKSA8IDApCi0JewotCSAgZ3J1Yl9pZWVl
MTI3NV90cG1faWhhbmRsZSA9IElFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRDsKLQkgIHJldHVybiBH
UlVCX0VSUl9VTktOT1dOX0RFVklDRTsKLQl9Ci0KLSAgICAgIGluaXRfc3VjY2VzcyA9IDE7Ci0K
LSAgICAgIHRwbV9nZXRfdHBtX3ZlcnNpb24gKCk7CisgICAgICBpbml0X3RyaWVkID0gMTsKKwor
ICAgICAgaWYgKGdydWJfaWVlZTEyNzVfb3BlbiAoIi92ZGV2aWNlL3Z0cG0iLAorCQkJICAgICAg
JmdydWJfaWVlZTEyNzVfdHBtX2loYW5kbGUpIDwgMCB8fAorCSAgZ3J1Yl9pZWVlMTI3NV9maW5k
ZGV2aWNlICgiL3ZkZXZpY2UvdnRwbSIsICZ2dHBtKSB8fAorCSAgZ3J1Yl9pZWVlMTI3NV9nZXRf
cHJvcGVydHkgKHZ0cG0sICJjb21wYXRpYmxlIiwgYnVmZmVyLAorCQkJCSAgICAgIHNpemVvZiAo
YnVmZmVyKSwgTlVMTCkgfHwKKwkgIGdydWJfc3RyY21wIChidWZmZXIsICJJQk0sdnRwbTIwIikp
CisJZ3J1Yl9pZWVlMTI3NV90cG1faWhhbmRsZSA9IElFRUUxMjc1X0lIQU5ETEVfSU5WQUxJRDsK
ICAgICB9CiAKKyAgaWYgKGdydWJfaWVlZTEyNzVfdHBtX2loYW5kbGUgPT0gSUVFRTEyNzVfSUhB
TkRMRV9JTlZBTElEKQorICAgIHJldHVybiBHUlVCX0VSUl9VTktOT1dOX0RFVklDRTsKKwogICBy
ZXR1cm4gR1JVQl9FUlJfTk9ORTsKIH0KZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3
NS90cG0uaCBiL2luY2x1ZGUvZ3J1Yi9pZWVlMTI3NS90cG0uaAppbmRleCBmZjYwNmViMzQuLmYx
NzNjOTRiMyAxMDA2NDQKLS0tIGEvaW5jbHVkZS9ncnViL2llZWUxMjc1L3RwbS5oCisrKyBiL2lu
Y2x1ZGUvZ3J1Yi9pZWVlMTI3NS90cG0uaApAQCAtMjYsNyArMjYsNiBAQAogI2RlZmluZSBJRUVF
MTI3NV9JSEFORExFX0lOVkFMSUQgKChncnViX2llZWUxMjc1X2loYW5kbGVfdCkgMCkKIAogZXh0
ZXJuIGdydWJfaWVlZTEyNzVfaWhhbmRsZV90IGdydWJfaWVlZTEyNzVfdHBtX2loYW5kbGU7Ci1l
eHRlcm4gZ3J1Yl91aW50OF90IGdydWJfaWVlZTEyNzVfdHBtX3ZlcnNpb247CiAKIGV4dGVybiBn
cnViX2Vycl90IGdydWJfaWVlZTEyNzVfdHBtX2luaXQgKHZvaWQpOwogCi0tIAoyLjI1LjEKCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
