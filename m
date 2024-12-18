Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A1C74E77188
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 15:00:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvWN-0006CE-Kk; Wed, 18 Dec 2024 09:59:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvWL-0006Av-RK
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:59:29 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvWK-00064t-8o
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:59:29 -0500
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BI85k8G027543;
 Wed, 18 Dec 2024 14:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=/+2tlonPtcQff95eh
 7qorVisFjhW/EoBFTTNyHFYYWg=; b=YOSriECQTDGr4Ddqcehx2cP3W58ijpGsy
 hpy4u77Fbea21FgotTgxchfGOwLZi/1yFRsCXsTZl4b/ftNmj7NI/klw/v+3WtXq
 I7fEyLiWB81VMgQ14F8ipjk9cu020CJWwleIqwYGJahI0/9fApwGPyLLkCgwkNXS
 r+y65fds00Bs7NcK0kl9dTJQsr5d4pQXN2zvb23uC3wXCZGobnJzkrF2gmg9dlUb
 XRFMv6e4EjxKH83H4oLRhNO4yS+6xDj/fA81RHG5s9DW1d3SB6Xz3FK/Vp2oeSAT
 ZUFtbaDaSQPUheYUS0llBILlxl4EXRGFpXNtwsB4uW6Hr7tBPL6cw==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43ktk2hvnm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:59:25 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIBTfHU029345;
 Wed, 18 Dec 2024 14:59:25 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 43hmbsrmft-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:59:24 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BIExLTV28049794
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Dec 2024 14:59:21 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8609A20049;
 Wed, 18 Dec 2024 14:59:21 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4C80720040;
 Wed, 18 Dec 2024 14:59:19 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.100.95])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Dec 2024 14:59:19 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 18/21] ieee1275: set use_static_keys flag
Date: Wed, 18 Dec 2024 20:26:44 +0530
Message-ID: <20241218145647.1390837-19-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: L8xEBssbnmCbOUmCaF9j-y5cwYfvEgcP
X-Proofpoint-ORIG-GUID: L8xEBssbnmCbOUmCaF9j-y5cwYfvEgcP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 mlxscore=0
 spamscore=0 impostorscore=0 clxscore=1015 mlxlogscore=999 adultscore=0
 phishscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412180117
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1.116, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

aWYgc2VjdXJlIGJvb3QgZW5hYmxlZCB3aXRoIFBLUywgaXQgc2V0IHRoZSB1c2Vfc3RhdGljX2tl
eXMgZmxhZwp3aGVuIERCIHZhcmlhYmxlIGlzIG5vdCBwcmVzZW50IGluIFBLUyBzdG9yYWdlIGFu
ZCB0aGUgYXBwZW5kZWRzaWcgKG1vZHVsZSkKd291bGQgdXNlIGl0IGxhdGVyIHRvIGV4dHJhY3Qg
dGhlIGRlZmF1bHQgREIga2V5J3MgZnJvbSBFTEYgTm90ZSBhbmQKc3RvcmUgaXQgaW4gdHJ1c3Rl
ZGxpc3QuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4
LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUu
YyB8IDE1ICsrKysrKysrKysrKysrLQogaW5jbHVkZS9ncnViL3BsYXRmb3JtX2tleXN0b3JlLmgg
ICAgICAgICAgICB8IDEyICsrKysrKystLS0tLQogMiBmaWxlcyBjaGFuZ2VkLCAyMSBpbnNlcnRp
b25zKCspLCA2IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2llZWUx
Mjc1L3BsYXRmb3JtX2tleXN0b3JlLmMgYi9ncnViLWNvcmUva2Vybi9pZWVlMTI3NS9wbGF0Zm9y
bV9rZXlzdG9yZS5jCmluZGV4IDFjNTY0ZDVkYS4uZGRjMTFhZmQ5IDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jCisrKyBiL2dydWItY29yZS9r
ZXJuL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMKQEAgLTM0LDcgKzM0LDExIEBACiAvKiBQ
bGF0Zm9ybSBLZXlzdG9yZSAqLwogc3RhdGljIGdydWJfc2l6ZV90IHBrc19tYXhfb2JqZWN0X3Np
emU7CiBncnViX3VpbnQ4X3QgZ3J1Yl91c2VfcGxhdGZvcm1fa2V5c3RvcmUgPSAwOwotZ3J1Yl9w
a3NfdCBncnViX3BsYXRmb3JtX2tleXN0b3JlID0geyAuZGIgPSBOVUxMLCAuZGJ4ID0gTlVMTCwg
LmRiX2VudHJpZXMgPSAwLCAuZGJ4X2VudHJpZXMgPSAwIH07CitncnViX3Brc190IGdydWJfcGxh
dGZvcm1fa2V5c3RvcmUgPSB7IC5kYiA9IE5VTEwsCisgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIC5kYnggPSBOVUxMLAorICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAuZGJfZW50cmllcyA9IDAsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIC5kYnhfZW50cmllcyA9IDAsCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIC51c2Vfc3RhdGljX2tleXMgPSAwIH07CiAKIC8qIGNvbnZlcnRzIHRoZSBlc2wgZGF0
YSBpbnRvIHRoZSBFU0wgKi8KIHN0YXRpYyBncnViX2VzbF90ICoKQEAgLTMxNiw2ICszMjAsMTUg
QEAgZ3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZV9pbml0ICh2b2lkKQogICAgICAgLyogREIgKi8KICAg
ICAgIHJjID0gZ3J1Yl9yZWFkX3NlY3VyZV9ib290X3ZhcmlhYmxlcyAoMCwgREIsICZncnViX3Bs
YXRmb3JtX2tleXN0b3JlLmRiLAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAmZ3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZS5kYl9lbnRyaWVzKTsKKyAgICAgIGlmIChy
YyA9PSBQS1NfT0JKRUNUX05PVF9GT1VORCkKKyAgICAgICAgeworICAgICAgICAgIHJjID0gR1JV
Ql9FUlJfTk9ORTsKKyAgICAgICAgICAvKgorICAgICAgICAgICAqIERCIHZhcmlhYmxlIHdvbid0
IGJlIGF2YWlsYWJsZSBieSBkZWZhdWx0IGluIFBLUy4KKyAgICAgICAgICAgKiBTbywgaXQgd2ls
bCBsb2FkcyB0aGUgRGVmYXVsdCBLZXlzIGZyb20gRUxGIE5vdGUgKi8KKyAgICAgICAgICBncnVi
X3BsYXRmb3JtX2tleXN0b3JlLnVzZV9zdGF0aWNfa2V5cyA9IDE7CisgICAgICAgIH0KKwogICAg
ICAgaWYgKHJjID09IEdSVUJfRVJSX05PTkUpCiAgICAgICAgIHsKICAgICAgICAgICAvKiBEQlgg
Ki8KZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9wbGF0Zm9ybV9rZXlzdG9yZS5oIGIvaW5jbHVk
ZS9ncnViL3BsYXRmb3JtX2tleXN0b3JlLmgKaW5kZXggN2E3Mzc4OTI2Li5iMzMzZGI3ZmQgMTAw
NjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9wbGF0Zm9ybV9rZXlzdG9yZS5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi9wbGF0Zm9ybV9rZXlzdG9yZS5oCkBAIC00OSw2ICs0OSw3IEBACiAjZGVmaW5lIEdSVUJf
VVVJRF9TSVpFIDE2CiAjZGVmaW5lIEdSVUJfTUFYX0hBU0hfU0laRSA2NAogCit0eXBlZGVmIGdy
dWJfdWludDhfdCBncnViX2Jvb2xfdDsKIHR5cGVkZWYgc3RydWN0IGdydWJfdXVpZCBncnViX3V1
aWRfdDsKIHR5cGVkZWYgc3RydWN0IGdydWJfZXNkIGdydWJfZXNkX3Q7CiB0eXBlZGVmIHN0cnVj
dCBncnViX2VzbCBncnViX2VzbF90OwpAQCAtMjA3LDEwICsyMDgsMTEgQEAgc3RydWN0IGdydWJf
cGtzX3NkCiAvKiBUaGUgc3RydWN0dXJlIG9mIGEgUEtTLiovCiBzdHJ1Y3QgZ3J1Yl9wa3MKIHsK
LSAgZ3J1Yl9wa3Nfc2RfdCAqZGI7ICAgICAgICAvKiBzaWduYXR1cmUgZGF0YWJhc2UgKi8KLSAg
Z3J1Yl9wa3Nfc2RfdCAqZGJ4OyAgICAgICAvKiBmb3JiaWRkZW4gc2lnbmF0dXJlIGRhdGFiYXNl
ICovCi0gIGdydWJfc2l6ZV90IGRiX2VudHJpZXM7ICAgLyogc2l6ZSBvZiBzaWduYXR1cmUgZGF0
YWJhc2UgKi8KLSAgZ3J1Yl9zaXplX3QgZGJ4X2VudHJpZXM7ICAvKiBzaXplIG9mIGZvcmJpZGRl
biBzaWduYXR1cmUgZGF0YWJhc2UgKi8KKyAgZ3J1Yl9wa3Nfc2RfdCAqZGI7ICAgICAgICAgIC8q
IHNpZ25hdHVyZSBkYXRhYmFzZSAqLworICBncnViX3Brc19zZF90ICpkYng7ICAgICAgICAgLyog
Zm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFzZSAqLworICBncnViX3NpemVfdCBkYl9lbnRyaWVz
OyAgICAgLyogc2l6ZSBvZiBzaWduYXR1cmUgZGF0YWJhc2UgKi8KKyAgZ3J1Yl9zaXplX3QgZGJ4
X2VudHJpZXM7ICAgIC8qIHNpemUgb2YgZm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFzZSAqLwor
ICBncnViX2Jvb2xfdCB1c2Vfc3RhdGljX2tleXM7LyogZmxhZyB0byBpbmRpY2F0ZSB1c2Ugb2Yg
c3RhdGljIGtleXMgKi8KIH0gR1JVQl9QQUNLRUQ7CiAKICNpZmRlZiBfX3Bvd2VycGNfXwpAQCAt
MjI1LDcgKzIyNyw3IEBAIGV4dGVybiBncnViX3Brc190IEVYUE9SVF9WQVIoZ3J1Yl9wbGF0Zm9y
bV9rZXlzdG9yZSk7CiAjZWxzZQogCiAjZGVmaW5lIGdydWJfdXNlX3BsYXRmb3JtX2tleXN0b3Jl
CTAKLWdydWJfcGtzX3QgZ3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZSA9IHtOVUxMLCBOVUxMLCAwLCAw
fTsKK2dydWJfcGtzX3QgZ3J1Yl9wbGF0Zm9ybV9rZXlzdG9yZSA9IHtOVUxMLCBOVUxMLCAwLCAw
LCAwfTsKIHZvaWQgZ3J1Yl9yZWxlYXNlX3BsYXRmb3JtX2tleXN0b3JlICh2b2lkKTsKIAogI2Vu
ZGlmCi0tIAoyLjQzLjUKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
