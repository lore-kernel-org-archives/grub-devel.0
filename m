Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3B137E7718A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Dec 2024 15:00:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tNvWY-0006xN-26; Wed, 18 Dec 2024 09:59:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvWW-0006nj-2Q
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:59:40 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1tNvWR-000660-68
 for grub-devel@gnu.org; Wed, 18 Dec 2024 09:59:39 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 4BIEvV99029783;
 Wed, 18 Dec 2024 14:59:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=0yWWWd49LIa/PucdS
 840karv/8a+rfvtyKfbNeVtYZw=; b=gZGCo70hqk/IfgGlEUy3H6wH9ZiorN5fp
 07SI9xj7x8id62wi2E6DQRELSskc5ZjrK6KKHm+1CRsCrprprYwPicVrijtvQnBx
 E0+AWRFV1zvWdnktllr/xNH5CB7U6ETijP7/dwkXVoUMtms2zBYJrt3LRdlWyQSO
 yQaww5nuaPg5nDiVYxWPqP0o+2qJGgmSL7YCKrQiSzcuaC7Q9Q5AADr+gN65EXpX
 Fo8jUPMtHpanSFre7WRrSXHnWGmv7v0obBQFCQ3P3BCFhj9bkwPaYBy7o3PtdYtu
 90R0kQ/lXZmX0SXKbKZT0hkmbr5xsfvwITfemoj3lvV1R/3uuqQyQ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 43kpvgtwse-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:59:31 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 4BICELcA014340;
 Wed, 18 Dec 2024 14:59:30 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 43hmqy8j3q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 18 Dec 2024 14:59:29 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 4BIExQIH64750058
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Dec 2024 14:59:26 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 48FD620040;
 Wed, 18 Dec 2024 14:59:26 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 0EC312004B;
 Wed, 18 Dec 2024 14:59:24 +0000 (GMT)
Received: from sudhakarkuppusamy-laptop.ibmuc.com (unknown [9.43.100.95])
 by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 18 Dec 2024 14:59:23 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, stefanb@linux.ibm.com,
 avnish@linux.ibm.com, nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v1 19/21] appendedsig: Reads the default DB keys from ELF Note
Date: Wed, 18 Dec 2024 20:26:45 +0530
Message-ID: <20241218145647.1390837-20-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
References: <20241218145647.1390837-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 2ahaADBM-7nbYM-Ahh6yaHDaZKPvfvep
X-Proofpoint-ORIG-GUID: 2ahaADBM-7nbYM-Ahh6yaHDaZKPvfvep
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1051,Hydra:6.0.680,FMLib:17.12.62.30
 definitions=2024-10-15_01,2024-10-11_01,2024-09-30_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 clxscore=1015 lowpriorityscore=0 spamscore=0 adultscore=0 malwarescore=0
 impostorscore=0 bulkscore=0 phishscore=0 suspectscore=0 mlxscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.19.0-2411120000 definitions=main-2412180117
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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

aWYgc2VjdXJlIGJvb3QgZW5hYmxlZCB3aXRoIFBLUyBhbmQgc2V0IHVzZV9zdGF0aWNfa2V5cyBm
bGFnLCBpdApyZWFkcyB0aGUgREIgZGVmYXVsdCBrZXlzIGZyb20gRUxGIE5vdGUgYW5kIHN0b3Jl
IGl0IGluIHRydXN0ZWQgbGlzdCBidWZmZXIuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBw
dXNhbXkgPHN1ZGhha2FyQGxpbnV4LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2Fw
cGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgfCA1OCArKysrKysrKysrKysrKy0tLS0tLQogMSBmaWxl
IGNoYW5nZWQsIDQxIGluc2VydGlvbnMoKyksIDE3IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5jIGIvZ3J1Yi1jb3Jl
L2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKaW5kZXggOGIwODQwODdlLi45YTlm
NGVmMWMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRl
ZHNpZy5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9hcHBlbmRlZHNpZy9hcHBlbmRlZHNpZy5j
CkBAIC0xMDgyLDcgKzEwODIsNyBAQCBncnViX2NyZWF0ZV9kaXN0cnVzdGVkX2xpc3QgKHZvaWQp
CiAgKiBwYXJzZXMgaXQsIGFuZCBhZGRzIGl0IHRvIHRoZSB0cnVzdGVkIGxpc3QuCiAgKi8KIHN0
YXRpYyBncnViX2Vycl90Ci1ncnViX2J1aWxkX3N0YXRpY190cnVzdGVkX2xpc3QgKGNvbnN0IHN0
cnVjdCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRlcikKK2dydWJfYnVpbGRfc3RhdGljX3RydXN0
ZWRfbGlzdCAoY29uc3Qgc3RydWN0IGdydWJfbW9kdWxlX2hlYWRlciAqaGVhZGVyLCBjb25zdCBn
cnViX2Jvb2xfdCBtb2RlKQogewogICBncnViX2Vycl90IGVyciA9IEdSVUJfRVJSX05PTkU7CiAg
IHN0cnVjdCBncnViX2ZpbGUgcHNldWRvX2ZpbGU7CkBAIC0xMTAxLDcgKzExMDEsMTQgQEAgZ3J1
Yl9idWlsZF9zdGF0aWNfdHJ1c3RlZF9saXN0IChjb25zdCBzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVh
ZGVyICpoZWFkZXIpCiAgIGlmIChlcnIgIT0gR1JVQl9FUlJfTk9ORSkKICAgICByZXR1cm4gZXJy
OwogCi0gIGVyciA9IGdydWJfYWRkX2NlcnRpZmljYXRlIChjZXJ0X2RhdGEsIGNlcnRfZGF0YV9z
aXplLCAmZ3J1Yl9kYiwgMSk7CisgIGlmIChtb2RlKQorICAgIHsKKyAgICAgIGVyciA9IGdydWJf
aXNfZGlzdHJ1c3RlZF9jZXJ0X2hhc2ggKGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUpOworICAg
ICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQorICAgICAgICByZXR1cm4gZXJyOworICAgIH0K
KworICBlcnIgPSBncnViX2FkZF9jZXJ0aWZpY2F0ZSAoY2VydF9kYXRhLCBjZXJ0X2RhdGFfc2l6
ZSwgJmdydWJfZGIsIG1vZGUpOwogICBpZiAoY2VydF9kYXRhICE9IE5VTEwpCiAgICAgZ3J1Yl9m
cmVlIChjZXJ0X2RhdGEpOwogCkBAIC0xMTU0LDYgKzExNjEsMjAgQEAgZ3J1Yl9yZWxlYXNlX2Rp
c3RydXN0ZWRfbGlzdCAodm9pZCkKICAgZ3J1Yl9tZW1zZXQgKCZncnViX2RieCwgMHgwMCwgc2l6
ZW9mIChncnViX2RieCkpOwogfQogCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1Yl9sb2FkX3N0YXRp
Y19rZXlzIChjb25zdCBzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVyICpoZWFkZXIsIGNvbnN0IGdy
dWJfYm9vbF90IG1vZGUpCit7CisgIGludCByYyA9IEdSVUJfRVJSX05PTkU7CisgIEZPUl9NT0RV
TEVTIChoZWFkZXIpCisgICAgeworICAgICAgLyogTm90IGFuIEVMRiBtb2R1bGUsIHNraXAuICAq
LworICAgICAgaWYgKGhlYWRlci0+dHlwZSAhPSBPQkpfVFlQRV9YNTA5X1BVQktFWSkKKyAgICAg
ICAgY29udGludWU7CisgICAgICByYyA9IGdydWJfYnVpbGRfc3RhdGljX3RydXN0ZWRfbGlzdCAo
aGVhZGVyLCBtb2RlKTsKKyAgICB9CisgIHJldHVybiByYzsKK30KKwogR1JVQl9NT0RfSU5JVCAo
YXBwZW5kZWRzaWcpCiB7CiAgIGludCByYzsKQEAgLTExNzIsMjYgKzExOTMsMjkgQEAgR1JVQl9N
T0RfSU5JVCAoYXBwZW5kZWRzaWcpCiAKICAgaWYgKCFncnViX3VzZV9wbGF0Zm9ybV9rZXlzdG9y
ZSAmJiBjaGVja19zaWdzID09IGNoZWNrX3NpZ3NfZm9yY2VkKQogICAgIHsKLSAgICAgIEZPUl9N
T0RVTEVTIChoZWFkZXIpCisgICAgICByYyA9IGdydWJfbG9hZF9zdGF0aWNfa2V5cyAoaGVhZGVy
LCAwKTsKKyAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQogICAgICAgICB7Ci0gICAgICAg
ICAgLyogTm90IGFuIEVMRiBtb2R1bGUsIHNraXAuICAqLwotICAgICAgICAgIGlmIChoZWFkZXIt
PnR5cGUgIT0gT0JKX1RZUEVfWDUwOV9QVUJLRVkpCi0gICAgICAgICAgICBjb250aW51ZTsKLQot
ICAgICAgICAgIHJjID0gZ3J1Yl9idWlsZF9zdGF0aWNfdHJ1c3RlZF9saXN0IChoZWFkZXIpOwot
ICAgICAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQotICAgICAgICAgICAgewotICAgICAg
ICAgICAgICBncnViX3JlbGVhc2VfdHJ1c3RlZF9saXN0ICgpOwotICAgICAgICAgICAgICBncnVi
X2Vycm9yIChyYywgInN0YXRpYyB0cnVzdGVkIGxpc3QgY3JlYXRpb24gZmFpbGVkIik7Ci0gICAg
ICAgICAgICB9Ci0gICAgICAgICAgZWxzZQotICAgICAgICAgICAgZ3J1Yl9wcmludGYgKCJhcHBl
bmRlZHNpZzogdGhlIHRydXN0ZWQgbGlzdCBub3cgaGFzICUiIFBSSXVHUlVCX1NJWkUgIiBzdGF0
aWMga2V5c1xuIiwKLSAgICAgICAgICAgICAgICAgICAgICAgICBncnViX2RiLmtleV9lbnRyaWVz
KTsKKyAgICAgICAgICBncnViX3JlbGVhc2VfdHJ1c3RlZF9saXN0ICgpOworICAgICAgICAgIGdy
dWJfZXJyb3IgKHJjLCAic3RhdGljIHRydXN0ZWQgbGlzdCBjcmVhdGlvbiBmYWlsZWQiKTsKICAg
ICAgICAgfQorICAgICAgZWxzZQorICAgICAgICBncnViX3ByaW50ZiAoImFwcGVuZGVkc2lnOiB0
aGUgdHJ1c3RlZCBsaXN0IG5vdyBoYXMgJSIgUFJJdUdSVUJfU0laRSAiIHN0YXRpYyBrZXlzXG4i
LAorICAgICAgICAgICAgICAgICAgICAgZ3J1Yl9kYi5rZXlfZW50cmllcyk7CisKICAgICB9CiAg
IGVsc2UgaWYgKGdydWJfdXNlX3BsYXRmb3JtX2tleXN0b3JlICYmIGNoZWNrX3NpZ3MgPT0gY2hl
Y2tfc2lnc19mb3JjZWQpCiAgICAgewotICAgICAgcmMgPSBncnViX2NyZWF0ZV90cnVzdGVkX2xp
c3QgKCk7CisKKyAgICAgIGlmIChncnViX3BsYXRmb3JtX2tleXN0b3JlLnVzZV9zdGF0aWNfa2V5
cyA9PSAxKQorICAgICAgICB7CisgICAgICAgICAgZ3J1Yl9wcmludGYgKCJXYXJuaW5nOiBkYiB2
YXJpYWJsZSBpcyBub3QgYXZhaWxhYmxlIGF0IFBLUyBhbmQgdXNpbmcgYSBzdGF0aWMga2V5cyAi
CisgICAgICAgICAgICAgICAgICAgICAgICJhcyBhIGRlZmF1bHQga2V5IGluIHRydXN0ZWQgbGlz
dFxuIik7CisgICAgICAgICAgcmMgPSBncnViX2xvYWRfc3RhdGljX2tleXMgKGhlYWRlciwgMSk7
CisgICAgICAgIH0KKyAgICAgIGVsc2UKKyAgICAgICAgcmMgPSBncnViX2NyZWF0ZV90cnVzdGVk
X2xpc3QgKCk7CisKICAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQogICAgICAgICB7CiAg
ICAgICAgICAgZ3J1Yl9yZWxlYXNlX3RydXN0ZWRfbGlzdCAoKTsKLS0gCjIuNDMuNQoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
