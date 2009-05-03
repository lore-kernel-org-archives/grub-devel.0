Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0cSv-0004HJ-E4
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 10:14:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0cSt-0004GZ-Eo
	for grub-devel@gnu.org; Sun, 03 May 2009 10:14:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0cSp-0004Dx-2g
	for grub-devel@gnu.org; Sun, 03 May 2009 10:14:47 -0400
Received: from [199.232.76.173] (port=45584 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0cSo-0004Dn-P1
	for grub-devel@gnu.org; Sun, 03 May 2009 10:14:42 -0400
Received: from clegg.madduck.net ([193.242.105.96]:43076)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <madduck@piper.oerlikon.madduck.net>)
	id 1M0cSo-0003oS-Ai
	for grub-devel@gnu.org; Sun, 03 May 2009 10:14:42 -0400
Received: from piper.oerlikon.madduck.net (piper.oerlikon.madduck.net
	[IPv6:2001:41e0:ff12:0:211:2fff:fe6b:c869])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(Client CN "piper.oerlikon.madduck.net",
	Issuer "CAcert Class 3 Root" (verified OK))
	by clegg.madduck.net (postfix) with ESMTPS id 7037B1D40A0;
	Sun,  3 May 2009 16:14:03 +0200 (CEST)
Received: by piper.oerlikon.madduck.net (Postfix, from userid 1000)
	id 3DB2C44B6; Sun,  3 May 2009 16:14:02 +0200 (CEST)
From: "martin f. krafft" <madduck@madduck.net>
To: grub-devel@gnu.org
Date: Sun,  3 May 2009 16:14:02 +0200
Message-Id: <1241360042-19913-1-git-send-email-madduck@madduck.net>
X-Mailer: git-send-email 1.6.2.4
X-Virus-Scanned: ClamAV 0.94.2/9320/Sun May 3 08:19:28 2009 on
	clegg.madduck.net
X-Virus-Status: Clean
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: "martin f. krafft" <madduck@madduck.net>
Subject: [PATCH] add disk name to scanning debug output
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 03 May 2009 14:14:47 -0000

Signed-off-by: martin f. krafft <madduck@madduck.net>
---
 disk/raid.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/disk/raid.c b/disk/raid.c
index 2b3130b..8b026cd 100644
--- a/disk/raid.c
+++ b/disk/raid.c
@@ -598,7 +598,7 @@ grub_raid_scan_device (int head_only)
       struct grub_raid_array array;
       struct grub_raid *p;
 
-      grub_dprintf ("raid", "Scanning for RAID devices\n");
+      grub_dprintf ("raid", "Scanning for RAID devices on disk %s\n", name);
 
       disk = grub_disk_open (name);
       if (!disk)
-- 
1.6.2.4



