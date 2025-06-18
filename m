Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5815FC7115A
	for <grub-devel@archiver.kernel.org>; Wed, 18 Jun 2025 19:25:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uRyOm-0004gg-Ku; Wed, 18 Jun 2025 15:24:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uRyOh-0004ep-G0
 for grub-devel@gnu.org; Wed, 18 Jun 2025 15:24:35 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1uRyOe-0006ih-54
 for grub-devel@gnu.org; Wed, 18 Jun 2025 15:24:34 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 55IHfbr2006052
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:24:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2025-04-25; bh=sQwmVhsB83PTlkHg2VBdRDaRyxPNS
 1xKcG/FIs9a3jQ=; b=jF0eb6uJMI2gimTXalQf8lCTYjQ0yHQvfZFVECa+1rQPq
 vkIHq2Jk2/5QH0MR65X1L+4kx20Y7+gk/Ne6ahwxLSJvNnN2Kz5HMno0Kf83QIew
 KdfncR1OmtjD2JEtrMW7q4gxTY/wb2FwPFROmiRknekbg9CmAaCG6ffEXcZQseKb
 RycNNrg/AuWzv39FX33learm//rMGicA18wBYggz+jZgqsPGmJM1vkwVFHoylZ6h
 T6+BmE6zD8qj/3j13+gVK0Aa9Z7myJh1+05gtojoqZbYEtCNf88wCuidLSvRcr8z
 AlRAS/Nb/KZRoM+Xi7me0puF8pvx8SkR3Q2UuMsgg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 47900f0ka5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:24:28 +0000 (GMT)
Received: from pps.filterd
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 55IJLiJo031700
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:24:27 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 478yhath0f-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:24:27 +0000
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 55IJNMLF026872
 for <grub-devel@gnu.org>; Wed, 18 Jun 2025 19:24:27 GMT
Received: from lidochen-ol9.osdevelopmeniad.oraclevcn.com
 (lidochen-ol9.testiad.osdevelopmeniad.oraclevcn.com [100.100.238.46])
 by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 478yhatgyx-1; Wed, 18 Jun 2025 19:24:27 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com
Subject: [PATCH] normal/charset: Fix underflow and overflow in loop init
Date: Wed, 18 Jun 2025 19:24:23 +0000
Message-ID: <20250618192423.735494-1-lidong.chen@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1099,Hydra:6.0.736,FMLib:17.12.80.40
 definitions=2025-06-18_05,2025-06-18_03,2025-03-28_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 suspectscore=0 adultscore=0
 mlxlogscore=999 spamscore=0 mlxscore=0 phishscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2505160000
 definitions=main-2506180166
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjUwNjE4MDE2NiBTYWx0ZWRfX1YLcd/23ukZ2
 YTmf7UfhqA6T1RPh7V1jpFv6Rshxo/lVhhCNx6H9asUc8jOXI8c/6smBGq7/DggmgKTxHN3r/DO
 5Zpxqa9ggqdmTnx8ru8G7MY/5YX7hH2KtiT3YqyLHEnU98cSBq6EXzn9aDQbrOoh+OrxO5/SkM7
 Tzhz4gWz63mcxHOQt6sdqxEzUN8IyHqKqT/2X2RFWwG/V1cqHBruSiaGlzkCkru+PDXSFs2LA/n
 kx2llnzWd7u+8JOJCiO94FGty2BmpgxcfZOotFJwRi8cSVi/IHZO143hrk2IOy6ibfUQQlcFSIK
 ce9LdpIKCwVjmg2dxg8V6ip+QMSfxf+xsk+aD2a6NoTPQTdkJIqLq4KpeS713nFyOUpTbruxcyY
 Pzx4rZX7FrDVppn5CVZrYnqY4R97Q9jg6nb842daasAKgdD5jjnymF2Gcj9KuHLw+8KavsSz
X-Proofpoint-ORIG-GUID: nz6_Hh2tn9La11zH-6AD_5jzc81AoLTP
X-Authority-Analysis: v=2.4 cv=X/5SKHTe c=1 sm=1 tr=0 ts=6853126c cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=6IFa9wvqVegA:10 a=yPCof4ZbAAAA:8 a=U-lKxmPF4Gx5k1IHcAkA:9
X-Proofpoint-GUID: nz6_Hh2tn9La11zH-6AD_5jzc81AoLTP
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
From: Lidong Chen via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Lidong Chen <lidong.chen@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SW4gYmlkaV9saW5lX3dyYXAoKSwgImtrIC0gMSIgaW4gdGhlIGZvciBsb29wIGluaXQsICJpID0g
a2sgLSAxIiwKdW5kZXJmbG93cyB3aGVuICdraycgKHVuc2lnbmVkIGludCkgaXMgMC4gQXNzaWdu
aW5nIHRoZSByZXN1bHQgb2YKJ2trIC0gMScgdG8gc2lnbmVkIGludCAnaScgbWF5IGNhdXNlIG92
ZXJmbG93LiBUbyBhZGRyZXNzIGJvdGgKaXNzdWVzLCBjYXN0ICdraycgdG8gYSBzaWduZWQgdHlw
ZSBiZWZvcmUgc3VidHJhY3Rpb24gdG8gZW5zdXJlCnNhZmUgYXJpdGhtZXRpYyBhbmQgYXNzaWdu
bWVudC4KCkZpeGVkOiBDSUQgNDczODc0CgpTaWduZWQtb2ZmLWJ5OiBMaWRvbmcgQ2hlbiA8bGlk
b25nLmNoZW5Ab3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvbm9ybWFsL2NoYXJzZXQuYyB8IDIg
Ky0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAt
LWdpdCBhL2dydWItY29yZS9ub3JtYWwvY2hhcnNldC5jIGIvZ3J1Yi1jb3JlL25vcm1hbC9jaGFy
c2V0LmMKaW5kZXggNGY2NjQ3MTE2Li5hMzIxYzg0MzggMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9u
b3JtYWwvY2hhcnNldC5jCisrKyBiL2dydWItY29yZS9ub3JtYWwvY2hhcnNldC5jCkBAIC03Mzgs
NyArNzM4LDcgQEAgYmlkaV9saW5lX3dyYXAgKHN0cnVjdCBncnViX3VuaWNvZGVfZ2x5cGggKnZp
c3VhbF9vdXQsCiAJICB7CiAJICAgIGludCByaWdodF9qb2luID0gMDsKIAkgICAgc2lnbmVkIGk7
Ci0JICAgIGZvciAoaSA9IGtrIC0gMTsgaSA+PSAwICYmICh1bnNpZ25lZCkgaSArIDEgPiBsaW5l
X3N0YXJ0OworCSAgICBmb3IgKGkgPSAoc2lnbmVkKSBrayAtIDE7IGkgPj0gMCAmJiAodW5zaWdu
ZWQpIGkgKyAxID4gbGluZV9zdGFydDsKIAkJIGktLSkKIAkgICAgICB7CiAJCWVudW0gZ3J1Yl9q
b2luX3R5cGUgam9pbl90eXBlID0gZ2V0X2pvaW5fdHlwZSAodmlzdWFsW2ldLmJhc2UpOwotLSAK
Mi4zNC4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18K
R3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMu
Z251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
