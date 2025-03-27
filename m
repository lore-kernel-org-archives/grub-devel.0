Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A6089C3600C
	for <grub-devel@archiver.kernel.org>; Thu, 27 Mar 2025 17:57:20 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txrTN-0008AN-Be; Thu, 27 Mar 2025 13:56:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrTB-00088C-Vi
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:46 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1txrT8-0008CT-3P
 for grub-devel@gnu.org; Thu, 27 Mar 2025 13:56:45 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.18.1.2/8.18.1.2) with ESMTP id 52RFfrkf025720
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
 :content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=corp-2023-11-20; bh=pjPxrB5bSnSu6Jz0W1G5PVdvrbx+k
 02mBGxMf8lZt40=; b=ZccLOuuaJWDE+rgmQ1+MVxI8B7A1As18BTMBEIzOauOyk
 nOoGf8gWkNU36Drtt1RrjXoYuckJoQjm8NWLEfKUt6WSKPcllAChBSZG3O7PSC8S
 4hK8TMwqjUAxrlMWgI5fSqQhsbR7jIqzRBDF0282kucqaqi/EPxQWfoIpVGtDTW6
 U1ko0l74Khm4RINNqKZMR6OKYdI+aJDFE4d9HB4N0cx9u2qKv8Qo9YQIQTZKdBbh
 gQd52MxN/KwAcOm24FrIQW2GGhS20C6JLRPXIbeWJKDwhATj7DS76fgFzlmpKSjc
 oYEY1SzMNaT2QxJ1teTh/BUPGM8+H/IR3tSfUmgog==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 45hnrsnche-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:37 +0000 (GMT)
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.2/8.18.1.2)
 with ESMTP id 52RGPVCr015911
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:36 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 45jj957jat-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:36 +0000
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 52RHuamM013879
 for <grub-devel@gnu.org>; Thu, 27 Mar 2025 17:56:36 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 45jj957jaf-1; Thu, 27 Mar 2025 17:56:36 +0000
To: grub-devel@gnu.org, daniel.kiper@oracle.com, ross.philipson@oracle.com
Subject: [PATCH 0/5] Fix memory leaks 
Date: Thu, 27 Mar 2025 17:56:30 +0000
Message-Id: <20250327175635.925615-1-lidong.chen@oracle.com>
X-Mailer: git-send-email 2.39.3
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1095,Hydra:6.0.680,FMLib:17.12.68.34
 definitions=2025-03-27_03,2025-03-26_02,2024-11-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 spamscore=0 adultscore=0
 mlxlogscore=763 mlxscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2502280000
 definitions=main-2503270122
X-Proofpoint-GUID: _Gu2pgCGBt7LSV58FHdysNuUUJuK7msc
X-Proofpoint-ORIG-GUID: _Gu2pgCGBt7LSV58FHdysNuUUJuK7msc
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

VGhlc2UgcGF0Y2hlcyBhZGRyZXNzIG1lbW9yeSBsZWFrcyBpZGVudGlmaWVkIGJ5IENvdmVyaXR5
LgoKTGlkb25nIENoZW4gKDUpOgogIGRpc2svbGRtOiBGaXggbWVtb3J5IGxlYWtzCiAgbGliL3Jl
bG9hY2F0b3I6IEZpeCBtZW1vcnkgbGVha3MKICBsb2FkZXIvaTM4Ni9saW51eDogRml4IHJlc291
cmNlIGxlYWsKICBmcy9idHJmczogRml4IG1lbW9yeSBsZWFrcwogIGxvYWRlci94bnU6IEZpeCBt
ZW1vcnkgbGVhawoKIGdydWItY29yZS9kaXNrL2xkbS5jICAgICAgICAgIHwgMTgwICsrKysrKysr
KysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0KIGdydWItY29yZS9mcy9idHJmcy5jICAgICAgICAg
IHwgICA2ICstCiBncnViLWNvcmUvbGliL3JlbG9jYXRvci5jICAgICB8ICAgNiArLQogZ3J1Yi1j
b3JlL2xvYWRlci9pMzg2L2xpbnV4LmMgfCAgIDUgKy0KIGdydWItY29yZS9sb2FkZXIveG51LmMg
ICAgICAgIHwgICAxICsKIDUgZmlsZXMgY2hhbmdlZCwgOTUgaW5zZXJ0aW9ucygrKSwgMTAzIGRl
bGV0aW9ucygtKQoKLS0gCjIuMzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9y
ZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
