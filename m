Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TzsM2-0006nI-F5
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2013 12:18:46 -0500
Received: from eggs.gnu.org ([208.118.235.92]:48951)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TzsLx-0006l5-7s
	for grub-devel@gnu.org; Mon, 28 Jan 2013 12:18:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TzsLu-0003tz-0n
	for grub-devel@gnu.org; Mon, 28 Jan 2013 12:18:41 -0500
Received: from e9.ny.us.ibm.com ([32.97.182.139]:58444)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1TzsLt-0003tf-SJ
	for grub-devel@gnu.org; Mon, 28 Jan 2013 12:18:37 -0500
Received: from /spool/local
	by e9.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Mon, 28 Jan 2013 12:18:35 -0500
Received: from d01dlp02.pok.ibm.com (9.56.250.167)
	by e9.ny.us.ibm.com (192.168.1.109) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Mon, 28 Jan 2013 12:18:32 -0500
Received: from d01relay06.pok.ibm.com (d01relay06.pok.ibm.com [9.56.227.116])
	by d01dlp02.pok.ibm.com (Postfix) with ESMTP id E68046E804B
	for <grub-devel@gnu.org>; Mon, 28 Jan 2013 12:18:28 -0500 (EST)
Received: from d01av02.pok.ibm.com (d01av02.pok.ibm.com [9.56.224.216])
	by d01relay06.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r0SHITwi21299334
	for <grub-devel@gnu.org>; Mon, 28 Jan 2013 12:18:29 -0500
Received: from d01av02.pok.ibm.com (loopback [127.0.0.1])
	by d01av02.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	r0SHISwN017500
	for <grub-devel@gnu.org>; Mon, 28 Jan 2013 15:18:28 -0200
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av02.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r0SHIPu2017204
	for <grub-devel@gnu.org>; Mon, 28 Jan 2013 15:18:25 -0200
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id A41F416004D0; Mon, 28 Jan 2013 12:18:21 -0500 (EST)
Received: from 9.78.145.207 ([9.78.145.207]) by imap.linux.ibm.com (Horde
	Framework) with HTTP; Mon, 28 Jan 2013 12:18:21 -0500
Date: Mon, 28 Jan 2013 12:18:21 -0500
Message-ID: <20130128121821.Horde.BhpKgJir309RBrLdmAQXbVA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Support Openfirmware disks with non-512B sectors
References: <20130122124416.Horde.fXeeqJir309Q-s-wfJhzDAA@imap.linux.ibm.com>
	<50FF8EA7.1070409@gmail.com>
In-Reply-To: <50FF8EA7.1070409@gmail.com>
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: multipart/mixed; boundary="=_bkBxmJir309RBrLdl_FnbVA"
MIME-Version: 1.0
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13012817-7182-0000-0000-000004C15222
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.139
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
X-List-Received-Date: Mon, 28 Jan 2013 17:18:45 -0000

This message is in MIME format.

--=_bkBxmJir309RBrLdl_FnbVA
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable


Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:

> On 22.01.2013 18:44, Paulo Flabiano Smorigo/Brazil/IBM wrote:
>
>> +  grub_ieee1275_open (device, &dev_ihandle);
>
> Please don't open another handle. This can cause lockdown on some
> platforms. Use the already available framework.
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko

Hi phcoder,

Here is a new version of my patch using last_ihandle. Is it ok now?

Thanks in advance
-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group
Phone: +55 (19) 2132-1647 T/L: 839-1647
Mobile: +55 (12) 9122-2734
freenode/bluenet: pfsmorigo or smow


--=_bkBxmJir309RBrLdl_FnbVA
Content-Type: text/x-patch; charset=us-ascii;
 name=grub_ieee1275_get_block_size_v2.patch
Content-Disposition: attachment;
 filename=grub_ieee1275_get_block_size_v2.patch; size=4393

=== modified file 'ChangeLog'
--- ChangeLog	2013-01-27 15:17:21 +0000
+++ ChangeLog	2013-01-28 16:39:41 +0000
@@ -1,3 +1,15 @@
+2013-01-28  Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
+
+	Support Openfirmware disks with non-512B sectors.
+
+	* grub-core/disk/ieee1275/ofdisk.c (grub_ofdisk_open): Get the block
+	size of the disk.
+	* (grub_ofdisk_get_block_size): New function.
+	* (grub_ofdisk_prepare): Use the correct block size.
+	* (grub_ofdisk_read): Likewise.
+	* (grub_ofdisk_write): Likewise.
+	* include/grub/ieee1275/ofdisk.h (grub_ofdisk_get_block_size): New proto.
+
 2013-01-27  Andrey Borzenkov <arvidjaar@gmail.com>
 
 	* util/grub-install.in: change misleading comment about

=== modified file 'grub-core/disk/ieee1275/ofdisk.c'
--- grub-core/disk/ieee1275/ofdisk.c	2013-01-20 15:52:15 +0000
+++ grub-core/disk/ieee1275/ofdisk.c	2013-01-28 16:39:24 +0000
@@ -349,6 +349,14 @@
       return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "not a block device");
     }
 
+  grub_uint32_t block_size = 0;
+  if (grub_ofdisk_get_block_size (devpath, &block_size) == 0)
+    {
+      for (disk->log_sector_size = 0;
+           (1U << disk->log_sector_size) < block_size;
+           disk->log_sector_size++);
+    }
+
   /* XXX: There is no property to read the number of blocks.  There
      should be a property `#blocks', but it is not there.  Perhaps it
      is possible to use seek for this.  */
@@ -415,7 +423,7 @@
       last_devpath = disk->data;      
     }
 
-  pos = sector << GRUB_DISK_SECTOR_BITS;
+  pos = sector << disk->log_sector_size;
 
   grub_ieee1275_seek (last_ihandle, pos, &status);
   if (status < 0)
@@ -434,9 +442,9 @@
   err = grub_ofdisk_prepare (disk, sector);
   if (err)
     return err;
-  grub_ieee1275_read (last_ihandle, buf, size  << GRUB_DISK_SECTOR_BITS,
+  grub_ieee1275_read (last_ihandle, buf, size  << disk->log_sector_size,
 		      &actual);
-  if (actual != (grub_ssize_t) (size  << GRUB_DISK_SECTOR_BITS))
+  if (actual != (grub_ssize_t) (size  << disk->log_sector_size))
     return grub_error (GRUB_ERR_READ_ERROR, N_("failure reading sector 0x%llx "
 					       "from `%s'"),
 		       (unsigned long long) sector,
@@ -454,9 +462,9 @@
   err = grub_ofdisk_prepare (disk, sector);
   if (err)
     return err;
-  grub_ieee1275_write (last_ihandle, buf, size  << GRUB_DISK_SECTOR_BITS,
+  grub_ieee1275_write (last_ihandle, buf, size  << disk->log_sector_size,
 		       &actual);
-  if (actual != (grub_ssize_t) (size << GRUB_DISK_SECTOR_BITS))
+  if (actual != (grub_ssize_t) (size << disk->log_sector_size))
     return grub_error (GRUB_ERR_WRITE_ERROR, N_("failure writing sector 0x%llx "
 						"to `%s'"),
 		       (unsigned long long) sector,
@@ -493,3 +501,43 @@
 
   grub_disk_dev_unregister (&grub_ofdisk_dev);
 }
+
+grub_err_t
+grub_ofdisk_get_block_size (const char *device, grub_uint32_t *block_size)
+{
+  struct size_args_ieee1275
+    {
+      struct grub_ieee1275_common_hdr common;
+      grub_ieee1275_cell_t method;
+      grub_ieee1275_cell_t ihandle;
+      grub_ieee1275_cell_t result;
+      grub_ieee1275_cell_t size1;
+      grub_ieee1275_cell_t size2;
+    } args_ieee1275;
+
+  if (last_ihandle)
+    grub_ieee1275_close (last_ihandle);
+
+  last_ihandle = 0;
+  last_devpath = NULL;
+
+  grub_ieee1275_open (device, &last_ihandle);
+  if (! last_ihandle)
+    return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "can't open device");
+
+  INIT_IEEE1275_COMMON (&args_ieee1275.common, "call-method", 2, 2);
+  args_ieee1275.method = (grub_ieee1275_cell_t) "block-size";
+  args_ieee1275.ihandle = last_ihandle;
+  args_ieee1275.result = 1;
+
+  if ((IEEE1275_CALL_ENTRY_FN (&args_ieee1275) == -1) || (args_ieee1275.result))
+    {
+      /* If the method isn't available use the common size */
+      grub_dprintf ("disk", "can't get block size\n");
+      *block_size = GRUB_DISK_SECTOR_SIZE;
+    }
+  else
+    *block_size = args_ieee1275.size1;
+
+  return 0;
+}

=== modified file 'include/grub/ieee1275/ofdisk.h'
--- include/grub/ieee1275/ofdisk.h	2007-07-21 23:32:33 +0000
+++ include/grub/ieee1275/ofdisk.h	2013-01-28 16:14:09 +0000
@@ -22,4 +22,7 @@
 extern void grub_ofdisk_init (void);
 extern void grub_ofdisk_fini (void);
 
+extern grub_err_t grub_ofdisk_get_block_size (const char *device,
+                                              grub_uint32_t *block_size);
+
 #endif /* ! GRUB_INIT_HEADER */


--=_bkBxmJir309RBrLdl_FnbVA--


