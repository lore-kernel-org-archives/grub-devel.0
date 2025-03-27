Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DD2D8C3600C
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 17:57:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txrTV-0008BO-20; Thu, 27 Mar 2025 13:57:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrTC-00088F-2u
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:46 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrT8-0008Cp-Qw
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:45 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52RFfrWs025730
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=corp-2023-11-20; bh=w9jCn
 W3dZiPBLRqt8mKsWcZ7AmrmVu9x74pxyk0MvIY=; b=cduNqkYSCqK/DAO8FI2vA
 iNxPAyLHlYGx4wVwehN1ST/2tEFUQGidAfY3pSvT6aQ/YU7tftJ+/YYDtk5Pkazt
 C9HnWkM5UNeJQt/0HOlnhcDLdfJVhqQ+bCVkedg3W1J6p93lMmYs/Yrkjnd2tTb6
 iiJnfeBlZNvSyManLzi6w9tJ9TdG4gag+yrLFBzL8TOxVIvE/Nr8Go85AArWrkex
 xMEizkr+fKmximkZTsLc4g6H1BOc56R00A3ZDkrBPeyIv8Stf6byedsh9KKYjSWb
 dVK55PENGnYMGgO3vQ1qEw5XFJD/YMI4vewfxVaQ80qXSbyVYWrLeUokn3yFdFtX
 A==
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.appoci.oracle.com [147.154.114.232])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hnrsnchg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:39 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52RHIqNY029885
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:39 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 45jjc44jbn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:39 +0000
Received: from phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 52RHtR0l008548
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:38 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta02.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 45jjc44jb6-1; Thu, 27 Mar 2025 17:56:38 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com, ross.philipson@oracle.com
Subject: [PATCH 3/5] loader/i386/linux: Fix resource leak
Date: Thu, 27 Mar 2025 17:56:33 +0000
Message-Id: <20250327175635.925615-4-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20250327175635.925615-1-lidong.chen@oracle.com>
References: <20250327175635.925615-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-27_03,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 bulkscore=0
 suspectscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503270122
X-Proofpoint-GUID: Oe_l1CWQEEd3UnwLVi9lom5nfOIgRpXS
X-Proofpoint-ORIG-GUID: Oe_l1CWQEEd3UnwLVi9lom5nfOIgRpXS
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gZ3J1Yl9jbWRfaW5pdHJkKCksIGluaXRyZF9jdHggaXMgYWxsb2NhdGVkIGJlZm9yZSBjYWxs
aW5nCmdydWJfcmVsb2NhdG9yX2FsbG9jX2NodW5rX2FsaWduKCkuIFdoZW4gdGhhdCBmdW5jdGlv
biBmYWlscywKaW5pdHJkX2N0eCBzaG91bGQgYmUgZnJlZWQgYmVmb3JlIGV4aXRpbmcgZ3J1Yl9j
bWRfaW5pdHJkKCkuCgpGaXhlczogQ0lEIDQ3Mzg1MgoKU2lnbmVkLW9mZi1ieTogTGlkb25nIENo
ZW4gPGxpZG9uZy5jaGVuQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xp
bnV4LmMgfCA1ICsrKystCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0
aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMgYi9ncnVi
LWNvcmUvbG9hZGVyL2kzODYvbGludXguYwppbmRleCBiN2MxZTA1N2UuLmZkMGIwMmE4ZSAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xv
YWRlci9pMzg2L2xpbnV4LmMKQEAgLTExMjgsNyArMTEyOCwxMCBAQCBncnViX2NtZF9pbml0cmQg
KGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAJCQkJCSAgICBH
UlVCX1JFTE9DQVRPUl9QUkVGRVJFTkNFX0hJR0gsCiAJCQkJCSAgICAxKTsKICAgICBpZiAoZXJy
KQotICAgICAgcmV0dXJuIGVycjsKKyAgICAgIHsKKwlncnViX2Vycm5vID0gZXJyOworCWdvdG8g
ZmFpbDsKKyAgICAgIH0KICAgICBpbml0cmRfbWVtID0gZ2V0X3ZpcnR1YWxfY3VycmVudF9hZGRy
ZXNzIChjaCk7CiAgICAgaW5pdHJkX21lbV90YXJnZXQgPSBnZXRfcGh5c2ljYWxfdGFyZ2V0X2Fk
ZHJlc3MgKGNoKTsKICAgfQotLSAKMi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
