Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CDZFq-00050O-3P
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2004 22:04:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CDZFo-0004yI-1V
	for grub-devel@gnu.org; Fri, 01 Oct 2004 22:04:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CDZFn-0004xh-Ai
	for grub-devel@gnu.org; Fri, 01 Oct 2004 22:04:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CDZFn-0004xL-0u
	for grub-devel@gnu.org; Fri, 01 Oct 2004 22:04:07 -0400
Received: from [207.217.120.18] (helo=goose.mail.pas.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CDZ8s-0000Xy-Is
	for grub-devel@gnu.org; Fri, 01 Oct 2004 21:56:58 -0400
Received: from user-0vvde2s.cable.mindspring.com ([63.246.184.92]
	helo=[192.168.0.2])
	by goose.mail.pas.earthlink.net with esmtp (Exim 3.33 #1)
	id 1CDZ8q-0002Yq-00
	for grub-devel@gnu.org; Fri, 01 Oct 2004 18:56:56 -0700
Date: Fri, 1 Oct 2004 20:59:12 -0500 (CDT)
From: Hollis Blanchard <hollis@penguinppc.org>
X-X-Sender: hollis@localhost.localdomain
To: grub-devel@gnu.org
Message-ID: <Pine.LNX.4.44.0410012051570.11723-100000@localhost.localdomain>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
Subject: [ppc patch] support SCSI disks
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
X-List-Received-Date: Sat, 02 Oct 2004 02:04:08 -0000

This patch allows grub2 to find SCSI disks. Please apply.

2004-10-01	Hollis Blanchard	<hollis@penguinppc.org>

	* disk/powerpc/ieee1275/ofdisk.c (grub_ofdisk_iterate):
	call grub_children_iterate for device nodes of type `scsi'.
	(grub_ofdisk_open): remove manual device alias resolution.
	Fix memory leak when device cannot be opened.
	Fix error checking after grub_ieee1275_get_property.
	* include/grub/powerpc/ieee1275/ieee1275.h 
	(grub_children_iterate): new prototype.
	* kern/powerpc/ieee1275/openfw.c (grub_children_iterate):
	new function.

Index: disk/powerpc/ieee1275/ofdisk.c
===================================================================
RCS file: /cvsroot/grub/grub2/disk/powerpc/ieee1275/ofdisk.c,v
retrieving revision 1.3
diff -u -r1.3 ofdisk.c
--- disk/powerpc/ieee1275/ofdisk.c	21 Aug 2004 13:54:22 -0000	1.3
+++ disk/powerpc/ieee1275/ofdisk.c	2 Oct 2004 01:49:35 -0000
@@ -30,6 +30,9 @@
     {
       if (! grub_strcmp (alias->type, "block"))
 	hook (alias->name);
+      else if (! grub_strcmp (alias->type, "scsi"))
+	/* SCSI nodes are not type "block", but have block-type children.  */
+	grub_children_iterate (alias->name, dev_iterate);
       return 0;
     }
 
@@ -49,22 +52,18 @@
   grub_size_t pathlen;
   int actual;
 
-  if (grub_ieee1275_finddevice ("/aliases", &devalias))
-    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Can't read the aliases");
-  
-  grub_ieee1275_get_property_length (devalias, name, &pathlen);
-  devpath = grub_malloc (pathlen);
+  devpath = grub_strndup (name, grub_strlen (devpath) + 2);
   if (! devpath)
     return grub_errno;
 
-  if (grub_ieee1275_get_property (devalias, name, devpath, pathlen, &actual))
-    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "No such device alias");
-
   /* To access the complete disk add `:0'.  */
   grub_strcat (devpath, ":0");
   grub_ieee1275_open (devpath, &dev_ihandle);
   if (! dev_ihandle)
-    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Can't open device");
+    {
+      grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Can't open device");
+      goto fail;
+    }
   
   if (grub_ieee1275_finddevice (devpath, &dev))
     {
@@ -72,8 +71,9 @@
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
@@ -99,7 +99,7 @@
   disk->data = (void *) dev_ihandle;
 
  fail:
-  if (grub_errno)
+  if (grub_errno && dev_ihandle)
     grub_ieee1275_close (dev_ihandle);
   grub_free (devpath);
   return grub_errno;
Index: include/grub/powerpc/ieee1275/ieee1275.h
===================================================================
RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/ieee1275.h,v
retrieving revision 1.4
diff -u -r1.4 ieee1275.h
--- include/grub/powerpc/ieee1275/ieee1275.h	14 Sep 2004 08:56:51 -0000	1.4
+++ include/grub/powerpc/ieee1275/ieee1275.h	2 Oct 2004 01:49:35 -0000
@@ -96,6 +96,8 @@
 
 grub_err_t EXPORT_FUNC(grub_devalias_iterate)
      (int (*hook) (struct grub_ieee1275_devalias *alias));
+grub_err_t EXPORT_FUNC(grub_children_iterate) (char *devpath,
+     int (*hook) (struct grub_ieee1275_devalias *alias));
 
 
 #endif /* ! GRUB_IEEE1275_MACHINE_HEADER */
Index: kern/powerpc/ieee1275/openfw.c
===================================================================
RCS file: /cvsroot/grub/grub2/kern/powerpc/ieee1275/openfw.c,v
retrieving revision 1.2
diff -u -r1.2 openfw.c
--- kern/powerpc/ieee1275/openfw.c	4 Apr 2004 13:46:02 -0000	1.2
+++ kern/powerpc/ieee1275/openfw.c	2 Oct 2004 01:49:35 -0000
@@ -23,6 +23,59 @@
 #include <grub/mm.h>
 #include <grub/machine/ieee1275.h>
 
+/* Walk children of 'devpath', calling hook for each.  */
+grub_err_t
+grub_children_iterate (char *devpath,
+		  int (*hook) (struct grub_ieee1275_devalias *alias))
+{
+  grub_ieee1275_phandle_t dev;
+  grub_ieee1275_phandle_t child;
+
+  grub_ieee1275_finddevice (devpath, &dev);
+  if (dev == -1)
+    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "Unknown device");
+
+  grub_ieee1275_child (dev, &child);
+  if (child == -1)
+    return grub_error (GRUB_ERR_BAD_DEVICE, "Device has no children");
+
+  do
+    {
+      /* XXX: Don't use hardcoded path lengths.  */
+      char childtype[64];
+      char childpath[64];
+      char childname[64];
+      char fullname[64];
+      struct grub_ieee1275_devalias alias;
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
+      grub_sprintf(fullname, "%s/%s", devpath, childname);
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



