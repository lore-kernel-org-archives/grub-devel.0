Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 31410CA0EEB
	for <grub-devel@archiver.kernel.org>; Thu, 21 Aug 2025 08:00:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1up0BG-00014S-ND; Thu, 21 Aug 2025 03:57:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1up0BF-000147-MU
 for grub-devel@gnu.org; Thu, 21 Aug 2025 03:57:53 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1up0BD-0001cA-1H
 for grub-devel@gnu.org; Thu, 21 Aug 2025 03:57:52 -0400
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 57KIRlc4012755;
 Thu, 21 Aug 2025 07:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=TnaXwMf5U/A9tlBXp
 cOwcc6Q/G2WQtQmS3MUk4lXZRg=; b=CmBt9YsIvW0QVxRyuabnMFty/+LWJ1i1y
 PNoOtiHhPdWthJgUNOVXM93tytgDQ6TDKgK33tBLG80aehA73Yd7PPNqj7qvC/FD
 5zYNEUgJgjbcatRjlak8ODq9jD7j6vxtdoEU8dx4uh+OTPnbLr0CWiEyTLJnb0pF
 +X5xa4QC34CFICGaL0obrYZlqzpM/vz5xUlWwpaVue/Nsf9an0uoNE6aXUzOm6fc
 kZz3NvaX0OYLWzT4CgQ4cLZGWTUrFw91E2UexHg86B1nMCST1j24cHhoO6gG8GQ2
 K24gXOiF/kfYhKcgXIBoHLTzLelw7zglWt1snBb9C0Din3glT6T9g==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 48n38vqa3q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 07:57:48 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 57L6jM1w008716;
 Thu, 21 Aug 2025 07:57:47 GMT
Received: from smtprelay06.fra02v.mail.ibm.com ([9.218.2.230])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 48my42798u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 21 Aug 2025 07:57:47 +0000
Received: from smtpav01.fra02v.mail.ibm.com (smtpav01.fra02v.mail.ibm.com
 [10.20.54.100])
 by smtprelay06.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 57L7vg5G25559570
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 21 Aug 2025 07:57:42 GMT
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 09B4920040;
 Thu, 21 Aug 2025 07:57:42 +0000 (GMT)
Received: from smtpav01.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 46F2520043;
 Thu, 21 Aug 2025 07:57:39 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.6])
 by smtpav01.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Thu, 21 Aug 2025 07:57:39 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, sridharm@linux.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 14/20] powerpc_ieee1275: Introduce use_static_keys flag
Date: Thu, 21 Aug 2025 13:25:07 +0530
Message-Id: <20250821075513.82881-15-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250821075513.82881-1-sudhakar@linux.ibm.com>
References: <20250821075513.82881-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwODE5MDIyMiBTYWx0ZWRfX9QgJF4cUEE+G
 +Q2OpQvWBlR8bm7b/tnTuty5Pf50JXm1Z/T1ronGIwtU1anJzxDgwMlYloUev2kf6DPYC6V4Qan
 RWgkCaSjFeA5W+ZYYWTge4pZpFdxW0OblLY8wORwBrARUzMr81up6t6qzHvB+3WFLKDgienTEe5
 lPBRdZ6R/0K8V49qE3DH3/L+r/e+OgxHpBBe1uc0ZD/AmbU7qYzSUyawCuqVymYwMpTDWlb20+9
 qOLdowBUi+b7DRn3VzITxM2YutjtjoY8EEvvL9A1kvDocUqcBnm7psipDObG0dbY51QJZoj+1zu
 W1uhH9TRJRV6XSrulbyqjZ0XwwtxFbWYFewiZOgNa+gwDcUZth4D/xRmNdgqhkTXws9kuenp0HK
 j6fkoVnNzCqFRPvxyYE66UQzi2NNPQ==
X-Proofpoint-ORIG-GUID: ROm0vVjlvjTuEI24PMitJlklmhKyLZ-O
X-Authority-Analysis: v=2.4 cv=T9nVj/KQ c=1 sm=1 tr=0 ts=68a6d17c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=2OwXVqhp2XgA:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=R1MIGEc5CuZVdycyBgUA:9
 a=cPQSjfK2_nFv0Q5t_7PE:22
X-Proofpoint-GUID: ROm0vVjlvjTuEI24PMitJlklmhKyLZ-O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.9,FMLib:17.12.80.40
 definitions=2025-08-21_01,2025-08-20_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 phishscore=0 spamscore=0 clxscore=1015
 bulkscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.19.0-2508110000 definitions=main-2508190222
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

SW50cm9kdWNlIHRoZSB1c2Vfc3RhdGljX2tleXMgZmxhZyB0byBpbmRpY2F0ZSB0aGF0IHN0YXRp
YyBrZXlzIGFyZSB0byBiZSB1c2VkCnJhdGhlciB0aGFuIGtleXMgZnJvbSB0aGUgUEtTIHN0b3Jh
Z2UncyBkYiB2YXJpYWJsZS4gVGhpcyBmbGFnIGlzIHNldCB3aGVuClNlY3VyZSBCb290IGlzIGVu
YWJsZWQgd2l0aCBQS1MgYnV0IHRoZSBkYiB2YXJpYWJsZSBpcyBub3QgcHJlc2VudCBpbiB0aGUg
UEtTIHN0b3JhZ2UuClRoZSBhcHBlbmRlZHNpZyBtb2R1bGUgd291bGQgdXNlIHRoaXMgZmxhZyB0
byBleHRyYWN0IHRoZSBzdGF0aWMga2V5cyBmcm9tCnRoZSBHUlVCIEVMRiBOb3RlIGFuZCBzdG9y
ZWQgaW4gdGhlIGRiIGxpc3QuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5i
QGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgotLS0KIGdydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3Rv
cmUuYyB8IDEzICsrKysrKysrKysrKy0KIGluY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3Bs
YXRmb3JtX2tleXN0b3JlLmggICB8ICAxICsKIDIgZmlsZXMgY2hhbmdlZCwgMTMgaW5zZXJ0aW9u
cygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL3Bvd2VycGMv
aWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuYyBiL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVl
ZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuYwppbmRleCBhYWY5MDUwMGYuLjJjNTU2YTU2MyAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9y
ZS5jCisrKyBiL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3Rv
cmUuYwpAQCAtNTgsNyArNTgsOCBAQCBib29sIGdydWJfcGtzX3VzZV9rZXlzdG9yZSA9IGZhbHNl
OwogYm9vbCBncnViX3Brc19pc19zdXBwb3J0X3BrcyA9IGZhbHNlOwogCiAvKiBQbGF0Zm9ybSBL
ZXlTdG9yZSBkYiBhbmQgZGJ4LiAqLwotZ3J1Yl9wa3NfdCBncnViX3Brc19rZXlzdG9yZSA9IHsg
LmRiID0gTlVMTCwgLmRieCA9IE5VTEwsIC5kYl9lbnRyaWVzID0gMCwgLmRieF9lbnRyaWVzID0g
MCB9OworZ3J1Yl9wa3NfdCBncnViX3Brc19rZXlzdG9yZSA9IHsgLmRiID0gTlVMTCwgLmRieCA9
IE5VTEwsIC5kYl9lbnRyaWVzID0gMCwgLmRieF9lbnRyaWVzID0gMCwKKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgIC51c2Vfc3RhdGljX2tleXMgPSBmYWxzZSB9OwogCiAvKgogICog
SW1wb3J0IHRoZSBHbG9iYWxseSBVbmlxdWUgSWRlbnRpZmllciAoR1VJRCksIEVGSSBTaWduYXR1
cmUgRGF0YWJhc2UgKEVTRCksCkBAIC0zMjUsNiArMzI2LDE2IEBAIGdydWJfcGtzX2tleXN0b3Jl
X2luaXQgKHZvaWQpCiAgICAgICBncnViX21lbXNldCAoJmdydWJfcGtzX2tleXN0b3JlLCAwLCBz
aXplb2YgKGdydWJfcGtzX3QpKTsKICAgICAgIC8qIFJlYWQgZGIgZnJvbSBQS1MuICovCiAgICAg
ICByYyA9IHJlYWRfc2VjdXJlX2Jvb3RfdmFyaWFibGVzICgwLCBEQiwgJmdydWJfcGtzX2tleXN0
b3JlLmRiLCAmZ3J1Yl9wa3Nfa2V5c3RvcmUuZGJfZW50cmllcyk7CisgICAgICBpZiAocmMgPT0g
R1JVQl9FUlJfVU5LTk9XTl9DT01NQU5EKQorICAgICAgICB7CisgICAgICAgICAgcmMgPSBHUlVC
X0VSUl9OT05FOworICAgICAgICAgIC8qCisgICAgICAgICAgICogVGhlIGRiIHZhcmlhYmxlIHdv
bid0IGJlIGF2YWlsYWJsZSBieSBkZWZhdWx0IGluIFBLUy4KKyAgICAgICAgICAgKiBTbywgaXQg
d2lsbCB1c2UgdGhlIHN0YXRpYyBrZXkgYXMgYSBkZWZhdWx0IGtleSBmcm9tIHRoZSBHUlVCIEVM
RiBOb3RlLgorICAgICAgICAgICAqLworICAgICAgICAgIGdydWJfcGtzX2tleXN0b3JlLnVzZV9z
dGF0aWNfa2V5cyA9IHRydWU7CisgICAgICAgIH0KKwogICAgICAgaWYgKHJjID09IEdSVUJfRVJS
X05PTkUpCiAgICAgICAgIHsKICAgICAgICAgICAvKiBSZWFkIGRieCBmcm9tIFBLUy4gKi8KZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3Jl
LmggYi9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oCmlu
ZGV4IDRiMzRhMzE5OC4uNjY2ZjM5Njg0IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJw
Yy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBj
L2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmgKQEAgLTk3LDYgKzk3LDcgQEAgc3RydWN0IGdy
dWJfcGtzCiAgIGdydWJfcGtzX3NkX3QgKmRieDsgICAgICAgLyogRm9yYmlkZGVuIHNpZ25hdHVy
ZSBkYXRhYmFzZS4gKi8KICAgZ3J1Yl91aW50MzJfdCBkYl9lbnRyaWVzOyAvKiBTaXplIG9mIHNp
Z25hdHVyZSBkYXRhYmFzZS4gKi8KICAgZ3J1Yl91aW50MzJfdCBkYnhfZW50cmllczsvKiBTaXpl
IG9mIGZvcmJpZGRlbiBzaWduYXR1cmUgZGF0YWJhc2UuICovCisgIGJvb2wgdXNlX3N0YXRpY19r
ZXlzOyAgICAgLyogRmxhZyB0byBpbmRpY2F0ZSB1c2Ugb2Ygc3RhdGljIGtleXMuICovCiB9IEdS
VUJfUEFDS0VEOwogdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9wa3MgZ3J1Yl9wa3NfdDsKIAotLSAKMi4z
OS41IChBcHBsZSBHaXQtMTU0KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
