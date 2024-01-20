Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F2A73C47DAF
	for <grub-devel@archiver.kernel.org>; Sat, 20 Jan 2024 02:53:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rR1Tn-0004Ox-0j; Fri, 19 Jan 2024 21:53:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rR1Tl-0004OA-BT
 for grub-devel@gnu.org; Fri, 19 Jan 2024 21:53:05 -0500
Received: from mx0b-00069f02.pphosted.com ([205.220.177.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alec.r.brown@oracle.com>)
 id 1rR1Tj-000657-CU
 for grub-devel@gnu.org; Fri, 19 Jan 2024 21:53:05 -0500
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 40K1wgdX017092
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:53:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=corp-2023-11-20;
 bh=ICDkIz60962JnGCfeXO501piaukKP2qUnDJzI7u7KQI=;
 b=hn0zQEDpMtn3PjXYPig7+AVXt86lrpMuX9orjVHoLoAJvpVd/3tsh6V0NJ8o1AG86DRD
 McIc3GIguh0hLCtNsuuMNm7aChovlp8t4KYV6Rs1G5jq79gT9XYtJJxxnURe48C4shrg
 agr5G/Xosg2U9LlCZZ4dcVu6kWLdlfjCMDiccL2cOQNkToLMB/rp9XLMNmkieVqjl+Zo
 50RYj/AV42lN3eL4X2N281hmCz6ajSUTMNjSEJeRqWYbEe9yP4d8HrNrbwSHn2v2VQZF
 VLexLQfTIR9PtWL4V2qYSEvLHvuHQVqe9ar973x/gVwE35kaZzoHCP3+IqA+MHZiU4Cq XA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3vr4y481j1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:53:00 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 40K1XnZW001149
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:53:00 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3vr4m9jr4b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:59 +0000
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 40K2qxHf013605
 for <grub-devel@gnu.org>; Sat, 20 Jan 2024 02:52:59 GMT
Received: from localhost
 (alecbro-ol8.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.16])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 3vr4m9jr46-1; Sat, 20 Jan 2024 02:52:59 +0000
From: Alec Brown <alec.r.brown@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH 3/3] loader/i386/multiboot_mbi.c: Clean up redundant code
Date: Sat, 20 Jan 2024 02:52:51 +0000
Message-Id: <20240120025251.967183-4-alec.r.brown@oracle.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20240120025251.967183-1-alec.r.brown@oracle.com>
References: <20240120025251.967183-1-alec.r.brown@oracle.com>
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.272,Aquarius:18.0.997,Hydra:6.0.619,FMLib:17.11.176.26
 definitions=2024-01-19_12,2024-01-19_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 phishscore=0 suspectscore=0
 mlxlogscore=977 adultscore=0 bulkscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2311290000
 definitions=main-2401200021
X-Proofpoint-ORIG-GUID: MxUoYeGHOI5X6UM01Nr6u9LMqM4EKK1H
X-Proofpoint-GUID: MxUoYeGHOI5X6UM01Nr6u9LMqM4EKK1H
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

SW4gZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L211bHRpYm9vdF9tYmkuYywgY292ZXJpdHkgc3BvdHRl
ZCByZWR1bmRhbnQgY29kZSB3aGVyZQp0aGUgdmFyaWFibGUgZXJyIHdhcyBiZWluZyBzZXQgdG8g
R1JVQl9FUlJfTk9ORSBhbmQgdGhlbiBiZWluZyBvdmVyd3JpdHRlbgpsYXRlciB3aXRob3V0IGJl
aW5nIHVzZWQuIFNpbmNlIHRoaXMgaXMgdW5uZWNlc3NhcnksIHdlIGNhbiByZW1vdmUgdGhlIGNv
ZGUKdGhhdCBzZXRzIGVyciB0byBHUlVCX0VSUl9OT05FLgoKRml4ZXM6IENJRCA0Mjg4NzcKClNp
Z25lZC1vZmYtYnk6IEFsZWMgQnJvd24gPGFsZWMuci5icm93bkBvcmFjbGUuY29tPgotLS0KIGdy
dWItY29yZS9sb2FkZXIvaTM4Ni9tdWx0aWJvb3RfbWJpLmMgfCAyICstCiAxIGZpbGUgY2hhbmdl
ZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUv
bG9hZGVyL2kzODYvbXVsdGlib290X21iaS5jIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L211bHRp
Ym9vdF9tYmkuYwppbmRleCAxMWE2ZTIyNGYuLmZhZTVkNmZiOCAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2xvYWRlci9pMzg2L211bHRpYm9vdF9tYmkuYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2kz
ODYvbXVsdGlib290X21iaS5jCkBAIC04Niw3ICs4Niw3IEBAIGxvYWRfa2VybmVsIChncnViX2Zp
bGVfdCBmaWxlLCBjb25zdCBjaGFyICpmaWxlbmFtZSwKIAlyZXR1cm4gR1JVQl9FUlJfTk9ORTsK
ICAgICAgIH0KICAgICAgIGlmIChlcnIgPT0gR1JVQl9FUlJfVU5LTk9XTl9PUyAmJiAoaGVhZGVy
LT5mbGFncyAmIE1VTFRJQk9PVF9BT1VUX0tMVURHRSkpCi0JZ3J1Yl9lcnJubyA9IGVyciA9IEdS
VUJfRVJSX05PTkU7CisJZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAgICAgfQogICBpZiAo
aGVhZGVyLT5mbGFncyAmIE1VTFRJQk9PVF9BT1VUX0tMVURHRSkKICAgICB7Ci0tIAoyLjI3LjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
