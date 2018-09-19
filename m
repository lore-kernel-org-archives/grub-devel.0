Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g2hPr-0000wS-S3
	for mharc-grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34675)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g2hPh-0000rD-6D
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@libero.it>) id 1g2hPf-0008PK-SE
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:24 -0400
Received: from smtp-33-i6.italiaonline.it ([213.209.14.33]:50519
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@libero.it>) id 1g2hPc-0008Ef-0S
	for grub-devel@gnu.org; Wed, 19 Sep 2018 14:41:22 -0400
Received: from venice.bhome ([94.38.18.13]) by smtp-33.iol.local with ESMTPA
	id 2hPRgg79sQGOz2hPTgVZpK; Wed, 19 Sep 2018 20:41:11 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2014;
	t=1537382471; bh=rgSec24NkXvUkvf48s337E2vvOpCLcpTqsUUt0ir69Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mT4ppFVg5KFFXA2yFIKX7Xy024T0ThAd4thO7oLj9Qc7+eL+ytT5Ddys5R5klPLjB
	CL9jWrCbBA7yWPazJq167XixJHM6ikrpS6NUKNWJ2E0aXTXmrNDENYivIUrqhviqFG
	I6zSwW55ZAJ1nMr+F9UQtG8S+VZWPHTy2qcs8OiwJWxP7NLm9DAcEGHRbRMz/o5jw1
	m9aXHXU5/va6+fcBcREccduYcrZEU9lnNvSxy2Ntthgmsc08NyKjXRMgSAZp6vO0d7
	pN8LZPsbOD/dJMd99Pm3QiGuKwreXrJaSx2SGVCVoTz2mHmBuc9DHmTili91siTJUW
	tWbyL517rrq+g==
X-CNFS-Analysis: v=2.3 cv=OvCeNB3t c=1 sm=1 tr=0
	a=y+pHRDKYf/eurU+tzaSv/w==:117 a=y+pHRDKYf/eurU+tzaSv/w==:17
	a=yPCof4ZbAAAA:8 a=fGidO4j3AiKtNeS3nH0A:9
From: Goffredo Baroncelli <kreijack@libero.it>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, linux-btrfs@vger.kernel.org,
	Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 3/9] btrfs: Move the error logging from find_device() to its
	caller.
Date: Wed, 19 Sep 2018 20:40:34 +0200
Message-Id: <20180919184040.22540-4-kreijack@libero.it>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <20180919184040.22540-1-kreijack@libero.it>
References: <20180919184040.22540-1-kreijack@libero.it>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4wfDPsmObly8e/k5E4XFRJXOI/IWpTHcTuN4PjnH30VL0BdRINHzP/xGM0hUKtYfZBlhbjzxPjkE67N/jK8qyb+JSBdqaurnf+n2/6GHiBl/7CFdEyt5fV
	ri0xX8kfGbURdtJIJyl1wgg5b79eB2nJe081yJPeLyXHTXWthywHYWaCUz46ow6LGTdBqooL/yu+DVMB9xBtM/nGEHEsLnXoHc7LAk+OI7pdebenL8xMWdnr
	zqYdyYzFVOAuub0qdj6027V0y4PMEWaWUINjH8XXK60=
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

The caller knows better if this error is fatal or not, i.e. another disk is
available or not.

This is a preparatory patch.

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/fs/btrfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 4f404f4b2..0cdfaf7c0 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -604,9 +604,6 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
     grub_device_iterate (find_device_iter, &ctx);
   if (!ctx.dev_found)
     {
-      grub_error (GRUB_ERR_BAD_FS,
-		  N_("couldn't find a necessary member device "
-		     "of multi-device filesystem"));
       return NULL;
     }
   data->n_devices_attached++;
@@ -898,6 +895,9 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 		dev = find_device (data, stripe->device_id, j);
 		if (!dev)
 		  {
+		    grub_dprintf ("btrfs",
+				  "couldn't find a necessary member device "
+				  "of multi-device filesystem\n");
 		    err = grub_errno;
 		    grub_errno = GRUB_ERR_NONE;
 		    continue;
-- 
2.19.0


