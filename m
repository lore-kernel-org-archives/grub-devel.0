Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UIKCO-0008Ur-0v
	for mharc-grub-devel@gnu.org; Wed, 20 Mar 2013 10:41:04 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38987)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@iriserv.iradimed.com>) id 1UIKCF-0008Mi-UY
	for grub-devel@gnu.org; Wed, 20 Mar 2013 10:41:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@iriserv.iradimed.com>) id 1UIKCC-0003th-IG
	for grub-devel@gnu.org; Wed, 20 Mar 2013 10:40:55 -0400
Received: from rrcs-67-78-168-186.se.biz.rr.com ([67.78.168.186]:55723
	helo=iriserv.iradimed.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@iriserv.iradimed.com>) id 1UIKCC-0003om-D5
	for grub-devel@gnu.org; Wed, 20 Mar 2013 10:40:52 -0400
Received: by iriserv.iradimed.com (Postfix, from userid 1000)
	id 00AA942DD2; Wed, 20 Mar 2013 10:15:58 -0400 (EDT)
From: Phillip Susi <psusi@ubuntu.com>
To: grub-devel@gnu.org
Subject: Do not use O_SYNC
In-Reply-To: <511D4CAE.1060403@ubuntu.com>
Message-Id: <20130320141559.00AA942DD2@iriserv.iradimed.com>
Date: Wed, 20 Mar 2013 10:15:58 -0400 (EDT)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 67.78.168.186
Cc: phcoder@gmail.com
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
X-List-Received-Date: Wed, 20 Mar 2013 14:41:02 -0000

revno: 164
committer: Phillip Susi <psusi@ubuntu.com>
branch nick: raring
timestamp: Wed 2013-03-20 10:00:03 -0400
message:
  Do not use O_SYNC

  The disk was being opened with O_SYNC, and written to one sector
  at a time.  This has a huge time penalty, causing at least one
  revolution of the disk per sector written.
diff:
=== modified file 'grub-core/kern/emu/hostdisk.c'
--- grub-core/kern/emu/hostdisk.c       2012-09-27 16:16:51 +0000
+++ grub-core/kern/emu/hostdisk.c       2013-03-20 14:00:03 +0000
@@ -848,9 +848,6 @@
 #ifdef O_LARGEFILE
   flags |= O_LARGEFILE;
 #endif
-#ifdef O_SYNC
-  flags |= O_SYNC;
-#endif
 #ifdef O_FSYNC
   flags |= O_FSYNC;
 #endif

