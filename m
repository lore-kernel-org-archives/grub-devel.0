Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4mA0-0002uZ-Mq
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 20:19:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4m9y-0002u3-70
	for grub-devel@gnu.org; Fri, 06 Jun 2008 20:19:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4m9v-0002tO-F0
	for grub-devel@gnu.org; Fri, 06 Jun 2008 20:19:52 -0400
Received: from [199.232.76.173] (port=57797 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4m9v-0002tI-1P
	for grub-devel@gnu.org; Fri, 06 Jun 2008 20:19:51 -0400
Received: from aybabtu.com ([69.60.117.155]:55435)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K4m9u-0000mD-JX
	for grub-devel@gnu.org; Fri, 06 Jun 2008 20:19:50 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K4m8g-0006Tt-51
	for grub-devel@gnu.org; Sat, 07 Jun 2008 02:18:35 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K4lP9-00025b-9Z
	for grub-devel@gnu.org; Sat, 07 Jun 2008 01:31:31 +0200
Date: Sat, 7 Jun 2008 01:31:31 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080606233131.GA7956@thorin>
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<20080531101042.GF6619@thorin>
	<ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
	<20080531113901.GA20946@thorin>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<ca0f59980805310809p45b3b99fy5d4b6bd585287c83@mail.gmail.com>
	<20080603210925.GA10712@thorin>
	<ca0f59980806032049i6ae386c0p33d82f793626d147@mail.gmail.com>
	<20080606164300.GA14910@thorin>
	<ca0f59980806061022s336d0b90ie4a4643c3cb66dc0@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="2fHTh5uZTiUOsy+g"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806061022s336d0b90ie4a4643c3cb66dc0@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: [PATCH] ntfs UUIDs (Re: UUID-based boot (Re: [PATCH] Environment
	block support for grub2))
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
X-List-Received-Date: Sat, 07 Jun 2008 00:19:54 -0000


--2fHTh5uZTiUOsy+g
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Sat, Jun 07, 2008 at 01:22:23AM +0800, Bean wrote:
> > Then for the Vista use case, I suppose the remaining questions are if NTFS
> > supports UUIDs (or otherwise we have to ressort to labels?), and if we can
> > extract filesystem metadata from Windows (if possible without requiring that
> > a Cygwin installation is present).
> 
> ntfs has a 64-bit serial number, it's not quite the same as uuid, but
> it can be used to identify the partition.

This patch adds the 64-bit serial number as UUID.  But I'm not sure what is the
"standard" method to stringify this number.  Apparently, Windows only prints
half of it in the dir command.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)

--2fHTh5uZTiUOsy+g
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="ntfs_uuid.diff"

diff -x ChangeLog -x configure -x config.h.in -x CVS -x '*~' -x '*.mk' -urp ../grub2/fs/ntfs.c ./fs/ntfs.c
--- ../grub2/fs/ntfs.c	2008-05-29 15:02:13.000000000 +0200
+++ ./fs/ntfs.c	2008-06-07 01:28:13.000000000 +0200
@@ -830,6 +830,8 @@ grub_ntfs_mount (grub_disk_t disk)
       (disk, data->mft_start, 0, data->mft_size << BLK_SHR, data->mmft.buf))
     goto fail;
 
+  *((grub_uint64_t *) &data->uuid) = bpb.num_serial;
+
   if (fixup (data, data->mmft.buf, data->mft_size, "FILE"))
     goto fail;
 
@@ -1078,6 +1080,36 @@ fail:
   return grub_errno;
 }
 
+static grub_err_t
+grub_ntfs_uuid (grub_device_t device, char **uuid)
+{
+  struct grub_ntfs_data *data;
+  grub_disk_t disk = device->disk;
+
+#ifndef GRUB_UTIL
+  grub_dl_ref (my_mod);
+#endif
+
+  data = grub_ntfs_mount (disk);
+  if (data)
+    {
+      *uuid = grub_malloc (sizeof ("xxxx-xxxx-xxxx-xxxx"));
+      grub_sprintf (*uuid, "%04x-%04x-%04x-%04x",
+		    grub_le_to_cpu16 (data->uuid[0]), grub_le_to_cpu16 (data->uuid[1]),
+		    grub_le_to_cpu16 (data->uuid[2]), grub_le_to_cpu16 (data->uuid[3]));
+    }
+  else
+    *uuid = NULL;
+
+#ifndef GRUB_UTIL
+  grub_dl_unref (my_mod);
+#endif
+
+  grub_free (data);
+
+  return grub_errno;
+}
+
 static struct grub_fs grub_ntfs_fs = {
   .name = "ntfs",
   .dir = grub_ntfs_dir,
@@ -1085,6 +1117,7 @@ static struct grub_fs grub_ntfs_fs = {
   .read = grub_ntfs_read,
   .close = grub_ntfs_close,
   .label = grub_ntfs_label,
+  .uuid = grub_ntfs_uuid,
   .next = 0
 };
 
diff -x ChangeLog -x configure -x config.h.in -x CVS -x '*~' -x '*.mk' -urp ../grub2/include/grub/ntfs.h ./include/grub/ntfs.h
--- ../grub2/include/grub/ntfs.h	2008-04-07 16:34:45.000000000 +0200
+++ ./include/grub/ntfs.h	2008-06-07 01:17:44.000000000 +0200
@@ -115,7 +115,7 @@ struct grub_ntfs_bpb
   grub_int8_t reserved_4[3];
   grub_int8_t clusters_per_index;
   grub_int8_t reserved_5[3];
-  grub_uint64_t serial_number;
+  grub_uint64_t num_serial;
   grub_uint32_t checksum;
 } __attribute__ ((packed));
 
@@ -151,6 +151,7 @@ struct grub_ntfs_data
   grub_uint32_t spc;
   grub_uint32_t blocksize;
   grub_uint32_t mft_start;
+  grub_uint16_t uuid[4];
 };
 
 struct grub_ntfs_comp

--2fHTh5uZTiUOsy+g--


