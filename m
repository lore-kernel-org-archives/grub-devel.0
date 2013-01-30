Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U0VZx-000829-5Z
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2013 06:11:45 -0500
Received: from eggs.gnu.org ([208.118.235.92]:52136)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1U0VZu-00081k-SX
	for grub-devel@gnu.org; Wed, 30 Jan 2013 06:11:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1U0VZt-0001Np-P2
	for grub-devel@gnu.org; Wed, 30 Jan 2013 06:11:42 -0500
Received: from mail-lb0-f172.google.com ([209.85.217.172]:45969)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1U0VZt-0001Ni-HN
	for grub-devel@gnu.org; Wed, 30 Jan 2013 06:11:41 -0500
Received: by mail-lb0-f172.google.com with SMTP id n8so2001695lbj.17
	for <grub-devel@gnu.org>; Wed, 30 Jan 2013 03:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:from:to:subject:date:message-id:x-mailer;
	bh=pq0/G4EXx86BPn6NHqrs6oJ0+zHU+bMzeD1Kyjg9vpA=;
	b=cdhJ0EO7ZIMoXsBOKqjRCvMdlnsWTQybwPxeIplV6k4dqA8vQQLRe89OcLK1D7qkzn
	+YtocVAd/iN0NiMzc5LxzRn0s9ndavW8UjqOYdRgWpDRfudUbnot2hmseDMroP8vZA1d
	SOpaCVya2y5JZylHBZIGn+RpUpbHHCVn/UgbhSOPnHgbZ0af1gchuEE9+NUeLwyVScpP
	sH+YlRbGfmpulXG0Bi+x5advjgtJABoWnrFn8qpRivOGtLm2tGJA7R4fQ89AlvircBNK
	yi36evTt/pHTY+NkXgitbxco0n/TumAQnNGKFLpF+QMspAC7sBal0Bym/PQ+iz8pU0bx
	8wRg==
X-Received: by 10.112.16.42 with SMTP id c10mr1762100lbd.94.1359543869720;
	Wed, 30 Jan 2013 03:04:29 -0800 (PST)
Received: from localhost.localdomain (ppp91-78-198-46.pppoe.mtu-net.ru.
	[91.78.198.46])
	by mx.google.com with ESMTPS id ie3sm587625lab.4.2013.01.30.03.04.28
	(version=TLSv1.2 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Wed, 30 Jan 2013 03:04:28 -0800 (PST)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] fix memory leak in grub_efidisk_get_device_name()
Date: Wed, 30 Jan 2013 15:04:21 +0400
Message-Id: <1359543861-2251-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.7.10.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.172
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
X-List-Received-Date: Wed, 30 Jan 2013 11:11:43 -0000

Free dup_dp also in case get_diskname_from_path() fails.

Signed-off-by: Andrey Borzenkov <arvidjaar@gmail.com>

---
 ChangeLog                    |    5 +++++
 grub-core/disk/efi/efidisk.c |    5 ++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/ChangeLog b/ChangeLog
index e5b71cf..a73d694 100644
--- a/ChangeLog
+++ b/ChangeLog
@@ -1,3 +1,8 @@
+2013-01-27  Andrey Borzenkov <arvidjaar@gmail.com>
+
+	* grub-core/disk/efi/efidisk.c(grub_efidisk_get_device_name): Fix
+	memory leak if device name is not found.
+
 2013-01-30  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* grub-core/fs/xfs.c (grub_xfs_read_block): Fix computation in presence
diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
index 98cd226..19c5923 100644
--- a/grub-core/disk/efi/efidisk.c
+++ b/grub-core/disk/efi/efidisk.c
@@ -797,7 +797,10 @@ grub_efidisk_get_device_name (grub_efi_handle_t *handle)
       dup_ldp->length[1] = 0;
 
       if (!get_diskname_from_path (dup_dp, device_name))
-	return 0;
+	{
+	  grub_free (dup_dp);
+	  return 0;
+	}
       parent = grub_disk_open (device_name);
       grub_free (dup_dp);
 
-- 
tg: (4b9ea2e..) u/efi-dup_dp (depends on: master)

