Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtJgr-0000Q3-Ec
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 08:23:49 -0400
Received: from [140.186.70.92] (port=59432 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtJgi-0000Pm-Pk
	for grub-devel@gnu.org; Wed, 08 Sep 2010 08:23:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OtJgh-00021b-60
	for grub-devel@gnu.org; Wed, 08 Sep 2010 08:23:40 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:38268)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OtJgg-00021T-Sn
	for grub-devel@gnu.org; Wed, 08 Sep 2010 08:23:39 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OtJgf-00072Y-4W
	for grub-devel@gnu.org; Wed, 08 Sep 2010 12:23:37 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OtJge-00080a-00; Wed, 08 Sep 2010 13:23:36 +0100
Date: Wed, 8 Sep 2010 13:23:36 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100908122336.GL21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] Smarter EFI prefix handling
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
X-List-Received-Date: Wed, 08 Sep 2010 12:23:47 -0000

The install branch right now suffers from an interesting problem on EFI
systems.  The EFI System Partition doesn't necessarily contain GRUB
modules; the way it's set up right now is that the ESP is mounted on
/efi and GRUB modules are in their usual place in /boot/grub.  This
means that if prefix is empty then our initialisation code will default
to setting it to the ESP, which is not going to work properly.

It seems to me that the obvious way to deal with this is to try to unify
it with how PC BIOS systems behave: use a UUID to find /boot/grub,
unless the drive where core.img is installed is the same drive as that
containing /boot/grub in which case we can optimise away the costly UUID
search by simply hardcoding the partition number.

In the BIOS case, grub-setup is responsible for filling in the partition
number.  There's no grub-setup on EFI, though, and it seems overkill to
create one, so it seems best for grub-install to just set an appropriate
prefix.  This means that we need a prefix notation for "partition number
N on the same drive as core.img".  As it happens, I created such a
notation a while back to address problems with nested partitions:

2010-06-17  Colin Watson  <cjwatson@ubuntu.com>

	Fix i386-pc prefix handling with nested partitions (Debian bug
	#585068).  Note that the case where the core image is booted using
	multiboot and relocated from its original location still requires
	more work.

	* kern/i386/pc/init.c (make_install_device): If the prefix starts
	with "(,", fill the boot drive in between those two characters, but
	expect that a full partition specification including partition map
	names will follow.
	* util/i386/pc/grub-setup.c (setup): Unless an explicit prefix was
	specified, write a prefix without the drive name but including a
	full partition specification.

So, in the cause of platform unification, I suggest that we support the
same scheme on EFI.  Patch follows:

2010-09-08  Colin Watson  <cjwatson@ubuntu.com>

	* grub-core/kern/efi/init.c (grub_efi_set_prefix): If the prefix
	starts with "(,", fill the drive containing the loaded image in
	between those two characters, but expect that a full partition
	specification including partition map names will follow.

=== modified file 'grub-core/kern/efi/init.c'
--- grub-core/kern/efi/init.c	2010-07-02 12:42:18 +0000
+++ grub-core/kern/efi/init.c	2010-09-08 12:03:04 +0000
@@ -66,10 +66,33 @@ grub_efi_set_prefix (void)
       path = grub_strdup (pptr);
   }
 
-  if (!device || !path)
+  if ((!device || device[0] == ',' || !device[0]) || !path)
     image = grub_efi_get_loaded_image (grub_efi_image_handle);
-  if (image && !device)
-    device = grub_efidisk_get_device_name (image->device_handle);
+  if (image)
+    {
+      if (!device)
+	device = grub_efidisk_get_device_name (image->device_handle);
+      else if (device[0] == ',' || !device[0])
+	{
+	  /* We have a partition, but still need to fill in the drive.  */
+	  char *image_device, *comma, *new_device;
+
+	  image_device = grub_efidisk_get_device_name (image->device_handle);
+	  comma = grub_strchr (image_device, ',');
+	  if (comma)
+	    {
+	      char *drive = grub_strndup (image_device, comma - image_device);
+	      new_device = grub_xasprintf ("%s%s", drive, device);
+	      grub_free (drive);
+	    }
+	  else
+	    new_device = grub_xasprintf ("%s%s", image_device, device);
+
+	  grub_free (image_device);
+	  grub_free (device);
+	  device = new_device;
+	}
+    }
 
   if (image && !path)
     {

We could then make the following change to the unified grub-install in
the install branch:

=== modified file 'util/grub-install.in'
--- util/grub-install.in	2010-09-08 12:07:21 +0000
+++ util/grub-install.in	2010-09-08 12:20:44 +0000
@@ -498,6 +498,7 @@ if [ "x${devabstraction_module}" = "x" ]
     grub_drive="`$grub_probe --target=drive --device ${grub_device}`" || exit 1
 
     # Strip partition number
+    grub_partition="`echo ${grub_drive} | sed -e 's/^[^,]*,//; s/)$//'`"
     grub_drive="`echo ${grub_drive} | sed -e s/,[a-z0-9,]*//g`"
     if [ "$disk_module" = ata ] ; then
         # generic method (used on coreboot and ata mod)
@@ -520,6 +521,10 @@ if [ "x${devabstraction_module}" = "x" ]
 	echo 'set prefix=($root)'"${relative_grubdir}" >> ${grubdir}/load.cfg
 	config_opt="-c ${grubdir}/load.cfg "
         modules="$modules search_fs_uuid"
+    elif [ "x$platform" = xefi ]; then
+        # No grub-setup, so we need to hardcode the partition number in the
+        # core image's prefix.
+        prefix_drive="(,$grub_partition)"
     fi
 else
     prefix_drive=`$grub_probe --target=drive --device ${grub_device}` || exit 1

What do you think?

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

