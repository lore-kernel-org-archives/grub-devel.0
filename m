Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 402C1C87FC9
	for <grub-devel@archiver.kernel.org>; Tue, 29 Jul 2025 14:56:19 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uglhx-0000T8-24; Tue, 29 Jul 2025 10:53:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uglhi-0008U1-VC
 for grub-devel@gnu.org; Tue, 29 Jul 2025 10:53:24 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1uglhf-0007Ds-A6
 for grub-devel@gnu.org; Tue, 29 Jul 2025 10:53:22 -0400
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56TEZwkg015766;
 Tue, 29 Jul 2025 14:53:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=4wu4JsGjRW5hE6XHO
 a3qIDrR8WzMKxZ7RNtyaNAfRVQ=; b=Zp7wbIixtYHXIcKujf9x17ETp2TgBdFFe
 YyEyP2z7VkhNTcmANmOHksYzlYk7RSF/U9IIUm3MdTjMh7xPahM+qxN2zOEWwRSd
 2vromqAgcYx5qGtbu7zJ+l8IMCUC+TWqO7ViPTemXYu/NjK3PUDu3NiuMOzEq/Dp
 AC074pUuChu5Epn/uaBk81HvIK1OnFPJAEU4txi+GCRU+xtULIfPjb23FMpIO2Kx
 kIE5dRaKO0LbmZo2CtaeWkcvavMDRQsgFO9ew0oG4Rl8D09yK1C61KwIZcEKJGzr
 uYAacalgLrPNimVchFELPL+dI53eqHoZmc6NgRby4I5HSHb8WVpHw==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 484qfqq8et-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 29 Jul 2025 14:53:15 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56TE0iGv018665;
 Tue, 29 Jul 2025 14:53:13 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 485abp2ucc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 29 Jul 2025 14:53:13 +0000
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com
 [10.20.54.106])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56TEr9kG33293008
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 29 Jul 2025 14:53:09 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id BD34120043;
 Tue, 29 Jul 2025 14:53:09 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 3ED6520040;
 Tue, 29 Jul 2025 14:53:07 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.21.169])
 by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Tue, 29 Jul 2025 14:53:07 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v6 14/20] powerpc_ieee1275: Introduce use_static_keys flag
Date: Tue, 29 Jul 2025 20:21:50 +0530
Message-Id: <20250729145156.3522-15-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250729145156.3522-1-sudhakar@linux.ibm.com>
References: <20250729145156.3522-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzI5MDExMyBTYWx0ZWRfXwKB00Sj9LNyu
 ydArbE2fRhbXQWjFGJo9dCPrxJUF5j/69z9dIS4T7WmuM6WfSwZxiCq2YTPxVO1CczW7BGR3gMO
 tKeBJfVYi5TO5nicvRwoP5GEEexuVJT7DG5mSBz1HV3eFW/o48tWXhDq/GuVBSqkkVXttrLY2at
 DelVAVZOGC01tIiyaDevGYOpLqidHp17lqAm9+VdxGOM2Jdm9qSHyqd90mnHdTrUu94nKWw7Ao/
 QqDZmCnkTVObZ64UgLKSlETpx2u4pZRB9y3hxw3rf3qX4ygP4v8+PyKLF9n3jvFxN6DjxFSOmpZ
 QsU0+H7iskefbhi9qt+rkj9TMj3a/H1zXk5nKU2SKZ61bTRYRSRjwqCX5wK/bdrWZXA3RviLASx
 yhG0kLJ++yzlEpWo+IQKykMWEaNRGTkUr/9pQ+A9X8dZpVz2L9likRNpqeoRuPaabqKzpDgW
X-Authority-Analysis: v=2.4 cv=Je28rVKV c=1 sm=1 tr=0 ts=6888e05b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=Wb1JkmetP80A:10 a=VnNF1IyMAAAA:8 a=yPCof4ZbAAAA:8 a=R1MIGEc5CuZVdycyBgUA:9
X-Proofpoint-GUID: slD2X5FWb9xf-z5vKAYIG5dAWBnCPqTE
X-Proofpoint-ORIG-GUID: slD2X5FWb9xf-z5vKAYIG5dAWBnCPqTE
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
cmUuYyB8IDEyICsrKysrKysrKysrLQogaW5jbHVkZS9ncnViL3Bvd2VycGMvaWVlZTEyNzUvcGxh
dGZvcm1fa2V5c3RvcmUuaCAgIHwgIDEgKwogMiBmaWxlcyBjaGFuZ2VkLCAxMiBpbnNlcnRpb25z
KCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vcG93ZXJwYy9p
ZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jIGIvZ3J1Yi1jb3JlL2tlcm4vcG93ZXJwYy9pZWVl
MTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5jCmluZGV4IGUzZmZhZTE2Zi4uZDA5MjU3ZTFmIDEwMDY0
NAotLS0gYS9ncnViLWNvcmUva2Vybi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3Jl
LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9y
ZS5jCkBAIC00NCw3ICs0NCw4IEBAIHN0YXRpYyBncnViX3NpemVfdCBwa3NfbWF4X29iamVjdF9z
aXplOwogYm9vbCBncnViX3Brc191c2Vfa2V5c3RvcmUgPSBmYWxzZTsKIAogLyogUGxhdGZvcm0g
S2V5c3RvcmUuICovCi1ncnViX3Brc190IGdydWJfcGtzX2tleXN0b3JlID0geyAuZGIgPSBOVUxM
LCAuZGJ4ID0gTlVMTCwgLmRiX2VudHJpZXMgPSAwLCAuZGJ4X2VudHJpZXMgPSAwIH07CitncnVi
X3Brc190IGdydWJfcGtzX2tleXN0b3JlID0geyAuZGIgPSBOVUxMLCAuZGJ4ID0gTlVMTCwgLmRi
X2VudHJpZXMgPSAwLCAuZGJ4X2VudHJpZXMgPSAwLAorICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgLnVzZV9zdGF0aWNfa2V5cyA9IGZhbHNlIH07CiAKIC8qCiAgKiBJbXBvcnQgdGhl
IEdsb2JhbGx5IFVuaXF1ZSBJZGVudGlmaWVyIChHVUlEKSwgRUZJIFNpZ25hdHVyZSBEYXRhYmFz
ZSAoRVNEKSwKQEAgLTMxMyw2ICszMTQsMTUgQEAgZ3J1Yl9wa3Nfa2V5c3RvcmVfaW5pdCAodm9p
ZCkKICAgICAgIGdydWJfbWVtc2V0ICgmZ3J1Yl9wa3Nfa2V5c3RvcmUsIDAsIHNpemVvZiAoZ3J1
Yl9wa3NfdCkpOwogICAgICAgLyogUmVhZCBkYiBmcm9tIFBLUy4gKi8KICAgICAgIHJjID0gcmVh
ZF9zZWN1cmVfYm9vdF92YXJpYWJsZXMgKDAsIERCLCAmZ3J1Yl9wa3Nfa2V5c3RvcmUuZGIsICZn
cnViX3Brc19rZXlzdG9yZS5kYl9lbnRyaWVzKTsKKyAgICAgIGlmIChyYyA9PSBHUlVCX0VSUl9V
TktOT1dOX0NPTU1BTkQpCisgICAgICAgIHsKKyAgICAgICAgICByYyA9IEdSVUJfRVJSX05PTkU7
CisgICAgICAgICAgLyoKKyAgICAgICAgICAgKiBUaGUgZGIgdmFyaWFibGUgd29uJ3QgYmUgYXZh
aWxhYmxlIGJ5IGRlZmF1bHQgaW4gUEtTLgorICAgICAgICAgICAqIFNvLCBpdCB3aWxsIHVzZSB0
aGUgc3RhdGljIGtleSBhcyBhIGRlZmF1bHQga2V5IGZyb20gdGhlIEdSVUIgRUxGIE5vdGUuCisg
ICAgICAgICAgICovCisgICAgICAgICAgZ3J1Yl9wa3Nfa2V5c3RvcmUudXNlX3N0YXRpY19rZXlz
ID0gdHJ1ZTsKKyAgICAgICAgfQogICAgICAgaWYgKHJjID09IEdSVUJfRVJSX05PTkUpCiAgICAg
ICAgIHsKICAgICAgICAgICAvKiBSZWFkIGRieCBmcm9tIFBLUy4gKi8KZGlmZiAtLWdpdCBhL2lu
Y2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3BsYXRmb3JtX2tleXN0b3JlLmggYi9pbmNsdWRl
L2dydWIvcG93ZXJwYy9pZWVlMTI3NS9wbGF0Zm9ybV9rZXlzdG9yZS5oCmluZGV4IDU1Nzc0MGM3
MC4uMmI1NmNjYzRhIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvcG93ZXJwYy9pZWVlMTI3NS9w
bGF0Zm9ybV9rZXlzdG9yZS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9wb3dlcnBjL2llZWUxMjc1L3Bs
YXRmb3JtX2tleXN0b3JlLmgKQEAgLTk3LDYgKzk3LDcgQEAgc3RydWN0IGdydWJfcGtzCiAgIGdy
dWJfcGtzX3NkX3QgKmRieDsgICAgICAgLyogRm9yYmlkZGVuIHNpZ25hdHVyZSBkYXRhYmFzZS4g
Ki8KICAgZ3J1Yl9zaXplX3QgZGJfZW50cmllczsgICAvKiBTaXplIG9mIHNpZ25hdHVyZSBkYXRh
YmFzZS4gKi8KICAgZ3J1Yl9zaXplX3QgZGJ4X2VudHJpZXM7ICAvKiBTaXplIG9mIGZvcmJpZGRl
biBzaWduYXR1cmUgZGF0YWJhc2UuICovCisgIGJvb2wgdXNlX3N0YXRpY19rZXlzOyAgICAgLyog
RmxhZyB0byBpbmRpY2F0ZSB1c2Ugb2Ygc3RhdGljIGtleXMuICovCiB9IEdSVUJfUEFDS0VEOwog
dHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9wa3MgZ3J1Yl9wa3NfdDsKIAotLSAKMi4zOS41IChBcHBsZSBH
aXQtMTU0KQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3Rz
LmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
