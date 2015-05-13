Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YsPRD-0003EZ-DE
	for mharc-grub-devel@gnu.org; Wed, 13 May 2015 01:42:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49268)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YsPR8-0003ES-TW
	for grub-devel@gnu.org; Wed, 13 May 2015 01:42:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YsPR5-0005uL-K9
	for grub-devel@gnu.org; Wed, 13 May 2015 01:42:30 -0400
Received: from mail-wg0-x233.google.com ([2a00:1450:400c:c00::233]:32936)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YsPR5-0005sx-2m
	for grub-devel@gnu.org; Wed, 13 May 2015 01:42:27 -0400
Received: by wgin8 with SMTP id n8so31751878wgi.0
	for <grub-devel@gnu.org>; Tue, 12 May 2015 22:42:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=aUrSvjqRESAic+GC+YuJLcBR+yGbXmxyWLkMZq3aYZw=;
	b=xZW2WLAFjVe07iNuiE4Z8L04D6yXLoWEGlBDIH5RP2WSmnaS6CrYZNh7+TVHp+DpuH
	Z0wvsS2Qc2fP+WbBqqrmIgecC35zbkjpJY9QWu86LkmLY11trp9oQ7dn8MGdlE4giaZR
	YLGvNjc/OpGRTKbhRy3KUmZit1SHQIDVypA0ZYHFa8vf4juqNpOgN3UEqM3cxny/o189
	3q2840A4zYiEjrncN/dPucb+K1oCP4m0N1rphczgTL7pk3uYxo+r/rMTcQhSIUOpNPJS
	pulV0TbI72v/VAkdQGwZtfgHbpgGLwa5nSG6hFVsiIgCw+ITRMr3fOzCVJA7ApBhMVAS
	z2Og==
MIME-Version: 1.0
X-Received: by 10.194.77.205 with SMTP id u13mr35816257wjw.48.1431495746350;
	Tue, 12 May 2015 22:42:26 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Tue, 12 May 2015 22:42:26 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Tue, 12 May 2015 22:42:26 -0700 (PDT)
In-Reply-To: <1431491811-19051-1-git-send-email-arvidjaar@gmail.com>
References: <1431491811-19051-1-git-send-email-arvidjaar@gmail.com>
Date: Wed, 13 May 2015 07:42:26 +0200
Message-ID: <CAEaD8JN_hu3FqUCZwLGUwPU+H9zyGjOadjgYmWi3qOB62Joddw@mail.gmail.com>
Subject: Re: [PATCH] remove extra newlines in grub_util_* strings
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfcedb675739a0515f013a6
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::233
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
X-List-Received-Date: Wed, 13 May 2015 05:42:33 -0000

--047d7bfcedb675739a0515f013a6
Content-Type: text/plain; charset=UTF-8

Go ahead
On May 13, 2015 06:37, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:

> grub_util_{info,warn,error} already add trailing newlines, so remove
> them from format strings. Also trailing full stops are already added.
>
> ---
>  grub-core/bus/emu/pci.c        |  2 +-
>  grub-core/disk/lvm.c           | 40
> ++++++++++++++++++++--------------------
>  grub-core/osdep/linux/ofpath.c |  2 +-
>  util/grub-install-common.c     |  2 +-
>  util/grub-install.c            |  6 +++---
>  util/grub-mknetdir.c           |  2 +-
>  util/grub-pe2elf.c             |  2 +-
>  util/mkimage.c                 |  4 ++--
>  8 files changed, 30 insertions(+), 30 deletions(-)
>
> diff --git a/grub-core/bus/emu/pci.c b/grub-core/bus/emu/pci.c
> index 663e554..267f262 100644
> --- a/grub-core/bus/emu/pci.c
> +++ b/grub-core/bus/emu/pci.c
> @@ -55,7 +55,7 @@ grub_pci_device_map_range (grub_pci_device_t dev,
> grub_addr_t base,
>    int err;
>    err = pci_device_map_range (dev, base, size, PCI_DEV_MAP_FLAG_WRITABLE,
> &addr);
>    if (err)
> -    grub_util_error ("mapping 0x%llx failed (error %d)\n",
> +    grub_util_error ("mapping 0x%llx failed (error %d)",
>                      (unsigned long long) base, err);
>    return addr;
>  }
> diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
> index 9b97004..7b265c7 100644
> --- a/grub-core/disk/lvm.c
> +++ b/grub-core/disk/lvm.c
> @@ -160,7 +160,7 @@ grub_lvm_detect (grub_disk_t disk,
>                   "we don't support multiple LVM data areas");
>
>  #ifdef GRUB_UTIL
> -      grub_util_info ("we don't support multiple LVM data areas\n");
> +      grub_util_info ("we don't support multiple LVM data areas");
>  #endif
>        goto fail;
>      }
> @@ -189,7 +189,7 @@ grub_lvm_detect (grub_disk_t disk,
>        grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>                   "unknown LVM metadata header");
>  #ifdef GRUB_UTIL
> -      grub_util_info ("unknown LVM metadata header\n");
> +      grub_util_info ("unknown LVM metadata header");
>  #endif
>        goto fail2;
>      }
> @@ -213,7 +213,7 @@ grub_lvm_detect (grub_disk_t disk,
>    if (q == metadatabuf + mda_size)
>      {
>  #ifdef GRUB_UTIL
> -      grub_util_info ("error parsing metadata\n");
> +      grub_util_info ("error parsing metadata");
>  #endif
>        goto fail2;
>      }
> @@ -230,7 +230,7 @@ grub_lvm_detect (grub_disk_t disk,
>    if (p == NULL)
>      {
>  #ifdef GRUB_UTIL
> -      grub_util_info ("couldn't find ID\n");
> +      grub_util_info ("couldn't find ID");
>  #endif
>        goto fail3;
>      }
> @@ -258,7 +258,7 @@ grub_lvm_detect (grub_disk_t disk,
>        if (p == NULL)
>         {
>  #ifdef GRUB_UTIL
> -         grub_util_info ("unknown extent size\n");
> +         grub_util_info ("unknown extent size");
>  #endif
>           goto fail4;
>         }
> @@ -306,7 +306,7 @@ grub_lvm_detect (grub_disk_t disk,
>               if (p == NULL)
>                 {
>  #ifdef GRUB_UTIL
> -                 grub_util_info ("unknown pe_start\n");
> +                 grub_util_info ("unknown pe_start");
>  #endif
>                   goto pvs_fail;
>                 }
> @@ -315,7 +315,7 @@ grub_lvm_detect (grub_disk_t disk,
>               if (p == NULL)
>                 {
>  #ifdef GRUB_UTIL
> -                 grub_util_info ("error parsing pe_start\n");
> +                 grub_util_info ("error parsing pe_start");
>  #endif
>                   goto pvs_fail;
>                 }
> @@ -402,7 +402,7 @@ grub_lvm_detect (grub_disk_t disk,
>                 if (p == NULL)
>                   {
>  #ifdef GRUB_UTIL
> -                   grub_util_info ("couldn't find ID\n");
> +                   grub_util_info ("couldn't find ID");
>  #endif
>                     goto lvs_fail;
>                   }
> @@ -422,7 +422,7 @@ grub_lvm_detect (grub_disk_t disk,
>               if (p == NULL)
>                 {
>  #ifdef GRUB_UTIL
> -                 grub_util_info ("unknown segment_count\n");
> +                 grub_util_info ("unknown segment_count");
>  #endif
>                   goto lvs_fail;
>                 }
> @@ -436,7 +436,7 @@ grub_lvm_detect (grub_disk_t disk,
>                   if (p == NULL)
>                     {
>  #ifdef GRUB_UTIL
> -                     grub_util_info ("unknown segment\n");
> +                     grub_util_info ("unknown segment");
>  #endif
>                       goto lvs_segment_fail;
>                     }
> @@ -445,7 +445,7 @@ grub_lvm_detect (grub_disk_t disk,
>                   if (p == NULL)
>                     {
>  #ifdef GRUB_UTIL
> -                     grub_util_info ("unknown start_extent\n");
> +                     grub_util_info ("unknown start_extent");
>  #endif
>                       goto lvs_segment_fail;
>                     }
> @@ -453,7 +453,7 @@ grub_lvm_detect (grub_disk_t disk,
>                   if (p == NULL)
>                     {
>  #ifdef GRUB_UTIL
> -                     grub_util_info ("unknown extent_count\n");
> +                     grub_util_info ("unknown extent_count");
>  #endif
>                       goto lvs_segment_fail;
>                     }
> @@ -475,7 +475,7 @@ grub_lvm_detect (grub_disk_t disk,
>                       if (p == NULL)
>                         {
>  #ifdef GRUB_UTIL
> -                         grub_util_info ("unknown stripe_count\n");
> +                         grub_util_info ("unknown stripe_count");
>  #endif
>                           goto lvs_segment_fail;
>                         }
> @@ -491,7 +491,7 @@ grub_lvm_detect (grub_disk_t disk,
>                       if (p == NULL)
>                         {
>  #ifdef GRUB_UTIL
> -                         grub_util_info ("unknown stripes\n");
> +                         grub_util_info ("unknown stripes");
>  #endif
>                           goto lvs_segment_fail2;
>                         }
> @@ -533,7 +533,7 @@ grub_lvm_detect (grub_disk_t disk,
>                       if (p == NULL)
>                         {
>  #ifdef GRUB_UTIL
> -                         grub_util_info ("unknown mirror_count\n");
> +                         grub_util_info ("unknown mirror_count");
>  #endif
>                           goto lvs_segment_fail;
>                         }
> @@ -545,7 +545,7 @@ grub_lvm_detect (grub_disk_t disk,
>                       if (p == NULL)
>                         {
>  #ifdef GRUB_UTIL
> -                         grub_util_info ("unknown mirrors\n");
> +                         grub_util_info ("unknown mirrors");
>  #endif
>                           goto lvs_segment_fail2;
>                         }
> @@ -607,7 +607,7 @@ grub_lvm_detect (grub_disk_t disk,
>                       if (p == NULL)
>                         {
>  #ifdef GRUB_UTIL
> -                         grub_util_info ("unknown device_count\n");
> +                         grub_util_info ("unknown device_count");
>  #endif
>                           goto lvs_segment_fail;
>                         }
> @@ -618,7 +618,7 @@ grub_lvm_detect (grub_disk_t disk,
>                           if (p == NULL)
>                             {
>  #ifdef GRUB_UTIL
> -                             grub_util_info ("unknown stripe_size\n");
> +                             grub_util_info ("unknown stripe_size");
>  #endif
>                               goto lvs_segment_fail;
>                             }
> @@ -631,7 +631,7 @@ grub_lvm_detect (grub_disk_t disk,
>                       if (p == NULL)
>                         {
>  #ifdef GRUB_UTIL
> -                         grub_util_info ("unknown raids\n");
> +                         grub_util_info ("unknown raids");
>  #endif
>                           goto lvs_segment_fail2;
>                         }
> @@ -678,7 +678,7 @@ grub_lvm_detect (grub_disk_t disk,
>                       p2 = grub_strchr (p, '"');
>                       if (p2)
>                         *p2 = 0;
> -                     grub_util_info ("unknown LVM type %s\n", p);
> +                     grub_util_info ("unknown LVM type %s", p);
>                       if (p2)
>                         *p2 ='"';
>  #endif
> diff --git a/grub-core/osdep/linux/ofpath.c
> b/grub-core/osdep/linux/ofpath.c
> index 05b1ecd..a79682a 100644
> --- a/grub-core/osdep/linux/ofpath.c
> +++ b/grub-core/osdep/linux/ofpath.c
> @@ -539,7 +539,7 @@ grub_util_devname_to_ofpath (const char *sys_devname)
>      ofpath = xstrdup ("floppy");
>    else
>      {
> -      grub_util_warn (_("unknown device type %s\n"), device);
> +      grub_util_warn (_("unknown device type %s"), device);
>        ofpath = NULL;
>      }
>
> diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> index 0364b32..2598308 100644
> --- a/util/grub-install-common.c
> +++ b/util/grub-install-common.c
> @@ -494,7 +494,7 @@ grub_install_make_image_wrap_file (const char *dir,
> const char *prefix,
>
>    tgt = grub_install_get_image_target (mkimage_target);
>    if (!tgt)
> -    grub_util_error (_("unknown target format %s\n"), mkimage_target);
> +    grub_util_error (_("unknown target format %s"), mkimage_target);
>
>    grub_install_generate_image (dir, prefix, fp, outname,
>                                modules.entries, memdisk_path,
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 7b394c9..5662726 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -773,7 +773,7 @@ bless (grub_device_t dev, const char *path, int x86)
>    err = grub_mac_bless_inode (dev, st.st_ino, S_ISDIR (st.st_mode), x86);
>    if (err)
>      grub_util_error ("%s", grub_errmsg);
> -  grub_util_info ("blessed\n");
> +  grub_util_info ("blessed");
>  }
>
>  static void
> @@ -1070,7 +1070,7 @@ main (int argc, char *argv[])
>         efidir_is_mac = 1;
>
>        if (!efidir_is_mac && grub_strcmp (fs->name, "fat") != 0)
> -       grub_util_error (_("%s doesn't look like an EFI partition.\n"),
> efidir);
> +       grub_util_error (_("%s doesn't look like an EFI partition"),
> efidir);
>
>        /* The EFI specification requires that an EFI System Partition must
>          contain an "EFI" subdirectory, and that OS loaders are stored in
> @@ -1271,7 +1271,7 @@ main (int argc, char *argv[])
>
>    if (!config.is_cryptodisk_enabled && have_cryptodisk)
>      grub_util_error (_("attempt to install to encrypted disk without
> cryptodisk enabled. "
> -                      "Set `%s' in file `%s'."),
> "GRUB_ENABLE_CRYPTODISK=y",
> +                      "Set `%s' in file `%s'"),
> "GRUB_ENABLE_CRYPTODISK=y",
>                      grub_util_get_config_filename ());
>
>    if (disk_module && grub_strcmp (disk_module, "ata") == 0)
> diff --git a/util/grub-mknetdir.c b/util/grub-mknetdir.c
> index 8366a11..3813e8b 100644
> --- a/util/grub-mknetdir.c
> +++ b/util/grub-mknetdir.c
> @@ -140,7 +140,7 @@ process_input_dir (const char *input_dir, enum
> grub_install_plat platform)
>
>    prefix = xasprintf ("/%s", subdir);
>    if (!targets[platform].mkimage_target)
> -    grub_util_error (_("unsupported platform %s\n"), platsub);
> +    grub_util_error (_("unsupported platform %s"), platsub);
>
>    grub_cfg = grub_util_path_concat (2, grubdir, "grub.cfg");
>    cfg = grub_util_fopen (grub_cfg, "wb");
> diff --git a/util/grub-pe2elf.c b/util/grub-pe2elf.c
> index f4abf70..0d4084a 100644
> --- a/util/grub-pe2elf.c
> +++ b/util/grub-pe2elf.c
> @@ -279,7 +279,7 @@ write_reloc_section (FILE* fp, const char *name, char
> *image,
>               break;
>  #endif
>             default:
> -             grub_util_error ("unknown pe relocation type %d\n",
> pe_rel->type);
> +             grub_util_error ("unknown pe relocation type %d",
> pe_rel->type);
>             }
>
>            if (type ==
> diff --git a/util/mkimage.c b/util/mkimage.c
> index 52265b5..35df998 100644
> --- a/util/mkimage.c
> +++ b/util/mkimage.c
> @@ -823,7 +823,7 @@ compress_kernel (const struct
> grub_install_image_target_desc *image_target, char
>
>   if (image_target->flags & PLATFORM_FLAGS_DECOMPRESSORS
>       && (comp != GRUB_COMPRESSION_NONE))
> -   grub_util_error (_("unknown compression %d\n"), comp);
> +   grub_util_error (_("unknown compression %d"), comp);
>
>    *core_img = xmalloc (kernel_size);
>    memcpy (*core_img, kernel_img, kernel_size);
> @@ -1234,7 +1234,7 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>           name = "none_decompress.img";
>           break;
>         default:
> -         grub_util_error (_("unknown compression %d\n"), comp);
> +         grub_util_error (_("unknown compression %d"), comp);
>         }
>
>        decompress_path = grub_util_get_path (dir, name);
> --
> tg: (a139188..) u/grub_util_msg-newline (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bfcedb675739a0515f013a6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Go ahead</p>
<div class=3D"gmail_quote">On May 13, 2015 06:37, &quot;Andrei Borzenkov&qu=
ot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; =
wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">grub_util_{in=
fo,warn,error} already add trailing newlines, so remove<br>
them from format strings. Also trailing full stops are already added.<br>
<br>
---<br>
=C2=A0grub-core/bus/emu/pci.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 2 +-<br>
=C2=A0grub-core/disk/lvm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 40 +++=
+++++++++++++++++--------------------<br>
=C2=A0grub-core/osdep/linux/ofpath.c |=C2=A0 2 +-<br>
=C2=A0util/grub-install-common.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 2 +-<br>
=C2=A0util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
6 +++---<br>
=C2=A0util/grub-mknetdir.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =
2 +-<br>
=C2=A0util/grub-pe2elf.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 2 +-<br>
=C2=A0util/mkimage.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 4 ++--<br>
=C2=A08 files changed, 30 insertions(+), 30 deletions(-)<br>
<br>
diff --git a/grub-core/bus/emu/pci.c b/grub-core/bus/emu/pci.c<br>
index 663e554..267f262 100644<br>
--- a/grub-core/bus/emu/pci.c<br>
+++ b/grub-core/bus/emu/pci.c<br>
@@ -55,7 +55,7 @@ grub_pci_device_map_range (grub_pci_device_t dev, grub_ad=
dr_t base,<br>
=C2=A0 =C2=A0int err;<br>
=C2=A0 =C2=A0err =3D pci_device_map_range (dev, base, size, PCI_DEV_MAP_FLA=
G_WRITABLE, &amp;addr);<br>
=C2=A0 =C2=A0if (err)<br>
-=C2=A0 =C2=A0 grub_util_error (&quot;mapping 0x%llx failed (error %d)\n&qu=
ot;,<br>
+=C2=A0 =C2=A0 grub_util_error (&quot;mapping 0x%llx failed (error %d)&quot=
;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0(unsigned long long) base, err);<br>
=C2=A0 =C2=A0return addr;<br>
=C2=A0}<br>
diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c<br>
index 9b97004..7b265c7 100644<br>
--- a/grub-core/disk/lvm.c<br>
+++ b/grub-core/disk/lvm.c<br>
@@ -160,7 +160,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;we don=
&#39;t support multiple LVM data areas&quot;);<br>
<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;we don&#39;t support multiple L=
VM data areas\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;we don&#39;t support multiple L=
VM data areas&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
@@ -189,7 +189,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;unknow=
n LVM metadata header&quot;);<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;unknown LVM metadata header\n&q=
uot;);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;unknown LVM metadata header&quo=
t;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail2;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
@@ -213,7 +213,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0if (q =3D=3D metadatabuf + mda_size)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;error parsing metadata\n&quot;)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;error parsing metadata&quot;);<=
br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail2;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
@@ -230,7 +230,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;couldn&#39;t find ID\n&quot;);<=
br>
+=C2=A0 =C2=A0 =C2=A0 grub_util_info (&quot;couldn&#39;t find ID&quot;);<br=
>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0goto fail3;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
@@ -258,7 +258,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown extent siz=
e\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown extent siz=
e&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto fail4;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -306,7 +306,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_in=
fo (&quot;unknown pe_start\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_in=
fo (&quot;unknown pe_start&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto pvs_fai=
l;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -315,7 +315,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_in=
fo (&quot;error parsing pe_start\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_in=
fo (&quot;error parsing pe_start&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto pvs_fai=
l;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -402,7 +402,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (p =3D=3D NULL)<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
util_info (&quot;couldn&#39;t find ID\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_=
util_info (&quot;couldn&#39;t find ID&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto =
lvs_fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -422,7 +422,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_in=
fo (&quot;unknown segment_count\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_in=
fo (&quot;unknown segment_count&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto lvs_fai=
l;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -436,7 +436,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (p =3D=3D=
 NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_util_info (&quot;unknown segment\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_util_info (&quot;unknown segment&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 goto lvs_segment_fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -445,7 +445,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (p =3D=3D=
 NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_util_info (&quot;unknown start_extent\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_util_info (&quot;unknown start_extent&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 goto lvs_segment_fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -453,7 +453,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (p =3D=3D=
 NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_util_info (&quot;unknown extent_count\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_util_info (&quot;unknown extent_count&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 goto lvs_segment_fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -475,7 +475,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown stripe_count\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown stripe_count&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 goto lvs_segment_fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 }<br>
@@ -491,7 +491,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown stripes\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown stripes&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 goto lvs_segment_fail2;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 }<br>
@@ -533,7 +533,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown mirror_count\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown mirror_count&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 goto lvs_segment_fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 }<br>
@@ -545,7 +545,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown mirrors\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown mirrors&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 goto lvs_segment_fail2;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 }<br>
@@ -607,7 +607,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown device_count\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown device_count&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 goto lvs_segment_fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 }<br>
@@ -618,7 +618,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown stripe_size\n&=
quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown stripe_size&qu=
ot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto lvs_segment_fail;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -631,7 +631,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (p =3D=3D NULL)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 {<br>
=C2=A0#ifdef GRUB_UTIL<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown raids\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0grub_util_info (&quot;unknown raids&quot;);<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 goto lvs_segment_fail2;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 }<br>
@@ -678,7 +678,7 @@ grub_lvm_detect (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 p2 =3D grub_strchr (p, &#39;&quot;&#39;);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (p2)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 *p2 =3D 0;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_util_info (&quot;unknown LVM type %s\n&quot;, p);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_util_info (&quot;unknown LVM type %s&quot;, p);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 if (p2)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 *p2 =3D&#39;&quot;&#39;;<br>
=C2=A0#endif<br>
diff --git a/grub-core/osdep/linux/ofpath.c b/grub-core/osdep/linux/ofpath.=
c<br>
index 05b1ecd..a79682a 100644<br>
--- a/grub-core/osdep/linux/ofpath.c<br>
+++ b/grub-core/osdep/linux/ofpath.c<br>
@@ -539,7 +539,7 @@ grub_util_devname_to_ofpath (const char *sys_devname)<b=
r>
=C2=A0 =C2=A0 =C2=A0ofpath =3D xstrdup (&quot;floppy&quot;);<br>
=C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 grub_util_warn (_(&quot;unknown device type %s\n&quot=
;), device);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_util_warn (_(&quot;unknown device type %s&quot;)=
, device);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0ofpath =3D NULL;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
diff --git a/util/grub-install-common.c b/util/grub-install-common.c<br>
index 0364b32..2598308 100644<br>
--- a/util/grub-install-common.c<br>
+++ b/util/grub-install-common.c<br>
@@ -494,7 +494,7 @@ grub_install_make_image_wrap_file (const char *dir, con=
st char *prefix,<br>
<br>
=C2=A0 =C2=A0tgt =3D grub_install_get_image_target (mkimage_target);<br>
=C2=A0 =C2=A0if (!tgt)<br>
-=C2=A0 =C2=A0 grub_util_error (_(&quot;unknown target format %s\n&quot;), =
mkimage_target);<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;unknown target format %s&quot;), mk=
image_target);<br>
<br>
=C2=A0 =C2=A0grub_install_generate_image (dir, prefix, fp, outname,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0modules.entries, memdisk_path,<br>
diff --git a/util/grub-install.c b/util/grub-install.c<br>
index 7b394c9..5662726 100644<br>
--- a/util/grub-install.c<br>
+++ b/util/grub-install.c<br>
@@ -773,7 +773,7 @@ bless (grub_device_t dev, const char *path, int x86)<br=
>
=C2=A0 =C2=A0err =3D grub_mac_bless_inode (dev, st.st_ino, S_ISDIR (st.st_m=
ode), x86);<br>
=C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;%s&quot;, grub_errmsg);<br>
-=C2=A0 grub_util_info (&quot;blessed\n&quot;);<br>
+=C2=A0 grub_util_info (&quot;blessed&quot;);<br>
=C2=A0}<br>
<br>
=C2=A0static void<br>
@@ -1070,7 +1070,7 @@ main (int argc, char *argv[])<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 efidir_is_mac =3D 1;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!efidir_is_mac &amp;&amp; grub_strcmp (fs-&g=
t;name, &quot;fat&quot;) !=3D 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;%s doesn&#39;t look li=
ke an EFI partition.\n&quot;), efidir);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;%s doesn&#39;t look li=
ke an EFI partition&quot;), efidir);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* The EFI specification requires that an EFI Sy=
stem Partition must<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0contain an &quot;EFI&quot; subdirectory, =
and that OS loaders are stored in<br>
@@ -1271,7 +1271,7 @@ main (int argc, char *argv[])<br>
<br>
=C2=A0 =C2=A0if (!config.is_cryptodisk_enabled &amp;&amp; have_cryptodisk)<=
br>
=C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;attempt to install to encrypte=
d disk without cryptodisk enabled. &quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;Set `%s&#39; in file `%s&#39;.&quot;), &quot;GRUB_ENABLE_CRYPTODI=
SK=3Dy&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;Set `%s&#39; in file `%s&#39;&quot;), &quot;GRUB_ENABLE_CRYPTODIS=
K=3Dy&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0grub_util_get_config_filename ());<br>
<br>
=C2=A0 =C2=A0if (disk_module &amp;&amp; grub_strcmp (disk_module, &quot;ata=
&quot;) =3D=3D 0)<br>
diff --git a/util/grub-mknetdir.c b/util/grub-mknetdir.c<br>
index 8366a11..3813e8b 100644<br>
--- a/util/grub-mknetdir.c<br>
+++ b/util/grub-mknetdir.c<br>
@@ -140,7 +140,7 @@ process_input_dir (const char *input_dir, enum grub_ins=
tall_plat platform)<br>
<br>
=C2=A0 =C2=A0prefix =3D xasprintf (&quot;/%s&quot;, subdir);<br>
=C2=A0 =C2=A0if (!targets[platform].mkimage_target)<br>
-=C2=A0 =C2=A0 grub_util_error (_(&quot;unsupported platform %s\n&quot;), p=
latsub);<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;unsupported platform %s&quot;), pla=
tsub);<br>
<br>
=C2=A0 =C2=A0grub_cfg =3D grub_util_path_concat (2, grubdir, &quot;grub.cfg=
&quot;);<br>
=C2=A0 =C2=A0cfg =3D grub_util_fopen (grub_cfg, &quot;wb&quot;);<br>
diff --git a/util/grub-pe2elf.c b/util/grub-pe2elf.c<br>
index f4abf70..0d4084a 100644<br>
--- a/util/grub-pe2elf.c<br>
+++ b/util/grub-pe2elf.c<br>
@@ -279,7 +279,7 @@ write_reloc_section (FILE* fp, const char *name, char *=
image,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 default:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;unk=
nown pe relocation type %d\n&quot;, pe_rel-&gt;type);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;unk=
nown pe relocation type %d&quot;, pe_rel-&gt;type);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (type =3D=3D<br>
diff --git a/util/mkimage.c b/util/mkimage.c<br>
index 52265b5..35df998 100644<br>
--- a/util/mkimage.c<br>
+++ b/util/mkimage.c<br>
@@ -823,7 +823,7 @@ compress_kernel (const struct grub_install_image_target=
_desc *image_target, char<br>
<br>
=C2=A0 if (image_target-&gt;flags &amp; PLATFORM_FLAGS_DECOMPRESSORS<br>
=C2=A0 =C2=A0 =C2=A0 &amp;&amp; (comp !=3D GRUB_COMPRESSION_NONE))<br>
-=C2=A0 =C2=A0grub_util_error (_(&quot;unknown compression %d\n&quot;), com=
p);<br>
+=C2=A0 =C2=A0grub_util_error (_(&quot;unknown compression %d&quot;), comp)=
;<br>
<br>
=C2=A0 =C2=A0*core_img =3D xmalloc (kernel_size);<br>
=C2=A0 =C2=A0memcpy (*core_img, kernel_img, kernel_size);<br>
@@ -1234,7 +1234,7 @@ grub_install_generate_image (const char *dir, const c=
har *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 name =3D &quot;none_decompress.img&quot;=
;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 default:<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;unknown compres=
sion %d\n&quot;), comp);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;unknown compres=
sion %d&quot;), comp);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0decompress_path =3D grub_util_get_path (dir, nam=
e);<br>
--<br>
tg: (a139188..) u/grub_util_msg-newline (depends on: master)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bfcedb675739a0515f013a6--

