Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C05B4CF5365
	for <grub-devel@archiver.kernel.org>; Wed, 23 Oct 2024 12:25:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t3aQN-0003Xe-3K; Wed, 23 Oct 2024 08:25:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1t3aQH-0003WV-Eh
 for grub-devel@gnu.org; Wed, 23 Oct 2024 08:25:09 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1t3aQ9-0002OB-D6
 for grub-devel@gnu.org; Wed, 23 Oct 2024 08:25:06 -0400
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 49N0N2bP014740;
 Wed, 23 Oct 2024 12:24:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=JBFC3aCInA1rXDk8H
 R4V0J8zazacVMVfrlIXhS+pDig=; b=frmK1X4nqOFeOj4QN/sMZ+20edvWwCVtr
 JVB3QOYFrfcixQf2e+CxV3Q5Zv/70YgQqg1wWKKOruTFbtjRI9z6z/8qLwBs8KtD
 lE8lA6tHcTMNp+ctUBT8eZOFXuueaUx0dwU/dW0SUGn1tTn14e10F8LRBgEQ8WVb
 uOetg7iZRycTMpXVpnWzRpHHnM3GqYa3HCMDhqDlT9e+rioMk/ACHxIAiJShhpGJ
 aJ1hE67kkV4BjCP/FqMmrYNrxVeiedBTPsS2qX81rMAJ9EEvrkiZiZCilwDpYEog
 WUijHGGhsEomgVYXarjepq13rVGednOAXI6iBXDpe4V6uUiqIzmoA==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 42emadtyp3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Oct 2024 12:24:55 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 49NBWPtI008807;
 Wed, 23 Oct 2024 12:24:54 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 42emkajsv0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 23 Oct 2024 12:24:54 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 49NCOro452298166
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 23 Oct 2024 12:24:53 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E5A4A2004D;
 Wed, 23 Oct 2024 12:24:52 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 42E4D20040;
 Wed, 23 Oct 2024 12:24:51 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.50.106])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 23 Oct 2024 12:24:51 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v4 2/2] mkimage: adding sbat metadata into sbat ELF Note on
 powerpc
Date: Wed, 23 Oct 2024 17:54:33 +0530
Message-ID: <20241023122433.1442948-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241023122433.1442948-1-sudhakar@linux.ibm.com>
References: <20241023122433.1442948-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: xr6_l6iJoCgJSE14ZZWFAet006TS54si
X-Proofpoint-GUID: xr6_l6iJoCgJSE14ZZWFAet006TS54si
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 suspectscore=0 phishscore=0 mlxlogscore=999 adultscore=0 spamscore=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 mlxscore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2409260000 definitions=main-2410230072
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

VGhlIFNCQVQgbWV0YWRhdGEsIHdoaWNoIGlzIHJlYWQgZnJvbSAuY3N2IGZpbGUgYW5kIHRyYW5z
Zm9ybWVkIGludG8gYW4gRUxGIG5vdGUsCmlzIG1hZGUgaW50byBhbiBpbWFnZSB1c2luZyB0aGUg
LXMgb3B0aW9uLgoKU2lnbmVkLW9mZi1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+
ClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNv
bT4KLS0tCiB1dGlsL21raW1hZ2UuYyB8IDExICsrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwg
OSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvbWtpbWFn
ZS5jIGIvdXRpbC9ta2ltYWdlLmMKaW5kZXggZWYyYjlmYWUwLi5iNDZkZjI5MDkgMTAwNjQ0Ci0t
LSBhL3V0aWwvbWtpbWFnZS5jCisrKyBiL3V0aWwvbWtpbWFnZS5jCkBAIC05NDMsOCArOTQzLDgg
QEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0IGNo
YXIgKnByZWZpeCwKICAgICAgIHRvdGFsX21vZHVsZV9zaXplICs9IGR0Yl9zaXplICsgc2l6ZW9m
IChzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVyKTsKICAgICB9CiAKLSAgaWYgKHNiYXRfcGF0aCAh
PSBOVUxMICYmIGltYWdlX3RhcmdldC0+aWQgIT0gSU1BR0VfRUZJKQotICAgIGdydWJfdXRpbF9l
cnJvciAoXygiLnNiYXQgc2VjdGlvbiBjYW4gYmUgZW1iZWRkZWQgaW50byBFRkkgaW1hZ2VzIG9u
bHkiKSk7CisgIGlmIChzYmF0X3BhdGggIT0gTlVMTCAmJiAoaW1hZ2VfdGFyZ2V0LT5pZCAhPSBJ
TUFHRV9FRkkgJiYgaW1hZ2VfdGFyZ2V0LT5pZCAhPSBJTUFHRV9QUEMpKQorICAgIGdydWJfdXRp
bF9lcnJvciAoXygiU0JBVCBkYXRhIGNhbiBiZSBhZGRlZCBvbmx5IHRvIEVGSSBvciBwb3dlcnBj
LWllZWUxMjc1IGltYWdlcyIpKTsKIAogICBpZiAoZGlzYWJsZV9zaGltX2xvY2spCiAgICAgdG90
YWxfbW9kdWxlX3NpemUgKz0gc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVyKTsKQEAg
LTE4MTUsNiArMTgxNSwxMyBAQCBncnViX2luc3RhbGxfZ2VuZXJhdGVfaW1hZ2UgKGNvbnN0IGNo
YXIgKmRpciwgY29uc3QgY2hhciAqcHJlZml4LAogICAgICAgewogCWdydWJfdWludDY0X3QgdGFy
Z2V0X2FkZHI7CiAJY2hhciAqc2JhdCA9IE5VTEw7CisJaWYgKHNiYXRfcGF0aCAhPSBOVUxMKQor
CSAgeworCSAgICBzYmF0X3NpemUgPSBncnViX3V0aWxfZ2V0X2ltYWdlX3NpemUgKHNiYXRfcGF0
aCk7CisJICAgIHNiYXQgPSB4bWFsbG9jIChzYmF0X3NpemUpOworCSAgICBncnViX3V0aWxfbG9h
ZF9pbWFnZSAoc2JhdF9wYXRoLCBzYmF0KTsKKwkgICAgbGF5b3V0LnNiYXRfc2l6ZSA9IHNiYXRf
c2l6ZTsKKwkgIH0KIAlpZiAoaW1hZ2VfdGFyZ2V0LT5pZCA9PSBJTUFHRV9MT09OR1NPTl9FTEYp
CiAJICB7CiAJICAgIGlmIChjb21wID09IEdSVUJfQ09NUFJFU1NJT05fTk9ORSkKLS0gCjIuNDMu
NQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
