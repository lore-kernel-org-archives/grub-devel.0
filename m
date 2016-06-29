Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bINIb-0003O8-CP
	for mharc-grub-devel@gnu.org; Wed, 29 Jun 2016 17:45:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59740)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1bINIW-0002rD-KA
	for grub-devel@gnu.org; Wed, 29 Jun 2016 17:45:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1bINIS-0006En-D9
	for grub-devel@gnu.org; Wed, 29 Jun 2016 17:45:27 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:39781)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1bINIS-0006EZ-3z
	for grub-devel@gnu.org; Wed, 29 Jun 2016 17:45:24 -0400
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u5TLjMb9003533
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 29 Jun 2016 21:45:23 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.13.8) with ESMTP id u5TLjMqo004700
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 29 Jun 2016 21:45:22 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id u5TLjKRv005516
	for <grub-devel@gnu.org>; Wed, 29 Jun 2016 21:45:21 GMT
Received: from ca-qasparc20.us.oracle.com (/10.147.24.73)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 29 Jun 2016 14:45:20 -0700
From: Eric Snowberg <eric.snowberg@oracle.com>
To: grub-devel@gnu.org
Cc: Eric Snowberg <eric.snowberg@oracle.com>
Subject: [PATCH 10/15] ofdisk: refactor open logic
Date: Wed, 29 Jun 2016 14:43:23 -0700
Message-Id: <61476117ed296543ba7275ffca0f74c3a8f8d4c1.1467232724.git.eric.snowberg@oracle.com>
X-Mailer: git-send-email 1.7.1
In-Reply-To: <cover.1467232724.git.eric.snowberg@oracle.com>
References: <cover.1467232724.git.eric.snowberg@oracle.com>
In-Reply-To: <cover.1467232724.git.eric.snowberg@oracle.com>
References: <cover.1467232724.git.eric.snowberg@oracle.com>
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Wed, 29 Jun 2016 21:45:31 -0000

Consolidate duplicate code into grub_ofdisk_new_open.  This is in preperation
for further last_ihandle changes for disk open caching on SPARC.

Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
---
 grub-core/disk/ieee1275/ofdisk.c |   47 +++++++++++++++++++++++--------------
 1 files changed, 29 insertions(+), 18 deletions(-)

diff --git a/grub-core/disk/ieee1275/ofdisk.c b/grub-core/disk/ieee1275/ofdisk.c
index 6eaa044..6789072 100644
--- a/grub-core/disk/ieee1275/ofdisk.c
+++ b/grub-core/disk/ieee1275/ofdisk.c
@@ -48,6 +48,9 @@ static grub_err_t
 grub_ofdisk_get_block_size (grub_uint32_t *block_size,
                             struct ofdisk_hash_ent *op);
 
+static grub_err_t
+grub_ofdisk_open_real (grub_disk_t disk);
+
 #define OFDISK_HASH_SZ	8
 static struct ofdisk_hash_ent *ofdisk_hash[OFDISK_HASH_SZ];
 
@@ -504,16 +507,12 @@ grub_ofdisk_open (const char *name, grub_disk_t disk)
       }
     disk->id = (unsigned long) op;
     disk->data = op->open_path;
-
-    if (last_ihandle)
-      grub_ieee1275_close (last_ihandle);
-
-    last_ihandle = 0;
-    last_devpath = NULL;
-
-    grub_ieee1275_open (devpath, &last_ihandle);
-    if (! last_ihandle)
-      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open device");
+    err = grub_ofdisk_open_real (disk);
+    if (err)
+      {
+        grub_free (devpath);
+        return err;
+      }
 
     err = grub_ofdisk_get_block_size (&block_size, op);
     if (err)
@@ -553,17 +552,13 @@ grub_ofdisk_prepare (grub_disk_t disk, grub_disk_addr_t sector)
 {
   grub_ssize_t status;
   unsigned long long pos;
+  grub_err_t err;
 
   if (disk->data != last_devpath)
     {
-      if (last_ihandle)
-	grub_ieee1275_close (last_ihandle);
-      last_ihandle = 0;
-      last_devpath = NULL;
-
-      grub_ieee1275_open (disk->data, &last_ihandle);
-      if (! last_ihandle)
-	return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open device");
+      err = grub_ofdisk_open_real (disk);
+      if (err)
+        return err;
       last_devpath = disk->data;      
     }
 
@@ -734,3 +729,19 @@ grub_ofdisk_get_block_size (grub_uint32_t *block_size, struct ofdisk_hash_ent *o
 
   return 0;
 }
+
+static grub_err_t
+grub_ofdisk_open_real (grub_disk_t disk)
+{
+  if (last_ihandle)
+    grub_ieee1275_close (last_ihandle);
+
+  last_ihandle = 0;
+  last_devpath = NULL;
+
+  grub_ieee1275_open (disk->data, &last_ihandle);
+  if (! last_ihandle)
+    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open device");
+
+  return 0;
+}
-- 
1.7.1


