Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVAfM-0001zE-Ej
	for mharc-grub-devel@gnu.org; Mon, 27 May 2019 04:07:32 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54065)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mgr@pengutronix.de>) id 1hVAfK-0001y0-PD
	for grub-devel@gnu.org; Mon, 27 May 2019 04:07:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mgr@pengutronix.de>) id 1hVAfJ-0004fs-RC
	for grub-devel@gnu.org; Mon, 27 May 2019 04:07:30 -0400
Received: from metis.ext.pengutronix.de
	([2001:67c:670:201:290:27ff:fe1d:cc33]:37567)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <mgr@pengutronix.de>) id 1hVAfJ-0004fM-Ke
	for grub-devel@gnu.org; Mon, 27 May 2019 04:07:29 -0400
Received: from dude.hi.pengutronix.de ([2001:67c:670:100:1d::7])
	by metis.ext.pengutronix.de with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.89)
	(envelope-from <mgr@pengutronix.de>)
	id 1hVAfI-0005ZJ-Ih; Mon, 27 May 2019 10:07:28 +0200
Received: from mgr by dude.hi.pengutronix.de with local (Exim 4.92)
	(envelope-from <mgr@pengutronix.de>)
	id 1hVAfI-0002ZS-BA; Mon, 27 May 2019 10:07:28 +0200
From: Michael Grzeschik <m.grzeschik@pengutronix.de>
To: grub-devel@gnu.org
Cc: kernel@pengutronix.de
Subject: [PATCH] grub2: add read_hook to blocklists
Date: Mon, 27 May 2019 10:07:27 +0200
Message-Id: <20190527080727.5748-1-m.grzeschik@pengutronix.de>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 2001:67c:670:100:1d::7
X-SA-Exim-Mail-From: mgr@pengutronix.de
X-SA-Exim-Scanned: No (on metis.ext.pengutronix.de);
	SAEximRunCond expanded to false
X-PTX-Original-Recipient: grub-devel@gnu.org
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2001:67c:670:201:290:27ff:fe1d:cc33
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
X-List-Received-Date: Mon, 27 May 2019 08:07:31 -0000

This is needed to make grubenv be stored in
raw disk images. We now can run

save_env -f (ata0)1024+2 VARIABLE

Signed-off-by: Michael Grzeschik <m.grzeschik@pengutronix.de>
---
 grub-core/kern/fs.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
index 2b85f4950..d50d519d2 100644
--- a/grub-core/kern/fs.c
+++ b/grub-core/kern/fs.c
@@ -208,6 +208,11 @@ grub_fs_blocklist_read (grub_file_t file, char *buf, grub_size_t len)
   grub_off_t offset;
   grub_ssize_t ret = 0;
 
+  if (file->read_hook)
+	  file->device->disk->read_hook = file->read_hook;
+  if (file->read_hook_data)
+	  file->device->disk->read_hook_data = file->read_hook_data;
+
   if (len > file->size - file->offset)
     len = file->size - file->offset;
 
@@ -236,6 +241,7 @@ grub_fs_blocklist_read (grub_file_t file, char *buf, grub_size_t len)
       else
 	sector -= p->length;
     }
+  file->device->disk->read_hook = 0;
 
   return ret;
 }
-- 
2.20.1


