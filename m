Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A008CC4167D
	for <grub-devel@archiver.kernel.org>; Wed, 13 Dec 2023 22:26:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rDXfd-0004Uc-LQ; Wed, 13 Dec 2023 17:25:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rDXfc-0004UT-Mm
 for grub-devel@gnu.org; Wed, 13 Dec 2023 17:25:36 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rDXfa-00043K-AZ
 for grub-devel@gnu.org; Wed, 13 Dec 2023 17:25:36 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3BDKNkBO018553
 for <grub-devel@gnu.org>; Wed, 13 Dec 2023 22:25:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : mime-version : content-transfer-encoding;
 s=corp-2023-11-20; bh=y/UD78gY47PImnJa5RI7+aQjhct1XsUtCinIDKEFIRg=;
 b=NHLZK6GZBfoNTXvbtHL8Lk3I+KRW7E4zfEMEQXDjQIiC9nMcogPQMb3Ey5TImwk9TZTs
 8xrXEV5uBG34ymgf0M78zCeqThy95lmIq8OV5hYMTVwRKOzQIZvmBGFyTDAPWkrrdU4K
 vu8950ryaJ0nFpfIW4dO0Ouwtfqfy4PkiTfAHjFUezxJbCuOqvpdMy6MQoIplTnlHKXX
 vTMvVm3+a4KlC173Tf7mvd81m16K71zsKiKJDIu0ZWEzRkZqDml6MrvyLgAygFgs+qXs
 X5UNtUVH2b8UQs0mWKgj4P111Qr/wxanO+bJTr5wNUw5iWqfXD1fRBX6MBmH4NDGGzQH zw== 
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3uwfrrqtx2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 13 Dec 2023 22:25:14 +0000
Received: from pps.filterd
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 3BDLaJRL012969
 for <grub-devel@gnu.org>; Wed, 13 Dec 2023 22:25:13 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3uvepfau6n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 13 Dec 2023 22:25:13 +0000
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 3BDMPDQI036437
 for <grub-devel@gnu.org>; Wed, 13 Dec 2023 22:25:13 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 3uvepfau67-1; Wed, 13 Dec 2023 22:25:13 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH] gfxmenu/gui_image.c: Fix double free of bitmap
Date: Wed, 13 Dec 2023 22:25:13 +0000
Message-Id: <20231213222513.2197285-1-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2023-12-13_14,2023-12-13_01,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxscore=0 suspectscore=0
 phishscore=0 adultscore=0 mlxlogscore=486 bulkscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2312130158
X-Proofpoint-GUID: 9U6xhkniprSirxzYKpqsWRZi8o3KW8_f
X-Proofpoint-ORIG-GUID: 9U6xhkniprSirxzYKpqsWRZi8o3KW8_f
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

SW4gZ3J1Yi1jb3JlL2dmeG1lbnUvZ3VpX2ltYWdlLmMsIGNvdmVyaXR5IGRldGVjdGVkIGEgZG91
YmxlIGZyZWUgaW4gdGhlCmZ1bmN0aW9uIGxvYWRfaW1hZ2UoKS4gVGhlIGZ1bmN0aW9uIGNoZWNr
cyBpZiBzZWxmLT5iaXRtYXAgYW5kIHNlbGYtPnJhd19iaXRtYXAKYXJlbid0IE5VTEwgYW5kIHRo
ZW4gZnJlZXMgdGhlbS4gSW4gdGhlIGNhc2Ugc2VsZi0+Yml0bWFwIGFuZCBzZWxmLT5yYXdfYml0
bWFwCmFyZSB0aGUgc2FtZSwgb25seSBzZWxmLT5yYXdfYml0bWFwIGlzIGZyZWVkIHdoaWNoIHdv
dWxkIGFsc28gZnJlZSB0aGUgbWVtb3J5CnVzZWQgYnkgc2VsZi0+Yml0bWFwLiBIb3dldmVyLCBp
biB0aGlzIGNhc2Ugc2VsZi0+Yml0bWFwIGlzbid0IGJlaW5nIHNldCB0byBOVUxMCndoaWNoIGNv
dWxkIGxlYWQgdG8gYSBkb3VibGUgZnJlZSBsYXRlciBpbiB0aGUgY29kZS4gQWZ0ZXIgc2VsZi0+
cmF3X2JpdG1hcCBpcwpmcmVlZCwgaXQgZ2V0cyBzZXQgdG8gdGhlIHZhcmlhYmxlIGJpdG1hcC4g
SWYgdGhpcyB2YXJpYWJsZSBpcyBOVUxMLCB0aGUgY29kZQpjb3VsZCBoYXZlIGEgcGF0aCB0aGF0
IHdvdWxkIGZyZWUgc2VsZi0+Yml0bWFwIGEgc2Vjb25kIHRpbWUgaW4gdGhlIGZ1bmN0aW9uCnJl
c2NhbGVfaW1hZ2UoKS4KCkZpeGVzOiBDSUQgMjkyNDcyCgpTaWduZWQtb2ZmLWJ5OiBBbGVjIEJy
b3duIDxhbGVjLnIuYnJvd25Ab3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZ2Z4bWVudS9ndWlf
aW1hZ2UuYyB8IDExICsrKysrKystLS0tCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCsp
LCA0IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9nZnhtZW51L2d1aV9pbWFn
ZS5jIGIvZ3J1Yi1jb3JlL2dmeG1lbnUvZ3VpX2ltYWdlLmMKaW5kZXggNmIyZTk3NmYxLi5lNjE5
ZmE0YmEgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9nZnhtZW51L2d1aV9pbWFnZS5jCisrKyBiL2dy
dWItY29yZS9nZnhtZW51L2d1aV9pbWFnZS5jCkBAIC0xOTUsMTMgKzE5NSwxNiBAQCBsb2FkX2lt
YWdlIChncnViX2d1aV9pbWFnZV90IHNlbGYsIGNvbnN0IGNoYXIgKnBhdGgpCiAgICAgcmV0dXJu
IGdydWJfZXJybm87CiAKICAgaWYgKHNlbGYtPmJpdG1hcCAmJiAoc2VsZi0+Yml0bWFwICE9IHNl
bGYtPnJhd19iaXRtYXApKQotICAgIHsKLSAgICAgIGdydWJfdmlkZW9fYml0bWFwX2Rlc3Ryb3kg
KHNlbGYtPmJpdG1hcCk7Ci0gICAgICBzZWxmLT5iaXRtYXAgPSAwOwotICAgIH0KKyAgICBncnVi
X3ZpZGVvX2JpdG1hcF9kZXN0cm95IChzZWxmLT5iaXRtYXApOwogICBpZiAoc2VsZi0+cmF3X2Jp
dG1hcCkKICAgICBncnViX3ZpZGVvX2JpdG1hcF9kZXN0cm95IChzZWxmLT5yYXdfYml0bWFwKTsK
IAorICAvKiAKKyAgICogRWl0aGVyIHNlbGYtPmJpdG1hcCBpcyBiZWluZyBmcmVlZCBvciBpdCBz
aGFyZXMgbWVtb3J5IHdpdGgKKyAgICogc2VsZi0+cmF3X2JpdG1hcCB3aGljaCBpcyBiZWluZyBm
cmVlZC4gVG8gZW5zdXJlIHNlbGYtPmJpdG1hcCBkb2Vzbid0CisgICAqIHBvaW50IHRvIG1lbW9y
eSB0aGF0IGhhcyBiZWVuIGZyZWVkLCB3ZSBjYW4gc2V0IGl0IHRvIE5VTEwuCisgICAqLyAKKyAg
c2VsZi0+Yml0bWFwID0gTlVMTDsKICAgc2VsZi0+cmF3X2JpdG1hcCA9IGJpdG1hcDsKICAgcmV0
dXJuIHJlc2NhbGVfaW1hZ2UgKHNlbGYpOwogfQotLSAKMi4yNy4wCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QK
R3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2dydWItZGV2ZWwK
