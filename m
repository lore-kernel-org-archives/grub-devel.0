Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TdJvS-00040t-2e
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2012 07:06:06 -0500
Received: from eggs.gnu.org ([208.118.235.92]:35570)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <colin.king@canonical.com>) id 1TdJvM-00040e-RK
	for grub-devel@gnu.org; Tue, 27 Nov 2012 07:06:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <colin.king@canonical.com>) id 1TdJvK-0005s0-0n
	for grub-devel@gnu.org; Tue, 27 Nov 2012 07:06:00 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:53596)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <colin.king@canonical.com>) id 1TdJvJ-0005rw-RN
	for grub-devel@gnu.org; Tue, 27 Nov 2012 07:05:57 -0500
Received: from cpc3-craw6-2-0-cust180.croy.cable.virginmedia.com
	([77.100.248.181] helo=localhost)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16) (Exim 4.71)
	(envelope-from <colin.king@canonical.com>) id 1TdJvJ-0005mC-Er
	for grub-devel@gnu.org; Tue, 27 Nov 2012 12:05:57 +0000
From: Colin King <colin.king@canonical.com>
To: grub-devel@gnu.org
Subject: [PATCH 5/5] disk/lvm.c: remove da_offset,
	da_size from grub_lvm_scan_device()
Date: Tue, 27 Nov 2012 12:05:54 +0000
Message-Id: <1354017954-17911-6-git-send-email-colin.king@canonical.com>
X-Mailer: git-send-email 1.8.0
In-Reply-To: <1354017954-17911-1-git-send-email-colin.king@canonical.com>
References: <1354017954-17911-1-git-send-email-colin.king@canonical.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 91.189.89.112
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 27 Nov 2012 12:06:05 -0000

From: Colin Ian King <colin.king@canonical.com>

Removed variables da_offset, da_size from grub_lvm_scan_device(),
these are being set but never used.

Signed-off-by: Colin Ian King <colin.king@canonical.com>
---
 disk/lvm.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/disk/lvm.c b/disk/lvm.c
index 126b494..7bb1e24 100644
--- a/disk/lvm.c
+++ b/disk/lvm.c
@@ -207,7 +207,7 @@ grub_lvm_scan_device (const char *name)
 {
   grub_err_t err;
   grub_disk_t disk;
-  grub_uint64_t da_offset, da_size, mda_offset, mda_size;
+  grub_uint64_t mda_offset, mda_size;
   char buf[GRUB_LVM_LABEL_SIZE];
   char vg_id[GRUB_LVM_ID_STRLEN+1];
   char pv_id[GRUB_LVM_ID_STRLEN+1];
@@ -254,8 +254,6 @@ grub_lvm_scan_device (const char *name)
   pv_id[j] = '\0';
 
   dlocn = pvh->disk_areas_xl;
-  da_offset = grub_le_to_cpu64 (dlocn->offset);
-  da_size = grub_le_to_cpu64 (dlocn->size);
 
   dlocn++;
   /* Is it possible to have multiple data/metadata areas? I haven't
-- 
1.8.0


