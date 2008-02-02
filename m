Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JLIDN-0004ae-Md
	for mharc-grub-devel@gnu.org; Sat, 02 Feb 2008 08:15:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JLIDM-0004Yo-5R
	for grub-devel@gnu.org; Sat, 02 Feb 2008 08:15:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JLIDK-0004Y2-UB
	for grub-devel@gnu.org; Sat, 02 Feb 2008 08:15:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JLIDK-0004Xz-Nm
	for grub-devel@gnu.org; Sat, 02 Feb 2008 08:15:22 -0500
Received: from ti-out-0910.google.com ([209.85.142.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JLIDJ-0004AT-2V
	for grub-devel@gnu.org; Sat, 02 Feb 2008 08:15:22 -0500
Received: by ti-out-0910.google.com with SMTP id a20so19257tia.10
	for <grub-devel@gnu.org>; Sat, 02 Feb 2008 05:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=hVrP3am17vciXjx94UhmgtOoZdrtE/9sdvBVe1RVg14=;
	b=QKtXF90gEEYXtNC3PPZhqjzzcA4EuT+CreqTLnpLOkG9NF17ETOr0METQnIO2tFmxLG+X9nB5pUHzcWpKyMJyPOXCmphBtyFK3zHFp2YqH6fYWL387/uyFtHG1R2ogJs9VL8e5cnpJ5FZGC/dQQRQK358nlUI7E6apKcMavTC+s=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=pdrBv6CH7zh0uPJoyIqkEmbmyfJRRZWrtOzztOEIsBMHqWEuCxuJL4ka/rXEAGJ9JC/sAp9mWN8+CFAkOSeJLbGQ0Hw3rWAzvu2vF5KqpDTRtckx+DiyR2ECq6ZQhMBOzU2ifjdl4m1IaWV735xp/b4bbdAVPw9bU8RWWmt2seA=
Received: by 10.110.8.5 with SMTP id 5mr2686786tih.4.1201958112606;
	Sat, 02 Feb 2008 05:15:12 -0800 (PST)
Received: by 10.110.31.8 with HTTP; Sat, 2 Feb 2008 05:15:12 -0800 (PST)
Message-ID: <ca0f59980802020515t70f73024g344fab02a9de6ee9@mail.gmail.com>
Date: Sat, 2 Feb 2008 21:15:12 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: [PATCH] support joliet extension in iso9660 filesystem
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
X-List-Received-Date: Sat, 02 Feb 2008 13:15:24 -0000

Hi,

This patch add joliet extension support for iso9660.

2008-02-02  Bean  <bean123ch@gmail.com>

	* fs/iso9660.c (GRUB_ISO9660_VOLDESC_BOOT): New macro.
	(GRUB_ISO9660_VOLDESC_PRIMARY): Likewise.
	(GRUB_ISO9660_VOLDESC_SUPP): Likewise.
	(GRUB_ISO9660_VOLDESC_PART): Likewise.
	(GRUB_ISO9660_VOLDESC_END): Likewise.
	(grub_iso9660_primary_voldesc): New member escape.
	(grub_iso9660_data): New member joliet.
	(grub_iso9660_convert_string): New function.
	(grub_iso9660_mount): Detect joliet extension.
	(grub_iso9660_iterate_dir): Convert filename when joliet is detected.
	(grub_iso9660_iso9660_label): Likewise.

diff --git a/fs/iso9660.c b/fs/iso9660.c
index 15ce51d..b1562a7 100644
--- a/fs/iso9660.c
+++ b/fs/iso9660.c
@@ -38,6 +38,12 @@
 #define GRUB_ISO9660_RR_DOT		2
 #define GRUB_ISO9660_RR_DOTDOT		4

+#define GRUB_ISO9660_VOLDESC_BOOT	0
+#define GRUB_ISO9660_VOLDESC_PRIMARY	1
+#define GRUB_ISO9660_VOLDESC_SUPP	2
+#define GRUB_ISO9660_VOLDESC_PART	3
+#define GRUB_ISO9660_VOLDESC_END	255
+
 /* The head of a volume descriptor.  */
 struct grub_iso9660_voldesc
 {
@@ -67,11 +73,13 @@ struct grub_iso9660_primary_voldesc
   struct grub_iso9660_voldesc voldesc;
   grub_uint8_t unused1[33];
   grub_uint8_t volname[32];
-  grub_uint8_t unused2[60];
+  grub_uint8_t unused2[16];
+  grub_uint8_t escape[32];
+  grub_uint8_t unused3[12];
   grub_uint32_t path_table_size;
-  grub_uint8_t unused3[4];
+  grub_uint8_t unused4[4];
   grub_uint32_t path_table;
-  grub_uint8_t unused4[12];
+  grub_uint8_t unused5[12];
   struct grub_iso9660_dir rootdir;
 } __attribute__ ((packed));

@@ -115,6 +123,7 @@ struct grub_iso9660_data
   unsigned int length;
   int rockridge;
   int susp_skip;
+  int joliet;
 };

 struct grub_fshelp_node
@@ -197,6 +206,23 @@ grub_iso9660_susp_iterate (struct grub_iso9660_data *data,
   return 0;
 }

+static grub_uint8_t *
+grub_iso9660_convert_string (grub_uint16_t *us, int len)
+{
+  grub_uint8_t *p;
+  int i;
+
+  p = grub_malloc (len * 4 + 1);
+  if (! p)
+    return p;
+
+  for (i=0; i<len; i++)
+    us[i] = grub_be_to_cpu16 (us[i]);
+
+  *grub_utf16_to_utf8 (p, us, len) = '\0';
+
+  return p;
+}

 static struct grub_iso9660_data *
 grub_iso9660_mount (grub_disk_t disk)
@@ -207,6 +233,8 @@ grub_iso9660_mount (grub_disk_t disk)
   int sua_size;
   char *sua;
   struct grub_iso9660_susp_entry *entry;
+  struct grub_iso9660_primary_voldesc voldesc;
+  int sec;

   auto grub_err_t susp_iterate (struct grub_iso9660_susp_entry *);

@@ -226,34 +254,51 @@ grub_iso9660_mount (grub_disk_t disk)
   if (! data)
     return 0;

+  data->disk = disk;
+  data->rockridge = 0;
+  data->joliet = 0;
+
+  sec = 16;
+  do
+    {
+      int is_copy = 0;
+
   /* Read the superblock.  */
-  if (grub_disk_read (disk, 16 << GRUB_ISO9660_LOG2_BLKSZ, 0,
+      if (grub_disk_read (disk, sec << GRUB_ISO9660_LOG2_BLKSZ, 0,
 		      sizeof (struct grub_iso9660_primary_voldesc),
-		      (char *) &data->voldesc))
+                          (char *) &voldesc))
     {
       grub_error (GRUB_ERR_BAD_FS, "not a iso9660 filesystem");
       goto fail;
     }

-  if (grub_strncmp ((char *) data->voldesc.voldesc.magic, "CD001", 5) != 0)
+      if (grub_strncmp ((char *) voldesc.voldesc.magic, "CD001", 5) != 0)
     {
       grub_error (GRUB_ERR_BAD_FS, "not a iso9660 filesystem");
       goto fail;
     }

-  data->disk = disk;
-  data->rockridge = 0;
-
-  /* Read the system use area and test it to see if SUSP is
-     supported.  */
-  if (grub_disk_read (disk, (grub_le_to_cpu32
(data->voldesc.rootdir.first_sector)
-			     << GRUB_ISO9660_LOG2_BLKSZ), 0,
-		      sizeof (rootdir), (char *) &rootdir))
+      if (voldesc.voldesc.type == GRUB_ISO9660_VOLDESC_PRIMARY)
+        is_copy = 1;
+      else if ((voldesc.voldesc.type == GRUB_ISO9660_VOLDESC_SUPP) &&
+               (voldesc.escape[0] == 0x25) && (voldesc.escape[1] == 0x2f) &&
+               ((voldesc.escape[2] == 0x40) ||	/* UCS-2 Level 1.  */
+                (voldesc.escape[2] == 0x43) ||  /* UCS-2 Level 2.  */
+                (voldesc.escape[2] == 0x45)))	/* UCS-2 Level 3.  */
     {
-      grub_error (GRUB_ERR_BAD_FS, "not a iso9660 filesystem");
-      goto fail;
+          is_copy = 1;
+          data->joliet = 1;
     }

+      if (is_copy)
+        grub_memcpy((char *) &data->voldesc, (char *) &voldesc,
+                    sizeof (struct grub_iso9660_primary_voldesc));
+
+      sec++;
+    } while (voldesc.voldesc.type != GRUB_ISO9660_VOLDESC_END);
+
+  /* Read the system use area and test it to see if SUSP is
+     supported.  */
   if (grub_disk_read (disk, (grub_le_to_cpu32
(data->voldesc.rootdir.first_sector)
 			     << GRUB_ISO9660_LOG2_BLKSZ), 0,
 		      sizeof (rootdir), (char *) &rootdir))
@@ -572,6 +617,20 @@ grub_iso9660_iterate_dir (grub_fshelp_node_t dir,
 	      filename = name;
 	  }
 	
+        if (dir->data->joliet)
+          {
+            char *oldname;
+
+            oldname = filename;
+            filename = grub_iso9660_convert_string
+                  ((grub_uint16_t *) oldname, dirent.namelen >> 1);
+
+            if (filename_alloc)
+              grub_free (oldname);
+
+            filename_alloc = 1;
+          }
+
 	if (hook (filename, type, node))
 	  {
 	    if (filename_alloc)
@@ -740,6 +799,10 @@ grub_iso9660_label (grub_device_t device, char **label)

   if (data)
     {
+      if (data->joliet)
+        *label = grub_iso9660_convert_string
+            ((grub_uint16_t *) &data->voldesc.volname, 16);
+      else
       *label = grub_strndup ((char *) data->voldesc.volname, 32);
       grub_free (data);
     }


-- 
Bean


