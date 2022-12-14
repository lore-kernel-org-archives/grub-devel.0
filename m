Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5Yyk-0002BK-NP
	for mharc-grub-devel@gnu.org; Wed, 14 Dec 2022 16:07:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p5WuS-0006bV-5j
 for grub-devel@gnu.org; Wed, 14 Dec 2022 13:55:16 -0500
Received: from mx0a-00069f02.pphosted.com ([205.220.165.32])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lidong.chen@oracle.com>)
 id 1p5WuP-0001Dl-Si
 for grub-devel@gnu.org; Wed, 14 Dec 2022 13:55:15 -0500
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
 by mx0b-00069f02.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2BEHFe7m019915; Wed, 14 Dec 2022 18:55:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=from : to : cc :
 subject : date : message-id : in-reply-to : references : mime-version :
 content-transfer-encoding; s=corp-2022-7-12;
 bh=aOzdgiaw4mLHF9qxrzJFhv04w3Qw4i7JtLJbg28Fd30=;
 b=0da/37dW0KmX2oQyWSjge/A0HdgRn/FwwtJhQGJ73MNE/b4V1ovJGH8WyN6bXy352XZg
 4jg+/iflvxLGqQJdgmTRM/yNdMLXlMMhNnuJbLQwELh6BFAucKatl6JeNGGlJ9qXzylq
 vOGn2UE7dlOFFuapj+ytdDTxoH5IrleLQ3NZuwxu0Ak/26kADPLarkYmk44/sV3NpATA
 nAdS6rwLHraQhTmcJhKAQDA58PjZCw4VpXABLRRlUKoAk2iE9QiaqRCHRvfqrlyGvILs
 +x5Fg3CE7WIzD0LdjOKm7EdLA1XlABpJUdHcgWgswmYiO/ry8BvW16HRMVs0LoI0OaZG rA== 
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
 by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 3meyewu3dy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Dec 2022 18:55:08 +0000
Received: from pps.filterd
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.17.1.5/8.17.1.5)
 with ESMTP id 2BEIRRfu025106; Wed, 14 Dec 2022 18:55:08 GMT
Received: from pps.reinject (localhost [127.0.0.1])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id
 3meyemrrp0-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 14 Dec 2022 18:55:08 +0000
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com
 (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 2BEIt7qH022433;
 Wed, 14 Dec 2022 18:55:07 GMT
Received: from localhost
 (lidochen-ol8-1.allregionaliads.osdevelopmeniad.oraclevcn.com
 [100.100.250.72])
 by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id
 3meyemrrnk-1; Wed, 14 Dec 2022 18:55:07 +0000
From: Lidong Chen <lidong.chen@oracle.com>
To: grub-devel@gnu.org
Cc: scdbackup@gmx.net, fengtao40@huawei.com, yanan@huawei.com,
 daniel.kiper@oracle.com, lichenca2005@gmail.com
Subject: [PATCH 4/4] fs/iso9660: Incorrect check for entry boudary
Date: Wed, 14 Dec 2022 18:55:05 +0000
Message-Id: <e5fe682dae779975cfb764a3f6dfdbe46d1e4c61.1671042887.git.lidong.chen@oracle.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1671042887.git.lidong.chen@oracle.com>
References: <cover.1671042887.git.lidong.chen@oracle.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.205,Aquarius:18.0.923,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-12-14_09,2022-12-14_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 malwarescore=0 phishscore=0
 mlxlogscore=999 suspectscore=0 spamscore=0 adultscore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2212140154
X-Proofpoint-GUID: ffTCrYR8rqGvUlh6uASklQbJw5SN5y86
X-Proofpoint-ORIG-GUID: ffTCrYR8rqGvUlh6uASklQbJw5SN5y86
Received-SPF: pass client-ip=205.220.165.32;
 envelope-from=lidong.chen@oracle.com; helo=mx0a-00069f02.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 14 Dec 2022 16:07:43 -0500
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
X-List-Received-Date: Wed, 14 Dec 2022 18:55:18 -0000

An entry consists of the entry info and the component area.
The entry info should take up 5 bytes instead of sizeof (*entry).
The area after the first 5 bytes is the component area. The code
uses the sizeof (*entry) to check the boundary which is incorrect.
Also, an entry may not have component record. Added a check for
for the component length before reading the component record.

Signed-off-by: Lidong Chen <lidong.chen@oracle.com>
---
 grub-core/fs/iso9660.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/grub-core/fs/iso9660.c b/grub-core/fs/iso9660.c
index 67aa8451c..af432ee82 100644
--- a/grub-core/fs/iso9660.c
+++ b/grub-core/fs/iso9660.c
@@ -662,10 +662,22 @@ susp_iterate_dir (struct grub_iso9660_susp_entry *entry,
   else if (grub_strncmp ("SL", (char *) entry->sig, 2) == 0)
     {
       unsigned int pos = 1;
+      unsigned int csize;
 
-      /* The symlink is not stored as a POSIX symlink, translate it.  */
-      while (pos + sizeof (*entry) < entry->len)
+      /* The symlink is not stored as a POSIX symlink, translate it. */
+      while ((pos + GRUB_ISO9660_SUSP_HEADER_SZ) < entry->len)
 	{
+	  /*
+	   * entry->len is GRUB_ISO9660_SUSP_HEADER_SZ plus the
+	   * length of the 'Component Record'. The length of the
+	   * record is 2 (pos and pos + 1) plus the actual record
+	   * starting at pos + 2. pos stores the 'Component Flags',
+	   * pos + 1 specifies the length of actual record.
+	   */
+          csize = entry->data[pos + 1] + 2;
+          if (csize + GRUB_ISO9660_SUSP_HEADER_SZ > entry->len)
+            break;
+
 	  /* The current position is the `Component Flag'.  */
 	  switch (entry->data[pos] & 30)
 	    {
@@ -681,8 +693,11 @@ susp_iterate_dir (struct grub_iso9660_susp_entry *entry,
 		      return grub_errno;
 		  }
 
-		add_part (ctx, (char *) &entry->data[pos + 2],
-			  entry->data[pos + 1]);
+		if (entry->data[pos + 1] > 0)
+		  {
+		    add_part (ctx, (char *) &entry->data[pos + 2],
+			      entry->data[pos + 1]);
+		  }
 		ctx->was_continue = (entry->data[pos] & 1);
 		break;
 	      }
-- 
2.35.1


