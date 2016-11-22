Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c9Fz0-0006jK-F4
	for mharc-grub-devel@gnu.org; Tue, 22 Nov 2016 13:39:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c9Fyx-0006hY-8X
	for grub-devel@gnu.org; Tue, 22 Nov 2016 13:39:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c9Fys-00083v-Af
	for grub-devel@gnu.org; Tue, 22 Nov 2016 13:39:51 -0500
Received: from mail-qt0-x242.google.com ([2607:f8b0:400d:c0d::242]:32946)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c9Fys-00083q-4j
	for grub-devel@gnu.org; Tue, 22 Nov 2016 13:39:46 -0500
Received: by mail-qt0-x242.google.com with SMTP id n6so3779033qtd.0
	for <grub-devel@gnu.org>; Tue, 22 Nov 2016 10:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to;
	bh=+Lde9gfc9hRAsM/2fopqDyF/lTKdhKD9EasqwGh4I7Q=;
	b=Bq9x5ZJqIPdLhTzCX4lsd/rb/nwynrpDKyY9LCK/l84LyfxrbnPTjTOrDnPmr1tn0l
	U/J5lryL5CrZYjaYpiBe/wXoiCMJJW//+Sz52b4KWt7JHktN01Qutpku7ii76BqhI8MO
	xpO89UD0VCo7OS9DuWmL6K/2NqYGNslfl+r2q1HkX66u04gSbgLqqfzgB6EFo3qFqLT0
	dZoXR781fJ+n+IHy8Esg8I5/vQR4qcAYIMdRgmkXq0khyXWfzP4AR5zKozXCJYSBcba1
	6o2ALw0+WQOPD0VNoQbawCT4qBC3FEogLKTEqYWRg4Mh1TfSQ5cl5zMiOJcJBIur+BWY
	ZeFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=+Lde9gfc9hRAsM/2fopqDyF/lTKdhKD9EasqwGh4I7Q=;
	b=SONnHKoj/1NjBVonZPAbDax9UhUe05VzoZEQuJMMEY4XqK/xx/DozTpxGJGXnV7Ljt
	rPYt/HTVufI/3Kcl//TLZjWQTYyd/rRSFqhBlCUKDlmUkuThDu47GnIe0caCSF4bEXqD
	7W8zlYVFjU6qdfQtCo5dCpv0hiF5OFQiWYBBCL27rtIGsOJ+jI2HjrdZiDh+OtXKgBO8
	QABnIkVneK3bIGveEAW7Yw2NGRb6VDr/uAyZ1QtPdtvOpmEKc3DPA4AQTPYCECKHO9VE
	1LnS5ga8EnFJf0FckckGNO9lbdYSP5n0ctYGzoLhvlEjRVpjfg915ymenUr34B8Qp/Ks
	cr6A==
X-Gm-Message-State: AKaTC02e63fnBhIbRfl/JmZMBQalC2U09IINM8w9YLSnj2TpaH1SW7ZAbewxSt+ncnPG2w==
X-Received: by 10.25.89.137 with SMTP id n131mr4920421lfb.75.1479839985362;
	Tue, 22 Nov 2016 10:39:45 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55]) by smtp.gmail.com with ESMTPSA id
	h76sm6563622lji.39.2016.11.22.10.39.43
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 22 Nov 2016 10:39:44 -0800 (PST)
Subject: Re: [PATCH v2] grub-file: fix segmentation fault
To: Daniel Kiper <dkiper@net-space.pl>,
	=?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?=
	<phcoder@gmail.com>, The development of GNU GRUB <grub-devel@gnu.org>
References: <20160412062412.GA16964@linux-9gqx.suse>
	<20161117190849.GC7245@router-fw-old.local.net-space.pl>
	<CAA91j0UqwL-m+zTAsTzSkwwYXhcAYQBPrxD0mmwTs3XW7ow4dw@mail.gmail.com>
	<20161122071008.GD17065@linux-9gqx.suse.de>
Cc: dann frazier <dann.frazier@canonical.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <aaf00290-52fa-d646-4bd6-34a6620d1e13@gmail.com>
Date: Tue, 22 Nov 2016 21:39:43 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <20161122071008.GD17065@linux-9gqx.suse.de>
Content-Type: multipart/mixed; boundary="------------16E535D094942E078367B3AD"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::242
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Nov 2016 18:39:53 -0000

This is a multi-part message in MIME format.
--------------16E535D094942E078367B3AD
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

22.11.2016 10:10, Michael Chang пишет:
> On Fri, Nov 18, 2016 at 11:50:25AM +0300, Andrei Borzenkov wrote:
>> Hmm ... I must admit I am confused how we can get NULL here. Filters
>> are called after primary file->name is set and each filter copies
>> previous struct file, which means returned file will inherit pointer
>> to the same file name.
> 
> No. I don't think so. Looking into gzio or xzio file filters they did not copy
> original handle to new allocated one. And the new handle gets initialized
> without file->name being set from original one. The new handle then returned
> to upper file layer with file->name being null.
> 

Right, I was mistaken.

>> Anyway, exactly because filters themselves do not free file->name this
>> patch means memory leak.
> 
> Same reason above, as long as the filters did not allocate it, they did not
> need to free.
> 

Yes, but your patch allocates copy of name and (some) filters set it to
NULL so it is leaked.

What about attached patch? It does not increase size of kernel.

I am not thrilled as it does require more discipline from filter author.
OTOH we may find some way to consolidate boilerplate later.

@Dann, this also solves your concerns about layering violation in
progress module as side effect. Could you test this patch? Thank you!

>> Michael, could you provide reproducer for it?
> 
> I can still reproduce the segfault on latest git HEAD. Here is kernel image
> attached to reproduce the problem with:
> 
>  grub/build-xen # ./grub-file --is-x86_64-xen-domu /boot/vmlinux-4.8.4-1-default.gz
>  Segmentation fault (core dumped)
> 
> Thanks,
> Michael
> 


--------------16E535D094942E078367B3AD
Content-Type: text/x-patch;
 name="file-filter-filename.patch"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
 filename="file-filter-filename.patch"

From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: [PATCH] file: make sure file name is set when filters are used

In grub_file_open the file handle returned by file filters has no file->n=
ame
set which leads to segmentation fault later referenced by grub_elf_file. =
This
patch tries to fix the problem.

 gdb --args ./grub-file --is-x86_64-xen-domu /boot/vmlinux-4.1.12-1-defau=
lt.gz

 (gdb) bt
 #0  0x000000000047597e in grub_strlen (s=3D0x0) at ../grub-core/kern/mis=
c.c:558
 #1  0x00000000004757e2 in grub_strdup (s=3D0x0) at ../grub-core/kern/mis=
c.c:463
 #2  0x0000000000406418 in grub_elf_file (file=3D0x6dfb50, filename=3D0x0=
) at ../grub-core/kern/elf.c:89
 #3  0x00000000004043b3 in grub_xen_file (file=3D0x6dfb50) at ../grub-cor=
e/loader/i386/xen_file.c:29
 #4  0x0000000000403930 in grub_cmd_file (ctxt=3D0x7fffffffe120, argc=3D1=
, args=3D0x6dfa00) at ../grub-core/commands/file.c:425
 #5  0x000000000047e178 in grub_extcmd_dispatcher (cmd=3D0x6df730, argc=3D=
2, args=3D0x6ddfb0, script=3D0x0) at ../grub-core/commands/extcmd.c:54
 #6  0x000000000047e1d7 in grub_extcmd_dispatch (cmd=3D0x6df730, argc=3D2=
, args=3D0x6ddfb0) at ../grub-core/commands/extcmd.c:67
 #7  0x0000000000402945 in main (argc=3D3, argv=3D0x7fffffffe2e8) at ../u=
til/grub-file.c:102
 (gdb) frame 3
 #3  0x00000000004043b3 in grub_xen_file (file=3D0x6dfb50) at ../grub-cor=
e/loader/i386/xen_file.c:29
 29        elf =3D grub_elf_file (file, file->name);

Initialize file->name early and make sure it is set in file structure ret=
urned
by each filter. Note that each filter must set it to NULL in its ->close =
method
to avoid double free.

It also makes redundant special case for net in progress module, because =
now file
name is set also for net files.

Reported by: Michael Chang <mchang@suse.com>

---
 grub-core/commands/verify.c | 1 +
 grub-core/io/bufio.c        | 3 +++
 grub-core/io/gzio.c         | 2 ++
 grub-core/io/lzopio.c       | 2 ++
 grub-core/io/offset.c       | 3 +++
 grub-core/io/xzio.c         | 2 ++
 grub-core/kern/file.c       | 5 ++---
 grub-core/lib/progress.c    | 7 +------
 8 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/grub-core/commands/verify.c b/grub-core/commands/verify.c
index 67cb1c7..a959929 100644
--- a/grub-core/commands/verify.c
+++ b/grub-core/commands/verify.c
@@ -845,6 +845,7 @@ verified_close (struct grub_file *file)
=20
   /* device and name are freed by parent */
   file->device =3D 0;
+  /* Must set to NULL to prevent double free in grub_file_close */
   file->name =3D 0;
=20
   return grub_errno;
diff --git a/grub-core/io/bufio.c b/grub-core/io/bufio.c
index 2243827..3a8a53c 100644
--- a/grub-core/io/bufio.c
+++ b/grub-core/io/bufio.c
@@ -72,6 +72,7 @@ grub_bufio_open (grub_file_t io, int size)
   bufio->block_size =3D size;
=20
   file->device =3D io->device;
+  file->name =3D io->name;
   file->size =3D io->size;
   file->data =3D bufio;
   file->fs =3D &grub_bufio_fs;
@@ -191,6 +192,8 @@ grub_bufio_close (grub_file_t file)
   grub_free (bufio);
=20
   file->device =3D 0;
+  /* Must set to NULL to prevent double free in grub_file_close */
+  file->name =3D 0;
=20
   return grub_errno;
 }
diff --git a/grub-core/io/gzio.c b/grub-core/io/gzio.c
index 0f2ea6b..17dcbe3 100644
--- a/grub-core/io/gzio.c
+++ b/grub-core/io/gzio.c
@@ -1144,6 +1144,7 @@ grub_gzio_open (grub_file_t io, const char *name __=
attribute__ ((unused)))
   gzio->file =3D io;
=20
   file->device =3D io->device;
+  file->name =3D io->name;
   file->data =3D gzio;
   file->fs =3D &grub_gzio_fs;
   file->not_easily_seekable =3D 1;
@@ -1291,6 +1292,7 @@ grub_gzio_close (grub_file_t file)
=20
   /* No need to close the same device twice.  */
   file->device =3D 0;
+  /* Must set to NULL to prevent double free in grub_file_close */
   file->name =3D 0;
=20
   return grub_errno;
diff --git a/grub-core/io/lzopio.c b/grub-core/io/lzopio.c
index 7559c6c..52acde4 100644
--- a/grub-core/io/lzopio.c
+++ b/grub-core/io/lzopio.c
@@ -427,6 +427,7 @@ grub_lzopio_open (grub_file_t io,
   lzopio->file =3D io;
=20
   file->device =3D io->device;
+  file->name =3D io->name;
   file->data =3D lzopio;
   file->fs =3D &grub_lzopio_fs;
   file->size =3D GRUB_FILE_SIZE_UNKNOWN;
@@ -523,6 +524,7 @@ grub_lzopio_close (grub_file_t file)
=20
   /* Device must not be closed twice.  */
   file->device =3D 0;
+  /* Must set to NULL to prevent double free in grub_file_close */
   file->name =3D 0;
   return grub_errno;
 }
diff --git a/grub-core/io/offset.c b/grub-core/io/offset.c
index ebed0eb..1de192e 100644
--- a/grub-core/io/offset.c
+++ b/grub-core/io/offset.c
@@ -46,6 +46,8 @@ grub_offset_close (grub_file_t file)
=20
   /* No need to close the same device twice.  */
   file->device =3D 0;
+  /* Must set to NULL to prevent double free in grub_file_close */
+  file->name =3D 0;
=20
   return 0;
 }
@@ -88,6 +90,7 @@ grub_file_offset_open (grub_file_t parent, grub_off_t s=
tart, grub_off_t size)
   off_data->parent =3D parent;
=20
   off_file->device =3D parent->device;
+  off_file->name =3D parent->name;
   off_file->data =3D off_data;
   off_file->fs =3D &grub_offset_fs;
   off_file->size =3D size;
diff --git a/grub-core/io/xzio.c b/grub-core/io/xzio.c
index a3536ad..cdf6cef 100644
--- a/grub-core/io/xzio.c
+++ b/grub-core/io/xzio.c
@@ -189,6 +189,7 @@ grub_xzio_open (grub_file_t io,
   xzio->file =3D io;
=20
   file->device =3D io->device;
+  file->name =3D io->name;
   file->data =3D xzio;
   file->fs =3D &grub_xzio_fs;
   file->size =3D GRUB_FILE_SIZE_UNKNOWN;
@@ -319,6 +320,7 @@ grub_xzio_close (grub_file_t file)
=20
   /* Device must not be closed twice.  */
   file->device =3D 0;
+  /* Must set to NULL to prevent double free in grub_file_close */
   file->name =3D 0;
   return grub_errno;
 }
diff --git a/grub-core/kern/file.c b/grub-core/kern/file.c
index 668f893..dd6c28a 100644
--- a/grub-core/kern/file.c
+++ b/grub-core/kern/file.c
@@ -88,6 +88,8 @@ grub_file_open (const char *name)
     goto fail;
=20
   file->device =3D device;
+  file->name =3D grub_strdup (name);
+  grub_errno =3D GRUB_ERR_NONE;
=20
   /* In case of relative pathnames and non-Unix systems (like Windows)
    * name of host files may not start with `/'. Blocklists for host file=
s
@@ -111,9 +113,6 @@ grub_file_open (const char *name)
   if ((file->fs->open) (file, file_name) !=3D GRUB_ERR_NONE)
     goto fail;
=20
-  file->name =3D grub_strdup (name);
-  grub_errno =3D GRUB_ERR_NONE;
-
   for (filter =3D 0; file && filter < ARRAY_SIZE (grub_file_filters_enab=
led);
        filter++)
     if (grub_file_filters_enabled[filter])
diff --git a/grub-core/lib/progress.c b/grub-core/lib/progress.c
index 4b7cbbc..c8efdb1 100644
--- a/grub-core/lib/progress.c
+++ b/grub-core/lib/progress.c
@@ -77,12 +77,7 @@ grub_file_progress_hook_real (grub_disk_addr_t sector =
__attribute__ ((unused)),
 	percent =3D grub_divmod64 (100 * file->progress_offset,
 				 file->size, 0);
=20
-      /* grub_net_fs_open() saves off partial file structure before name=
 is initialized.
-         It already saves passed file name in net structure so just use =
it in this case.
-       */
-      if (file->device->net)
-	partial_file_name =3D grub_strrchr (file->device->net->name, '/');
-      else if (file->name) /* grub_file_open() may leave it as NULL */
+      if (file->name) /* grub_file_open() may leave it as NULL */
 	partial_file_name =3D grub_strrchr (file->name, '/');
       else
 	partial_file_name =3D NULL;
--=20
tg: (c9a8d03..) u/file-filter-filename (depends on: master)

--------------16E535D094942E078367B3AD--

