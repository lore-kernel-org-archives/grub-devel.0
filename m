Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2hPs-0000wj-1V
	for mharc-grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34679)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g2hPh-0000rF-6q
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g2hPf-0008P3-QL
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:24 -0400
Received: from smtp-33-i6.italiaonline.it ([213.209.14.33]:54917
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@libero.it>) id 1g2hPb-0008Ev-Ui
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:21 -0400
Received: from venice.bhome ([94.38.18.13]) by smtp-33.iol.local with ESMTPA
	id 2hPRgg79sQGOz2hPTgVZpT; Wed, 19 Sep 2018 20:41:12 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2014;
	t=1537382472; bh=a1XyaAyvB2vvcQq0SOAv9moH0WVU9nxDSGNoFRgXreQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rvlJzypMS3HhwuSE9lgmwyaffrbqt3c0Pord02pDhGoyNVwe3x5DA+q7xvsDOTA3c
	eEN3o/sFm7QEc8b/BXjsflyR8vtC9/OIRlVWTY7E2b4Maqrkjjch31Wv6bxpD4lQl4
	dXmAJdIWPVi29T3HY6hWHp88aiQyixlsJX5kVeB4Yr5Ih2KwyWJ0HkrCvfhwExk+vE
	c85t/fvGVv6h5K42sGoHtYMPnXQIJRLRxSdtKCBFE/4EAF2mxrVXQ8BO1d5qbEetha
	9pP9+IJtUno9IImvWHin5KAR9MOs0UTC+17T8YXQBo6pGj6OTlvwnWX8dziK1+sMMT
	0mEnPnNQW23fA==
X-CNFS-Analysis: v=2.3 cv=OvCeNB3t c=1 sm=1 tr=0
	a=y+pHRDKYf/eurU+tzaSv/w==:117 a=y+pHRDKYf/eurU+tzaSv/w==:17
	a=tK7bS5S69CJdjAdesZkA:9
From: Goffredo Baroncelli <kreijack@libero.it>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, linux-btrfs@vger.kernel.org,
	Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 4/9] btrfs: Avoid a rescan for a device which was already not
	found.
Date: Wed, 19 Sep 2018 20:40:35 +0200
Message-Id: <20180919184040.22540-5-kreijack@libero.it>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20180919184040.22540-1-kreijack@libero.it>
References: <20180919184040.22540-1-kreijack@libero.it>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfFZcIo3ET48ebVvPHE+jIj4TnauOPMDwNPmhC0hgzHV0L8oQfX2vSujgxUKOhSgDKu977wcy8pWjjEJqI+HHVQNnJP5/JfV9rM9Spz1ha7dUX3420m9N
	QARbjG/JM6Om9TWPegXvwKQx6xGcWxVvnzUAM4baPumgbnSJZpFaCNIYl6GEYiIOkQPnF+ZZHvlckHqITNw6J1XFRRFkYT/c2swK0hpXxM7RXUh1MkVN6oPG
	qh+NUC3Hw31yFxhxa5be9wyeW4kpskpHU4oAjo+7X2Q=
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
X-List-Received-Date: Wed, 19 Sep 2018 18:41:32 -0000

From: Goffredo Baroncelli <kreijack@inwind.it>

If a device is not found, do not return immediately but
record this failure by storing NULL in data->devices_attached[].
This way we avoid unnecessary devices rescan, and speedup the
reads in case of a degraded array.

Signed-off-by: Goffredo Baroncelli <kreikack@inwind.it>
---
 grub-core/fs/btrfs.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 0cdfaf7c0..6e42c33f6 100644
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
@@ -600,12 +600,9 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
   for (i = 0; i < data->n_devices_attached; i++)
     if (id == data->devices_attached[i].id)
       return data->devices_attached[i].dev;
-  if (do_rescan)
-    grub_device_iterate (find_device_iter, &ctx);
-  if (!ctx.dev_found)
-    {
-      return NULL;
-    }
+
+  grub_device_iterate (find_device_iter, &ctx);
+
   data->n_devices_attached++;
   if (data->n_devices_attached > data->n_devices_allocated)
     {
@@ -617,7 +614,8 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
 			* sizeof (data->devices_attached[0]));
       if (!data->devices_attached)
 	{
-	  grub_device_close (ctx.dev_found);
+	  if (ctx.dev_found)
+	    grub_device_close (ctx.dev_found);
 	  data->devices_attached = tmp;
 	  return NULL;
 	}
@@ -892,7 +890,7 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 			      " for laddr 0x%" PRIxGRUB_UINT64_T "\n", paddr,
 			      addr);
 
-		dev = find_device (data, stripe->device_id, j);
+		dev = find_device (data, stripe->device_id);
 		if (!dev)
 		  {
 		    grub_dprintf ("btrfs",
@@ -969,7 +967,8 @@ grub_btrfs_unmount (struct grub_btrfs_data *data)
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
2.19.0


