Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 865EFCF258E
	for <grub-devel@archiver.kernel.org>; Wed, 19 Nov 2025 06:37:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vLbp4-0005Nj-Us; Wed, 19 Nov 2025 01:37:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vLbp2-0005Nb-R6
 for grub-devel@gnu.org; Wed, 19 Nov 2025 01:37:44 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1vLbp0-0000g2-AI
 for grub-devel@gnu.org; Wed, 19 Nov 2025 01:37:44 -0500
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 5AILNI8T000535;
 Wed, 19 Nov 2025 06:37:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=+m14cJm2CkRY/Ikzjj64jZM98Wt0s
 LVg/d5aUFBugzw=; b=O9tv7JM75SGxKvDJkpILhaUPc4XOolWcDN6VSYioG3gnw
 JBxZLnM4Lzlfjt/DQ/p0G8jM2NQhSfBrYfbARZiACL+rhVgHpvJRdHd/VZ1sr4r2
 JAggCUX29CZsAGPT3bqbQxwm2WwAhVMZi9nFmVs2pM4KUyMZ0li/CRIcZM/3reIk
 3yHw+pEIYnpJDpcrinU2RExW/XqDhWikP7MZ86FSzP4PMHWsIn9M4tNeuaIhWU6G
 ZGcJLN5v4HxCxwQf/55muNmMG4o/8JxwF+zEqh7ViMH85DmbGIpzRQlWBEKBT8Dp
 5HGAbIEIaiLDzynqx4sti21b4EEVlJg2L66csujYg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4aejd1ecrn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 06:37:36 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 5AJ4PZHH040337; Wed, 19 Nov 2025 06:37:33 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 4aefymfqnh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 19 Nov 2025 06:37:33 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 5AJ6Wuoo008427;
 Wed, 19 Nov 2025 06:37:33 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 4aefymfqnc-1; Wed, 19 Nov 2025 06:37:33 +0000
To: grub-devel@gnu.org
Subject: [PATCH] lib/relocator: Fix dereference after NULL check
Date: Wed, 19 Nov 2025 06:37:32 +0000
Message-Id: <20251119063732.467175-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1121,Hydra:6.1.9,FMLib:17.12.100.49
 definitions=2025-11-19_01,2025-11-18_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 suspectscore=0 spamscore=0
 adultscore=0 mlxscore=0 mlxlogscore=916 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2510240000
 definitions=main-2511190049
X-Proofpoint-GUID: TgpKEAvUDLLdOF6w6cfmZl8I4AabOpCs
X-Authority-Analysis: v=2.4 cv=Z/jh3XRA c=1 sm=1 tr=0 ts=691d65b0 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117
 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6UeiqGixMTsA:10 a=VkNPw1HP01LnGYTKEx00:22 a=pGLkceISAAAA:8 a=yPCof4ZbAAAA:8
 a=0ZPJD1emfUkvhqVd-Y8A:9 cc=ntf awl=host:12099
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUxMTE1MDAzMSBTYWx0ZWRfX8Tn8iuQe7s0W
 ReGNkJT7G9TUpbdTZmd2JdGjxdfBARrA25lu4TSvuVQoAlViT1k5sKkaBN3JdJ6xcqACWq7TcDy
 ExO+Ch4r/X59AU91LJMUmPNBCeu/0mwSxabhhUcVXXaHAF0BEwdA8onsgB6/Tmc/X7QkriX1xWH
 FpF3Per0Ekj3dWvb83WybUDHNIAjC5TIQBKMDMlHFCshFSyIXkOh9zRa5qcVT8UZB37Sre51kQb
 1wRPPa3j7MTMo3mbCA0eqQ5KDQ4QO1Nwi8VU/aUukOLve0DisjsTOCOKeOeOetnvZ/iwBBDEh0b
 b6qdzIdWApxk8QMy/TxHDcA8DycYOlWnCvPUK380zLCb+0INKgAlTp7LGXuDTd0v6TU6dVObzHe
 g+OM4l1OxgyJVF3HVrUkHP3mLN1yKtwSSD5Zgh1pp8shTK5/xr0=
X-Proofpoint-ORIG-GUID: TgpKEAvUDLLdOF6w6cfmZl8I4AabOpCs
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Alec Brown via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Alec Brown <alec.r.brown@oracle.com>, daniel.kiper@oracle.com,
 lidong.chen@oracle.com, ross.philipson@oracle.com, phcoder@gmail.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gdGhlIGZ1bmN0aW9uIGZyZWVfc3ViY2h1bmsoKSwgYWZ0ZXIgY2hlY2tpbmcgdGhhdCBzdWJj
aHUtPnBvc3QgaXNuJ3QgTlVMTCwKZ3J1Yl9tZW1zZXQoKSBpcyBjYWxsZWQgb24gc3ViY2h1LT5w
cmUtPmZyZWVieXRlcyBidXQgaXQgc2hvdWxkIGJlIGNhbGxlZCBvbgpzdWJjaHUtPnBvc3QtPmZy
ZWVieXRlcy4gSWYgc3ViY2h1LT5wcmUgaXMgTlVMTCBidXQgc3ViY2h1LT5wb3N0IGlzbid0IE5V
TEwsCnRoZW4gdGhpcyBjb3VsZCBsZWFkIHRvIGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlLgoK
Rml4ZXM6IENJRCA0NzM4ODIKClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBo
Y29kZXJAZ21haWwuY29tPgpTaWduZWQtb2ZmLWJ5OiBBbGVjIEJyb3duIDxhbGVjLnIuYnJvd25A
b3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL3JlbG9jYXRvci5jIHwgNiArKystLS0KIDEg
ZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2xpYi9yZWxvY2F0b3IuYyBiL2dydWItY29yZS9saWIvcmVsb2NhdG9yLmMK
aW5kZXggMWUxZTA5NzA0Li4zN2RhMGM2ZGIgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9saWIvcmVs
b2NhdG9yLmMKKysrIGIvZ3J1Yi1jb3JlL2xpYi9yZWxvY2F0b3IuYwpAQCAtMzk4LDkgKzM5OCw5
IEBAIGZyZWVfc3ViY2h1bmsgKGNvbnN0IHN0cnVjdCBncnViX3JlbG9jYXRvcl9zdWJjaHVuayAq
c3ViY2h1KQogCWlmIChzdWJjaHUtPnBvc3QpCiAJICB7CiAJICAgIGludCBvZmYgPSBzdWJjaHUt
PnN0YXJ0ICsgc3ViY2h1LT5zaXplIC0gZmVuZDsKLQkgICAgZ3J1Yl9tZW1zZXQgKHN1YmNodS0+
cHJlLT5mcmVlYnl0ZXMsCi0JCQkgMHhmZiwgc2l6ZW9mIChzdWJjaHUtPnByZS0+ZnJlZWJ5dGVz
KSAtIG9mZiAvIDgpOwotCSAgICBzdWJjaHUtPnByZS0+ZnJlZWJ5dGVzW29mZiAvIDhdIHw9ICgo
MSA8PCAoOCAtIChvZmYgJSA4KSkpIC0gMSk7CisJICAgIGdydWJfbWVtc2V0IChzdWJjaHUtPnBv
c3QtPmZyZWVieXRlcywKKwkJCSAweGZmLCBzaXplb2YgKHN1YmNodS0+cG9zdC0+ZnJlZWJ5dGVz
KSAtIG9mZiAvIDggLSAxKTsKKwkgICAgc3ViY2h1LT5wb3N0LT5mcmVlYnl0ZXNbc2l6ZW9mIChz
dWJjaHUtPnBvc3QtPmZyZWVieXRlcykgLSBvZmYgLyA4IC0gMV0gfD0gKCgxIDw8ICg4IC0gKG9m
ZiAlIDgpKSkgLSAxKTsKIAkgICAgY2hlY2tfbGVmdG92ZXIgKHN1YmNodS0+cG9zdCk7CiAJICB9
CiAjZW5kaWYKLS0gCjIuMjcuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
