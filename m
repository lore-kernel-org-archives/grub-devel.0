Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M2kE9-0004qE-Lj
	for mharc-grub-devel@gnu.org; Sat, 09 May 2009 06:56:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M2kE7-0004q9-JY
	for grub-devel@gnu.org; Sat, 09 May 2009 06:56:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M2kE1-0004pW-KJ
	for grub-devel@gnu.org; Sat, 09 May 2009 06:56:18 -0400
Received: from [199.232.76.173] (port=42933 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M2kE1-0004pT-FQ
	for grub-devel@gnu.org; Sat, 09 May 2009 06:56:13 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:49532)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M2kE0-0003k7-20
	for grub-devel@gnu.org; Sat, 09 May 2009 06:56:13 -0400
Received: by ewy6 with SMTP id 6so2512117ewy.42
	for <grub-devel@gnu.org>; Sat, 09 May 2009 03:56:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=fzYL0ELRTvNN5GyFnLT0xJD7OD/JKWe6WkPgB75CjEk=;
	b=GUxISYz5Chol86PqLADJGr3B04wnbi8uKUPsFy+CHh9mDyQo9UprxOrKGSnijPYWxl
	G+P8GhLdqb8D7L2OYvn4paEU/hQ64QKikOynQlqACqOh9XA1HAoY+XHo9Kob5uW3E8+U
	cnbTQuxDEXPD56Is9UDb3w57onngTggUI1igI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=K5Kl4ii1n6q6IQVcoBJUV4o1e6vp9hFSsbj2+l7tPWRG+BUEQ2zrb3Z+C7653iaDqN
	+NdpLLqdMDXqP1qZG4+gtC7/ZmYzRoNbK26ULPi4K+KTODffLIwGsS0/JXZvi823aUCM
	Si9wNbscFBywwpA6MatNY1ab011lWTc/6AWR0=
MIME-Version: 1.0
Received: by 10.210.44.11 with SMTP id r11mr2169167ebr.30.1241866570903; Sat, 
	09 May 2009 03:56:10 -0700 (PDT)
In-Reply-To: <1241482404.4453.37.camel@mj>
References: <1241482404.4453.37.camel@mj>
Date: Sat, 9 May 2009 12:56:10 +0200
Message-ID: <d7ead6de0905090356u1b00b01dy5a073b4bdede8e2b@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174c111ed1341604697897d6
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Provide grub_dl_ref() and grub_dl_unref() for GRUB_UTIL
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
X-List-Received-Date: Sat, 09 May 2009 10:56:19 -0000

--0015174c111ed1341604697897d6
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Tue, May 5, 2009 at 2:13 AM, Pavel Roskin <proski@gnu.org> wrote:

> Hello!
>
> The GRUB code is full of constructs like
>
> #ifndef GRUB_UTIL
>  grub_dl_ref (my_mod);
> #endif
>
> It's better to avoid having source files littered with preprocessor
> conditionals.  This patch implements grub_dl_ref() and grub_dl_unref()
> as inline functions when GRUB_UTIL is defined.
>
> I'm not using the unused attribute to match the existing signature of
> those functions.

This patch broke grub-emu. Here is the fix:
Index: kern/dl.c
===================================================================
--- kern/dl.c    (revision 2199)
+++ kern/dl.c    (working copy)
@@ -480,6 +480,7 @@
   return GRUB_ERR_NONE;
 }

+#ifndef GRUB_UTIL
 int
 grub_dl_ref (grub_dl_t mod)
 {
@@ -501,6 +502,7 @@

   return --mod->ref_count;
 }
+#endif

 static void
 grub_dl_flush_cache (grub_dl_t mod)
Index: ChangeLog
===================================================================
--- ChangeLog    (revision 2199)
+++ ChangeLog    (working copy)
@@ -1,3 +1,10 @@
+2009-05-09  Vladimir Serbinenko  <phcoder@gmail.com>
+
+    Fixed grub-emu
+
+    * kern/dl.c (grub_dl_ref): omit when compiling grub-emu
+    (grub_dl_ref): likewise
+
 2009-05-08  Robert Millan  <rmh.grub@aybabtu.com>

     * util/i386/pc/grub-setup.c (setup): Factorize find_usable_region(),

Committed

>
>
> ChangeLog:
>        * include/grub/dl.h [GRUB_UTIL]: Provide inline implementations
>        of grub_dl_ref() and grub_dl_unref().  Remove preprocessor
>        conditionals around all callers.
>
> diff --git a/commands/parttool.c b/commands/parttool.c
> index b4cbf00..58751ca 100644
> --- a/commands/parttool.c
> +++ b/commands/parttool.c
> @@ -46,10 +46,8 @@ grub_parttool_register(const char *part_name,
>   struct grub_parttool *cur;
>   int nargs = 0;
>
> -#ifndef GRUB_UTIL
>   if (! parts)
>     grub_dl_ref (mymod);
> -#endif
>
>   cur = (struct grub_parttool *) grub_malloc (sizeof (struct
> grub_parttool));
>   cur->next = parts;
> @@ -89,10 +87,8 @@ grub_parttool_unregister (int handle)
>        prev = cur;
>        cur = cur->next;
>       }
> -#ifndef GRUB_UTIL
>   if (! parts)
>     grub_dl_unref (mymod);
> -#endif
>  }
>
>  static grub_err_t
> diff --git a/fs/affs.c b/fs/affs.c
> index 4ddc347..8b7bc02 100644
> --- a/fs/affs.c
> +++ b/fs/affs.c
> @@ -104,9 +104,7 @@ struct grub_affs_data
>   int htsize;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>
>  static grub_disk_addr_t
> @@ -392,9 +390,7 @@ grub_affs_open (struct grub_file *file, const char
> *name)
>   struct grub_affs_data *data;
>   struct grub_fshelp_node *fdiro = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_affs_mount (file->device->disk);
>   if (!data)
> @@ -419,9 +415,7 @@ grub_affs_open (struct grub_file *file, const char
> *name)
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -432,9 +426,7 @@ grub_affs_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return GRUB_ERR_NONE;
>  }
> @@ -477,9 +469,7 @@ grub_affs_dir (grub_device_t device, const char *path,
>       return hook (filename, &info);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_affs_mount (device->disk);
>   if (!data)
> @@ -497,9 +487,7 @@ grub_affs_dir (grub_device_t device, const char *path,
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -512,9 +500,7 @@ grub_affs_label (grub_device_t device, char **label)
>   struct grub_affs_file file;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_affs_mount (disk);
>   if (data)
> @@ -533,9 +519,7 @@ grub_affs_label (grub_device_t device, char **label)
>   else
>     *label = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -557,9 +541,7 @@ static struct grub_fs grub_affs_fs =
>  GRUB_MOD_INIT(affs)
>  {
>   grub_fs_register (&grub_affs_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(affs)
> diff --git a/fs/afs.c b/fs/afs.c
> index 90d8864..d710095 100644
> --- a/fs/afs.c
> +++ b/fs/afs.c
> @@ -175,9 +175,7 @@ struct grub_afs_data
>   struct grub_fshelp_node diropen;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  static grub_afs_off_t
>  grub_afs_run_to_num (struct grub_afs_sblock *sb,
> @@ -505,9 +503,7 @@ grub_afs_open (struct grub_file *file, const char
> *name)
>   struct grub_afs_data *data;
>   struct grub_fshelp_node *fdiro = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_afs_mount (file->device->disk);
>   if (! data)
> @@ -532,9 +528,7 @@ fail:
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -553,9 +547,7 @@ grub_afs_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return GRUB_ERR_NONE;
>  }
> @@ -583,9 +575,7 @@ grub_afs_dir (grub_device_t device, const char *path,
>       return hook (filename, &info);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_afs_mount (device->disk);
>   if (! data)
> @@ -603,9 +593,7 @@ grub_afs_dir (grub_device_t device, const char *path,
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -623,9 +611,7 @@ static struct grub_fs grub_afs_fs = {
>  GRUB_MOD_INIT (afs)
>  {
>   grub_fs_register (&grub_afs_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI (afs)
> diff --git a/fs/cpio.c b/fs/cpio.c
> index bedd65e..7a49fc1 100644
> --- a/fs/cpio.c
> +++ b/fs/cpio.c
> @@ -74,9 +74,7 @@ struct grub_cpio_data
>   grub_uint32_t size;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  static grub_err_t
>  grub_cpio_find_file (struct grub_cpio_data *data, char **name,
> @@ -192,9 +190,7 @@ grub_cpio_dir (grub_device_t device, const char *path,
>   const char *np;
>   int len;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   prev = 0;
>
> @@ -251,9 +247,7 @@ fail:
>   if (data)
>     grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -266,9 +260,7 @@ grub_cpio_open (grub_file_t file, const char *name)
>   char *fn;
>   int i, j;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_cpio_mount (file->device->disk);
>   if (!data)
> @@ -322,9 +314,7 @@ fail:
>   if (data)
>     grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -344,9 +334,7 @@ grub_cpio_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -370,9 +358,7 @@ GRUB_MOD_INIT (tar)
>  #endif
>  {
>   grub_fs_register (&grub_cpio_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  #ifdef MODE_USTAR
> diff --git a/fs/ext2.c b/fs/ext2.c
> index ab50db0..596c859 100644
> --- a/fs/ext2.c
> +++ b/fs/ext2.c
> @@ -317,9 +317,7 @@ struct grub_ext2_data
>   struct grub_fshelp_node diropen;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>
>
> @@ -725,9 +723,7 @@ grub_ext2_open (struct grub_file *file, const char
> *name)
>   struct grub_ext2_data *data;
>   struct grub_fshelp_node *fdiro = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_ext2_mount (file->device->disk);
>   if (! data)
> @@ -759,9 +755,7 @@ grub_ext2_open (struct grub_file *file, const char
> *name)
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -771,9 +765,7 @@ grub_ext2_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return GRUB_ERR_NONE;
>  }
> @@ -825,9 +817,7 @@ grub_ext2_dir (grub_device_t device, const char *path,
>       return hook (filename, &info);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_ext2_mount (device->disk);
>   if (! data)
> @@ -845,9 +835,7 @@ grub_ext2_dir (grub_device_t device, const char *path,
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -858,9 +846,7 @@ grub_ext2_label (grub_device_t device, char **label)
>   struct grub_ext2_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_ext2_mount (disk);
>   if (data)
> @@ -868,9 +854,7 @@ grub_ext2_label (grub_device_t device, char **label)
>   else
>     *label = NULL;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -883,9 +867,7 @@ grub_ext2_uuid (grub_device_t device, char **uuid)
>   struct grub_ext2_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_ext2_mount (disk);
>   if (data)
> @@ -900,9 +882,7 @@ grub_ext2_uuid (grub_device_t device, char **uuid)
>   else
>     *uuid = NULL;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -916,9 +896,7 @@ grub_ext2_mtime (grub_device_t device, grub_int32_t
> *tm)
>   struct grub_ext2_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_ext2_mount (disk);
>   if (!data)
> @@ -926,9 +904,7 @@ grub_ext2_mtime (grub_device_t device, grub_int32_t
> *tm)
>   else
>     *tm = grub_le_to_cpu32 (data->sblock.utime);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -954,9 +930,7 @@ static struct grub_fs grub_ext2_fs =
>  GRUB_MOD_INIT(ext2)
>  {
>   grub_fs_register (&grub_ext2_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(ext2)
> diff --git a/fs/fat.c b/fs/fat.c
> index 025319b..bd213d9 100644
> --- a/fs/fat.c
> +++ b/fs/fat.c
> @@ -149,9 +149,7 @@ struct grub_fat_data
>   grub_uint32_t uuid;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  static int
>  fat_log2 (unsigned x)
> @@ -692,9 +690,7 @@ grub_fat_dir (grub_device_t device, const char *path,
>   char *dirname = 0;
>   char *p;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_fat_mount (disk);
>   if (! data)
> @@ -723,9 +719,7 @@ grub_fat_dir (grub_device_t device, const char *path,
>   grub_free (dirname);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -736,9 +730,7 @@ grub_fat_open (grub_file_t file, const char *name)
>   struct grub_fat_data *data = 0;
>   char *p = (char *) name;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_fat_mount (file->device->disk);
>   if (! data)
> @@ -767,9 +759,7 @@ grub_fat_open (grub_file_t file, const char *name)
>
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -786,9 +776,7 @@ grub_fat_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -810,9 +798,7 @@ grub_fat_label (grub_device_t device, char **label)
>     return 0;
>   }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_fat_mount (disk);
>   if (! data)
> @@ -830,9 +816,7 @@ grub_fat_label (grub_device_t device, char **label)
>
>  fail:
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -845,9 +829,7 @@ grub_fat_uuid (grub_device_t device, char **uuid)
>   struct grub_fat_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_fat_mount (disk);
>   if (data)
> @@ -859,9 +841,7 @@ grub_fat_uuid (grub_device_t device, char **uuid)
>   else
>     *uuid = NULL;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -883,9 +863,7 @@ static struct grub_fs grub_fat_fs =
>  GRUB_MOD_INIT(fat)
>  {
>   grub_fs_register (&grub_fat_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(fat)
> diff --git a/fs/hfs.c b/fs/hfs.c
> index ef318d4..ca2e561 100644
> --- a/fs/hfs.c
> +++ b/fs/hfs.c
> @@ -159,9 +159,7 @@ struct grub_hfs_record
>   int datalen;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  static int grub_hfs_find_node (struct grub_hfs_data *, char *,
>                               grub_uint32_t, int, char *, int);
> @@ -972,9 +970,7 @@ grub_hfs_dir (grub_device_t device, const char *path,
>   struct grub_hfs_data *data;
>   struct grub_hfs_filerec frec;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_hfs_mount (device->disk);
>   if (!data)
> @@ -995,9 +991,7 @@ grub_hfs_dir (grub_device_t device, const char *path,
>  fail:
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -1010,18 +1004,14 @@ grub_hfs_open (struct grub_file *file, const char
> *name)
>   struct grub_hfs_data *data;
>   struct grub_hfs_filerec frec;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_hfs_mount (file->device->disk);
>
>   if (grub_hfs_find_dir (data, name, &frec, 0))
>     {
>       grub_free (data);
> -#ifndef GRUB_UTIL
> -  grub_dl_unref (my_mod);
> -#endif
> +      grub_dl_unref (my_mod);
>       return grub_errno;
>     }
>
> @@ -1029,9 +1019,7 @@ grub_hfs_open (struct grub_file *file, const char
> *name)
>     {
>       grub_free (data);
>       grub_error (GRUB_ERR_BAD_FILE_TYPE, "not a file");
> -#ifndef GRUB_UTIL
>       grub_dl_unref (my_mod);
> -#endif
>       return grub_errno;
>     }
>
> @@ -1061,9 +1049,7 @@ grub_hfs_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return 0;
>  }
> @@ -1102,9 +1088,7 @@ static struct grub_fs grub_hfs_fs =
>  GRUB_MOD_INIT(hfs)
>  {
>   grub_fs_register (&grub_hfs_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(hfs)
> diff --git a/fs/hfsplus.c b/fs/hfsplus.c
> index 0a7bedd..e74d20c 100644
> --- a/fs/hfsplus.c
> +++ b/fs/hfsplus.c
> @@ -226,9 +226,7 @@ struct grub_hfsplus_data
>   int embedded_offset;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>
>  /* Return the offset of the record with the index INDEX, in the node
> @@ -827,9 +825,7 @@ grub_hfsplus_open (struct grub_file *file, const char
> *name)
>   struct grub_hfsplus_data *data;
>   struct grub_fshelp_node *fdiro = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_hfsplus_mount (file->device->disk);
>   if (!data)
> @@ -855,9 +851,7 @@ grub_hfsplus_open (struct grub_file *file, const char
> *name)
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -868,9 +862,7 @@ grub_hfsplus_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return GRUB_ERR_NONE;
>  }
> @@ -916,9 +908,7 @@ grub_hfsplus_dir (grub_device_t device, const char
> *path,
>       return hook (filename, &info);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_hfsplus_mount (device->disk);
>   if (!data)
> @@ -939,9 +929,7 @@ grub_hfsplus_dir (grub_device_t device, const char
> *path,
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -964,9 +952,7 @@ grub_hfsplus_mtime (grub_device_t device, grub_int32_t
> *tm)
>   struct grub_hfsplus_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_hfsplus_mount (disk);
>   if (!data)
> @@ -974,9 +960,7 @@ grub_hfsplus_mtime (grub_device_t device, grub_int32_t
> *tm)
>   else
>     *tm = grub_be_to_cpu32 (data->volheader.utime) - 2082844800;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -990,9 +974,7 @@ grub_hfsplus_uuid (grub_device_t device, char **uuid)
>   struct grub_hfsplus_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_hfsplus_mount (disk);
>   if (data)
> @@ -1005,9 +987,7 @@ grub_hfsplus_uuid (grub_device_t device, char **uuid)
>   else
>     *uuid = NULL;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -1032,9 +1012,7 @@ static struct grub_fs grub_hfsplus_fs =
>  GRUB_MOD_INIT(hfsplus)
>  {
>   grub_fs_register (&grub_hfsplus_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(hfsplus)
> diff --git a/fs/iso9660.c b/fs/iso9660.c
> index 2278fdc..140d8c2 100644
> --- a/fs/iso9660.c
> +++ b/fs/iso9660.c
> @@ -150,9 +150,7 @@ struct grub_fshelp_node
>   unsigned int dir_off;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>
>  /* Iterate over the susp entries, starting with block SUA_BLOCK on the
> @@ -688,9 +686,7 @@ grub_iso9660_dir (grub_device_t device, const char
> *path,
>       return hook (filename, &info);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_iso9660_mount (device->disk);
>   if (! data)
> @@ -717,9 +713,7 @@ grub_iso9660_dir (grub_device_t device, const char
> *path,
>  fail:
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -733,9 +727,7 @@ grub_iso9660_open (struct grub_file *file, const char
> *name)
>   struct grub_fshelp_node rootnode;
>   struct grub_fshelp_node *foundnode;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_iso9660_mount (file->device->disk);
>   if (!data)
> @@ -763,9 +755,7 @@ grub_iso9660_open (struct grub_file *file, const char
> *name)
>   return 0;
>
>  fail:
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -796,9 +786,7 @@ grub_iso9660_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return GRUB_ERR_NONE;
>  }
> @@ -832,9 +820,7 @@ grub_iso9660_uuid (grub_device_t device, char **uuid)
>   struct grub_iso9660_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_iso9660_mount (disk);
>   if (data)
> @@ -868,9 +854,7 @@ grub_iso9660_uuid (grub_device_t device, char **uuid)
>   else
>     *uuid = NULL;
>
> -#ifndef GRUB_UTIL
>        grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -894,9 +878,7 @@ static struct grub_fs grub_iso9660_fs =
>  GRUB_MOD_INIT(iso9660)
>  {
>   grub_fs_register (&grub_iso9660_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(iso9660)
> diff --git a/fs/jfs.c b/fs/jfs.c
> index 3b5520f..8187005 100644
> --- a/fs/jfs.c
> +++ b/fs/jfs.c
> @@ -229,9 +229,7 @@ struct grub_jfs_diropen
>  } __attribute__ ((packed));
>
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  static grub_err_t grub_jfs_lookup_symlink (struct grub_jfs_data *data, int
> ino);
>
> @@ -734,9 +732,7 @@ grub_jfs_dir (grub_device_t device, const char *path,
>   struct grub_jfs_data *data = 0;
>   struct grub_jfs_diropen *diro = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_jfs_mount (device->disk);
>   if (!data)
> @@ -773,9 +769,7 @@ grub_jfs_dir (grub_device_t device, const char *path,
>   grub_jfs_closedir (diro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -787,9 +781,7 @@ grub_jfs_open (struct grub_file *file, const char
> *name)
>  {
>   struct grub_jfs_data *data;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_jfs_mount (file->device->disk);
>   if (!data)
> @@ -814,9 +806,7 @@ grub_jfs_open (struct grub_file *file, const char
> *name)
>
>  fail:
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -839,9 +829,7 @@ grub_jfs_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return GRUB_ERR_NONE;
>  }
> @@ -876,9 +864,7 @@ static struct grub_fs grub_jfs_fs =
>  GRUB_MOD_INIT(jfs)
>  {
>   grub_fs_register (&grub_jfs_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(jfs)
> diff --git a/fs/minix.c b/fs/minix.c
> index 0789718..2b30c54 100644
> --- a/fs/minix.c
> +++ b/fs/minix.c
> @@ -112,9 +112,7 @@ struct grub_minix_data
>   int filename_size;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  static grub_err_t grub_minix_find_file (struct grub_minix_data *data,
>                                        const char *path);
> @@ -607,9 +605,7 @@ static struct grub_fs grub_minix_fs =
>  GRUB_MOD_INIT(minix)
>  {
>   grub_fs_register (&grub_minix_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(minix)
> diff --git a/fs/ntfs.c b/fs/ntfs.c
> index 5d18159..e039be0 100644
> --- a/fs/ntfs.c
> +++ b/fs/ntfs.c
> @@ -25,9 +25,7 @@
>  #include <grub/fshelp.h>
>  #include <grub/ntfs.h>
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  ntfscomp_func_t grub_ntfscomp_func;
>
> @@ -885,10 +883,7 @@ grub_ntfs_dir (grub_device_t device, const char *path,
>       return hook (filename, &info);
>   }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
> -
>
>   data = grub_ntfs_mount (device->disk);
>   if (!data)
> @@ -915,9 +910,7 @@ fail:
>       grub_free (data);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -928,9 +921,7 @@ grub_ntfs_open (grub_file_t file, const char *name)
>   struct grub_ntfs_data *data = 0;
>   struct grub_fshelp_node *mft = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_ntfs_mount (file->device->disk);
>   if (!data)
> @@ -968,9 +959,7 @@ fail:
>       grub_free (data);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -1011,9 +1000,7 @@ grub_ntfs_close (grub_file_t file)
>       grub_free (data);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -1025,9 +1012,7 @@ grub_ntfs_label (grub_device_t device, char **label)
>   struct grub_fshelp_node *mft = 0;
>   char *pa;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   *label = 0;
>
> @@ -1079,9 +1064,7 @@ fail:
>       grub_free (data);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -1092,9 +1075,7 @@ grub_ntfs_uuid (grub_device_t device, char **uuid)
>   struct grub_ntfs_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_ntfs_mount (disk);
>   if (data)
> @@ -1105,9 +1086,7 @@ grub_ntfs_uuid (grub_device_t device, char **uuid)
>   else
>     *uuid = NULL;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -1128,9 +1107,7 @@ static struct grub_fs grub_ntfs_fs = {
>  GRUB_MOD_INIT (ntfs)
>  {
>   grub_fs_register (&grub_ntfs_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI (ntfs)
> diff --git a/fs/reiserfs.c b/fs/reiserfs.c
> index 16a9e04..30bd872 100644
> --- a/fs/reiserfs.c
> +++ b/fs/reiserfs.c
> @@ -60,9 +60,7 @@
>
>  #define S_IFLNK 0xA000
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  #define assert(boolean) real_assert (boolean, __FILE__, __LINE__)
>  static inline void
> @@ -986,9 +984,7 @@ grub_reiserfs_open (struct grub_file *file, const char
> *name)
>   grub_uint32_t block_number;
>   grub_uint16_t entry_version, block_size, entry_location;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>   data = grub_reiserfs_mount (file->device->disk);
>   if (! data)
>     goto fail;
> @@ -1061,9 +1057,7 @@ grub_reiserfs_open (struct grub_file *file, const
> char *name)
>   assert (grub_errno != GRUB_ERR_NONE);
>   grub_free (found);
>   grub_free (data);
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>   return grub_errno;
>  }
>
> @@ -1257,9 +1251,7 @@ grub_reiserfs_close (grub_file_t file)
>
>   grub_free (data);
>   grub_free (node);
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>   return GRUB_ERR_NONE;
>  }
>
> @@ -1287,9 +1279,7 @@ grub_reiserfs_dir (grub_device_t device, const char
> *path,
>       grub_free (node);
>       return hook (filename, &info);
>     }
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>   data = grub_reiserfs_mount (device->disk);
>   if (! data)
>     goto fail;
> @@ -1311,16 +1301,12 @@ grub_reiserfs_dir (grub_device_t device, const char
> *path,
>     goto fail;
>   grub_reiserfs_iterate_dir (found, iterate);
>   grub_free (data);
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>   return GRUB_ERR_NONE;
>
>  fail:
>   grub_free (data);
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>   return grub_errno;
>  }
>
> @@ -1347,9 +1333,7 @@ grub_reiserfs_uuid (grub_device_t device, char
> **uuid)
>   struct grub_reiserfs_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_reiserfs_mount (disk);
>   if (data)
> @@ -1364,9 +1348,7 @@ grub_reiserfs_uuid (grub_device_t device, char
> **uuid)
>   else
>     *uuid = NULL;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -1388,9 +1370,7 @@ static struct grub_fs grub_reiserfs_fs =
>  GRUB_MOD_INIT(reiserfs)
>  {
>   grub_fs_register (&grub_reiserfs_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(reiserfs)
> diff --git a/fs/sfs.c b/fs/sfs.c
> index 314a6fd..8dc5951 100644
> --- a/fs/sfs.c
> +++ b/fs/sfs.c
> @@ -135,9 +135,7 @@ struct grub_sfs_data
>   char *label;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>
>  /* Lookup the extent starting with BLOCK in the filesystem described
> @@ -454,9 +452,7 @@ grub_sfs_open (struct grub_file *file, const char
> *name)
>   struct grub_sfs_data *data;
>   struct grub_fshelp_node *fdiro = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_sfs_mount (file->device->disk);
>   if (!data)
> @@ -483,9 +479,7 @@ grub_sfs_open (struct grub_file *file, const char
> *name)
>     grub_free (data->label);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -496,9 +490,7 @@ grub_sfs_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return GRUB_ERR_NONE;
>  }
> @@ -540,9 +532,7 @@ grub_sfs_dir (grub_device_t device, const char *path,
>       return hook (filename, &info);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_sfs_mount (device->disk);
>   if (!data)
> @@ -562,9 +552,7 @@ grub_sfs_dir (grub_device_t device, const char *path,
>     grub_free (data->label);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -600,9 +588,7 @@ static struct grub_fs grub_sfs_fs =
>  GRUB_MOD_INIT(sfs)
>  {
>   grub_fs_register (&grub_sfs_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(sfs)
> diff --git a/fs/udf.c b/fs/udf.c
> index bbad458..53fb63b 100644
> --- a/fs/udf.c
> +++ b/fs/udf.c
> @@ -356,9 +356,7 @@ struct grub_fshelp_node
>   int part_ref;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  static grub_uint32_t
>  grub_udf_get_block (struct grub_udf_data *data,
> @@ -790,9 +788,7 @@ grub_udf_dir (grub_device_t device, const char *path,
>       return hook (filename, &info);
>   }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_udf_mount (device->disk);
>   if (!data)
> @@ -814,9 +810,7 @@ grub_udf_dir (grub_device_t device, const char *path,
>  fail:
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -828,9 +822,7 @@ grub_udf_open (struct grub_file *file, const char
> *name)
>   struct grub_fshelp_node rootnode;
>   struct grub_fshelp_node *foundnode;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_udf_mount (file->device->disk);
>   if (!data)
> @@ -851,9 +843,7 @@ grub_udf_open (struct grub_file *file, const char
> *name)
>   return 0;
>
>  fail:
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -879,9 +869,7 @@ grub_udf_close (grub_file_t file)
>       grub_free (node);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return GRUB_ERR_NONE;
>  }
> @@ -916,9 +904,7 @@ static struct grub_fs grub_udf_fs = {
>  GRUB_MOD_INIT (udf)
>  {
>   grub_fs_register (&grub_udf_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI (udf)
> diff --git a/fs/ufs.c b/fs/ufs.c
> index b799449..562bf7b 100644
> --- a/fs/ufs.c
> +++ b/fs/ufs.c
> @@ -207,9 +207,7 @@ struct grub_ufs_data
>   int linknest;
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>  /* Forward declaration.  */
>  static grub_err_t grub_ufs_find_file (struct grub_ufs_data *data,
> @@ -720,9 +718,7 @@ grub_ufs_label (grub_device_t device, char **label)
>  {
>   struct grub_ufs_data *data = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   *label = 0;
>
> @@ -733,9 +729,7 @@ grub_ufs_label (grub_device_t device, char **label)
>         *label = grub_strdup ((char *) data->sblock.volume_name);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -748,9 +742,7 @@ grub_ufs_mtime (grub_device_t device, grub_int32_t *tm)
>  {
>   struct grub_ufs_data *data = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_ufs_mount (device->disk);
>   if (!data)
> @@ -760,9 +752,7 @@ grub_ufs_mtime (grub_device_t device, grub_int32_t *tm)
>   else
>     *tm = grub_le_to_cpu64 (data->sblock.mtime2);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -786,9 +776,7 @@ static struct grub_fs grub_ufs_fs =
>  GRUB_MOD_INIT(ufs)
>  {
>   grub_fs_register (&grub_ufs_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(ufs)
> diff --git a/fs/xfs.c b/fs/xfs.c
> index a5c2d42..3907abc 100644
> --- a/fs/xfs.c
> +++ b/fs/xfs.c
> @@ -148,9 +148,7 @@ struct grub_xfs_data
>
>  };
>
> -#ifndef GRUB_UTIL
>  static grub_dl_t my_mod;
> -#endif
>
>
>
> @@ -641,9 +639,7 @@ grub_xfs_dir (grub_device_t device, const char *path,
>       return hook (filename, &info);
>     }
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_xfs_mount (device->disk);
>   if (!data)
> @@ -661,9 +657,7 @@ grub_xfs_dir (grub_device_t device, const char *path,
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>
> @@ -678,9 +672,7 @@ grub_xfs_open (struct grub_file *file, const char
> *name)
>   struct grub_xfs_data *data;
>   struct grub_fshelp_node *fdiro = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_xfs_mount (file->device->disk);
>   if (!data)
> @@ -714,9 +706,7 @@ grub_xfs_open (struct grub_file *file, const char
> *name)
>     grub_free (fdiro);
>   grub_free (data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return grub_errno;
>  }
> @@ -738,9 +728,7 @@ grub_xfs_close (grub_file_t file)
>  {
>   grub_free (file->data);
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   return GRUB_ERR_NONE;
>  }
> @@ -752,9 +740,7 @@ grub_xfs_label (grub_device_t device, char **label)
>   struct grub_xfs_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_xfs_mount (disk);
>   if (data)
> @@ -762,9 +748,7 @@ grub_xfs_label (grub_device_t device, char **label)
>   else
>     *label = 0;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -777,9 +761,7 @@ grub_xfs_uuid (grub_device_t device, char **uuid)
>   struct grub_xfs_data *data;
>   grub_disk_t disk = device->disk;
>
> -#ifndef GRUB_UTIL
>   grub_dl_ref (my_mod);
> -#endif
>
>   data = grub_xfs_mount (disk);
>   if (data)
> @@ -794,9 +776,7 @@ grub_xfs_uuid (grub_device_t device, char **uuid)
>   else
>     *uuid = NULL;
>
> -#ifndef GRUB_UTIL
>   grub_dl_unref (my_mod);
> -#endif
>
>   grub_free (data);
>
> @@ -820,9 +800,7 @@ static struct grub_fs grub_xfs_fs =
>  GRUB_MOD_INIT(xfs)
>  {
>   grub_fs_register (&grub_xfs_fs);
> -#ifndef GRUB_UTIL
>   my_mod = mod;
> -#endif
>  }
>
>  GRUB_MOD_FINI(xfs)
> diff --git a/include/grub/dl.h b/include/grub/dl.h
> index 5e46374..4ff6240 100644
> --- a/include/grub/dl.h
> +++ b/include/grub/dl.h
> @@ -82,8 +82,23 @@ grub_dl_t grub_dl_load_core (void *addr, grub_size_t
> size);
>  int EXPORT_FUNC(grub_dl_unload) (grub_dl_t mod);
>  void grub_dl_unload_unneeded (void);
>  void grub_dl_unload_all (void);
> +#ifdef GRUB_UTIL
> +static inline int
> +grub_dl_ref (grub_dl_t mod)
> +{
> +  (void) mod;
> +  return 0;
> +}
> +static inline int
> +grub_dl_unref (grub_dl_t mod)
> +{
> +  (void) mod;
> +  return 0;
> +}
> +#else
>  int EXPORT_FUNC(grub_dl_ref) (grub_dl_t mod);
>  int EXPORT_FUNC(grub_dl_unref) (grub_dl_t mod);
> +#endif
>  void EXPORT_FUNC(grub_dl_iterate) (int (*hook) (grub_dl_t mod));
>  grub_dl_t EXPORT_FUNC(grub_dl_get) (const char *name);
>  grub_err_t EXPORT_FUNC(grub_dl_register_symbol) (const char *name, void
> *addr,
> diff --git a/loader/xnu.c b/loader/xnu.c
> index 2b6ffa4..18264bc 100644
> --- a/loader/xnu.c
> +++ b/loader/xnu.c
> @@ -1306,20 +1306,16 @@ grub_cmd_xnu_resume (grub_command_t cmd
> __attribute__ ((unused)),
>  void
>  grub_xnu_lock ()
>  {
> -#ifndef GRUB_UTIL
>   if (!locked)
>     grub_dl_ref (my_mod);
> -#endif
>   locked = 1;
>  }
>
>  void
>  grub_xnu_unlock ()
>  {
> -#ifndef GRUB_UTIL
>   if (locked)
>     grub_dl_unref (my_mod);
> -#endif
>   locked = 0;
>  }
>
>
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174c111ed1341604697897d6
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Tue, May 5, 2009 at 2:13 AM, Pavel Ro=
skin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.org=
</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"border=
-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-lef=
t: 1ex;">
Hello!<br>
<br>
The GRUB code is full of constructs like<br>
<br>
#ifndef GRUB_UTIL<br>
 =A0grub_dl_ref (my_mod);<br>
#endif<br>
<br>
It&#39;s better to avoid having source files littered with preprocessor<br>
conditionals. =A0This patch implements grub_dl_ref() and grub_dl_unref()<br=
>
as inline functions when GRUB_UTIL is defined.<br>
<br>
I&#39;m not using the unused attribute to match the existing signature of<b=
r>
those functions.</blockquote><div>This patch broke grub-emu. Here is the fi=
x:<br>Index: kern/dl.c<br>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D<br>--- kern/dl.c=A0=A0 =A0(revision 2199)<br>+++ kern/dl.c=A0=A0 =A0(wo=
rking copy)<br>
@@ -480,6 +480,7 @@<br>=A0=A0 return GRUB_ERR_NONE;<br>=A0}<br>=A0<br>+#ifn=
def GRUB_UTIL<br>=A0int<br>=A0grub_dl_ref (grub_dl_t mod)<br>=A0{<br>@@ -50=
1,6 +502,7 @@<br>=A0=A0 <br>=A0=A0 return --mod-&gt;ref_count;<br>=A0}<br>+=
#endif<br>=A0<br>=A0static void<br>
=A0grub_dl_flush_cache (grub_dl_t mod)<br>Index: ChangeLog<br>=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>--- ChangeLog=A0=A0 =A0(revision=
 2199)<br>+++ ChangeLog=A0=A0 =A0(working copy)<br>@@ -1,3 +1,10 @@<br>
+2009-05-09=A0 Vladimir Serbinenko=A0 &lt;<a href=3D"mailto:phcoder@gmail.c=
om">phcoder@gmail.com</a>&gt;<br>+<br>+=A0=A0 =A0Fixed grub-emu<br>+<br>+=
=A0=A0 =A0* kern/dl.c (grub_dl_ref): omit when compiling grub-emu<br>+=A0=
=A0 =A0(grub_dl_ref): likewise<br>
+<br>=A02009-05-08=A0 Robert Millan=A0 &lt;<a href=3D"mailto:rmh.grub@aybab=
tu.com">rmh.grub@aybabtu.com</a>&gt;<br>=A0<br>=A0=A0=A0 =A0* util/i386/pc/=
grub-setup.c (setup): Factorize find_usable_region(),<br><br>Committed <br>=
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
<br>
ChangeLog:<br>
 =A0 =A0 =A0 =A0* include/grub/dl.h [GRUB_UTIL]: Provide inline implementat=
ions<br>
 =A0 =A0 =A0 =A0of grub_dl_ref() and grub_dl_unref(). =A0Remove preprocesso=
r<br>
 =A0 =A0 =A0 =A0conditionals around all callers.<br>
<br>
diff --git a/commands/parttool.c b/commands/parttool.c<br>
index b4cbf00..58751ca 100644<br>
--- a/commands/parttool.c<br>
+++ b/commands/parttool.c<br>
@@ -46,10 +46,8 @@ grub_parttool_register(const char *part_name,<br>
 =A0 struct grub_parttool *cur;<br>
 =A0 int nargs =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 if (! parts)<br>
 =A0 =A0 grub_dl_ref (mymod);<br>
-#endif<br>
<br>
 =A0 cur =3D (struct grub_parttool *) grub_malloc (sizeof (struct grub_part=
tool));<br>
 =A0 cur-&gt;next =3D parts;<br>
@@ -89,10 +87,8 @@ grub_parttool_unregister (int handle)<br>
 =A0 =A0 =A0 =A0prev =3D cur;<br>
 =A0 =A0 =A0 =A0cur =3D cur-&gt;next;<br>
 =A0 =A0 =A0 }<br>
-#ifndef GRUB_UTIL<br>
 =A0 if (! parts)<br>
 =A0 =A0 grub_dl_unref (mymod);<br>
-#endif<br>
=A0}<br>
<br>
=A0static grub_err_t<br>
diff --git a/fs/affs.c b/fs/affs.c<br>
index 4ddc347..8b7bc02 100644<br>
--- a/fs/affs.c<br>
+++ b/fs/affs.c<br>
@@ -104,9 +104,7 @@ struct grub_affs_data<br>
 =A0 int htsize;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
<br>
=A0static grub_disk_addr_t<br>
@@ -392,9 +390,7 @@ grub_affs_open (struct grub_file *file, const char *nam=
e)<br>
 =A0 struct grub_affs_data *data;<br>
 =A0 struct grub_fshelp_node *fdiro =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_affs_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -419,9 +415,7 @@ grub_affs_open (struct grub_file *file, const char *nam=
e)<br>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -432,9 +426,7 @@ grub_affs_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
@@ -477,9 +469,7 @@ grub_affs_dir (grub_device_t device, const char *path,<=
br>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_affs_mount (device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -497,9 +487,7 @@ grub_affs_dir (grub_device_t device, const char *path,<=
br>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -512,9 +500,7 @@ grub_affs_label (grub_device_t device, char **label)<br=
>
 =A0 struct grub_affs_file file;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_affs_mount (disk);<br>
 =A0 if (data)<br>
@@ -533,9 +519,7 @@ grub_affs_label (grub_device_t device, char **label)<br=
>
 =A0 else<br>
 =A0 =A0 *label =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -557,9 +541,7 @@ static struct grub_fs grub_affs_fs =3D<br>
=A0GRUB_MOD_INIT(affs)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_affs_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(affs)<br>
diff --git a/fs/afs.c b/fs/afs.c<br>
index 90d8864..d710095 100644<br>
--- a/fs/afs.c<br>
+++ b/fs/afs.c<br>
@@ -175,9 +175,7 @@ struct grub_afs_data<br>
 =A0 struct grub_fshelp_node diropen;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0static grub_afs_off_t<br>
=A0grub_afs_run_to_num (struct grub_afs_sblock *sb,<br>
@@ -505,9 +503,7 @@ grub_afs_open (struct grub_file *file, const char *name=
)<br>
 =A0 struct grub_afs_data *data;<br>
 =A0 struct grub_fshelp_node *fdiro =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_afs_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (! data)<br>
@@ -532,9 +528,7 @@ fail:<br>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -553,9 +547,7 @@ grub_afs_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
@@ -583,9 +575,7 @@ grub_afs_dir (grub_device_t device, const char *path,<b=
r>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_afs_mount (device-&gt;disk);<br>
 =A0 if (! data)<br>
@@ -603,9 +593,7 @@ grub_afs_dir (grub_device_t device, const char *path,<b=
r>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -623,9 +611,7 @@ static struct grub_fs grub_afs_fs =3D {<br>
=A0GRUB_MOD_INIT (afs)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_afs_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI (afs)<br>
diff --git a/fs/cpio.c b/fs/cpio.c<br>
index bedd65e..7a49fc1 100644<br>
--- a/fs/cpio.c<br>
+++ b/fs/cpio.c<br>
@@ -74,9 +74,7 @@ struct grub_cpio_data<br>
 =A0 grub_uint32_t size;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0static grub_err_t<br>
=A0grub_cpio_find_file (struct grub_cpio_data *data, char **name,<br>
@@ -192,9 +190,7 @@ grub_cpio_dir (grub_device_t device, const char *path,<=
br>
 =A0 const char *np;<br>
 =A0 int len;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 prev =3D 0;<br>
<br>
@@ -251,9 +247,7 @@ fail:<br>
 =A0 if (data)<br>
 =A0 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -266,9 +260,7 @@ grub_cpio_open (grub_file_t file, const char *name)<br>
 =A0 char *fn;<br>
 =A0 int i, j;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_cpio_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -322,9 +314,7 @@ fail:<br>
 =A0 if (data)<br>
 =A0 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -344,9 +334,7 @@ grub_cpio_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -370,9 +358,7 @@ GRUB_MOD_INIT (tar)<br>
=A0#endif<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_cpio_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0#ifdef MODE_USTAR<br>
diff --git a/fs/ext2.c b/fs/ext2.c<br>
index ab50db0..596c859 100644<br>
--- a/fs/ext2.c<br>
+++ b/fs/ext2.c<br>
@@ -317,9 +317,7 @@ struct grub_ext2_data<br>
 =A0 struct grub_fshelp_node diropen;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
<br>
<br>
@@ -725,9 +723,7 @@ grub_ext2_open (struct grub_file *file, const char *nam=
e)<br>
 =A0 struct grub_ext2_data *data;<br>
 =A0 struct grub_fshelp_node *fdiro =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_ext2_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (! data)<br>
@@ -759,9 +755,7 @@ grub_ext2_open (struct grub_file *file, const char *nam=
e)<br>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -771,9 +765,7 @@ grub_ext2_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
@@ -825,9 +817,7 @@ grub_ext2_dir (grub_device_t device, const char *path,<=
br>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_ext2_mount (device-&gt;disk);<br>
 =A0 if (! data)<br>
@@ -845,9 +835,7 @@ grub_ext2_dir (grub_device_t device, const char *path,<=
br>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -858,9 +846,7 @@ grub_ext2_label (grub_device_t device, char **label)<br=
>
 =A0 struct grub_ext2_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_ext2_mount (disk);<br>
 =A0 if (data)<br>
@@ -868,9 +854,7 @@ grub_ext2_label (grub_device_t device, char **label)<br=
>
 =A0 else<br>
 =A0 =A0 *label =3D NULL;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -883,9 +867,7 @@ grub_ext2_uuid (grub_device_t device, char **uuid)<br>
 =A0 struct grub_ext2_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_ext2_mount (disk);<br>
 =A0 if (data)<br>
@@ -900,9 +882,7 @@ grub_ext2_uuid (grub_device_t device, char **uuid)<br>
 =A0 else<br>
 =A0 =A0 *uuid =3D NULL;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -916,9 +896,7 @@ grub_ext2_mtime (grub_device_t device, grub_int32_t *tm=
)<br>
 =A0 struct grub_ext2_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_ext2_mount (disk);<br>
 =A0 if (!data)<br>
@@ -926,9 +904,7 @@ grub_ext2_mtime (grub_device_t device, grub_int32_t *tm=
)<br>
 =A0 else<br>
 =A0 =A0 *tm =3D grub_le_to_cpu32 (data-&gt;sblock.utime);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -954,9 +930,7 @@ static struct grub_fs grub_ext2_fs =3D<br>
=A0GRUB_MOD_INIT(ext2)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_ext2_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(ext2)<br>
diff --git a/fs/fat.c b/fs/fat.c<br>
index 025319b..bd213d9 100644<br>
--- a/fs/fat.c<br>
+++ b/fs/fat.c<br>
@@ -149,9 +149,7 @@ struct grub_fat_data<br>
 =A0 grub_uint32_t uuid;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0static int<br>
=A0fat_log2 (unsigned x)<br>
@@ -692,9 +690,7 @@ grub_fat_dir (grub_device_t device, const char *path,<b=
r>
 =A0 char *dirname =3D 0;<br>
 =A0 char *p;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_fat_mount (disk);<br>
 =A0 if (! data)<br>
@@ -723,9 +719,7 @@ grub_fat_dir (grub_device_t device, const char *path,<b=
r>
 =A0 grub_free (dirname);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -736,9 +730,7 @@ grub_fat_open (grub_file_t file, const char *name)<br>
 =A0 struct grub_fat_data *data =3D 0;<br>
 =A0 char *p =3D (char *) name;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_fat_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (! data)<br>
@@ -767,9 +759,7 @@ grub_fat_open (grub_file_t file, const char *name)<br>
<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -786,9 +776,7 @@ grub_fat_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -810,9 +798,7 @@ grub_fat_label (grub_device_t device, char **label)<br>
 =A0 =A0 return 0;<br>
 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_fat_mount (disk);<br>
 =A0 if (! data)<br>
@@ -830,9 +816,7 @@ grub_fat_label (grub_device_t device, char **label)<br>
<br>
 =A0fail:<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -845,9 +829,7 @@ grub_fat_uuid (grub_device_t device, char **uuid)<br>
 =A0 struct grub_fat_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_fat_mount (disk);<br>
 =A0 if (data)<br>
@@ -859,9 +841,7 @@ grub_fat_uuid (grub_device_t device, char **uuid)<br>
 =A0 else<br>
 =A0 =A0 *uuid =3D NULL;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -883,9 +863,7 @@ static struct grub_fs grub_fat_fs =3D<br>
=A0GRUB_MOD_INIT(fat)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_fat_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(fat)<br>
diff --git a/fs/hfs.c b/fs/hfs.c<br>
index ef318d4..ca2e561 100644<br>
--- a/fs/hfs.c<br>
+++ b/fs/hfs.c<br>
@@ -159,9 +159,7 @@ struct grub_hfs_record<br>
 =A0 int datalen;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0static int grub_hfs_find_node (struct grub_hfs_data *, char *,<br>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 grub_uint32_t,=
 int, char *, int);<br>
@@ -972,9 +970,7 @@ grub_hfs_dir (grub_device_t device, const char *path,<b=
r>
 =A0 struct grub_hfs_data *data;<br>
 =A0 struct grub_hfs_filerec frec;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_hfs_mount (device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -995,9 +991,7 @@ grub_hfs_dir (grub_device_t device, const char *path,<b=
r>
 =A0fail:<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -1010,18 +1004,14 @@ grub_hfs_open (struct grub_file *file, const char *=
name)<br>
 =A0 struct grub_hfs_data *data;<br>
 =A0 struct grub_hfs_filerec frec;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_hfs_mount (file-&gt;device-&gt;disk);<br>
<br>
 =A0 if (grub_hfs_find_dir (data, name, &amp;frec, 0))<br>
 =A0 =A0 {<br>
 =A0 =A0 =A0 grub_free (data);<br>
-#ifndef GRUB_UTIL<br>
- =A0grub_dl_unref (my_mod);<br>
-#endif<br>
+ =A0 =A0 =A0grub_dl_unref (my_mod);<br>
 =A0 =A0 =A0 return grub_errno;<br>
 =A0 =A0 }<br>
<br>
@@ -1029,9 +1019,7 @@ grub_hfs_open (struct grub_file *file, const char *na=
me)<br>
 =A0 =A0 {<br>
 =A0 =A0 =A0 grub_free (data);<br>
 =A0 =A0 =A0 grub_error (GRUB_ERR_BAD_FILE_TYPE, &quot;not a file&quot;);<b=
r>
-#ifndef GRUB_UTIL<br>
 =A0 =A0 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
 =A0 =A0 =A0 return grub_errno;<br>
 =A0 =A0 }<br>
<br>
@@ -1061,9 +1049,7 @@ grub_hfs_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return 0;<br>
=A0}<br>
@@ -1102,9 +1088,7 @@ static struct grub_fs grub_hfs_fs =3D<br>
=A0GRUB_MOD_INIT(hfs)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_hfs_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(hfs)<br>
diff --git a/fs/hfsplus.c b/fs/hfsplus.c<br>
index 0a7bedd..e74d20c 100644<br>
--- a/fs/hfsplus.c<br>
+++ b/fs/hfsplus.c<br>
@@ -226,9 +226,7 @@ struct grub_hfsplus_data<br>
 =A0 int embedded_offset;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
<br>
=A0/* Return the offset of the record with the index INDEX, in the node<br>
@@ -827,9 +825,7 @@ grub_hfsplus_open (struct grub_file *file, const char *=
name)<br>
 =A0 struct grub_hfsplus_data *data;<br>
 =A0 struct grub_fshelp_node *fdiro =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_hfsplus_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -855,9 +851,7 @@ grub_hfsplus_open (struct grub_file *file, const char *=
name)<br>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -868,9 +862,7 @@ grub_hfsplus_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
@@ -916,9 +908,7 @@ grub_hfsplus_dir (grub_device_t device, const char *pat=
h,<br>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_hfsplus_mount (device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -939,9 +929,7 @@ grub_hfsplus_dir (grub_device_t device, const char *pat=
h,<br>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -964,9 +952,7 @@ grub_hfsplus_mtime (grub_device_t device, grub_int32_t =
*tm)<br>
 =A0 struct grub_hfsplus_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_hfsplus_mount (disk);<br>
 =A0 if (!data)<br>
@@ -974,9 +960,7 @@ grub_hfsplus_mtime (grub_device_t device, grub_int32_t =
*tm)<br>
 =A0 else<br>
 =A0 =A0 *tm =3D grub_be_to_cpu32 (data-&gt;volheader.utime) - 2082844800;<=
br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -990,9 +974,7 @@ grub_hfsplus_uuid (grub_device_t device, char **uuid)<b=
r>
 =A0 struct grub_hfsplus_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_hfsplus_mount (disk);<br>
 =A0 if (data)<br>
@@ -1005,9 +987,7 @@ grub_hfsplus_uuid (grub_device_t device, char **uuid)<=
br>
 =A0 else<br>
 =A0 =A0 *uuid =3D NULL;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -1032,9 +1012,7 @@ static struct grub_fs grub_hfsplus_fs =3D<br>
=A0GRUB_MOD_INIT(hfsplus)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_hfsplus_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(hfsplus)<br>
diff --git a/fs/iso9660.c b/fs/iso9660.c<br>
index 2278fdc..140d8c2 100644<br>
--- a/fs/iso9660.c<br>
+++ b/fs/iso9660.c<br>
@@ -150,9 +150,7 @@ struct grub_fshelp_node<br>
 =A0 unsigned int dir_off;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
<br>
=A0/* Iterate over the susp entries, starting with block SUA_BLOCK on the<b=
r>
@@ -688,9 +686,7 @@ grub_iso9660_dir (grub_device_t device, const char *pat=
h,<br>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_iso9660_mount (device-&gt;disk);<br>
 =A0 if (! data)<br>
@@ -717,9 +713,7 @@ grub_iso9660_dir (grub_device_t device, const char *pat=
h,<br>
 =A0fail:<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -733,9 +727,7 @@ grub_iso9660_open (struct grub_file *file, const char *=
name)<br>
 =A0 struct grub_fshelp_node rootnode;<br>
 =A0 struct grub_fshelp_node *foundnode;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_iso9660_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -763,9 +755,7 @@ grub_iso9660_open (struct grub_file *file, const char *=
name)<br>
 =A0 return 0;<br>
<br>
 =A0fail:<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -796,9 +786,7 @@ grub_iso9660_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
@@ -832,9 +820,7 @@ grub_iso9660_uuid (grub_device_t device, char **uuid)<b=
r>
 =A0 struct grub_iso9660_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_iso9660_mount (disk);<br>
 =A0 if (data)<br>
@@ -868,9 +854,7 @@ grub_iso9660_uuid (grub_device_t device, char **uuid)<b=
r>
 =A0 else<br>
 =A0 =A0 *uuid =3D NULL;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 =A0 =A0 =A0grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -894,9 +878,7 @@ static struct grub_fs grub_iso9660_fs =3D<br>
=A0GRUB_MOD_INIT(iso9660)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_iso9660_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(iso9660)<br>
diff --git a/fs/jfs.c b/fs/jfs.c<br>
index 3b5520f..8187005 100644<br>
--- a/fs/jfs.c<br>
+++ b/fs/jfs.c<br>
@@ -229,9 +229,7 @@ struct grub_jfs_diropen<br>
=A0} __attribute__ ((packed));<br>
<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0static grub_err_t grub_jfs_lookup_symlink (struct grub_jfs_data *data, i=
nt ino);<br>
<br>
@@ -734,9 +732,7 @@ grub_jfs_dir (grub_device_t device, const char *path,<b=
r>
 =A0 struct grub_jfs_data *data =3D 0;<br>
 =A0 struct grub_jfs_diropen *diro =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_jfs_mount (device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -773,9 +769,7 @@ grub_jfs_dir (grub_device_t device, const char *path,<b=
r>
 =A0 grub_jfs_closedir (diro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -787,9 +781,7 @@ grub_jfs_open (struct grub_file *file, const char *name=
)<br>
=A0{<br>
 =A0 struct grub_jfs_data *data;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_jfs_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -814,9 +806,7 @@ grub_jfs_open (struct grub_file *file, const char *name=
)<br>
<br>
 =A0fail:<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -839,9 +829,7 @@ grub_jfs_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
@@ -876,9 +864,7 @@ static struct grub_fs grub_jfs_fs =3D<br>
=A0GRUB_MOD_INIT(jfs)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_jfs_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(jfs)<br>
diff --git a/fs/minix.c b/fs/minix.c<br>
index 0789718..2b30c54 100644<br>
--- a/fs/minix.c<br>
+++ b/fs/minix.c<br>
@@ -112,9 +112,7 @@ struct grub_minix_data<br>
 =A0 int filename_size;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0static grub_err_t grub_minix_find_file (struct grub_minix_data *data,<br=
>
 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0const char *path);<br>
@@ -607,9 +605,7 @@ static struct grub_fs grub_minix_fs =3D<br>
=A0GRUB_MOD_INIT(minix)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_minix_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(minix)<br>
diff --git a/fs/ntfs.c b/fs/ntfs.c<br>
index 5d18159..e039be0 100644<br>
--- a/fs/ntfs.c<br>
+++ b/fs/ntfs.c<br>
@@ -25,9 +25,7 @@<br>
=A0#include &lt;grub/fshelp.h&gt;<br>
=A0#include &lt;grub/ntfs.h&gt;<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0ntfscomp_func_t grub_ntfscomp_func;<br>
<br>
@@ -885,10 +883,7 @@ grub_ntfs_dir (grub_device_t device, const char *path,=
<br>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
-<br>
<br>
 =A0 data =3D grub_ntfs_mount (device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -915,9 +910,7 @@ fail:<br>
 =A0 =A0 =A0 grub_free (data);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -928,9 +921,7 @@ grub_ntfs_open (grub_file_t file, const char *name)<br>
 =A0 struct grub_ntfs_data *data =3D 0;<br>
 =A0 struct grub_fshelp_node *mft =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_ntfs_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -968,9 +959,7 @@ fail:<br>
 =A0 =A0 =A0 grub_free (data);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -1011,9 +1000,7 @@ grub_ntfs_close (grub_file_t file)<br>
 =A0 =A0 =A0 grub_free (data);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -1025,9 +1012,7 @@ grub_ntfs_label (grub_device_t device, char **label)<=
br>
 =A0 struct grub_fshelp_node *mft =3D 0;<br>
 =A0 char *pa;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 *label =3D 0;<br>
<br>
@@ -1079,9 +1064,7 @@ fail:<br>
 =A0 =A0 =A0 grub_free (data);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -1092,9 +1075,7 @@ grub_ntfs_uuid (grub_device_t device, char **uuid)<br=
>
 =A0 struct grub_ntfs_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_ntfs_mount (disk);<br>
 =A0 if (data)<br>
@@ -1105,9 +1086,7 @@ grub_ntfs_uuid (grub_device_t device, char **uuid)<br=
>
 =A0 else<br>
 =A0 =A0 *uuid =3D NULL;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -1128,9 +1107,7 @@ static struct grub_fs grub_ntfs_fs =3D {<br>
=A0GRUB_MOD_INIT (ntfs)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_ntfs_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI (ntfs)<br>
diff --git a/fs/reiserfs.c b/fs/reiserfs.c<br>
index 16a9e04..30bd872 100644<br>
--- a/fs/reiserfs.c<br>
+++ b/fs/reiserfs.c<br>
@@ -60,9 +60,7 @@<br>
<br>
=A0#define S_IFLNK 0xA000<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0#define assert(boolean) real_assert (boolean, __FILE__, __LINE__)<br>
=A0static inline void<br>
@@ -986,9 +984,7 @@ grub_reiserfs_open (struct grub_file *file, const char =
*name)<br>
 =A0 grub_uint32_t block_number;<br>
 =A0 grub_uint16_t entry_version, block_size, entry_location;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
 =A0 data =3D grub_reiserfs_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (! data)<br>
 =A0 =A0 goto fail;<br>
@@ -1061,9 +1057,7 @@ grub_reiserfs_open (struct grub_file *file, const cha=
r *name)<br>
 =A0 assert (grub_errno !=3D GRUB_ERR_NONE);<br>
 =A0 grub_free (found);<br>
 =A0 grub_free (data);<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
 =A0 return grub_errno;<br>
=A0}<br>
<br>
@@ -1257,9 +1251,7 @@ grub_reiserfs_close (grub_file_t file)<br>
<br>
 =A0 grub_free (data);<br>
 =A0 grub_free (node);<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
<br>
@@ -1287,9 +1279,7 @@ grub_reiserfs_dir (grub_device_t device, const char *=
path,<br>
 =A0 =A0 =A0 grub_free (node);<br>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 =A0 }<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
 =A0 data =3D grub_reiserfs_mount (device-&gt;disk);<br>
 =A0 if (! data)<br>
 =A0 =A0 goto fail;<br>
@@ -1311,16 +1301,12 @@ grub_reiserfs_dir (grub_device_t device, const char=
 *path,<br>
 =A0 =A0 goto fail;<br>
 =A0 grub_reiserfs_iterate_dir (found, iterate);<br>
 =A0 grub_free (data);<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
 =A0 return GRUB_ERR_NONE;<br>
<br>
 =A0fail:<br>
 =A0 grub_free (data);<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
 =A0 return grub_errno;<br>
=A0}<br>
<br>
@@ -1347,9 +1333,7 @@ grub_reiserfs_uuid (grub_device_t device, char **uuid=
)<br>
 =A0 struct grub_reiserfs_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_reiserfs_mount (disk);<br>
 =A0 if (data)<br>
@@ -1364,9 +1348,7 @@ grub_reiserfs_uuid (grub_device_t device, char **uuid=
)<br>
 =A0 else<br>
 =A0 =A0 *uuid =3D NULL;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -1388,9 +1370,7 @@ static struct grub_fs grub_reiserfs_fs =3D<br>
=A0GRUB_MOD_INIT(reiserfs)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_reiserfs_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(reiserfs)<br>
diff --git a/fs/sfs.c b/fs/sfs.c<br>
index 314a6fd..8dc5951 100644<br>
--- a/fs/sfs.c<br>
+++ b/fs/sfs.c<br>
@@ -135,9 +135,7 @@ struct grub_sfs_data<br>
 =A0 char *label;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
<br>
=A0/* Lookup the extent starting with BLOCK in the filesystem described<br>
@@ -454,9 +452,7 @@ grub_sfs_open (struct grub_file *file, const char *name=
)<br>
 =A0 struct grub_sfs_data *data;<br>
 =A0 struct grub_fshelp_node *fdiro =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_sfs_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -483,9 +479,7 @@ grub_sfs_open (struct grub_file *file, const char *name=
)<br>
 =A0 =A0 grub_free (data-&gt;label);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -496,9 +490,7 @@ grub_sfs_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
@@ -540,9 +532,7 @@ grub_sfs_dir (grub_device_t device, const char *path,<b=
r>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_sfs_mount (device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -562,9 +552,7 @@ grub_sfs_dir (grub_device_t device, const char *path,<b=
r>
 =A0 =A0 grub_free (data-&gt;label);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -600,9 +588,7 @@ static struct grub_fs grub_sfs_fs =3D<br>
=A0GRUB_MOD_INIT(sfs)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_sfs_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(sfs)<br>
diff --git a/fs/udf.c b/fs/udf.c<br>
index bbad458..53fb63b 100644<br>
--- a/fs/udf.c<br>
+++ b/fs/udf.c<br>
@@ -356,9 +356,7 @@ struct grub_fshelp_node<br>
 =A0 int part_ref;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0static grub_uint32_t<br>
=A0grub_udf_get_block (struct grub_udf_data *data,<br>
@@ -790,9 +788,7 @@ grub_udf_dir (grub_device_t device, const char *path,<b=
r>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_udf_mount (device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -814,9 +810,7 @@ grub_udf_dir (grub_device_t device, const char *path,<b=
r>
=A0fail:<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -828,9 +822,7 @@ grub_udf_open (struct grub_file *file, const char *name=
)<br>
 =A0 struct grub_fshelp_node rootnode;<br>
 =A0 struct grub_fshelp_node *foundnode;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_udf_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -851,9 +843,7 @@ grub_udf_open (struct grub_file *file, const char *name=
)<br>
 =A0 return 0;<br>
<br>
=A0fail:<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -879,9 +869,7 @@ grub_udf_close (grub_file_t file)<br>
 =A0 =A0 =A0 grub_free (node);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
@@ -916,9 +904,7 @@ static struct grub_fs grub_udf_fs =3D {<br>
=A0GRUB_MOD_INIT (udf)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_udf_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI (udf)<br>
diff --git a/fs/ufs.c b/fs/ufs.c<br>
index b799449..562bf7b 100644<br>
--- a/fs/ufs.c<br>
+++ b/fs/ufs.c<br>
@@ -207,9 +207,7 @@ struct grub_ufs_data<br>
 =A0 int linknest;<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
=A0/* Forward declaration. =A0*/<br>
=A0static grub_err_t grub_ufs_find_file (struct grub_ufs_data *data,<br>
@@ -720,9 +718,7 @@ grub_ufs_label (grub_device_t device, char **label)<br>
=A0{<br>
 =A0 struct grub_ufs_data *data =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 *label =3D 0;<br>
<br>
@@ -733,9 +729,7 @@ grub_ufs_label (grub_device_t device, char **label)<br>
 =A0 =A0 =A0 =A0 *label =3D grub_strdup ((char *) data-&gt;sblock.volume_na=
me);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -748,9 +742,7 @@ grub_ufs_mtime (grub_device_t device, grub_int32_t *tm)=
<br>
=A0{<br>
 =A0 struct grub_ufs_data *data =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_ufs_mount (device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -760,9 +752,7 @@ grub_ufs_mtime (grub_device_t device, grub_int32_t *tm)=
<br>
 =A0 else<br>
 =A0 =A0 *tm =3D grub_le_to_cpu64 (data-&gt;sblock.mtime2);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -786,9 +776,7 @@ static struct grub_fs grub_ufs_fs =3D<br>
=A0GRUB_MOD_INIT(ufs)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_ufs_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(ufs)<br>
diff --git a/fs/xfs.c b/fs/xfs.c<br>
index a5c2d42..3907abc 100644<br>
--- a/fs/xfs.c<br>
+++ b/fs/xfs.c<br>
@@ -148,9 +148,7 @@ struct grub_xfs_data<br>
<br>
=A0};<br>
<br>
-#ifndef GRUB_UTIL<br>
=A0static grub_dl_t my_mod;<br>
-#endif<br>
<br>
<br>
<br>
@@ -641,9 +639,7 @@ grub_xfs_dir (grub_device_t device, const char *path,<b=
r>
 =A0 =A0 =A0 return hook (filename, &amp;info);<br>
 =A0 =A0 }<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_xfs_mount (device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -661,9 +657,7 @@ grub_xfs_dir (grub_device_t device, const char *path,<b=
r>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
<br>
@@ -678,9 +672,7 @@ grub_xfs_open (struct grub_file *file, const char *name=
)<br>
 =A0 struct grub_xfs_data *data;<br>
 =A0 struct grub_fshelp_node *fdiro =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_xfs_mount (file-&gt;device-&gt;disk);<br>
 =A0 if (!data)<br>
@@ -714,9 +706,7 @@ grub_xfs_open (struct grub_file *file, const char *name=
)<br>
 =A0 =A0 grub_free (fdiro);<br>
 =A0 grub_free (data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return grub_errno;<br>
=A0}<br>
@@ -738,9 +728,7 @@ grub_xfs_close (grub_file_t file)<br>
=A0{<br>
 =A0 grub_free (file-&gt;data);<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 return GRUB_ERR_NONE;<br>
=A0}<br>
@@ -752,9 +740,7 @@ grub_xfs_label (grub_device_t device, char **label)<br>
 =A0 struct grub_xfs_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_xfs_mount (disk);<br>
 =A0 if (data)<br>
@@ -762,9 +748,7 @@ grub_xfs_label (grub_device_t device, char **label)<br>
 =A0 else<br>
 =A0 =A0 *label =3D 0;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -777,9 +761,7 @@ grub_xfs_uuid (grub_device_t device, char **uuid)<br>
 =A0 struct grub_xfs_data *data;<br>
 =A0 grub_disk_t disk =3D device-&gt;disk;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
<br>
 =A0 data =3D grub_xfs_mount (disk);<br>
 =A0 if (data)<br>
@@ -794,9 +776,7 @@ grub_xfs_uuid (grub_device_t device, char **uuid)<br>
 =A0 else<br>
 =A0 =A0 *uuid =3D NULL;<br>
<br>
-#ifndef GRUB_UTIL<br>
 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
<br>
 =A0 grub_free (data);<br>
<br>
@@ -820,9 +800,7 @@ static struct grub_fs grub_xfs_fs =3D<br>
=A0GRUB_MOD_INIT(xfs)<br>
=A0{<br>
 =A0 grub_fs_register (&amp;grub_xfs_fs);<br>
-#ifndef GRUB_UTIL<br>
 =A0 my_mod =3D mod;<br>
-#endif<br>
=A0}<br>
<br>
=A0GRUB_MOD_FINI(xfs)<br>
diff --git a/include/grub/dl.h b/include/grub/dl.h<br>
index 5e46374..4ff6240 100644<br>
--- a/include/grub/dl.h<br>
+++ b/include/grub/dl.h<br>
@@ -82,8 +82,23 @@ grub_dl_t grub_dl_load_core (void *addr, grub_size_t siz=
e);<br>
=A0int EXPORT_FUNC(grub_dl_unload) (grub_dl_t mod);<br>
=A0void grub_dl_unload_unneeded (void);<br>
=A0void grub_dl_unload_all (void);<br>
+#ifdef GRUB_UTIL<br>
+static inline int<br>
+grub_dl_ref (grub_dl_t mod)<br>
+{<br>
+ =A0(void) mod;<br>
+ =A0return 0;<br>
+}<br>
+static inline int<br>
+grub_dl_unref (grub_dl_t mod)<br>
+{<br>
+ =A0(void) mod;<br>
+ =A0return 0;<br>
+}<br>
+#else<br>
=A0int EXPORT_FUNC(grub_dl_ref) (grub_dl_t mod);<br>
=A0int EXPORT_FUNC(grub_dl_unref) (grub_dl_t mod);<br>
+#endif<br>
=A0void EXPORT_FUNC(grub_dl_iterate) (int (*hook) (grub_dl_t mod));<br>
=A0grub_dl_t EXPORT_FUNC(grub_dl_get) (const char *name);<br>
=A0grub_err_t EXPORT_FUNC(grub_dl_register_symbol) (const char *name, void =
*addr,<br>
diff --git a/loader/xnu.c b/loader/xnu.c<br>
index 2b6ffa4..18264bc 100644<br>
--- a/loader/xnu.c<br>
+++ b/loader/xnu.c<br>
@@ -1306,20 +1306,16 @@ grub_cmd_xnu_resume (grub_command_t cmd __attribute=
__ ((unused)),<br>
=A0void<br>
=A0grub_xnu_lock ()<br>
=A0{<br>
-#ifndef GRUB_UTIL<br>
 =A0 if (!locked)<br>
 =A0 =A0 grub_dl_ref (my_mod);<br>
-#endif<br>
 =A0 locked =3D 1;<br>
=A0}<br>
<br>
=A0void<br>
=A0grub_xnu_unlock ()<br>
=A0{<br>
-#ifndef GRUB_UTIL<br>
 =A0 if (locked)<br>
 =A0 =A0 grub_dl_unref (my_mod);<br>
-#endif<br>
 =A0 locked =3D 0;<br>
=A0}<br>
<br>
<br>
<br>
--<br>
Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br>

--0015174c111ed1341604697897d6--


