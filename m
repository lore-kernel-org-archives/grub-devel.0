Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eqUAy-0004zO-CG
	for mharc-grub-devel@gnu.org; Mon, 26 Feb 2018 20:35:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37144)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eqUAv-0004vW-TY
	for grub-devel@gnu.org; Mon, 26 Feb 2018 20:35:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1eqUAs-0008S0-P0
	for grub-devel@gnu.org; Mon, 26 Feb 2018 20:35:25 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:55586)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1eqUAs-0008PF-Bu
	for grub-devel@gnu.org; Mon, 26 Feb 2018 20:35:22 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1R1WhIf005688; Tue, 27 Feb 2018 01:35:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id : in-reply-to : references : in-reply-to :
	references; s=corp-2017-10-26;
	bh=Eb+UB6q6iq35ZqldIi+Z9hbnWdiFuAQcl6FZLOEmbLs=;
	b=ESraThwBtw5NoAiRrlzYeUsNalDbPMl/Qjgj8jZ1Xpv9CTtLYQmUra3XC/8m7NViCj5s
	eyEZJb+cM6v9z2wa7L1alLxktcqWOM/QP+Pg3G4ueacLSXyHMew5R7KP1oTFKMyuD7lU
	neFVD94SdCURDL1ahl25PjkH8pnPqCOEuD/0Q/wQycjtN84T2fas33uLeuQ+WRjO/1W9
	/hWmxeKaCc0NtV2E1XXkrYlydg9CWdieL2M5PTn4QdYmliJBynk40p4zxR7WZIwRXI9n
	Phc89tDfIPhXs8xRiSnX3hYaX6+zRiUgav+qpb8Vq7YRMVofNXDSJjZwnZkTd2WIC6vR
	Uw== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2gcwe5r1ss-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 27 Feb 2018 01:35:21 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1R1ZKFB024561
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Tue, 27 Feb 2018 01:35:20 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1R1ZKL1031254;
	Tue, 27 Feb 2018 01:35:20 GMT
Received: from ca-qasparc20.us.oracle.com (/10.147.24.73)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 26 Feb 2018 17:35:20 -0800
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com, glaubitz@physik.fu-berlin.de,
	Eric Snowberg <eric.snowberg@oracle.com>
Subject: [PATCH 6/7] sparc64: #blocks disk node method
Date: Mon, 26 Feb 2018 17:34:19 -0800
Message-Id: <34b2d0730f02101ef2c19d54f36dbf958bf6543b.1519694571.git.eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.7.1
In-Reply-To: <cover.1519694571.git.eric.snowberg@oracle.com>
References: <cover.1519694571.git.eric.snowberg@oracle.com>
In-Reply-To: <cover.1519694571.git.eric.snowberg@oracle.com>
References: <cover.1519694571.git.eric.snowberg@oracle.com>
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8816
	signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802270014
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 27 Feb 2018 01:35:27 -0000

Return the number of blocks of storage associated with the device or
instance. Where a "block" is a unit of storage consisting of the number
of bytes returned by the package's "block-size" method. If the size cannot
be determined, the #blocks method returns the maximum unsigned integer
(which, because of Open Firmware's assumption of two's complement arithmetic,
is equivalent to the signed number -1). If the number of blocks exceeds
the range of an unsigned number, return 0 to alert the caller to try
the #blocks64 command.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 grub-core/kern/sparc64/ieee1275/ieee1275.c |   29 ++++++++++++++++++++++++++++
 include/grub/sparc64/ieee1275/ieee1275.h   |    1 +
 2 files changed, 30 insertions(+), 0 deletions(-)

diff --git a/grub-core/kern/sparc64/ieee1275/ieee1275.c b/grub-core/kern/sparc64/ieee1275/ieee1275.c
index 53be692..ed68d61 100644
--- a/grub-core/kern/sparc64/ieee1275/ieee1275.c
+++ b/grub-core/kern/sparc64/ieee1275/ieee1275.c
@@ -89,3 +89,32 @@ grub_ieee1275_alloc_physmem (grub_addr_t *paddr, grub_size_t size,
 
   return args.catch_result;
 }
+
+grub_uint64_t
+grub_ieee1275_num_blocks (grub_ieee1275_ihandle_t ihandle)
+{
+  struct nblocks_args_ieee1275
+  {
+    struct grub_ieee1275_common_hdr common;
+    grub_ieee1275_cell_t method;
+    grub_ieee1275_cell_t ihandle;
+    grub_ieee1275_cell_t catch_result;
+    grub_ieee1275_cell_t blocks;
+  }
+  args;
+
+  INIT_IEEE1275_COMMON (&args.common, "call-method", 2, 2);
+  args.method = (grub_ieee1275_cell_t) "#blocks";
+  args.ihandle = ihandle;
+  args.catch_result = 1;
+
+  if ((IEEE1275_CALL_ENTRY_FN (&args) == -1) || (args.catch_result != 0))
+    return -1;
+
+  /* If the number of blocks exceeds the range of an unsigned number,
+     return 0 to alert the caller to try the #blocks64 command. */
+  if (args.blocks >= 0xffffffffULL)
+    return 0;
+
+  return args.blocks;
+}
diff --git a/include/grub/sparc64/ieee1275/ieee1275.h b/include/grub/sparc64/ieee1275/ieee1275.h
index 32c77f8..2ddf44d 100644
--- a/include/grub/sparc64/ieee1275/ieee1275.h
+++ b/include/grub/sparc64/ieee1275/ieee1275.h
@@ -42,6 +42,7 @@ extern int EXPORT_FUNC(grub_ieee1275_claim_vaddr) (grub_addr_t vaddr,
 extern int EXPORT_FUNC(grub_ieee1275_alloc_physmem) (grub_addr_t *paddr,
 						     grub_size_t size,
 						     grub_uint32_t align);
+extern grub_uint64_t EXPORT_FUNC(grub_ieee1275_num_blocks) (grub_uint32_t ihandle);
 
 extern grub_addr_t EXPORT_VAR (grub_ieee1275_original_stack);
 
-- 
1.7.1


