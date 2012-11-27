Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TdJvV-000470-M1
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2012 07:06:09 -0500
Received: from eggs.gnu.org ([208.118.235.92]:35584)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <colin.king@canonical.com>) id 1TdJvP-00040g-A2
	for grub-devel@gnu.org; Tue, 27 Nov 2012 07:06:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <colin.king@canonical.com>) id 1TdJvI-0005rP-Np
	for grub-devel@gnu.org; Tue, 27 Nov 2012 07:06:03 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:53591)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <colin.king@canonical.com>) id 1TdJvI-0005rA-HT
	for grub-devel@gnu.org; Tue, 27 Nov 2012 07:05:56 -0500
Received: from cpc3-craw6-2-0-cust180.croy.cable.virginmedia.com
	([77.100.248.181] helo=localhost)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16) (Exim 4.71)
	(envelope-from <colin.king@canonical.com>) id 1TdJvH-0005lx-8y
	for grub-devel@gnu.org; Tue, 27 Nov 2012 12:05:55 +0000
From: Colin King <colin.king@canonical.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/5] Remove a handful of unused variables
Date: Tue, 27 Nov 2012 12:05:49 +0000
Message-Id: <1354017954-17911-1-git-send-email-colin.king@canonical.com>
X-Mailer: git-send-email 1.8.0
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
X-List-Received-Date: Tue, 27 Nov 2012 12:06:08 -0000

From: Colin Ian King <colin.king@canonical.com>

Just a small set of changes to tidy up the code by removing unused
variables or variables that are set and never used.

Colin Ian King (5):
  fs/jfs.c: remove unused pos from grub_jfs_read_file()
  fs/minix.c: remove unused grub_minix_sblock from grub_minix_dir()
  fs/sfs.c: remove unused prev from grub_sfs_read_extent()
  fs/ufs.c: remove unused sblock from grub_ufs_dir()
  disk/lvm.c: remove da_offset, da_size from grub_lvm_scan_device()

 disk/lvm.c | 4 +---
 fs/jfs.c   | 3 ---
 fs/minix.c | 3 ---
 fs/sfs.c   | 3 ---
 fs/ufs.c   | 3 ---
 5 files changed, 1 insertion(+), 15 deletions(-)

-- 
1.8.0


