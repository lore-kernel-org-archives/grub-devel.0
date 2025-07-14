Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CB304C83F1A
	for <grub-devel@archiver.kernel.org>; Mon, 14 Jul 2025 18:53:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubOIT-0000So-Qq; Mon, 14 Jul 2025 14:53:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ubN72-0003p7-6o
 for grub-devel@gnu.org; Mon, 14 Jul 2025 13:37:12 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ubN6w-0006el-8U
 for grub-devel@gnu.org; Mon, 14 Jul 2025 13:37:11 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56EB1nTd006342;
 Mon, 14 Jul 2025 17:37:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=BOobEZIWFrQ+wO2d3
 PxfCUoNSbkqPwOFq2WipyG43qU=; b=qQMGtyulVTe1SCB4Vt/BOmY4vnckHPpca
 trTCZT2qsbcivH9WZcBi5k+HnqaCTDgv4/nxerq3/jfZvUCiAKBnwVrBoXPQg68S
 9A3NunEOB7i0OCMrqx9F1p7SZc9qPAsxuAM/tqA04rR4R9/cAgk+6o1KErS9ZCFU
 RsYBBaYNoQ38lYIbU+1mfbAW1bE3RAaGosjeqdHSDceAxe6Aa/h8FuuSsm2+3UET
 q38wLhW7KJWqIyg3EMSdEqqXofj3H94rePncBDGu8u78pvGJLdexIWYgWDQa/S5G
 vemq2A5Cp12wPZzPddcNcJPhavxL9ezgy6+SNiu/vh+0tZrNuoWrg==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47vamtp9jc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Jul 2025 17:37:03 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56EFYgfh021972;
 Mon, 14 Jul 2025 17:37:02 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 47v4r2xjvk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Jul 2025 17:37:02 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56EHax4R51708410
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 14 Jul 2025 17:36:59 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 345CF20043;
 Mon, 14 Jul 2025 17:36:59 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CCCFA20040;
 Mon, 14 Jul 2025 17:36:56 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.31.22])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 14 Jul 2025 17:36:56 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v5 19/21] appendedsig: Read default DB keys from the ELF Note
Date: Mon, 14 Jul 2025 23:05:11 +0530
Message-Id: <20250714173513.68324-20-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250714173513.68324-1-sudhakar@linux.ibm.com>
References: <20250714173513.68324-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: SpKtrcFVLZAUZSgwNczcoHcqP-YHQvin
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzE0MDEwOCBTYWx0ZWRfX/OucYCM4cuXp
 Ky9aFGc/eBovftQQ6+CGIz4K7L+GHeLrQzrCfKiu+NV6L1wy54LTA+0oWKMd7muhK5+v4aFDFYu
 maWpiDJAJbkj8WtzAqlVbJZP3GxYSg0XX6q9L16v6szOPmFuTCT9yeAL9KUryW9/I9JKJSJxzhL
 xjpsHlBa6DZDyR0TZ0+IeoFANhnTD0XNopwOveEnq54IMvTvHETDGyhEa95uJeJslrg6IOf2cD6
 4iJYCgUWnLipV1l6/zRiDuMMec5SQyvdFRKYSaZ0L++bAawxmEofGv9eEHQWoV1AGvTqiuZ4Dtm
 IWK8GBga8bK0QjsHt3UoMPmxJUYuC3ovUjxoG6Lh0BXmY0mWiT+78tJ6Ii9fhs4EbP1XPgOkIjg
 8Vtvciklbbm6NwvdGjHrybvPlJJS1N5K2QKa+W/6DEwHNftSQAnu9YSjoItw7CjOas3nKu+r
X-Proofpoint-ORIG-GUID: SpKtrcFVLZAUZSgwNczcoHcqP-YHQvin
X-Authority-Analysis: v=2.4 cv=dNSmmPZb c=1 sm=1 tr=0 ts=6875403f cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=Wb1JkmetP80A:10 a=VnNF1IyMAAAA:8 a=L4gIg5xpTTSseJZ9meYA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-14_01,2025-07-14_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501
 mlxlogscore=999 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 clxscore=1015 phishscore=0 malwarescore=0 mlxscore=0 adultscore=0
 impostorscore=0 classifier=spam authscore=0 authtc=n/a authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507140108
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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

SWYgU2VjdXJlIEJvb3QgaXMgZW5hYmxlZCB3aXRoIFBLUyBhbmQgdGhlIHVzZV9zdGF0aWNfa2V5
cyBmbGFnIGlzIHNldCwKdGhlbiByZWFkIHRoZSBzdGF0aWMga2V5cyBhcyBhIERCIGRlZmF1bHQg
a2V5cyBmcm9tIHRoZSBFTEYgbm90ZSBhbmQKYWRkIHN0b3JlZCBpbiB0aGUgZGIgbGlzdC4KClNp
Z25lZC1vZmYtYnk6IFN1ZGhha2FyIEt1cHB1c2FteSA8c3VkaGFrYXJAbGludXguaWJtLmNvbT4K
UmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGludXguaWJtLmNvbT4KUmV2aWV3
ZWQtYnk6IEF2bmlzaCBDaG91aGFuIDxhdm5pc2hAbGludXguaWJtLmNvbT4KLS0tCiBncnViLWNv
cmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYyB8IDU5ICsrKysrKysrKysrKysr
LS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNDMgaW5zZXJ0aW9ucygrKSwgMTYgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2lnL2FwcGVuZGVkc2ln
LmMgYi9ncnViLWNvcmUvY29tbWFuZHMvYXBwZW5kZWRzaWcvYXBwZW5kZWRzaWcuYwppbmRleCBm
YjIxMTk4NDQuLjEzNTZiYWJhZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVu
ZGVkc2lnL2FwcGVuZGVkc2lnLmMKKysrIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2FwcGVuZGVkc2ln
L2FwcGVuZGVkc2lnLmMKQEAgLTEwMDYsNyArMTAwNiw3IEBAIGNyZWF0ZV9kYnhfbGlzdCAodm9p
ZCkKICAqIHBhcnNlIGl0LCBhbmQgYWRkIGl0IHRvIHRoZSBkYiBsaXN0LgogICovCiBzdGF0aWMg
Z3J1Yl9lcnJfdAotYnVpbGRfc3RhdGljX2RiX2xpc3QgKGNvbnN0IHN0cnVjdCBncnViX21vZHVs
ZV9oZWFkZXIgKmhlYWRlcikKK2J1aWxkX3N0YXRpY19kYl9saXN0IChjb25zdCBzdHJ1Y3QgZ3J1
Yl9tb2R1bGVfaGVhZGVyICpoZWFkZXIsIGNvbnN0IGJvb2wgaXNfcGtzKQogewogICBncnViX2Vy
cl90IGVycjsKICAgc3RydWN0IGdydWJfZmlsZSBwc2V1ZG9fZmlsZTsKQEAgLTEwMjUsNiArMTAy
NSwxMiBAQCBidWlsZF9zdGF0aWNfZGJfbGlzdCAoY29uc3Qgc3RydWN0IGdydWJfbW9kdWxlX2hl
YWRlciAqaGVhZGVyKQogICBpZiAoZXJyICE9IEdSVUJfRVJSX05PTkUpCiAgICAgcmV0dXJuIGVy
cjsKIAorICBpZiAoaXNfcGtzID09IHRydWUpCisgICAgeworICAgICAgaWYgKGlzX2RieF9jZXJ0
X2hhc2ggKGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUpID09IHRydWUpCisgICAgICAgIHJldHVy
biBHUlVCX0VSUl9BQ0NFU1NfREVOSUVEOworICAgIH0KKwogICBlcnIgPSBhZGRfY2VydGlmaWNh
dGUgKGNlcnRfZGF0YSwgY2VydF9kYXRhX3NpemUsICZkYiwgdHJ1ZSk7CiAgIGdydWJfZnJlZSAo
Y2VydF9kYXRhKTsKIApAQCAtMTA3Nyw2ICsxMDgzLDI1IEBAIGZyZWVfZGJ4X2xpc3QgKHZvaWQp
CiAgIGdydWJfbWVtc2V0ICgmZGJ4LCAwLCBzaXplb2YgKGRieCkpOwogfQogCitzdGF0aWMgZ3J1
Yl9lcnJfdAorbG9hZF9zdGF0aWNfa2V5cyAoY29uc3Qgc3RydWN0IGdydWJfbW9kdWxlX2hlYWRl
ciAqaGVhZGVyLCBjb25zdCBib29sIGlzX3BrcykKK3sKKyAgaW50IHJjID0gR1JVQl9FUlJfTk9O
RTsKKworICBGT1JfTU9EVUxFUyAoaGVhZGVyKQorICAgIHsKKyAgICAgIC8qIE5vdCBhbiBFTEYg
bW9kdWxlLCBza2lwLiAgKi8KKyAgICAgIGlmIChoZWFkZXItPnR5cGUgIT0gT0JKX1RZUEVfWDUw
OV9QVUJLRVkpCisgICAgICAgIGNvbnRpbnVlOworCisgICAgICByYyA9IGJ1aWxkX3N0YXRpY19k
Yl9saXN0IChoZWFkZXIsIGlzX3Brcyk7CisgICAgICBpZiAocmMgIT0gR1JVQl9FUlJfTk9ORSkK
KyAgICAgICAgcmV0dXJuIHJjOworICAgIH0KKworICByZXR1cm4gcmM7Cit9CisKIEdSVUJfTU9E
X0lOSVQgKGFwcGVuZGVkc2lnKQogewogICBpbnQgcmM7CkBAIC0xMDk1LDI2ICsxMTIwLDI4IEBA
IEdSVUJfTU9EX0lOSVQgKGFwcGVuZGVkc2lnKQogCiAgIGlmICghZ3J1Yl9wa3NfdXNlX2tleXN0
b3JlICYmIGNoZWNrX3NpZ3MgPT0gQ0hFQ0tfU0lHU19GT1JDRUQpCiAgICAgewotICAgICAgRk9S
X01PRFVMRVMgKGhlYWRlcikKKyAgICAgIHJjID0gbG9hZF9zdGF0aWNfa2V5cyAoaGVhZGVyLCBm
YWxzZSk7CisgICAgICBpZiAocmMgIT0gR1JVQl9FUlJfTk9ORSkKICAgICAgICAgewotICAgICAg
ICAgIC8qIE5vdCBhbiBFTEYgbW9kdWxlLCBza2lwLiAgKi8KLSAgICAgICAgICBpZiAoaGVhZGVy
LT50eXBlICE9IE9CSl9UWVBFX1g1MDlfUFVCS0VZKQotICAgICAgICAgICAgY29udGludWU7Ci0K
LSAgICAgICAgICByYyA9IGJ1aWxkX3N0YXRpY19kYl9saXN0IChoZWFkZXIpOwotICAgICAgICAg
IGlmIChyYyAhPSBHUlVCX0VSUl9OT05FKQotICAgICAgICAgICAgewotICAgICAgICAgICAgICBm
cmVlX2RiX2xpc3QgKCk7Ci0gICAgICAgICAgICAgIGdydWJfZXJyb3IgKHJjLCAic3RhdGljIGRi
IGxpc3QgY3JlYXRpb24gZmFpbGVkLiIpOwotICAgICAgICAgICAgfQotICAgICAgICAgIGVsc2UK
LSAgICAgICAgICAgIGdydWJfZHByaW50ZiAoImFwcGVuZGVkc2lnIiwgInRoZSBkYiBsaXN0IG5v
dyBoYXMgJSIgUFJJdUdSVUJfU0laRSAiIHN0YXRpYyBrZXlzLlxuIiwKLSAgICAgICAgICAgICAg
ICAgICAgICAgICAgZGIuY2VydF9lbnRyaWVzKTsKKyAgICAgICAgICBmcmVlX2RiX2xpc3QgKCk7
CisgICAgICAgICAgZ3J1Yl9lcnJvciAocmMsICJzdGF0aWMgZGIgbGlzdCBjcmVhdGlvbiBmYWls
ZWQuIik7CiAgICAgICAgIH0KKyAgICAgIGVsc2UKKyAgICAgICAgZ3J1Yl9kcHJpbnRmICgiYXBw
ZW5kZWRzaWciLCAidGhlIGRiIGxpc3Qgbm93IGhhcyAlIiBQUkl1R1JVQl9TSVpFICIgc3RhdGlj
IGtleXMuXG4iLAorICAgICAgICAgICAgICAgICAgICAgIGRiLmNlcnRfZW50cmllcyk7CiAgICAg
fQogICBlbHNlIGlmIChncnViX3Brc191c2Vfa2V5c3RvcmUgJiYgY2hlY2tfc2lncyA9PSBDSEVD
S19TSUdTX0ZPUkNFRCkKICAgICB7Ci0gICAgICByYyA9IGNyZWF0ZV9kYl9saXN0ICgpOworCisg
ICAgICBpZiAoZ3J1Yl9wa3Nfa2V5c3RvcmUudXNlX3N0YXRpY19rZXlzID09IHRydWUpCisgICAg
ICAgIHsKKyAgICAgICAgICBncnViX3ByaW50ZiAoIldhcm5pbmc6IGRiIHZhcmlhYmxlIGlzIG5v
dCBhdmFpbGFibGUgYXQgUEtTIGFuZCB1c2luZyBhIHN0YXRpYyBrZXlzICIKKyAgICAgICAgICAg
ICAgICAgICAgICAgImFzIGEgZGVmYXVsdCBrZXkgaW4gZGIgbGlzdFxuIik7CisgICAgICAgICAg
cmMgPSBsb2FkX3N0YXRpY19rZXlzIChoZWFkZXIsIGdydWJfcGtzX2tleXN0b3JlLnVzZV9zdGF0
aWNfa2V5cyk7CisgICAgICAgIH0KKyAgICAgIGVsc2UKKyAgICAgICAgcmMgPSBjcmVhdGVfZGJf
bGlzdCAoKTsKKwogICAgICAgaWYgKHJjICE9IEdSVUJfRVJSX05PTkUpCiAgICAgICAgIHsKICAg
ICAgICAgICBmcmVlX2RiX2xpc3QgKCk7Ci0tIAoyLjM5LjUgKEFwcGxlIEdpdC0xNTQpCgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
