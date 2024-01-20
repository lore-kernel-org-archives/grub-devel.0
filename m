Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E502DC47DAF
	for <grub-devel@archiver.kernel.org>; Sat, 20 Jan 2024 02:53:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rR1Tm-0004OU-NI; Fri, 19 Jan 2024 21:53:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rR1Tl-0004O8-7H
 for grub-devel@gnu.org; Fri, 19 Jan 2024 21:53:05 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rR1Ti-000659-Pe
 for grub-devel@gnu.org; Fri, 19 Jan 2024 21:53:04 -0500
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40JN7Hwh028377
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:53:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=corp-2023-11-20;
 bh=h+yG3Ec0ii5C2CH4WZKJTp9BXyrZ3emRlI6vFr9eeik=;
 b=XeBezMIFWdN5fuUq/CgQQTIzaSMLHGGSZUQouBJ3A6EWb7SBS0Su2AKbbHv4ZNU8hVhX
 Uelj958c4ZFNI0xnASqNBGmJHZTMmxa1qstGynnXCK6+XVar2iZqK1Y0/ZmF3tlECtHg
 bVIXzRcPOdlMrlYZOdzs6SSoBjTqONWuXxKN+Kj3Fn545PqjX9l8nxgeglVTOoSrTduZ
 K2k9Q6VTkhZniFaQiyiPMaP65uGvVD1chO6K5FrKx9v2kmWGiwfWz4uL308L4/M1zgy1
 AJ/ZnewQm3evDM7boK1SSMsMWK+WRwOKgVGCNtYBTuM7f+bf4O44hGYCNk9cHkftNq0+ XQ== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3vkm2hys4v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:53:00 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 40K1XVZ7023266
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:59 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3vr4m3auwu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:59 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 40K2hj9b019191
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:59 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 3vr4m3auw8-1; Sat, 20 Jan 2024 02:52:59 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 2/3] osdep/unix/getroot.c: Clean up redundant code
Date: Sat, 20 Jan 2024 02:52:50 +0000
Message-Id: <20240120025251.967183-3-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20240120025251.967183-1-alec.r.brown@oracle.com>
References: <20240120025251.967183-1-alec.r.brown@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-19_12,2024-01-19_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxscore=0 adultscore=0
 mlxlogscore=793 bulkscore=0 suspectscore=0 malwarescore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2401200021
X-Proofpoint-GUID: hvuWZQ6_QusXv90-eiTYtImrogCD-7i7
X-Proofpoint-ORIG-GUID: hvuWZQ6_QusXv90-eiTYtImrogCD-7i7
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

SW4gZ3J1Yi1jb3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jLCBjb3Zlcml0eSBzcG90dGVkIHJlZHVu
ZGFudCBjb2RlIHdoZXJlIHRoZQpkb3VibGUgcG9pbnRlciBvc19kZXYgd2FzIGJlaW5nIHNldCB0
byAwIGFuZCB0aGVuIGJlaW5nIG92ZXJ3cml0dGVuIGxhdGVyCndpdGhvdXQgYmVpbmcgdXNlZC4g
U2luY2UgdGhpcyBpcyB1bm5lY2Vzc2FyeSwgd2UgY2FuIHJlbW92ZSB0aGUgY29kZSB0aGF0IHNl
dHMKb3NfZGV2IHRvIDAuCgpGaXhlczogQ0lEIDQyODg3NQoKU2lnbmVkLW9mZi1ieTogQWxlYyBC
cm93biA8YWxlYy5yLmJyb3duQG9yYWNsZS5jb20+Ci0tLQogZ3J1Yi1jb3JlL29zZGVwL3VuaXgv
Z2V0cm9vdC5jIHwgMSAtCiAxIGZpbGUgY2hhbmdlZCwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9vc2RlcC91bml4L2dldHJvb3QuYyBiL2dydWItY29yZS9vc2RlcC91bml4
L2dldHJvb3QuYwppbmRleCBjZGU4MjFlYjkuLjEyYjExMTYzNCAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL29zZGVwL3VuaXgvZ2V0cm9vdC5jCisrKyBiL2dydWItY29yZS9vc2RlcC91bml4L2dldHJv
b3QuYwpAQCAtNTQwLDcgKzU0MCw2IEBAIGdydWJfZ3Vlc3Nfcm9vdF9kZXZpY2VzIChjb25zdCBj
aGFyICpkaXJfaW4pCiAgICAgICBmb3IgKGN1ciA9IG9zX2RldjsgKmN1cjsgY3VyKyspCiAJZnJl
ZSAoKmN1cik7CiAgICAgICBmcmVlIChvc19kZXYpOwotICAgICAgb3NfZGV2ID0gMDsKICAgICB9
CiAKICAgaWYgKHN0YXQgKGRpciwgJnN0KSA8IDApCi0tIAoyLjI3LjAKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
