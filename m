Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ppYZT-000632-Fa
	for mharc-grub-devel@gnu.org; Thu, 20 Apr 2023 13:59:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1ppYZR-00062D-Cf
 for grub-devel@gnu.org; Thu, 20 Apr 2023 13:59:49 -0400
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1ppYZP-0001oD-GL
 for grub-devel@gnu.org; Thu, 20 Apr 2023 13:59:49 -0400
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 33KDu0uQ013148
 for <grub-devel@gnu.org>; Thu, 20 Apr 2023 17:59:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=corp-2023-03-30;
 bh=OgnTGN1GOTns78ZknEgFnwLi102PXVxzDwU/jjkc5rs=;
 b=J08cv3ZBGsL48SH8bulERhNVx8kw1X8/ZRmyL/SbGd1utQPfo9jJoYo7eJs0chxHrFxs
 HSbig0I0RGw0wTxyqyjc77xAdLbT/OvVz301tGO5H7XXBMo7wuf/s2uJkDrroxG8EdAc
 TAgbVBetdeLUqzbqoRNxS38G26/jpeqz2NqqI6wef4vDWkj4XfslD4JatPNHGXY7aeTT
 KATuEXfGsh4yERX2DAQsjmxnT/+7n/VsmzbLcXOg1eubH2QkQEowMdkoAHRnSYThng8S
 18WUtv5INW4HstA49KVA/Y7wc7Dx1Gxm2/B/ze/Lq+OHiBTwTPFWMD0HS1cHiS1SY5Zp mA== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3pyjucbnq0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 20 Apr 2023 17:59:43 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.19/8.17.1.19)
 with ESMTP id 33KHqPCs037870
 for <grub-devel@gnu.org>; Thu, 20 Apr 2023 17:59:43 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3pyjc8kmrk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Thu, 20 Apr 2023 17:59:43 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 33KHxfvR030869
 for <grub-devel@gnu.org>; Thu, 20 Apr 2023 17:59:42 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 3pyjc8kmr5-1; Thu, 20 Apr 2023 17:59:42 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, lidong.chen@oracle.com
Subject: [PATCH 4/4] fs/hfsplus: Mark error strings for translation
Date: Thu, 20 Apr 2023 17:59:39 +0000
Message-Id: <e17fca727581b527721fdf6ff704de4a0b8b73bb.1682012254.git.lidong.chen@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1682012254.git.lidong.chen@oracle.com>
References: <cover.1682012254.git.lidong.chen@oracle.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-04-20_13,2023-04-20_01,2023-02-09_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0
 spamscore=0 malwarescore=0 suspectscore=0 mlxscore=0 phishscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2303200000 definitions=main-2304200150
X-Proofpoint-GUID: eLH4BRjN9rfJG54sGNhjEFpLsUCBx4Ny
X-Proofpoint-ORIG-GUID: eLH4BRjN9rfJG54sGNhjEFpLsUCBx4Ny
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
X-List-Received-Date: Thu, 20 Apr 2023 17:59:49 -0000

Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
---
 grub-core/fs/hfsplus.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/grub-core/fs/hfsplus.c b/grub-core/fs/hfsplus.c
index cf13e8a63..f91af1477 100644
--- a/grub-core/fs/hfsplus.c
+++ b/grub-core/fs/hfsplus.c
@@ -179,7 +179,7 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
       if (node->fileid == GRUB_HFSPLUS_FILEID_OVERFLOW)
 	{
 	  grub_error (GRUB_ERR_READ_ERROR,
-		      "extra extents found in an extend overflow file");
+		      N_("extra extents found in an extend overflow file"));
 	  break;
 	}
 
@@ -190,7 +190,7 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
       if (!node->data->extoverflow_tree_ready)
 	{
 	  grub_error (GRUB_ERR_BAD_FS,
-		      "attempted to read extent overflow tree before loading");
+		      N_("attempted to read extent overflow tree before loading"));
 	  break;
 	}
 
@@ -205,8 +205,8 @@ grub_hfsplus_read_block (grub_fshelp_node_t node, grub_disk_addr_t fileblock)
 	  || !nnode)
 	{
 	  grub_error (GRUB_ERR_READ_ERROR,
-		      "no block found for the file id 0x%x and the block"
-		      " offset 0x%" PRIuGRUB_UINT64_T,
+		      N_("no block found for the file id 0x%x and the block"
+		      " offset 0x%" PRIuGRUB_UINT64_T),
 		      node->fileid, fileblock);
 	  break;
 	}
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
 
@@ -358,7 +358,7 @@ grub_hfsplus_mount (grub_disk_t disk)
 
   if (data->catalog_tree.nodesize < 2)
     {
-      grub_error (GRUB_ERR_BAD_FS, "invalid catalog node size");
+      grub_error (GRUB_ERR_BAD_FS, N_("invalid catalog node size"));
       goto fail;
     }
 
@@ -378,7 +378,7 @@ grub_hfsplus_mount (grub_disk_t disk)
 
   if (data->extoverflow_tree.nodesize < 2)
     {
-      grub_error (GRUB_ERR_BAD_FS, "invalid extents overflow node size");
+      grub_error (GRUB_ERR_BAD_FS, N_("invalid extents overflow node size"));
       goto fail;
     }
 
@@ -406,7 +406,7 @@ grub_hfsplus_mount (grub_disk_t disk)
  fail:
 
   if (grub_errno == GRUB_ERR_OUT_OF_RANGE)
-    grub_error (GRUB_ERR_BAD_FS, "not a HFS+ filesystem");
+    grub_error (GRUB_ERR_BAD_FS, N_("not a HFS+ filesystem"));
 
   grub_free (data);
   return 0;
@@ -550,7 +550,7 @@ grub_hfsplus_btree_iterate_node (struct grub_hfsplus_btree *btree,
 
       if (node_count && first_node->next == saved_node)
 	{
-	  grub_error (GRUB_ERR_BAD_FS, "HFS+ btree loop");
+	  grub_error (GRUB_ERR_BAD_FS, N_("HFS+ btree loop"));
 	  return 0;
 	}
       if (!(node_count & (node_count - 1)))
@@ -598,7 +598,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
 
   if (btree->nodesize < HFSPLUS_BTNODE_MINSZ ||
       btree->nodesize > HFSPLUS_BTNODE_MAXSZ)
-    return grub_error (GRUB_ERR_BAD_FS, "invalid HFS+ btree node size");
+    return grub_error (GRUB_ERR_BAD_FS, N_("invalid HFS+ btree node size"));
 
   node = grub_malloc (btree->nodesize);
   if (! node)
@@ -613,7 +613,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
       if (save_node == currnode)
 	{
 	  grub_free (node);
-	  return grub_error (GRUB_ERR_BAD_FS, "HFS+ btree loop");
+	  return grub_error (GRUB_ERR_BAD_FS, N_("HFS+ btree loop"));
 	}
       if (!(node_count & (node_count - 1)))
 	save_node = currnode;
@@ -626,7 +626,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
 				  btree->nodesize, (char *) node) <= 0)
 	{
 	  grub_free (node);
-	  return grub_error (GRUB_ERR_BAD_FS, "couldn't read i-node");
+	  return grub_error (GRUB_ERR_BAD_FS, N_("couldn't read i-node"));
 	}
 
       nodedesc = (struct grub_hfsplus_btnode *) node;
@@ -668,7 +668,7 @@ grub_hfsplus_btree_search (struct grub_hfsplus_btree *btree,
 			 + 2);
 
 	      if ((char *) pointer > node + btree->nodesize - 2)
-		return grub_error (GRUB_ERR_BAD_FS, "HFS+ key beyond end of node");
+		return grub_error (GRUB_ERR_BAD_FS, N_("HFS+ key beyond end of node"));
 
 	      currnode = grub_be_to_cpu32 (grub_get_unaligned32 (pointer));
 	      match = 1;
@@ -711,7 +711,7 @@ list_nodes (void *record, void *hook_arg)
   if (grub_be_to_cpu16 (catkey->keylen) < HFSPLUS_CATKEY_MIN_LEN ||
       grub_be_to_cpu16 (catkey->keylen) > HFSPLUS_CATKEY_MAX_LEN)
     {
-      grub_error (GRUB_ERR_BAD_FS, "catalog key length is out of range");
+      grub_error (GRUB_ERR_BAD_FS, N_("catalog key length is out of range"));
       return 1;
     }
 
-- 
2.39.1


