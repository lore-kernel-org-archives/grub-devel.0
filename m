Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1USzhD-0000pe-TA
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2013 21:00:59 -0400
Received: from eggs.gnu.org ([208.118.235.92]:44160)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1USzh9-0000jZ-FT
	for grub-devel@gnu.org; Thu, 18 Apr 2013 21:00:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1USzh6-0007gl-Gx
	for grub-devel@gnu.org; Thu, 18 Apr 2013 21:00:55 -0400
Received: from e7.ny.us.ibm.com ([32.97.182.137]:36172)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1USzh6-0007gc-Br
	for grub-devel@gnu.org; Thu, 18 Apr 2013 21:00:52 -0400
Received: from /spool/local
	by e7.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Thu, 18 Apr 2013 21:00:50 -0400
Received: from d01dlp01.pok.ibm.com (9.56.250.166)
	by e7.ny.us.ibm.com (192.168.1.107) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Thu, 18 Apr 2013 21:00:48 -0400
Received: from d01relay02.pok.ibm.com (d01relay02.pok.ibm.com [9.56.227.234])
	by d01dlp01.pok.ibm.com (Postfix) with ESMTP id 1593038C804D
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 21:00:48 -0400 (EDT)
Received: from d01av03.pok.ibm.com (d01av03.pok.ibm.com [9.56.224.217])
	by d01relay02.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r3J10lgC299506
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 21:00:47 -0400
Received: from d01av03.pok.ibm.com (loopback [127.0.0.1])
	by d01av03.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	r3J10lem031633
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 22:00:47 -0300
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av03.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r3J10k8Q031560
	for <grub-devel@gnu.org>; Thu, 18 Apr 2013 22:00:47 -0300
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id E55831600004; Thu, 18 Apr 2013 21:00:45 -0400 (EDT)
Received: from beren.br.ibm.com (beren.br.ibm.com [9.18.227.100]) by
	imap.linux.ibm.com (Horde Framework) with HTTP;
	Thu, 18 Apr 2013 21:00:45 -0400
Date: Thu, 18 Apr 2013 21:00:45 -0400
Message-ID: <20130418210045.Horde.JKus5pir309RcJc9cUXV-aA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH] Fix ofpathname for sas disks
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_V5FCn5ir309RcJc9cR-1-aA"
MIME-Version: 1.0
X-TM-AS-MML: No
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13041901-5806-0000-0000-000020CA00A5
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
X-List-Received-Date: Fri, 19 Apr 2013 01:00:58 -0000

This message is in MIME format.

--=_V5FCn5ir309RcJc9cR-1-aA
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
Content-Disposition: inline

Hello all,

I found wrong outputs for some sas devices then I made this patch in  
order to fix it. Bellow are the outputs using my patch:

grub-probe -t ieee1275_hints -d /dev/sda
ieee1275//pci@800000020000200/pci@2/pci1014\,02BD@1/disk@200

grub-probe -t ieee1275_hints -d /dev/sdb
ieee1275//pci@800000020000200/pci@2/pci1014\,02BD@1/disk@300

grub-probe -t ieee1275_hints -d /dev/sdf
ieee1275//pci@800000020000204/pci1000\,72@0/sas/disk@50080e5234006000\,1000000000000

grub-probe -t ieee1275_hints -d /dev/sdh
ieee1275//pci@800000020000204/pci1000\,72@0/sas/disk@50080e5234006000\,3000000000000


I checked it against openfirmware and all of them were right now.  
Please, let me know if you find a disk with a wrong ofw output.

--
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group


--=_V5FCn5ir309RcJc9cR-1-aA
Content-Type: text/x-patch; charset=us-ascii;
 name=grub_ofpathname_sas_fix_final.patch
Content-Disposition: attachment;
 filename=grub_ofpathname_sas_fix_final.patch; size=3888

=== modified file 'ChangeLog'
--- ChangeLog	2013-04-17 17:08:31 +0000
+++ ChangeLog	2013-04-19 00:48:38 +0000
@@ -1,3 +1,9 @@
+2013-04-18  Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
+
+	* util/ieee1275/ofpath.c (of_path_of_scsi): Fix path output for sas
+	disks.
+	* util/ieee1275/ofpath.c (check_sas): Get sas_adress info.
+
 2013-04-17  Vladimir Serbinenko  <phcoder@gmail.com>
 
 	* util/grub-mkrescue.in: Add GPT for EFI boot.

=== modified file 'util/ieee1275/ofpath.c'
--- util/ieee1275/ofpath.c	2013-01-13 21:45:16 +0000
+++ util/ieee1275/ofpath.c	2013-04-19 00:32:59 +0000
@@ -324,11 +324,11 @@
 }
 
 static void
-check_sas (char *sysfs_path, int *tgt)
+check_sas (char *sysfs_path, int *tgt, unsigned long int *sas_address)
 {
   char *ed = strstr (sysfs_path, "end_device");
   char *p, *q, *path;
-  char phy[16];
+  char phy[20];
   int fd;
   size_t path_size;
 
@@ -348,16 +348,25 @@
 	       + sizeof ("%s/sas_device/%s/phy_identifier"));
   path = xmalloc (path_size);
   snprintf (path, path_size, "%s/sas_device/%s/phy_identifier", p, ed);
-
   fd = open (path, O_RDONLY);
   if (fd < 0)
     grub_util_error (_("cannot open `%s': %s"), path, strerror (errno));
 
   memset (phy, 0, sizeof (phy));
   read (fd, phy, sizeof (phy));
+  close (fd);
 
   sscanf (phy, "%d", tgt);
 
+  snprintf (path, path_size, "%s/sas_device/%s/sas_address", p, ed);
+  fd = open (path, O_RDONLY);
+  if (fd < 0)
+  grub_util_error (_("cannot open `%s': %s"), path, strerror (errno));
+
+  memset (phy, 0, sizeof (phy));
+  read (fd, phy, sizeof (phy));
+  *sas_address = strtoul (phy, NULL, 16);
+
   free (path);
   free (p);
   close (fd);
@@ -370,13 +379,14 @@
 {
   const char *p, *digit_string, *disk_name;
   int host, bus, tgt, lun;
+  unsigned long int sas_address;
   char *sysfs_path, disk[MAX_DISK_CAT - sizeof ("/fp@0,0")];
   char *of_path;
 
   sysfs_path = block_device_get_sysfs_path_and_link(devicenode);
   p = get_basename (sysfs_path);
   sscanf(p, "%d:%d:%d:%d", &host, &bus, &tgt, &lun);
-  check_sas (sysfs_path, &tgt);
+  check_sas (sysfs_path, &tgt, &sas_address);
 
   if (vendor_is_ATA(sysfs_path))
     {
@@ -417,18 +427,52 @@
     }
   else
     {
-      if (*digit_string == '\0')
-	{
-	  snprintf(disk, sizeof (disk), "/%s@%x,%d", disk_name, tgt, lun);
-	}
+      if (lun == 0)
+        {
+          int sas_id = 0;
+          sas_id = bus << 16 | tgt << 8 | lun;
+
+          if (*digit_string == '\0')
+            {
+              snprintf(disk, sizeof (disk), "/%s@%x", disk_name, sas_id);
+            }
+          else
+            {
+              int part;
+
+              sscanf(digit_string, "%d", &part);
+              snprintf(disk, sizeof (disk),
+                       "/sas/%s@%x:%c", disk_name, sas_id, 'a' + (part - 1));
+            }
+        }
       else
-	{
-	  int part;
-
-	  sscanf(digit_string, "%d", &part);
-	  snprintf(disk, sizeof (disk),
-		   "/%s@%x,%d:%c", disk_name, tgt, lun, 'a' + (part - 1));
-	}
+        {
+          char *lunstr;
+          int lunpart[4];
+
+          lunstr = xmalloc (20);
+
+          lunpart[0] = (lun >> 8) & 0xff;
+          lunpart[1] = lun & 0xff;
+          lunpart[2] = (lun >> 24) & 0xff;
+          lunpart[3] = (lun >> 16) & 0xff;
+
+          sprintf(lunstr, "%02x%02x%02x%02x00000000", lunpart[0], lunpart[1], lunpart[2], lunpart[3]);
+          long int longlun = atol(lunstr);
+
+          if (*digit_string == '\0')
+            {
+              snprintf(disk, sizeof (disk), "/sas/%s@%lx,%lu", disk_name, sas_address, longlun);
+            }
+          else
+            {
+              int part;
+
+              sscanf(digit_string, "%d", &part);
+              snprintf(disk, sizeof (disk),
+                       "/sas/%s@%lx,%lu:%c", disk_name, sas_address, longlun, 'a' + (part - 1));
+            }
+        }
     }
   strcat(of_path, disk);
   return of_path;


--=_V5FCn5ir309RcJc9cR-1-aA--


