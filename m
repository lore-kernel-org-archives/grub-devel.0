Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C2NUI-00064q-Gj
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2004 01:16:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C2NUG-00064c-VT
	for grub-devel@gnu.org; Wed, 01 Sep 2004 01:16:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C2NUG-00064J-Ci
	for grub-devel@gnu.org; Wed, 01 Sep 2004 01:16:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C2NUG-00064G-AJ
	for grub-devel@gnu.org; Wed, 01 Sep 2004 01:16:48 -0400
Received: from [207.217.120.131] (helo=asmtp-a063f29.pas.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C2NPF-0000wS-I4
	for grub-devel@gnu.org; Wed, 01 Sep 2004 01:11:37 -0400
Received: from user-0vvde38.cable.mindspring.com ([63.246.184.104]
	helo=[192.168.0.6])
	by asmtp-a063f29.pas.sa.earthlink.net with asmtp (Exim 4.34)
	id 1C2NPE-0006Er-S5
	for grub-devel@gnu.org; Tue, 31 Aug 2004 22:11:37 -0700
Mime-Version: 1.0 (Apple Message framework v619)
To: grub-devel@gnu.org
Message-Id: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
Content-Type: multipart/mixed; boundary=Apple-Mail-6--255832859
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 1 Sep 2004 00:11:24 -0500
X-Mailer: Apple Mail (2.619)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79025c4972386598fd385ce6f22ce7a309350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.104
Subject: Open Firmware: search devalias children for disks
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
X-List-Received-Date: Wed, 01 Sep 2004 05:16:49 -0000


--Apple-Mail-6--255832859
Content-Transfer-Encoding: 7bit
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed

The current Open Firmware code only examines the devaliases when 
searching for disks present. (In general we probably want to search the 
whole device tree, but this behavior is ok for now.)

However when SCSI disks are present, the devalias is to the SCSI 
controller node, and under that are the block- and byte-oriented 
devices sd and st. Example:
	/bandit/gc/53c94
		/sd@0,0
		/st@0,0

This patch (for comment only right now) allows grub2 to consider the 
children of devaliases when looking for disks, which lets it find the 
sd node above.

grub_ofdisk_open() was modified to avoid resolving aliases by hand; 
OF's open and finddevice do it for us. Also the error checking it was 
doing was a little off.

However, note that I had to comment out the ":0" being appended to the 
device path (e.g. "scsi/sd:0"). I'm still not sure why, but when the 
":0" was present, open and close on the block device would succeed but 
seek failed. :( More investigation may be needed, as I *think* the 
stage1 loader loaded grubof using ":0" in the device name (as seen in 
/chosen/bootpath). But with this patch on top of all the other patches 
I've sent so far, I get the following output:

grub> ls
(scsi/sd) (scsi/sd,0) (scsi/sd,1) (scsi/sd,2) (scsi/sd,3) (scsi/sd,4) 
(scsi/sd,5)
grub> ls (scsi/sd,5)/
lost+found/ dev/ etc/ tmp/ var/ proc/ bin/ boot/ home/ lib/ mnt/ opt/ 
root/ sbin/ usr/ halt

That's pretty good. :)

-Hollis

--Apple-Mail-6--255832859
Content-Transfer-Encoding: 7bit
Content-Type: application/octet-stream; x-unix-mode=0644;
	name="grub-ofdisk-scsi.diff"
Content-Disposition: attachment;
	filename=grub-ofdisk-scsi.diff

Index: disk/powerpc/ieee1275/ofdisk.c
===================================================================
RCS file: /cvsroot/grub/grub2/disk/powerpc/ieee1275/ofdisk.c,v
retrieving revision 1.3
diff -u -r1.3 ofdisk.c
--- disk/powerpc/ieee1275/ofdisk.c	21 Aug 2004 13:54:22 -0000	1.3
+++ disk/powerpc/ieee1275/ofdisk.c	1 Sep 2004 04:57:57 -0000
@@ -30,6 +30,9 @@
     {
       if (! grub_strcmp (alias->type, "block"))
 	hook (alias->name);
+      else if (! grub_strcmp (alias->type, "scsi"))
+	/* SCSI nodes are not type "block", but have block-type children.  */
+	grub_children_iterate (alias->name, dev_iterate);
       return 0;
     }
 
@@ -40,40 +43,34 @@
 static grub_err_t
 grub_ofdisk_open (const char *name, grub_disk_t disk)
 {
-  grub_ieee1275_phandle_t devalias;
   grub_ieee1275_phandle_t dev;
   grub_ieee1275_ihandle_t dev_ihandle = 0;
   char *devpath = 0;
   /* XXX: This should be large enough for any possible case.  */
   char prop[64];
-  grub_size_t pathlen;
   int actual;
 
-  if (grub_ieee1275_finddevice ("/aliases", &devalias))
-    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Can't read the aliases");
-  
-  grub_ieee1275_get_property_length (devalias, name, &pathlen);
-  devpath = grub_malloc (pathlen);
-  if (! devpath)
-    return grub_errno;
-
-  if (grub_ieee1275_get_property (devalias, name, devpath, pathlen, &actual))
-    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "No such device alias");
-
   /* To access the complete disk add `:0'.  */
-  grub_strcat (devpath, ":0");
+  devpath = grub_strndup(name, grub_strlen(devpath) + 2);
+  //grub_strcat (devpath, ":0");
+
   grub_ieee1275_open (devpath, &dev_ihandle);
-  if (! dev_ihandle)
-    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Can't open device");
-  
-  if (grub_ieee1275_finddevice (devpath, &dev))
+  if (dev_ihandle == 0)
+    {
+      grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Can't open device");
+      goto fail;
+    }
+
+  grub_ieee1275_finddevice(devpath, &dev);
+  if (dev == -1)
     {
       grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Can't read device properties");
       goto fail;
     }
 
-  if (grub_ieee1275_get_property (dev, "device_type", prop, sizeof (prop),
-				  &actual))
+  grub_ieee1275_get_property (dev, "device_type", prop, sizeof (prop),
+				  &actual);
+  if (actual == -1)
     {
       grub_error (GRUB_ERR_BAD_DEVICE, "Can't read the device type");
       goto fail;
@@ -99,7 +96,7 @@
   disk->data = (void *) dev_ihandle;
 
  fail:
-  if (grub_errno)
+  if (grub_errno && (dev_ihandle != 0))
     grub_ieee1275_close (dev_ihandle);
   grub_free (devpath);
   return grub_errno;
Index: kern/powerpc/ieee1275/openfw.c
===================================================================
RCS file: /cvsroot/grub/grub2/kern/powerpc/ieee1275/openfw.c,v
retrieving revision 1.2
diff -u -r1.2 openfw.c
--- kern/powerpc/ieee1275/openfw.c	4 Apr 2004 13:46:02 -0000	1.2
+++ kern/powerpc/ieee1275/openfw.c	1 Sep 2004 04:57:57 -0000
@@ -23,6 +23,60 @@
 #include <grub/mm.h>
 #include <grub/machine/ieee1275.h>
 
+/* Walk children of 'devpath', calling hook for each.  */
+grub_err_t
+grub_children_iterate (char *devpath,
+		  int (*hook) (struct grub_ieee1275_devalias *alias))
+{
+  grub_ieee1275_phandle_t dev;
+  grub_ieee1275_phandle_t child;
+  struct grub_ieee1275_devalias alias;
+
+  grub_ieee1275_finddevice (devpath, &dev);
+  if (dev == -1)
+    return grub_error(GRUB_ERR_UNKNOWN_DEVICE, "Unknown device");
+
+  grub_ieee1275_child (dev, &child);
+  if (child == -1)
+    return grub_error(GRUB_ERR_BAD_DEVICE, "Device has no children");
+
+  do
+    {
+      char childtype[64];
+      char childpath[64];
+      char childname[64];
+      char fullname[64];
+      int actual;
+
+      grub_ieee1275_get_property (child, "device_type", &childtype,
+				  sizeof childtype, &actual);
+      if (actual == -1)
+	continue;
+
+      grub_ieee1275_package_to_path (child, childpath, sizeof childpath,
+      				     &actual);
+      if (actual == -1)
+	continue;
+
+      grub_ieee1275_get_property (child, "name", &childname,
+				  sizeof childname, &actual);
+      if (actual == -1)
+	continue;
+
+      grub_strcpy(fullname, devpath);
+      grub_strcat(fullname, "/");
+      grub_strcat(fullname, childname);
+
+      alias.type = childtype;
+      alias.path = childpath;
+      alias.name = fullname;
+      hook (&alias);
+    }
+  while (grub_ieee1275_peer (child, &child));
+
+  return 0;
+}
+
 /* Iterate through all device aliasses.  Thisfunction can be used to
    find a device of a specific type.  */
 grub_err_t
Index: include/grub/powerpc/ieee1275/ieee1275.h
===================================================================
RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/ieee1275.h,v
retrieving revision 1.3
diff -u -r1.3 ieee1275.h
--- include/grub/powerpc/ieee1275/ieee1275.h    27 Jul 2004 17:47:37 -0000      
1.3
+++ include/grub/powerpc/ieee1275/ieee1275.h    1 Sep 2004 05:05:51 -0000
@@ -95,6 +96,8 @@
 
 grub_err_t EXPORT_FUNC(grub_devalias_iterate)
      (int (*hook) (struct grub_ieee1275_devalias *alias));
+grub_err_t EXPORT_FUNC(grub_children_iterate) (char *devpath,
+     int (*hook) (struct grub_ieee1275_devalias *alias));
 
 
 #endif /* ! GRUB_IEEE1275_MACHINE_HEADER */

--Apple-Mail-6--255832859--



