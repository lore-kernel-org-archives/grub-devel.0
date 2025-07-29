Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9AEF6C87FC9
	for <grub-devel@archiver.kernel.org>; Tue, 29 Jul 2025 14:53:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ugli3-0000ca-Vp; Tue, 29 Jul 2025 10:53:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uglhk-00006D-TI
 for grub-devel@gnu.org; Tue, 29 Jul 2025 10:53:25 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uglhi-0007E4-Sb
 for grub-devel@gnu.org; Tue, 29 Jul 2025 10:53:24 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56TEGjNU015660;
 Tue, 29 Jul 2025 14:53:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=vcb+J5bNlZDGFImMH
 bcWVxlIIicjxZsHnLmxv26lrEs=; b=jCBraV21PBYoPm17gCV18PbmxB9zgXF06
 kAxNOKvvRUaIVnMNb+snguwMzXzFkYuxZSybWNR0iYbDZZVBjpz6OQYwGqnZ3LBS
 M3zI727a395ipKntV96a7+IMZxiTuF2p0lBNJ8OjBh3fGgFn7Yrg3gOgPNj/ynan
 WUVQY5oL8UvnE4YGLYr9Eb+EO3oMnroXh4f7WmdsiGwKBYzQK7vPBWlNUrRcSHGy
 xAHd4LFYmGlJAzd6pKKs+d624lrlwgjMFqD4h5zTRbCiUmSRsTw2cZnL5rjOmp/i
 HIxvpscaB8hAJEfF7JumhtnM1Wf/sk0DEp3BzVhYbA30kp1ZGQpVA==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 484qfqq8f5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 29 Jul 2025 14:53:18 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56TE2mEN016406;
 Tue, 29 Jul 2025 14:53:17 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 485aumjqhc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 29 Jul 2025 14:53:17 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56TErDrJ52560280
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 29 Jul 2025 14:53:13 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 79CDC20040;
 Tue, 29 Jul 2025 14:53:13 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 027AF2004B;
 Tue, 29 Jul 2025 14:53:11 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.21.169])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 29 Jul 2025 14:53:10 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v6 15/20] appended signatures: Read default db keys from the
 ELF Note
Date: Tue, 29 Jul 2025 20:21:51 +0530
Message-Id: <20250729145156.3522-16-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250729145156.3522-1-sudhakar@linux.ibm.com>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzI5MDExMyBTYWx0ZWRfX4no4joZMkyNj
 1QdeJlpymNe7I+P9rJ53VsCch3Men+/q+LBbUBFN3OHUCqgRqkiXUH5zbyR90UzuxUBWit0dvlB
 TxRocspLpV0SzUzeAqe+HCae9m5aATMnC4t7rgao/OpHmus28dgLcixz5LikdCGb53sLiQzXBs7
 01P4vTmN3h8baAR7ku7yXqC6EZKsCmkssOPQ6V9jkBOHk6S/3bfwR6ysNP6FkG6PzLtb3J53s5o
 lFuV4EWPZYx1toF4heywqNB9OqtrxKNWVEGb9WV2CXZhS4DmySB8eg5jwtD9eD1282O0kLVxyF2
 dl3zwIN+PYuKfiG6lmDEEo4VmAsQuCtMg/HOJ1oDaiOXO2c4fCzQYBuzG1atyVxpMVgBhUtZREY
 qruM8llUy8GACMPJ8xzGS+F3a8CtJxmgepYibxSiabSjfF1FFW6iZ2+z0Af7QQQVC18c6TOt
X-Authority-Analysis: v=2.4 cv=Je28rVKV c=1 sm=1 tr=0 ts=6888e05e cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=Wb1JkmetP80A:10 a=VnNF1IyMAAAA:8 a=lV0R4rHjnJyC_7AE2rIA:9
X-Proofpoint-GUID: j_1ltn63FqKKlM5xt4l6V02dZyAP7A1W
X-Proofpoint-ORIG-GUID: j_1ltn63FqKKlM5xt4l6V02dZyAP7A1W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-07-29_03,2025-07-28_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxlogscore=999 clxscore=1015 lowpriorityscore=0 spamscore=0 adultscore=0
 suspectscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 mlxscore=0 impostorscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507290113
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

SWYgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIGR5bmFtaWMga2V5IG1hbmFnZW1lbnQgbW9k
ZSBhbmQgdGhlCnVzZV9zdGF0aWNfa2V5cyBmbGFnIGlzIHNldCwgdGhlbiByZWFkIHRoZSBzdGF0
aWMga2V5cyBhcyBhIGRiIGRlZmF1bHQKa2V5cyBmcm9tIHRoZSBFTEYgTm90ZSBhbmQgYWRkIHN0
b3JlZCBpbiB0aGUgZGIgbGlzdC4KClNpZ25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8
c3VkaGFrYXJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZh
bmJAbGludXguaWJtLmNvbT4KUmV2aWV3ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGlu
dXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRz
aWcuYyB8IDU3ICsrKysrKysrKysrKysrLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNDIgaW5zZXJ0
aW9ucygrKSwgMTUgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRz
L2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRz
aWcvYXBwZW5kZWRzaWcuYwppbmRleCBmNjk2ZWY0NzYuLmZhOTA4Yjk2MyAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKKysrIGIvZ3J1Yi1j
b3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2lnLmMKQEAgLTEwNTEsNyArMTA1MSw3
IEBAIGNyZWF0ZV9kYnhfbGlzdCAodm9pZCkKICAqIHBhcnNlIGl0LCBhbmQgYWRkIGl0IHRvIHRo
ZSBkYiBsaXN0LgogICovCiBzdGF0aWMgZ3J1Yl9lcnJfdAotYnVpbGRfc3RhdGljX2RiX2xpc3Qg
KGNvbnN0IHN0cnVjdCBncnViX21vZHVsZV9oZWFkZXIgKmhlYWRlcikKK2J1aWxkX3N0YXRpY19k
Yl9saXN0IChjb25zdCBzdHJ1Y3QgZ3J1Yl9tb2R1bGVfaGVhZGVyICpoZWFkZXIsIGNvbnN0IGJv
b2wgaXNfcGtzKQogewogICBncnViX2Vycl90IGVycjsKICAgc3RydWN0IGdydWJfZmlsZSBwc2V1
ZG9fZmlsZTsKQEAgLTEwNzAsNiArMTA3MCwxMiBAQCBidWlsZF9zdGF0aWNfZGJfbGlzdCAoY29u
c3Qgc3RydWN0IGdydWJfbW9kdWxlX2hlYWRlciAqaGVhZGVyKQogICBpZiAoZXJyICE9IEdSVUJf
RVJSX05PTkUpCiAgICAgcmV0dXJuIGVycjsKIAorICBpZiAoaXNfcGtzID09IHRydWUpCisgICAg
eworICAgICAgaWYgKGlzX2RieF9jZXJ0X2hhc2ggKGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUp
ID09IHRydWUpCisgICAgICAgIHJldHVybiBHUlVCX0VSUl9BQ0NFU1NfREVOSUVEOworICAgIH0K
KwogICBlcnIgPSBhZGRfY2VydGlmaWNhdGUgKGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUsICZk
YiwgdHJ1ZSk7CiAgIGdydWJfZnJlZSAoY2VydF9kYXRhKTsKIApAQCAtMTEyMiw2ICsxMTI4LDI1
IEBAIGZyZWVfZGJ4X2xpc3QgKHZvaWQpCiAgIGdydWJfbWVtc2V0ICgmZGJ4LCAwLCBzaXplb2Yg
KGRieCkpOwogfQogCitzdGF0aWMgZ3J1Yl9lcnJfdAorbG9hZF9zdGF0aWNfa2V5cyAoY29uc3Qg
c3RydWN0IGdydWJfbW9kdWxlX2hlYWRlciAqaGVhZGVyLCBjb25zdCBib29sIGlzX3BrcykKK3sK
KyAgaW50IHJjID0gR1JVQl9FUlJfTk9ORTsKKworICBGT1JfTU9EVUxFUyAoaGVhZGVyKQorICAg
IHsKKyAgICAgIC8qIE5vdCBhbiBFTEYgbW9kdWxlLCBza2lwLiAgKi8KKyAgICAgIGlmIChoZWFk
ZXItPnR5cGUgIT0gT0JKX1RZUEVfWDUwOV9QVUJLRVkpCisgICAgICAgIGNvbnRpbnVlOworCisg
ICAgICByYyA9IGJ1aWxkX3N0YXRpY19kYl9saXN0IChoZWFkZXIsIGlzX3Brcyk7CisgICAgICBp
ZiAocmMgIT0gR1JVQl9FUlJfTk9ORSkKKyAgICAgICAgcmV0dXJuIHJjOworICAgIH0KKworICBy
ZXR1cm4gcmM7Cit9CisKIEdSVUJfTU9EX0lOSVQgKGFwcGVuZGVkc2lnKQogewogICBpbnQgcmM7
CkBAIC0xMTQ3LDIxICsxMTcyLDE1IEBAIEdSVUJfTU9EX0lOSVQgKGFwcGVuZGVkc2lnKQogICAg
Ki8KICAgaWYgKGdydWJfcGtzX3VzZV9rZXlzdG9yZSA9PSBmYWxzZSAmJiBjaGVja19zaWdzID09
IHRydWUpCiAgICAgewotICAgICAgRk9SX01PRFVMRVMgKGhlYWRlcikKKyAgICAgIHJjID0gbG9h
ZF9zdGF0aWNfa2V5cyAoaGVhZGVyLCBmYWxzZSk7CisgICAgICBpZiAocmMgIT0gR1JVQl9FUlJf
Tk9ORSkKICAgICAgICAgewotICAgICAgICAgIC8qIE5vdCBhbiBFTEYgbW9kdWxlLCBza2lwLiAg
Ki8KLSAgICAgICAgICBpZiAoaGVhZGVyLT50eXBlICE9IE9CSl9UWVBFX1g1MDlfUFVCS0VZKQot
ICAgICAgICAgICAgY29udGludWU7Ci0gICAgICAgICAgcmMgPSBidWlsZF9zdGF0aWNfZGJfbGlz
dCAoaGVhZGVyKTsKLSAgICAgICAgICBpZiAocmMgIT0gR1JVQl9FUlJfTk9ORSkKLSAgICAgICAg
ICAgIHsKLSAgICAgICAgICAgICAgZnJlZV9kYl9saXN0ICgpOwotICAgICAgICAgICAgICBncnVi
X2Vycm9yIChyYywgInN0YXRpYyBkYiBsaXN0IGNyZWF0aW9uIGZhaWxlZCIpOwotICAgICAgICAg
ICAgfQotICAgICAgICAgIGVsc2UKLSAgICAgICAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVk
c2lnIiwgInRoZSBkYiBsaXN0IG5vdyBoYXMgJSIgUFJJdUdSVUJfU0laRSAiIHN0YXRpYyBrZXlz
XG4iLAotICAgICAgICAgICAgICAgICAgICAgICAgICBkYi5jZXJ0X2VudHJpZXMpOworICAgICAg
ICAgIGZyZWVfZGJfbGlzdCAoKTsKKyAgICAgICAgICBncnViX2Vycm9yIChyYywgInN0YXRpYyBk
YiBsaXN0IGNyZWF0aW9uIGZhaWxlZCIpOwogICAgICAgICB9CisgICAgICBlbHNlCisgICAgICAg
IGdydWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwgInRoZSBkYiBsaXN0IG5vdyBoYXMgJSIgUFJJ
dUdSVUJfU0laRSAiIHN0YXRpYyBrZXlzXG4iLAorICAgICAgICAgICAgICAgICAgICAgIGRiLmNl
cnRfZW50cmllcyk7CiAgICAgfQogICAvKgogICAgKiBJZiBzaWduYXR1cmUgdmVyaWZpY2F0aW9u
IGlzIGVuYWJsZWQgd2l0aCBkeW5hbWljIGtleSBtYW5hZ2VtZW50IG1vZGUsCkBAIC0xMTY5LDcg
KzExODgsMTUgQEAgR1JVQl9NT0RfSU5JVCAoYXBwZW5kZWRzaWcpCiAgICAqLwogICBlbHNlIGlm
IChncnViX3Brc191c2Vfa2V5c3RvcmUgPT0gdHJ1ZSAmJiBjaGVja19zaWdzID09IHRydWUpCiAg
ICAgewotICAgICAgcmMgPSBjcmVhdGVfZGJfbGlzdCAoKTsKKyAgICAgIGlmIChncnViX3Brc19r
ZXlzdG9yZS51c2Vfc3RhdGljX2tleXMgPT0gdHJ1ZSkKKyAgICAgICAgeworICAgICAgICAgIGdy
dWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwgImRiIHZhcmlhYmxlIGlzIG5vdCBhdmFpbGFibGUg
YXQgUEtTIGFuZCAiCisgICAgICAgICAgICAgICAgICAgICAgICAidXNpbmcgYSBzdGF0aWMga2V5
cyBhcyBhIGRlZmF1bHQga2V5IGluIGRiIGxpc3RcbiIpOworICAgICAgICAgIHJjID0gbG9hZF9z
dGF0aWNfa2V5cyAoaGVhZGVyLCBncnViX3Brc19rZXlzdG9yZS51c2Vfc3RhdGljX2tleXMpOwor
ICAgICAgICB9CisgICAgICBlbHNlCisgICAgICAgIHJjID0gY3JlYXRlX2RiX2xpc3QgKCk7CisK
ICAgICAgIGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQogICAgICAgICB7CiAgICAgICAgICAgZnJl
ZV9kYl9saXN0ICgpOwotLSAKMi4zOS41IChBcHBsZSBHaXQtMTU0KQoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
