Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TxiKH-0001ga-33
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2013 13:12:01 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33857)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TxiKC-0001fI-Cq
	for grub-devel@gnu.org; Tue, 22 Jan 2013 13:11:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TxiK8-0000PX-Pn
	for grub-devel@gnu.org; Tue, 22 Jan 2013 13:11:56 -0500
Received: from e7.ny.us.ibm.com ([32.97.182.137]:42822)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TxiK8-0000P9-ME
	for grub-devel@gnu.org; Tue, 22 Jan 2013 13:11:52 -0500
Received: from /spool/local
	by e7.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Tue, 22 Jan 2013 13:11:50 -0500
Received: from d01dlp03.pok.ibm.com (9.56.250.168)
	by e7.ny.us.ibm.com (192.168.1.107) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 22 Jan 2013 13:11:44 -0500
Received: from d01relay03.pok.ibm.com (d01relay03.pok.ibm.com [9.56.227.235])
	by d01dlp03.pok.ibm.com (Postfix) with ESMTP id C3A18C90073
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 13:11:42 -0500 (EST)
Received: from d01av01.pok.ibm.com (d01av01.pok.ibm.com [9.56.224.215])
	by d01relay03.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r0MIBgsd287126
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 13:11:42 -0500
Received: from d01av01.pok.ibm.com (loopback [127.0.0.1])
	by d01av01.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	r0MIBgcY011166
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 13:11:42 -0500
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av01.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r0MIBgMs011158
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 13:11:42 -0500
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 1B4EC16014AB; Tue, 22 Jan 2013 13:11:42 -0500 (EST)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.235.38]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Tue, 22 Jan 2013 13:11:42 -0500
Date: Tue, 22 Jan 2013 13:11:41 -0500
Message-ID: <20130122131141.Horde.NlLhM5ir309Q-tZd0FiTDCA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] Display the sector size
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_NBUz0pir309Q-tZd0CtzDCA"
MIME-Version: 1.0
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13012218-5806-0000-0000-00001E99DF2F
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.137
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
X-List-Received-Date: Tue, 22 Jan 2013 18:11:59 -0000

This message is in MIME format.

--=_NBUz0pir309Q-tZd0CtzDCA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hi all,

What about show the disk sector size with the disk info?

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group

--=_NBUz0pir309Q-tZd0CtzDCA
Content-Type: text/x-patch; charset=us-ascii;
 name=grub_display_sector_size.patch
Content-Disposition: attachment; filename=grub_display_sector_size.patch;
 size=1058

=== modified file 'ChangeLog'
--- ChangeLog	2013-01-22 17:54:34 +0000
+++ ChangeLog	2013-01-22 17:59:00 +0000
@@ -1,5 +1,10 @@
 2013-01-22  Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
 
+	* grub-core/normal/misc.c (grub_normal_print_device_info): Display
+	the sector size.
+
+2013-01-22  Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
+
 	Support Openfirmware disks with non-512B sectors.
 
 	* grub-core/disk/ieee1275/ofdisk.c (grub_ofdisk_open): Get the block

=== modified file 'grub-core/normal/misc.c'
--- grub-core/normal/misc.c	2012-05-23 07:10:56 +0000
+++ grub-core/normal/misc.c	2013-01-22 17:55:49 +0000
@@ -119,6 +119,10 @@
       if (dev->disk->partition)
 	grub_printf (_(" - Partition start at %llu"),
 		     (unsigned long long) grub_partition_get_start (dev->disk->partition));
+      
+      if (dev->disk->log_sector_size != 0)
+        grub_printf (_(" - Sector size %u"), 1 << dev->disk->log_sector_size);
+
       if (grub_disk_get_size (dev->disk) == GRUB_DISK_SIZE_UNKNOWN)
 	grub_puts_ (N_(" - Total size unknown"));
       else


--=_NBUz0pir309Q-tZd0CtzDCA--


