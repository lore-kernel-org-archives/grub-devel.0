Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 52AEFFA3748
	for <grub-devel@archiver.kernel.org>; Fri, 13 Sep 2024 11:19:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sp4KE-0007wh-Ir; Fri, 13 Sep 2024 07:18:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sp4KC-0007w6-42
 for grub-devel@gnu.org; Fri, 13 Sep 2024 07:18:52 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1sp4KA-0001gl-MO
 for grub-devel@gnu.org; Fri, 13 Sep 2024 07:18:51 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 48D3TdSP019795;
 Fri, 13 Sep 2024 11:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=pp1; bh=oDZZoZYxpRosL
 R1xkT8PFqhY0K5M+5ThoT0bnW626X4=; b=l9YRcWKd66Fy45w91QtFQcAWBcRxk
 Vw1IYKnYh2K/PKPVOY3rf8MKVt3QSJmd8/0cwOEf5BoC4LFO4LFiHNUosnbmg6xE
 p3nnYp8CgK5TIqVrMf/K4haNUb/wIemu7Iln+c85QSXmen5eI5Ap9SPMHEQuUqIB
 SeoM74HKrQMcZ20WDHElMaIcRydnnZbR7xgi3+0VkBq97k8OWcWk0KtNI7UMqlyZ
 wrAdFYP8N7plMZY+uv4L7QfD9PrtO6eUeDc6iFl6eeLoPP86lN4OFX0099SJsP8O
 8hoGEwCbIWu5cMEfWjwhesUa0YtEUzbpWIAdoimkxKqLHwW6/p4J4oIHQ==
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41gd8m1bpj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 11:18:46 +0000 (GMT)
Received: from m0353725.ppops.net (m0353725.ppops.net [127.0.0.1])
 by pps.reinject (8.18.0.8/8.18.0.8) with ESMTP id 48DBIkaN024677;
 Fri, 13 Sep 2024 11:18:46 GMT
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 41gd8m1bpg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 11:18:46 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 48D9MrJm032088;
 Fri, 13 Sep 2024 11:18:45 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 41h2nn5p4r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 13 Sep 2024 11:18:45 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 48DBIdqX34079456
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Sep 2024 11:18:40 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D29D320043;
 Fri, 13 Sep 2024 11:18:39 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0989C20040;
 Fri, 13 Sep 2024 11:18:37 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.67.105])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 13 Sep 2024 11:18:36 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org, maroon@lists.linux.ibm.com
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, ltcgcw@linux.vnet.ibm.com,
 stefanb@linux.ibm.com, rnsastry@linux.ibm.com
Subject: [PATCH V3 INTERNAL 2/2] mkimage: adding sbat metadata into sbat ELF
 Note on powerpc
Date: Fri, 13 Sep 2024 16:48:23 +0530
Message-ID: <20240913111823.3053587-3-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20240913111823.3053587-1-sudhakar@linux.ibm.com>
References: <20240913111823.3053587-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 6o8surOZLkVvfhC1gzmsPGjzY-4RB1oU
X-Proofpoint-ORIG-GUID: 8r3c2Xm49psu9_gD-iFLEi35RKNzB1rh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1039,Hydra:6.0.680,FMLib:17.12.60.29
 definitions=2024-09-13_09,2024-09-13_01,2024-09-02_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 impostorscore=0 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 mlxscore=0 mlxlogscore=999 bulkscore=0
 malwarescore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2408220000 definitions=main-2409130076
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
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
T05fTk9ORSkKLS0gCjIuNDMuNQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
