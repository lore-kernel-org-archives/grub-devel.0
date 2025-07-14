Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 17BAEC83F1A
	for <grub-devel@archiver.kernel.org>; Mon, 14 Jul 2025 18:53:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ubOIP-00005S-11; Mon, 14 Jul 2025 14:53:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ubN6w-0003hc-J3
 for grub-devel@gnu.org; Mon, 14 Jul 2025 13:37:06 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sudhakar@linux.ibm.com>)
 id 1ubN6u-0006ec-Or
 for grub-devel@gnu.org; Mon, 14 Jul 2025 13:37:06 -0400
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 56EAm2Gk030557;
 Mon, 14 Jul 2025 17:37:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=pp1; bh=GLSjhPCjHI+zmpuii
 ri/sSvD21Azyj9IIAQjy5IwIos=; b=SI9plkRvYqjuSSBEug1u+jK8+uvVZ77+N
 UJq1nyd7O+o9Wu4UiqM9BfL9rZiG0tgCutWLW9djnzuL9sKk/9jhei1CJRrUeicc
 JNFuWqe0fulH5ARgMBnNlYbf+LYqgQJGpxCuipio9ypCHY96m9BcSH64M0r/wiar
 /NPwfu8j6Iu4lbWDynd6p4q9gBRXOTM3cmLJOa8sGu9TxnttRuHOp+cNM6XPhL5r
 uKcj805c92Y1fAzymdyVNxpTRm/36N5EpTqrTrCyabK4PwZ26ScDRvoGuszQkwcf
 7g7YX2X5cn23b4+iCWn76Ag+uxPC1NkrUph8dRay03UObka+GSnUQ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 47uf7cu2cv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Jul 2025 17:37:00 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.2/8.18.1.2) with ESMTP id 56EE1QoS025504;
 Mon, 14 Jul 2025 17:36:59 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 47v31pex1u-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 14 Jul 2025 17:36:59 +0000
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 56EHat1N19792350
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 14 Jul 2025 17:36:55 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8375F20040;
 Mon, 14 Jul 2025 17:36:55 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2CE7120043;
 Mon, 14 Jul 2025 17:36:53 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.31.22])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 14 Jul 2025 17:36:52 +0000 (GMT)
From: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
To: grub-devel@gnu.org
Cc: dja@axtens.net, jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 nayna@linux.ibm.com, ssrish@linux.ibm.com,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: [PATCH v5 18/21] powerpc_ieee1275: Introduce use_static_keys flag
Date: Mon, 14 Jul 2025 23:05:10 +0530
Message-Id: <20250714173513.68324-19-sudhakar@linux.ibm.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20250714173513.68324-1-sudhakar@linux.ibm.com>
References: <20250714173513.68324-1-sudhakar@linux.ibm.com>
MIME-Version: 1.0
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: pLzWO9uGsX4YBIb6GOj8zE-N9S9NgTsX
X-Authority-Analysis: v=2.4 cv=LoGSymdc c=1 sm=1 tr=0 ts=6875403c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=Wb1JkmetP80A:10 a=VnNF1IyMAAAA:8 a=-g1TxtazBzt_g5zLvHgA:9
X-Proofpoint-GUID: pLzWO9uGsX4YBIb6GOj8zE-N9S9NgTsX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNzE0MDEwOCBTYWx0ZWRfX4+aUIvGrxruP
 h2uFl1KD2w49nJjeGc/YpLokjsAUaKpEvbyKZe7Vx482t1LtQ7Gt/MUcruzUtjRhxv0uj8DDGlT
 EzNYQcosEfVGZ6ZXLYUx5aDdH1IsMC+9Z2JpD96AroQMiY8/Gc5p45TA4atG1AXDcDicZ1yU90j
 Kx7eKbf8bgPM3fNVTHAEcLPALO4OACCFSv21xGxHttvnsYnymppfkv56c02LbKqpPiAP9mbfo0w
 vMOcuPoTZQfMDX92Z6pGNLw6jyr17gRMhJAQTbbglW5mtD1aPdQ1VnD97PuTO40rsUTT26RWM5X
 dxxF4IwD5VNX9g/DYGrivi8JHQsF+IQmVAcdxsfLZvZ3UTjYjvI5F53IdB5IgNIiYCFfI+fyBGH
 oA7D++/aKOoFC2VuiRRXz7+O5Poqf7GmcVd/RXvQlUR4RFv6bZ+vI1Rx1KUwXz+4v3GTelpb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.1.7,FMLib:17.12.80.40
 definitions=2025-07-14_01,2025-07-14_01,2025-03-28_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0
 lowpriorityscore=0 spamscore=0 malwarescore=0 impostorscore=0
 clxscore=1015 phishscore=0 mlxlogscore=999 priorityscore=1501
 suspectscore=0 mlxscore=0 adultscore=0 classifier=spam authscore=0
 authtc=n/a authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.19.0-2505280000 definitions=main-2507140108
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
