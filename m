Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1puGLE-0004iE-DG
	for mharc-grub-devel@gnu.org; Wed, 03 May 2023 13:32:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1puGL8-0004fZ-Jy
 for grub-devel@gnu.org; Wed, 03 May 2023 13:32:30 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1puGL5-0001X9-Pv
 for grub-devel@gnu.org; Wed, 03 May 2023 13:32:29 -0400
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 343GxNgi001035; Wed, 3 May 2023 17:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=corp-2023-03-30;
 bh=9xtHNFrUDFuDNmMjViw+3oKUtkUdH2hAKnYC/3AIwlM=;
 b=A/zfmdv86nSzyEuvhmS9DbcFQE1sNMaB2YPaLWPMZAJb0ENuv1Kae5t9Ujh4aKCNOf0U
 YbUfP1Td0gKTepgwGJ73MAZs/Nldk8n0yUzfzjk24LgfZSFw9YiybR6/EW9kJK1B+MEr
 zODqFQEvXKCi8iSqyNJDGzx/ntiOa9CmIfxgCUMivMRCJmDWmeD8bGPflg1ACm0iC4uC
 yvGtWZWPFhPbBv8kGraYjgTHHq+giUvrbZn9Y5xX9uXtJcPLLU691KSKTOMJCZ/zewCb
 N7wgrSvvitsEnEkRKyfjbY03s2OjxGy7pcHJ7ZLfsX3yjdf4Ws1CnBIzM88uV55ZzmaD /w== 
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3q8su1qy9g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 03 May 2023 17:32:25 +0000
Received: from pps.filterd
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 343HJHSc027419; Wed, 3 May 2023 17:32:24 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id
 3q8spdq79x-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 03 May 2023 17:32:24 +0000
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com
 (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 343HWNF0024445;
 Wed, 3 May 2023 17:32:23 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id
 3q8spdq79j-1; Wed, 03 May 2023 17:32:23 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, phcoder@gmail.com, lidong.chen@oracle.com
Subject: [PATCH v2 4/4] fs/hfsplus: Mark error strings for translation
Date: Wed,  3 May 2023 17:32:20 +0000
Message-Id: <6b9dbb11c5a85a0e2b4dfeb25196650de7e02b27.1683134077.git.lidong.chen@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1683134077.git.lidong.chen@oracle.com>
References: <cover.1683134077.git.lidong.chen@oracle.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-05-03_12,2023-05-03_01,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 malwarescore=0 adultscore=0
 suspectscore=0 mlxlogscore=999 phishscore=0 mlxscore=0 spamscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2303200000
 definitions=main-2305030149
X-Proofpoint-GUID: Cy626kbxmlA5_IchRlfkU9AJIdN2grsE
X-Proofpoint-ORIG-GUID: Cy626kbxmlA5_IchRlfkU9AJIdN2grsE
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-List-Received-Date: Wed, 03 May 2023 17:32:31 -0000

Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
---
 grub-core/fs/hfsplus.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
index cf13e8a63..793cbdba2 100644
--- a/grub-core/fs/hfsplus.c
+++ b/grub-core/fs/hfsplus.c
@@ -277,7 +277,7 @@ grub_hfsplus_mount (grub_disk_t disk)
       /* See if there's an embedded HFS+ filesystem.  */
       if (grub_be_to_cpu16 (volheader.hfs.embed_sig) != GRUB_HFSPLUS_MAGIC)
 	{
-	  grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
+	  grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
 	  goto fail;
 	}
 
@@ -303,7 +303,7 @@ grub_hfsplus_mount (grub_disk_t disk)
       || ((volheader.hfsplus.blksize & (volheader.hfsplus.blksize - 1)) != 0)
       || grub_be_to_cpu32 (volheader.hfsplus.blksize) < GRUB_DISK_SECTOR_SIZE)
     {
-      grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
+      grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
       goto fail;
     }
 
@@ -406,7 +406,7 @@ grub_hfsplus_mount (grub_disk_t disk)
  fail:
 
   if (grub_errno == GRUB_ERR_OUT_OF_RANGE)
-    grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
+    grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
 
   grub_free (data);
   return 0;
-- 
2.39.1


