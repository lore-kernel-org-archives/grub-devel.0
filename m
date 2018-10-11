Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gAg3W-0005Ld-R9
	for mharc-grub-devel@gnu.org; Thu, 11 Oct 2018 14:51:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33487)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1gAg3U-0005Kf-Pe
	for grub-devel@gnu.org; Thu, 11 Oct 2018 14:51:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1gAg3R-0005gd-T0
	for grub-devel@gnu.org; Thu, 11 Oct 2018 14:51:28 -0400
Received: from smtp-33-i6.italiaonline.it ([213.209.14.33]:47470
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@libero.it>) id 1gAg3R-0005XB-Fp
	for grub-devel@gnu.org; Thu, 11 Oct 2018 14:51:25 -0400
Received: from venice.bhome ([94.38.186.31]) by smtp-33.iol.local with ESMTPA
	id Ag3FgMwlrQGOzAg3HgbY02; Thu, 11 Oct 2018 20:51:15 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2014;
	t=1539283875; bh=GJkLQdHACkYyoGwEvpgE86CX50jb7ab2XaJVwqcHACg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U9jNxnstSVn3/91iWPG9sSlOl86FV8y76b/A1uE+AgKRZca0gR4ZcgQQ8qK3Zo+aS
	HRxB1ULiAp6zDGEzWTG6nX/DilO2eDg5r1nE0xR/DWsj0TGSn7X8gif6tRsKc7dP8n
	2P9LZ44dNQ+eSaZAHi+bid6JQ1Bz3D7RmPrxgwrXAJSrOzjXfR/p1ExQcbR/tgrrDJ
	FSnjLHR3+yPJ/VJ+BRfhT5ym60JyLaRCowtGZBBMhbQpf9pEhG2HRIK51lXKg6ClnC
	B0Rf7aybrYFm1GeYAjSji5FW3M0+2C3lvSm1EeCDaahxKPRFNKpbbDUpP/hAHAXgRB
	vIp21WEdrcsCw==
X-CNFS-Analysis: v=2.3 cv=OvCeNB3t c=1 sm=1 tr=0
	a=I+JNyrl7/zjgsFWlY3jFdA==:117 a=I+JNyrl7/zjgsFWlY3jFdA==:17
	a=wqVqdCQbwCNbCc34xW0A:9
From: Goffredo Baroncelli <kreijack@libero.it>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, linux-btrfs@vger.kernel.org,
	Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 4/9] btrfs: Avoid a rescan for a device which was already not
	found.
Date: Thu, 11 Oct 2018 20:50:58 +0200
Message-Id: <20181011185103.23146-5-kreijack@libero.it>
X-Mailer: git-send-email 2.19.1
In-Reply-To: <20181011185103.23146-1-kreijack@libero.it>
References: <20181011185103.23146-1-kreijack@libero.it>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfAOQ0iifhU0WYY0oY57gOQ1sRzzoHQ1p3kZH9AXynZPcZOAdcW/h8cGf3khroZoLd6ZLhS0ryzGJ90YmzoMDB8r8uRECD8mrjdMlcK/RwmZKWd2fdqla
	CnPlCYBOyq1CMnAImYTdlktNawuIoo+rgTAt9BM6W0SIpB0H9s58S0/N4qukv8GxiZJ3lqFdj5MI6C67eh+qnLawPSluQpwLiSZPz2wskncgBeFk9uyAvdzt
	KekuTSL7J2P3aZe7wD2Edh7Z8QtgtCPGraXHBKb1lfc=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 213.209.14.33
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
X-List-Received-Date: Thu, 11 Oct 2018 18:51:29 -0000

From: Goffredo Baroncelli <kreijack@inwind.it>

Currently read from missing device triggers rescan. However, it is never
recorded that the device is missing. So, each read of a missing device
triggers rescan again and again. This behavior causes a lot of unneeded
rescans leading to huge slowdowns.

This patch fixes above mentioned issue. Information about missing devices
is stored in the data->devices_attached[] array as NULL value in dev
member. Rescan is triggered only if no information is found for a given
device. This means that only first time read triggers rescan.

The patch drops premature return. This way data->devices_attached[] is
filled even when a given device is missing.

Signed-off-by: Goffredo Baroncelli <kreikack@inwind.it>
---
 grub-core/fs/btrfs.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 2a87eb103..b2be80c33 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -588,7 +588,7 @@ find_device_iter (const char *name, void *data)
 }
 
 static grub_device_t
-find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
+find_device (struct grub_btrfs_data *data, grub_uint64_t id)
 {
   struct find_device_ctx ctx = {
     .data = data,
@@ -600,10 +600,9 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
   for (i = 0; i < data->n_devices_attached; i++)
     if (id == data->devices_attached[i].id)
       return data->devices_attached[i].dev;
-  if (do_rescan)
-    grub_device_iterate (find_device_iter, &ctx);
-  if (!ctx.dev_found)
-    return NULL;
+
+  grub_device_iterate (find_device_iter, &ctx);
+
   data->n_devices_attached++;
   if (data->n_devices_attached > data->n_devices_allocated)
     {
@@ -615,7 +614,8 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
 			* sizeof (data->devices_attached[0]));
       if (!data->devices_attached)
 	{
-	  grub_device_close (ctx.dev_found);
+	  if (ctx.dev_found)
+	    grub_device_close (ctx.dev_found);
 	  data->devices_attached = tmp;
 	  return NULL;
 	}
@@ -897,7 +897,7 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 			      " for laddr 0x%" PRIxGRUB_UINT64_T "\n", paddr,
 			      addr);
 
-		dev = find_device (data, stripe->device_id, j);
+		dev = find_device (data, stripe->device_id);
 		if (!dev)
 		  {
 		    grub_dprintf ("btrfs",
@@ -974,7 +974,8 @@ grub_btrfs_unmount (struct grub_btrfs_data *data)
   unsigned i;
   /* The device 0 is closed one layer upper.  */
   for (i = 1; i < data->n_devices_attached; i++)
-    grub_device_close (data->devices_attached[i].dev);
+    if (data->devices_attached[i].dev)
+        grub_device_close (data->devices_attached[i].dev);
   grub_free (data->devices_attached);
   grub_free (data->extent);
   grub_free (data);
-- 
2.19.1


