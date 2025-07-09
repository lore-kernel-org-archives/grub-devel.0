Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 82E9FC83F09
	for <grub-devel@archiver.kernel.org>; Wed,  9 Jul 2025 11:50:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uZTJJ-0007LG-68; Wed, 09 Jul 2025 07:50:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTIk-0006fR-Mu
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:49:27 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uZTIg-0006zt-36
 for grub-devel@gnu.org; Wed, 09 Jul 2025 07:49:26 -0400
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5694YqEP011211;
 Wed, 9 Jul 2025 11:49:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=GLSjhPCjHI+zmpuii
 ri/sSvD21Azyj9IIAQjy5IwIos=; b=mu++NVQC1QHgLi9wqF+0YkyLXzOpedUfG
 IVj5XZg/0Vz/wBr6RLP5P77LGooT4jThR7v8703QzpA/IhQ612ZWtD1DfjiRNNNi
 z2dXrfOJUzsjzR8a4C5obxWtf2oorI9rY4JKc5H0O7DuvO5yDX5cvOnApKWrTQlc
 Vl84Y4/IGUEBCRtKnzmQ1/K0k4JZXmB86AgoGxTDS9ew1bJuVRp/LzNVA1Do5t4g
 9n4lzKZb4NHoyAKXHPndBXyQxV6tBtyensxwxhhELeDY5toPO1sa4seqjEXkz/N9
 GgsX1RvPwEAbQxgc3Zn+vq5IHpkiCtX8WbPKj7L9x6FjTQVoeFNbw==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47puqnd49g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:49:18 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 569B0Cg7025642;
 Wed, 9 Jul 2025 11:49:17 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47qfcp81a0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 09 Jul 2025 11:49:17 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 569BnDgm39911822
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 9 Jul 2025 11:49:13 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CC2C12004B;
 Wed,  9 Jul 2025 11:49:13 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 66B6920040;
 Wed,  9 Jul 2025 11:49:11 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.27.9])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  9 Jul 2025 11:49:11 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com,
 ssrish@linux.ibm.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>, dja@axtens.net
Subject: [PATCH v4 19/23] powerpc_ieee1275: Introduce use_static_keys flag
Date: Wed,  9 Jul 2025 17:15:36 +0530
Message-Id: <20250709114540.58608-20-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250709114540.58608-1-sudhakar@linux.ibm.com>
References: <20250709114540.58608-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=FZ43xI+6 c=1 sm=1 tr=0 ts=686e573e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=Wb1JkmetP80A:10 a=VnNF1IyMAAAA:8 a=-g1TxtazBzt_g5zLvHgA:9
X-Proofpoint-GUID: RUNksemuxGQFeFFbzyv-5Fqn0yr37u9X
X-Proofpoint-ORIG-GUID: RUNksemuxGQFeFFbzyv-5Fqn0yr37u9X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzA5MDEwNiBTYWx0ZWRfX3P6X+TXUJLZq
 cpEC5kOo/czHIaOf99hnrllxq1jUSHqJr3F9C9qbUBRnzkJDE4EEInAQQ+33zMSQXG9nLkisske
 jSFkR1glDH6kpHl8lYamgz4CJo1C6RZExXfgZGWwJqPuI8KluYzEpdU/+wdy4BHWvEqXNokUMX1
 gk6gXUhF9ww6FlzkNO7B0P0PbKiVCzQFNoVG0OTvLHDeZEQrVqxMuhCIyjNYB33avLw4d1oNi5r
 xtPlQxmE/RdyBoDUBKuBBuZ8uTgCR5+/Z71L2MDukMOM7kK9AG+gSCoAQMkAaXlwwmqO3Hf7vyt
 E8RIRRdWr0bGRXrN/OZoB65pKG+EAZfVJDqu+QV30kKzcU6RiI+FbmFOhf+epmDqVi4nEFMhoUB
 OII3xb7kyYdpFDxh6Bk1JhFqCvZheGuOgsbJSnR0T045ZJd3ic7cClLqaiFfUC14LUMHYoxo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-09_02,2025-07-08_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 mlxscore=0
 priorityscore=1501 malwarescore=0 mlxlogscore=999 clxscore=1015
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 adultscore=0 classifier=spam authscore=0 authtc=n/a authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.19.0-2505280000
 definitions=main-2507090106
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=sudhakar@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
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
Z2UncyBEQiB2YXJpYWJsZS4gVGhpcyBmbGFnIGlzIHNldCB3aGVuClNlY3VyZSBCb290IGlzIGVu
YWJsZWQgd2l0aCBQS1MgYnV0IHRoZSBEQiB2YXJpYWJsZSBpcyBub3QgcHJlc2VudCBpbiB0aGUg
UEtTIHN0b3JhZ2UuClRoZSBhcHBlbmRlZHNpZyBtb2R1bGUgd291bGQgdXNlIHRoaXMgZmxhZyB0
byBleHRyYWN0IHRoZSBzdGF0aWMga2V5cyBmcm9tCnRoZSBHUlVCIEVMRiBOb3RlIGFuZCBzdG9y
ZWQgaW4gdGhlIGRiIGxpc3QuCgpTaWduZWQtb2ZmLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1
ZGhha2FyQGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5i
QGxpbnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2tlcm4vcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9r
ZXlzdG9yZS5jIHwgMTIgKysrKysrKysrKystCiBpbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3
NS9wbGF0Zm9ybV9rZXlzdG9yZS5oICAgfCAgMSArCiAyIGZpbGVzIGNoYW5nZWQsIDEyIGluc2Vy
dGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9wb3dl
cnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMgYi9ncnViLWNvcmUva2Vybi9wb3dlcnBj
L2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmMKaW5kZXggM2FmMWVhMjhhLi5jZjA4ZTM5YmIg
MTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5
c3RvcmUuYworKysgYi9ncnViLWNvcmUva2Vybi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tl
eXN0b3JlLmMKQEAgLTQwLDcgKzQwLDggQEAgc3RhdGljIGdydWJfc2l6ZV90IHBrc19tYXhfb2Jq
ZWN0X3NpemU7CiBncnViX3VpbnQ4X3QgZ3J1Yl9wa3NfdXNlX2tleXN0b3JlID0gMDsKIAogLyog
UGxhdGZvcm0gS2V5c3RvcmUuICovCi1ncnViX3Brc190IGdydWJfcGtzX2tleXN0b3JlID0geyAu
ZGIgPSBOVUxMLCAuZGJ4ID0gTlVMTCwgLmRiX2VudHJpZXMgPSAwLCAuZGJ4X2VudHJpZXMgPSAw
IH07CitncnViX3Brc190IGdydWJfcGtzX2tleXN0b3JlID0geyAuZGIgPSBOVUxMLCAuZGJ4ID0g
TlVMTCwgLmRiX2VudHJpZXMgPSAwLCAuZGJ4X2VudHJpZXMgPSAwLAorICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgLnVzZV9zdGF0aWNfa2V5cyA9IGZhbHNlIH07CiAKIC8qIENvbnZl
cnQgdGhlIGVzbCBkYXRhIGludG8gdGhlIEVTTC4gKi8KIHN0YXRpYyBncnViX2VzbF90ICoKQEAg
LTMyMyw2ICszMjQsMTUgQEAgZ3J1Yl9wa3Nfa2V5c3RvcmVfaW5pdCAodm9pZCkKICAgICAgIGdy
dWJfbWVtc2V0ICgmZ3J1Yl9wa3Nfa2V5c3RvcmUsIDAsIHNpemVvZiAoZ3J1Yl9wa3NfdCkpOwog
ICAgICAgLyogUmVhZCBEQiBmcm9tIFBLUy4gKi8KICAgICAgIHJjID0gcmVhZF9zZWN1cmVfYm9v
dF92YXJpYWJsZXMgKDAsIERCLCAmZ3J1Yl9wa3Nfa2V5c3RvcmUuZGIsICZncnViX3Brc19rZXlz
dG9yZS5kYl9lbnRyaWVzKTsKKyAgICAgIGlmIChyYyA9PSBHUlVCX0VSUl9VTktOT1dOX0NPTU1B
TkQpCisgICAgICAgIHsKKyAgICAgICAgICByYyA9IEdSVUJfRVJSX05PTkU7CisgICAgICAgICAg
LyoKKyAgICAgICAgICAgKiBEQiB2YXJpYWJsZSB3b24ndCBiZSBhdmFpbGFibGUgYnkgZGVmYXVs
dCBpbiBQS1MuCisgICAgICAgICAgICogU28sIGl0IHdpbGwgdXNlIHRoZSBzdGF0aWMga2V5IGFz
IGEgZGVmYXVsdCBrZXkgZnJvbSB0aGUgR1JVQiBFTEYgTm90ZS4KKyAgICAgICAgICAgKi8KKyAg
ICAgICAgICBncnViX3Brc19rZXlzdG9yZS51c2Vfc3RhdGljX2tleXMgPSB0cnVlOworICAgICAg
ICB9CiAgICAgICBpZiAocmMgPT0gR1JVQl9FUlJfTk9ORSkKICAgICAgICAgewogICAgICAgICAg
IC8qIFJlYWQgREJYIGZyb20gUEtTLiAqLwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bvd2Vy
cGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUuaCBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2ll
ZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmgKaW5kZXggZDQ4YzYwMjAwLi5mYzM5OTY5MzcgMTAw
NjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3Jl
LmgKKysrIGIvaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxhdGZvcm1fa2V5c3RvcmUu
aApAQCAtMTA4LDYgKzEwOCw3IEBAIHN0cnVjdCBncnViX3BrcwogICBncnViX3Brc19zZF90ICpk
Yng7ICAgICAgIC8qIEZvcmJpZGRlbiBzaWduYXR1cmUgZGF0YWJhc2UuICovCiAgIGdydWJfc2l6
ZV90IGRiX2VudHJpZXM7ICAgLyogU2l6ZSBvZiBzaWduYXR1cmUgZGF0YWJhc2UuICovCiAgIGdy
dWJfc2l6ZV90IGRieF9lbnRyaWVzOyAgLyogU2l6ZSBvZiBmb3JiaWRkZW4gc2lnbmF0dXJlIGRh
dGFiYXNlLiAqLworICBib29sIHVzZV9zdGF0aWNfa2V5czsgICAgIC8qIEZsYWcgdG8gaW5kaWNh
dGUgdXNlIG9mIHN0YXRpYyBrZXlzLiAqLwogfSBHUlVCX1BBQ0tFRDsKIAogdHlwZWRlZiBzdHJ1
Y3QgZ3J1Yl9wa3MgZ3J1Yl9wa3NfdDsKLS0gCjIuMzkuNSAoQXBwbGUgR2l0LTE1NCkKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
