Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fB3Ni-0001zn-Aa
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54118)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fB3Nf-0001xa-UY
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fB3Nb-0005sC-Ui
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:35 -0400
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:39051)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fB3Nb-0005rv-Nt
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:31 -0400
Received: by mail-wm0-x244.google.com with SMTP id b21so2658421wme.4
	for <grub-devel@gnu.org>; Tue, 24 Apr 2018 12:13:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=pcqsOo7maGYBMYYksm63JTGhKZpHRY8dCexLkw2bXl0=;
	b=cVMJ3dcGoubW6L1sgPhEhHl15qGUhtogy44YUI03BMbL1ufYKtyyNrKgvpf6b9Ixo4
	9mY12zTkX+OGf+WFDAJ8L0VuhMmPDRyoBO8EbcLryOXGoTUjRwe/e/XAWo2/23pmn3H6
	DePvqOyvRR4WOj3+q3DhrcxKtOap6BfBt8ULvoGUgr0OSZ+Ewu5EPgrkRUIwO/boTOXv
	905TPZmzy4Nh2hk8h/P6xYsGjvjapC0C95VdvodjGRrt/+Nfr/SfIgf194F4gs8oDF1m
	LzHZxzO+MPL/txh5JVtOMFOj66vL9Dg7kJIZaxmbSxgJflc8feYmvRtGCT1mKOD3NQBr
	qrPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=pcqsOo7maGYBMYYksm63JTGhKZpHRY8dCexLkw2bXl0=;
	b=CXFxnpPeoFgZkqHgDmJ5UoZ8sOF3F6eC10D0cmXZg0Mb1D9x1Htn56jad+LqNWfNx6
	/IE+8hpsCDaPr1/uHFMqtRkEy31NNg/fju2K5UQU3x84FMuiCvbpqRlR+xb7YtxcC4A0
	pGoRoqE/n5Au0AjzqIsmgCN0k6bgh+7jcUfnYOlUsPThdtheMurHWT3UmePRUgsFpqrY
	4SPO8M/OWbI5JG1Y53U4CEGkCPLGLD4vEJ0I1R4ufTIqJa3H3IhslwZCJXhElaXb0NIP
	7/PqKavT0HkKFu/yK0N6H3dWzsmbEb5Ro3xN8IzlvvKhfjtIkxrUHcbKpAtWtjiY8+KL
	h/JQ==
X-Gm-Message-State: ALQs6tAwbsi7uPXHEkxksEvsKGATkh12YBgumuPi1uudQ5kbX9eV6Ju6
	1oWNkCj4c9MKt/NJNmwe75pA/g==
X-Google-Smtp-Source: AB8JxZp/ur15dRxaOizLHgAzgN1QSG7re8Gavcz3kGDDlMwlWaf6sVr4EBskQPjDwJYfbPhVLaIdGA==
X-Received: by 10.28.241.8 with SMTP id p8mr10106538wmh.84.1524597210536;
	Tue, 24 Apr 2018 12:13:30 -0700 (PDT)
Received: from venice.bhome (94-38-18-113.adsl-ull.clienti.tiscali.it.
	[94.38.18.113]) by smtp.gmail.com with ESMTPSA id
	w186sm11049733wmw.27.2018.04.24.12.13.28
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 24 Apr 2018 12:13:29 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 4/7] Avoiding scanning for an already not found device.
Date: Tue, 24 Apr 2018 21:13:13 +0200
Message-Id: <20180424191316.11031-5-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180424191316.11031-1-kreijack@inwind.it>
References: <20180424191316.11031-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::244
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
X-List-Received-Date: Tue, 24 Apr 2018 19:13:37 -0000

If a device is missing, create the entry in data->devices_attached[] array.
This avoid un-necessary devices rescan.

Signed-off-by: Goffredo Baroncelli <kreikack@inwind.it>
---
 grub-core/fs/btrfs.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 745bb854e..d6c3adbe4 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -586,7 +586,7 @@ find_device_iter (const char *name, void *data)
 }
 
 static grub_device_t
-find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
+find_device (struct grub_btrfs_data *data, grub_uint64_t id)
 {
   struct find_device_ctx ctx = {
     .data = data,
@@ -598,12 +598,9 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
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
@@ -615,7 +612,8 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
 			* sizeof (data->devices_attached[0]));
       if (!data->devices_attached)
 	{
-	  grub_device_close (ctx.dev_found);
+	  if (ctx.dev_found)
+	    grub_device_close (ctx.dev_found);
 	  data->devices_attached = tmp;
 	  return NULL;
 	}
@@ -856,7 +854,7 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 			      " for laddr 0x%" PRIxGRUB_UINT64_T "\n", paddr,
 			      addr);
 
-		dev = find_device (data, stripe->device_id, j);
+		dev = find_device (data, stripe->device_id);
 		if (!dev)
 		  {
 		    grub_dprintf ("btrfs",
@@ -933,7 +931,8 @@ grub_btrfs_unmount (struct grub_btrfs_data *data)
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
2.17.0


