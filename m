Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oQs28-0008HR-CR
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2022 11:11:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38094)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1oQs26-0008G5-ET
 for grub-devel@gnu.org; Wed, 24 Aug 2022 11:11:06 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32]:17744)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.philipson@oracle.com>)
 id 1oQs1z-0003c6-Ih
 for grub-devel@gnu.org; Wed, 24 Aug 2022 11:11:06 -0400
Received: from pps.filterd (m0246617.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.5/8.17.1.5) with ESMTP id 27OF9UpF019278
 for <grub-devel@gnu.org>; Wed, 24 Aug 2022 15:10:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id; s=corp-2022-7-12;
 bh=jUgtggoOGkoGxUV+5SExTDwl5Cq3WIP39aVOV6/YYSU=;
 b=yhkMqNZXepPHoSsqqKRqjzSZ+PU6gGbaTDHGB4VOWZflPgM2MdexL7quXEBnfPXgYMa0
 RX8DiVXOBwa0z9v33cqTo47l3vNE9mMHUbVurM/I7lyE7/GvIIYjC3dT61nyP2oHwdVi
 4hz7S4WTQysoE9HC3f3sZ915n2TielmnisUuHWpNCUM7FAGFIj/Hd14TggsW/0hWfg5O
 mGO4vTEw2ZVEUoGwSc6Zbk+JnJJXUsJMfF8ab7QvQEXKmQAP9y21yJXYmLQ9FqEgSfJE
 5o/4YN0GtTzQpNveXy836p1N6893geC8hbr7JctxyCvbaRYy6Yh3meifUz4ZCB2xBIxK CA== 
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.appoci.oracle.com [147.154.18.20])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3j4w23uuu4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 24 Aug 2022 15:10:46 +0000
Received: from pps.filterd
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 27OEp4Hp009045
 for <grub-devel@gnu.org>; Wed, 24 Aug 2022 15:10:45 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3j5n6n3x7r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO)
 for <grub-devel@gnu.org>; Wed, 24 Aug 2022 15:10:45 +0000
Received: from iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 27OFAiJc012446
 for <grub-devel@gnu.org>; Wed, 24 Aug 2022 15:10:44 GMT
Received: from bur-virt-x6-2-100.us.oracle.com
 (bur-virt-x6-2-100.us.oracle.com [10.153.92.40])
 by iadpaimrmta02.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3j5n6n3x79-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO);
 Wed, 24 Aug 2022 15:10:44 +0000
From: Ross Philipson <ross.philipson@oracle.com>
To: grub-devel@gnu.org
Cc: ross.philipson@oracle.com, daniel.kiper@oracle.com,
 darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: [PATCH] Initialize BSD relocator state variables
Date: Wed, 24 Aug 2022 10:47:02 -0400
Message-Id: <1661352422-30504-1-git-send-email-ross.philipson@oracle.com>
X-Mailer: git-send-email 1.8.3.1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.895,Hydra:6.0.517,FMLib:17.11.122.1
 definitions=2022-08-24_08,2022-08-22_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 phishscore=0 spamscore=0
 bulkscore=0 adultscore=0 mlxscore=0 malwarescore=0 mlxlogscore=999
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2207270000
 definitions=main-2208240058
X-Proofpoint-ORIG-GUID: vHgRv4SvbHPa7yLmgRjDe-L3HftY_cuD
X-Proofpoint-GUID: vHgRv4SvbHPa7yLmgRjDe-L3HftY_cuD
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=ross.philipson@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 24 Aug 2022 15:11:06 -0000

Numerous register fields in the relocator state are simply not
used depending on the relocator. This causes Coverity to flag
these fields but there is no real bug here. Simply initializing
the variable to {0} solves the issue. Fixed in the else case too
for consistency.

Fixes: CID 396932

Signed-off-by: Ross Philipson <ross.philipson@oracle.com>
---
 grub-core/loader/i386/bsd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/loader/i386/bsd.c b/grub-core/loader/i386/bsd.c
index 5838fc8f4..1f9128f6f 100644
--- a/grub-core/loader/i386/bsd.c
+++ b/grub-core/loader/i386/bsd.c
@@ -728,7 +728,7 @@ grub_freebsd_boot (void)
 
   if (is_64bit)
     {
-      struct grub_relocator64_state state;
+      struct grub_relocator64_state state = {0};
       grub_uint8_t *pagetable;
       grub_uint32_t *stack;
       grub_addr_t stack_target;
@@ -767,7 +767,7 @@ grub_freebsd_boot (void)
     }
   else
     {
-      struct grub_relocator32_state state;
+      struct grub_relocator32_state state = {0};
       grub_uint32_t *stack;
       grub_addr_t stack_target;
 
-- 
2.37.1


