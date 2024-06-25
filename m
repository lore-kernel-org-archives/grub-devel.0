Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2881BC2BBCA
	for <grub-devel@archiver.kernel.org>; Tue, 25 Jun 2024 22:38:53 +0000 (UTC)
Received: from [::1] (helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sME9p-0002id-MN; Tue, 25 Jun 2024 17:56:59 -0400
Received: from eggs.gnu.org ([209.51.188.92])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sME9R-0002eh-GY
 for grub-devel@gnu.org; Tue, 25 Jun 2024 17:56:39 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sME8d-0003aO-R4
 for grub-devel@gnu.org; Tue, 25 Jun 2024 17:56:20 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 45PKRHYs006521;
 Tue, 25 Jun 2024 21:06:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=pp1; bh=ykpiMT6Rx6lIx
 FpHSTQebSUpya7rY/TQltoOWjClGbY=; b=XDDkFWJYhD9MsFCzG8CFJ/7UgFVdu
 xIha1uGOfmXtTXQ7sm91ri9SWQ/O+l6zzyVGndzwOKQd2QXOtmtjNCP3YL6YLRBt
 ZJ+MP8TLo8UEiDCEK7I5hRcNI04DBzzrxW6Ldd5XLcdfK7o6+C1mUKsSVmvjheQV
 1z9ggcdJjewqzGST/I7FfbIkopzIC2TG2lzF4ENItTzfyiZvWxxr098DN6Q5A/d6
 ipg+U4K/BAb8Vm9rQUmzhXxqaZF4cbUlXNIQqBBdv1zOduUf9IFNpfpuDZdFi6VR
 kP+VKvTaf0ggwq5SWqYjuF6oJo35qCLc0aywCjDK27oTIVOlBdEX9MASA==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 40036vgc59-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 25 Jun 2024 21:06:59 +0000 (GMT)
Received: from m0360072.ppops.net (m0360072.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 45PL6weR030526;
 Tue, 25 Jun 2024 21:06:58 GMT
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 40036vgc57-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 25 Jun 2024 21:06:58 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id
 45PKklWV018132; Tue, 25 Jun 2024 21:06:58 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 3yx8xu8vkw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 25 Jun 2024 21:06:57 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 45PL6sbv55181610
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 25 Jun 2024 21:06:56 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 478A120043;
 Tue, 25 Jun 2024 21:06:54 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 75BD220040;
 Tue, 25 Jun 2024 21:06:52 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.126.222])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 25 Jun 2024 21:06:52 +0000 (GMT)
To: grub-devel@gnu.org
Subject: [PATCH v2 2/2] mkimage: adding sbat metadata into sbat ELF Note on
 powerpc
Date: Wed, 26 Jun 2024 02:36:34 +0530
Message-Id: <20240625210634.563653-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20240625210634.563653-1-sudhakar@linux.ibm.com>
References: <20240625210634.563653-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: aaPT4gAujDGD-4MrasD5bCMU-twuw9iJ
X-Proofpoint-GUID: JldXkOdGNqPj9eN9D6dYP5gp9X89hX95
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.28.16
 definitions=2024-06-25_15,2024-06-25_01,2024-05-17_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0
 priorityscore=1501 mlxscore=0 lowpriorityscore=0 malwarescore=0
 clxscore=1015 phishscore=0 impostorscore=0 mlxlogscore=999 spamscore=0
 adultscore=0 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2406140001 definitions=main-2406250155
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, T_SPF_HELO_TEMPERROR=0.01,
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

VGhlIFNCQVQgbWV0YWRhdGEsIHdoaWNoIGlzIHJlYWQgZnJvbSAuY3N2IGZpbGUgYW5kIHRyYW5z
Zm9ybWVkIGludG8gYW4gRUxGIG5vdGUsCmlzIG1hZGUgaW50byBhbiBpbWFnZSB1c2luZyB0aGUg
LXMgb3B0aW9uLgoKU2lnbmVkLW9mZi1ieTogU3VkaGFrYXIgS3VwcHVzYW15IDxzdWRoYWthckBs
aW51eC5pYm0uY29tPgpDby1hdXRob3JlZC1ieTogRGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5u
ZXQ+Ci0tLQogdXRpbC9ta2ltYWdlLmMgfCAxMiArKysrKysrKysrLS0KIDEgZmlsZSBjaGFuZ2Vk
LCAxMCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3V0aWwvbWtp
bWFnZS5jIGIvdXRpbC9ta2ltYWdlLmMKaW5kZXggZTY3ZjdjZTczLi5iYWZlMTkwYjAgMTAwNjQ0
Ci0tLSBhL3V0aWwvbWtpbWFnZS5jCisrKyBiL3V0aWwvbWtpbWFnZS5jCkBAIC05NDMsOCArOTQz
LDkgQEAgZ3J1Yl9pbnN0YWxsX2dlbmVyYXRlX2ltYWdlIChjb25zdCBjaGFyICpkaXIsIGNvbnN0
IGNoYXIgKnByZWZpeCwKICAgICAgIHRvdGFsX21vZHVsZV9zaXplICs9IGR0Yl9zaXplICsgc2l6
ZW9mIChzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVyKTsKICAgICB9CiAKLSAgaWYgKHNiYXRfcGF0
aCAhPSBOVUxMICYmIGltYWdlX3RhcmdldC0+aWQgIT0gSU1BR0VfRUZJKQotICAgIGdydWJfdXRp
bF9lcnJvciAoXygiLnNiYXQgc2VjdGlvbiBjYW4gYmUgZW1iZWRkZWQgaW50byBFRkkgaW1hZ2Vz
IG9ubHkiKSk7CisgIGlmIChzYmF0X3BhdGggIT0gTlVMTCAmJiAoaW1hZ2VfdGFyZ2V0LT5pZCAh
PSBJTUFHRV9FRkkgJiYgaW1hZ2VfdGFyZ2V0LT5pZCAhPSBJTUFHRV9QUEMpKQorICAgIGdydWJf
dXRpbF9lcnJvciAoXygiLnNiYXQgc2VjdGlvbiBjYW4gYmUgZW1iZWRkZWQgaW50byBFRkkgaW1h
Z2VzLyIKKyAgICAgICAgICAgICAgICAgICAgICAgInNiYXQgRUxGIE5vdGUgY2FuIGJlIGFkZGVk
IGludG8gcG93ZXJwYy1pZWVlMTI3NSBpbWFnZXMgb25seSIpKTsKIAogICBpZiAoZGlzYWJsZV9z
aGltX2xvY2spCiAgICAgdG90YWxfbW9kdWxlX3NpemUgKz0gc2l6ZW9mIChzdHJ1Y3QgZ3J1Yl9t
b2R1bGVfaGVhZGVyKTsKQEAgLTE4MTQsNiArMTgxNSwxMyBAQCBncnViX2luc3RhbGxfZ2VuZXJh
dGVfaW1hZ2UgKGNvbnN0IGNoYXIgKmRpciwgY29uc3QgY2hhciAqcHJlZml4LAogICAgICAgewog
CWdydWJfdWludDY0X3QgdGFyZ2V0X2FkZHI7CiAJY2hhciAqc2JhdCA9IE5VTEw7CisJaWYgKHNi
YXRfcGF0aCAhPSBOVUxMKQorCSAgeworCSAgICBzYmF0X3NpemUgPSBncnViX3V0aWxfZ2V0X2lt
YWdlX3NpemUgKHNiYXRfcGF0aCk7CisJICAgIHNiYXQgPSB4bWFsbG9jIChzYmF0X3NpemUpOwor
CSAgICBncnViX3V0aWxfbG9hZF9pbWFnZSAoc2JhdF9wYXRoLCBzYmF0KTsKKwkgICAgbGF5b3V0
LnNiYXRfc2l6ZSA9IHNiYXRfc2l6ZTsKKwkgIH0KIAlpZiAoaW1hZ2VfdGFyZ2V0LT5pZCA9PSBJ
TUFHRV9MT09OR1NPTl9FTEYpCiAJICB7CiAJICAgIGlmIChjb21wID09IEdSVUJfQ09NUFJFU1NJ
T05fTk9ORSkKLS0gCjIuMzkuMwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
