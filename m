Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OymzI-0005Ma-5F
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2010 10:41:28 -0400
Received: from [140.186.70.92] (port=57843 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OyLIn-0003Co-Lt
	for grub-devel@gnu.org; Wed, 22 Sep 2010 05:07:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <t.frauendorfer@miray.de>) id 1OyLIm-000134-HP
	for grub-devel@gnu.org; Wed, 22 Sep 2010 05:07:45 -0400
Received: from smtprelay02.ispgateway.de ([80.67.18.44]:49041)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <t.frauendorfer@miray.de>) id 1OyLIm-00012N-7q
	for grub-devel@gnu.org; Wed, 22 Sep 2010 05:07:44 -0400
Received: from [87.145.80.71] (helo=[192.168.1.36])
	by smtprelay02.ispgateway.de with esmtpsa (TLSv1:AES256-SHA:256)
	(Exim 4.68) (envelope-from <t.frauendorfer@miray.de>)
	id 1OyLIj-0007o5-QX
	for grub-devel@gnu.org; Wed, 22 Sep 2010 11:07:41 +0200
Message-ID: <4C99C764.2030108@miray.de>
Date: Wed, 22 Sep 2010 11:07:48 +0200
From: Thomas Frauendorfer | Miray Software <t.frauendorfer@miray.de>
User-Agent: Thunderbird 2.0.0.24 (Windows/20100228)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="------------080802030003020906040907"
X-Df-Sender: t.frauendorfer@miray.de
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Mailman-Approved-At: Thu, 23 Sep 2010 10:41:27 -0400
Subject: [PATCH] Workaround for usb boot failure on some mainboards
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 22 Sep 2010 09:07:48 -0000

This is a multi-part message in MIME format.
--------------080802030003020906040907
Content-Type: text/plain; charset=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On some boards, like the AsRock K7S41GX, Grub fails to boot from 
superfloppy fat32 formated usb sticks.

The reason for the boot failure is that  the bios of the  mentioned 
board  replaces byte 0x24 of the bpb with the value 0x00 when it's read 
through the bios function.
In fat16 this byte contains the Disc unit number, so this causes no real 
harm there.
In fat32 this byte is part of the sectors per FAT information, so by 
modifying this value the bios makes Grub unable to read the fat system.

The attached workaround reads the backup bpb information from the  fat32 
filesystem and uses the sectors per fat information stored there.



--------------080802030003020906040907
Content-Type: text/plain;
 name="fat.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="fat.patch"

--- ../grub2-upstream/grub2-upstream/grub-core/fs/fat.c	2010-09-21 12:13:17.154835710 +0200
+++ grub2-merge/grub-core/fs/fat.c	2010-09-22 10:23:27.935482451 +0200
@@ -214,6 +214,29 @@ grub_fat_mount (grub_disk_t disk)
 			    ? grub_le_to_cpu16 (bpb.sectors_per_fat_16)
 			    : grub_le_to_cpu32 (bpb.version_specific.fat32.sectors_per_fat_32))
 			   << data->logical_sector_bits);
+  if (bpb.sectors_per_fat_16)
+    data->sectors_per_fat = grub_le_to_cpu16 (bpb.sectors_per_fat_16) << data->logical_sector_bits;
+  else
+    {
+      /* Workaround for buggy BIOSes which replace offset 0x24 in the bpb 
+         with the drive number. This offset is part of sectors_per_fat_32 in
+         the fat32 structure. 
+         We read the backup bpb (if available) and use the value there */
+      struct grub_fat_bpb backup_bpb;
+      grub_uint32_t backup_bpb_address = grub_le_to_cpu16 (bpb.version_specific.fat32.backup_boot_sector) << data->logical_sector_bits;
+      if (bpb.version_specific.fat32.backup_boot_sector && 
+	  (! grub_disk_read (disk,
+			     backup_bpb_address,
+			     0,
+			     sizeof (backup_bpb),
+			     &backup_bpb)))
+	data->sectors_per_fat = grub_le_to_cpu32 (backup_bpb.version_specific.fat32.sectors_per_fat_32) << data->logical_sector_bits;
+
+      if (data->sectors_per_fat == 0)
+	data->sectors_per_fat = grub_le_to_cpu32 (bpb.version_specific.fat32.sectors_per_fat_32) << data->logical_sector_bits;
+    }
+
+
   if (data->sectors_per_fat == 0)
     goto fail;
 

--------------080802030003020906040907--

