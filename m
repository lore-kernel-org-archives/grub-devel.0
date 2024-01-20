Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D6363C4725D
	for <grub-devel@archiver.kernel.org>; Sat, 20 Jan 2024 02:53:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rR1Tl-0004ON-OM; Fri, 19 Jan 2024 21:53:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rR1Tk-0004Nr-2H
 for grub-devel@gnu.org; Fri, 19 Jan 2024 21:53:04 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rR1Ti-00064n-Hl
 for grub-devel@gnu.org; Fri, 19 Jan 2024 21:53:03 -0500
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40K1XTYm029214
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : mime-version : content-transfer-encoding;
 s=corp-2023-11-20; bh=rooLsshNlWNGHey5j0w58QbP0FxW6m/CisKpgPiSqrw=;
 b=cK8HcFR8a+dIjofYTUSw/k2nEnVU9HyTcPxNZD1VW5+BX8s9ytXlygbXROLJOK38CvYS
 t/sbMbrhEBVmo3p86dGxoFAcZdjDt0MWcP4bAOSuUtkY7W/ycuqFqa8vYhQRoTqyEUfW
 cCkM8onl33zxiZv5n0o1PixueW8eSj5yJHO7LXSTrNQ0T/sfRatuW5REavtvKcAKrZEg
 2RL8DNFkmgL1cHRAJFmuL1fe1I+EKvVHNy5tLtwAy1KQbCzo+2L3Epx2ht9CdZ5fmBxN
 AK7w58EYIwdjctZQwSPoq/yi91lyuEbw7P8ITNryRKS+UkXhSulyHg9KHmX+ZUrJh+WE PA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3vr4keg25x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:59 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 40K1Xnau001145
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:58 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3vr4m9jr39-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:58 +0000
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 40K2qvMZ013557
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:57 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 3vr4m9jr2u-1; Sat, 20 Jan 2024 02:52:57 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 0/3] Clean up unused values
Date: Sat, 20 Jan 2024 02:52:48 +0000
Message-Id: <20240120025251.967183-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-19_12,2024-01-19_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 mlxlogscore=645 adultscore=0 bulkscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2401200021
X-Proofpoint-GUID: F2otJOO2YQNul7mfT-6rYSqTk1uFmdbA
X-Proofpoint-ORIG-GUID: F2otJOO2YQNul7mfT-6rYSqTk1uFmdbA
Received-SPF: pass client-ip=205.220.177.32;
 envelope-from=alec.r.brown@oracle.com; helo=mx0b-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

Q292ZXJpdHkgbGlzdGVkIHRocmVlIHVudXNlZCB2YWx1ZSBidWdzIGluIHRoZSBHUlVCLiBUaGVz
ZSBwYXRjaGVzIGhlbHAgY2xlYW4KdXAgYW5kIHJlbW92ZSB0aGVzZSB1bmVjY2Vzc2FyeSBiaXRz
IG9mIGNvZGUuCgpUaGUgQ292ZXJpdHkgYnVncyBiZWluZyBhZGRyZXNzZWQgYXJlOgpDSUQgNDI4
ODc1CkNJRCA0Mjg4NzYKQ0lEIDQyODg3NwoKQWxlYyBCcm93biAoMyk6CiAgICAgIGZzL2pmcy5j
OiBDbGVhbiB1cCByZWR1bmRhbnQgY29kZQogICAgICBvc2RlcC91bml4L2dldHJvb3QuYzogQ2xl
YW4gdXAgcmVkdW5kYW50IGNvZGUKICAgICAgbG9hZGVyL2kzODYvbXVsdGlib290X21iaS5jOiBD
bGVhbiB1cCByZWR1bmRhbnQgY29kZQoKIGdydWItY29yZS9mcy9qZnMuYyAgICAgICAgICAgICAg
ICAgICAgfCAxIC0KIGdydWItY29yZS9sb2FkZXIvaTM4Ni9tdWx0aWJvb3RfbWJpLmMgfCAyICst
CiBncnViLWNvcmUvb3NkZXAvdW5peC9nZXRyb290LmMgICAgICAgIHwgMSAtCiAzIGZpbGVzIGNo
YW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAzIGRlbGV0aW9ucygtKQoKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
