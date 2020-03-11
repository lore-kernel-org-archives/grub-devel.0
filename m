Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jC5Nx-0008Dj-OX
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2020 13:43:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35070)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1jC5Nt-0008Da-Go
 for grub-devel@gnu.org; Wed, 11 Mar 2020 13:43:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1jC5Nq-00015e-Fg
 for grub-devel@gnu.org; Wed, 11 Mar 2020 13:43:09 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:34560)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1jC5Nq-00014k-1B
 for grub-devel@gnu.org; Wed, 11 Mar 2020 13:43:06 -0400
Received: by mail-ed1-x542.google.com with SMTP id i24so27506eds.1
 for <grub-devel@gnu.org>; Wed, 11 Mar 2020 10:43:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=kAiJo/EKpK+qSAyfINS+O+eYz5LTzefUnOi5od2Cv8U=;
 b=eB61V+3BJuHU33MaFA3Bmm1SqtPHeamkRDJaB7yt0ourzJsXb4rJ+thg573XfXBcS9
 vUplchbY373cFS66ddfYG/cRah5fZbNBrnpfa6SDohQ9djB+MmvWQMjP45Y5ElPie1zg
 28EYdV9dBziLnVqtdwwYuOPkaEWeugsRwdIA1k8kM8SBBVUFQm9/woL0wQT+Prj9dxm8
 m8FGxeb3OXNY3mYiwbTLobXylmffQUDqoVcPn9Jy5/Rv4ARFSn6ThSGumZMeUZaWzz80
 NxhyjCJeNTl95BKozPFeQCnEQ6Q69UGcKQC9rRR9jvnBVtrQfKIIweYJjhzS9FZvfBkn
 HOJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=kAiJo/EKpK+qSAyfINS+O+eYz5LTzefUnOi5od2Cv8U=;
 b=QZ2NsJWmUIhuLI8T/jH0xx2a8FzEpDuct3TQkGojrAcjGnc8P7T4dJRFMDDobo28FY
 e/142ZoNpm+wLptCt8DQp7m9z3yoUBsQ72giHcLFqOIQBgVW3x46SfGKEHEHF20gpubF
 XOx5DgqiEFrhbevzHLezuADqF6E/nvKrak1PcUJQs7b8bFAEEoc459vp245kWqdwvhrY
 9r+KI7E370oCM4P5gIdvZIl4M9qr3uDu4OPS3R412izxfFHs4IKteK54+cLjd3021vnL
 zvDOpRIFnz9Quj8WIJm4w10UPq5Y/DlmuE1unHymneNasc76vdjyEgfO4s0UEzv0Jg+6
 b6CQ==
X-Gm-Message-State: ANhLgQ1B/PUY9sVrbtyn8L04U5pWcp2y+OstMHD28oJS98P9OAZxcpum
 S8IpzvLVAxyvupM2kBuSLgcJuLPTUkuB5fFeX3iE8utAeeY=
X-Google-Smtp-Source: ADFU+vu9S2uORNioTTk5GnPErKMAm13dtcYvmjSoK91bvhwLdsVhQxOohWDtBzdt74+VI6OVu6DYZJKmfBvOyG3kzrw=
X-Received: by 2002:aa7:db95:: with SMTP id u21mr4069632edt.13.1583948584057; 
 Wed, 11 Mar 2020 10:43:04 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JNeCdWj=roOc-i-MiVunq3WbjJF2c4tSexnqUZLzS4w-A@mail.gmail.com>
 <20200311124314.mvk3luylog4r2af6@tomti.i.net-space.pl>
 <e0648e8c-2593-aa26-9f95-71f43a2c930a@slint.fr>
In-Reply-To: <e0648e8c-2593-aa26-9f95-71f43a2c930a@slint.fr>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 11 Mar 2020 18:42:53 +0100
Message-ID: <CAEaD8JNQjAVW6jAoSP_U0uVHmrV2gM64Bm+ys=jyszquFBq91Q@mail.gmail.com>
Subject: Re: [PATCH] Warn if MBR gap is small and user uses advanced modules
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000b1ff7205a097c473"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::542
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 11 Mar 2020 17:43:12 -0000

--000000000000b1ff7205a097c473
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Mar 11, 2020, 18:08 Didier Spaier <didier@slint.fr> wrote:

>
>
> Le 11/03/2020 =C3=A0 13:43, Daniel Kiper a =C3=A9crit :
> > Adding Michael, Mihai, Javier and Peter...
> >
> > Below you can find what more or less Vladimir and I agreed WRT small MB=
R
> > gap. In general Vladimir convinced me to phase out small MBR gaps
> > support gradually. This is first step in this journey. We think that we
> > have to build some warnings into the code and extend documentation.
> > Please chime in what you think about that...
> >
> > On Tue, Mar 10, 2020 at 01:23:10PM +0100, Vladimir 'phcoder' Serbinenko
> wrote:
> >> Daniel, do you want to adjust the whitelist?
> >>
> >> We don't want to support small MBR gap in pair with anything but
> >> the simplest config of biosdisk+part_msdos+simple filesystem. In this
> >> path "simple filesystems" are all current filesystems except zfs and
> >> btrfs
> >
> > Missing SOB...
> >
> >> ---
> >>  grub-core/partmap/gpt.c     |  9 ++++++++-
> >>  grub-core/partmap/msdos.c   |  7 ++++++-
> >>  include/grub/partition.h    |  3 ++-
> >>  include/grub/util/install.h |  7 +++++--
> >>  util/grub-install-common.c  | 24 ++++++++++++++++++++++++
> >>  util/grub-install.c         | 10 +++++++---
> >>  util/grub-setup.c           |  2 +-
> >>  util/setup.c                |  5 +++--
> >>  8 files changed, 56 insertions(+), 11 deletions(-)
> >>
> >> diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
> >> index 103f6796f..25a5a1934 100644
> >> --- a/grub-core/partmap/gpt.c
> >> +++ b/grub-core/partmap/gpt.c
> >> @@ -25,6 +25,9 @@
> >>  #include <grub/msdos_partition.h>
> >>  #include <grub/gpt_partition.h>
> >>  #include <grub/i18n.h>
> >> +#ifdef GRUB_UTIL
> >> +#include <grub/emu/misc.h>
> >> +#endif
> >>
> >>  GRUB_MOD_LICENSE ("GPLv3+");
> >>
> >> @@ -169,7 +172,8 @@ static grub_err_t
> >>  gpt_partition_map_embed (struct grub_disk *disk, unsigned int
> *nsectors,
> >>   unsigned int max_nsectors,
> >>   grub_embed_type_t embed_type,
> >> - grub_disk_addr_t **sectors)
> >> + grub_disk_addr_t **sectors,
> >> + int warn_short)
> >>  {
> >>    struct gpt_partition_map_embed_ctx ctx =3D {
> >>      .start =3D 0,
> >> @@ -191,6 +195,9 @@ gpt_partition_map_embed (struct grub_disk *disk,
> >> unsigned int *nsectors,
> >>          N_("this GPT partition label contains no BIOS Boot Partition;=
"
> >>     " embedding won't be possible"));
> >>
> >> +  if (ctx.len < 450) {
> >
> > Could you define constant somewhere?
> >
> > Is it in sectors? Why 450? Should not it be 2048 if 1 MiB below?
>
> Whichs lead to a question: would the slot between 24K (or maybe
> 32K or 64K if it is wise to round it?) and 1M still a good fit for
> a Bios boot partition in case of a gpt? if not in which cases?
>

BIOS boot partition should never be under 960K. Just it was never a problem
to begin with.

>
> > ...and missing "&& warn_short" check...
> >
> >> +    grub_util_warn("Your BIOS Boot Partition is under 1 MiB, please
> >> increase its size.");
> >> +  }
> >>    if (ctx.len < *nsectors)
> >
> > Could not we use this check somehow instead of adding new one?
> >
> >>      return grub_error (GRUB_ERR_OUT_OF_RANGE,
> >>          N_("your BIOS Boot Partition is too small;"
> >> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> >> index 7b8e45076..402bce050 100644
> >> --- a/grub-core/partmap/msdos.c
> >> +++ b/grub-core/partmap/msdos.c
> >> @@ -236,7 +236,8 @@ static grub_err_t
> >>  pc_partition_map_embed (struct grub_disk *disk, unsigned int *nsector=
s,
> >>   unsigned int max_nsectors,
> >>   grub_embed_type_t embed_type,
> >> - grub_disk_addr_t **sectors)
> >> + grub_disk_addr_t **sectors,
> >> + int warn_short)
> >>  {
> >>    grub_disk_addr_t end =3D ~0ULL;
> >>    struct grub_msdos_partition_mbr mbr;
> >> @@ -390,6 +391,10 @@ pc_partition_map_embed (struct grub_disk *disk,
> >> unsigned int *nsectors,
> >>        return GRUB_ERR_NONE;
> >>      }
> >>
> >> +  if (end < 450 && warn_short) {
> >> +    grub_util_warn("You have a short MBR gap and use advanced config.
> >> Please increase post-MBR gap");
> >
> > Ditto?
> >
> >> +  }
> >> +
> >>    if (end <=3D 1)
> >>      return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> >>          N_("this msdos-style partition label has no "
> >> diff --git a/include/grub/partition.h b/include/grub/partition.h
> >> index 7adb7ec6e..5697e28d5 100644
> >> --- a/include/grub/partition.h
> >> +++ b/include/grub/partition.h
> >> @@ -55,7 +55,8 @@ struct grub_partition_map
> >>    grub_err_t (*embed) (struct grub_disk *disk, unsigned int *nsectors=
,
> >>          unsigned int max_nsectors,
> >>          grub_embed_type_t embed_type,
> >> -        grub_disk_addr_t **sectors);
> >> +        grub_disk_addr_t **sectors,
> >> +        int warn_short);
> >>  #endif
> >>  };
> >>  typedef struct grub_partition_map *grub_partition_map_t;
> >> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> >> index 2631b1074..982115f57 100644
> >> --- a/include/grub/util/install.h
> >> +++ b/include/grub/util/install.h
> >> @@ -193,13 +193,13 @@ grub_util_bios_setup (const char *dir,
> >>         const char *boot_file, const char *core_file,
> >>         const char *dest, int force,
> >>         int fs_probe, int allow_floppy,
> >> -       int add_rs_codes);
> >> +       int add_rs_codes, int warn_short_mbr_gap);
> >>  void
> >>  grub_util_sparc_setup (const char *dir,
> >>          const char *boot_file, const char *core_file,
> >>          const char *dest, int force,
> >>          int fs_probe, int allow_floppy,
> >> -        int add_rs_codes);
> >> +        int add_rs_codes, int warn_short_mbr_gap);
> >>
> >>  char *
> >>  grub_install_get_image_targets_string (void);
> >> @@ -265,4 +265,7 @@ grub_util_get_target_name (const struct
> >> grub_install_image_target_desc *t);
> >>  extern char *grub_install_copy_buffer;
> >>  #define GRUB_INSTALL_COPY_BUFFER_SIZE 1048576
> >>
> >> +int
> >
> > extern int
> >
> >> +grub_install_is_short_mgrgap_supported(void);
> >> +
> >>  #endif
> >> diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> >> index ca0ac612a..e4cff2871 100644
> >> --- a/util/grub-install-common.c
> >> +++ b/util/grub-install-common.c
> >> @@ -234,6 +234,30 @@ char *grub_install_source_directory =3D NULL;
> >>  char *grub_install_locale_directory =3D NULL;
> >>  char *grub_install_themes_directory =3D NULL;
> >>
> >> +int
> >> +grub_install_is_short_mgrgap_supported()
> >> +{
> >> +  int i, j;
> >> +  static const char *whitelist[] =3D
> >> +    {
> >> +     "part_msdos", "biosdisk", "affs", "afs", "bfs", "archelp",
> >> +     "cpio", "cpio_be", "newc", "odc", "ext2", "fat", "exfat",
> >> +     "f2fs", "fshelp", "hfs", "hfsplus", "hfspluscomp",
> >> +     "iso9660", "jfs", "minix", "minix2", "minix3", "minix_be",
> >> +     "minix2_be", "minix2_be", "nilfs2", "ntfs", "ntfscomp",
> >> +     "reiserfs", "romfs", "sfs", "squash4", "tar", "udf",
> >> +     "ufs1", "ufs1_be", "ufs2", "xfs"
> >> +    };
> >
> > The list LGTM...
> >
> >> +  for (i =3D 0; i < modules.n_entries; i++) {
> >> +    for (j =3D 0; j < ARRAY_SIZE (whitelist); j++)
> >> +      if (strcmp(modules.entries[i], whitelist[j]) =3D=3D 0)
> >> + break;
> >> +    if (j =3D=3D ARRAY_SIZE (whitelist))
> >> +      return 0;
> >> +  }
> >> +  return 1;
> >> +}
> >> +
> >>  void
> >>  grub_install_push_module (const char *val)
> >>  {
> >> diff --git a/util/grub-install.c b/util/grub-install.c
> >> index 8970b73aa..ba27657d9 100644
> >> --- a/util/grub-install.c
> >> +++ b/util/grub-install.c
> >> @@ -1718,10 +1718,14 @@ main (int argc, char *argv[])
> >>   install_device);
> >>
> >>   /*  Now perform the installation.  */
> >> - if (install_bootsector)
> >> + if (install_bootsector) {
> >> +   int warn_short_mbr_gap =3D grub_install_is_short_mgrgap_supported(=
);
> >> +
> >>     grub_util_bios_setup (platdir, "boot.img", "core.img",
> >>   install_drive, force,
> >> - fs_probe, allow_floppy, add_rs_codes);
> >> + fs_probe, allow_floppy, add_rs_codes,
> >> + warn_short_mbr_gap);
> >> + }
> >>   break;
> >>        }
> >>      case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:
> >> @@ -1748,7 +1752,7 @@ main (int argc, char *argv[])
> >>     grub_util_sparc_setup (platdir, "boot.img", "core.img",
> >>   install_drive, force,
> >>   fs_probe, allow_floppy,
> >> - 0 /* unused */ );
> >> + 0 /* unused */, 0 /* unused */ );
> >>   break;
> >>        }
> >>
> >> diff --git a/util/grub-setup.c b/util/grub-setup.c
> >> index 42b98ad3c..1783224dd 100644
> >> --- a/util/grub-setup.c
> >> +++ b/util/grub-setup.c
> >> @@ -315,7 +315,7 @@ main (int argc, char *argv[])
> >>      arguments.core_file ? : DEFAULT_CORE_FILE,
> >>      dest_dev, arguments.force,
> >>      arguments.fs_probe, arguments.allow_floppy,
> >> -    arguments.add_rs_codes);
> >> +    arguments.add_rs_codes, 0);
> >>
> >>    /* Free resources.  */
> >>    grub_fini_all ();
> >> diff --git a/util/setup.c b/util/setup.c
> >> index 3be88aae1..da5f2c07f 100644
> >> --- a/util/setup.c
> >> +++ b/util/setup.c
> >> @@ -254,7 +254,8 @@ SETUP (const char *dir,
> >>         const char *boot_file, const char *core_file,
> >>         const char *dest, int force,
> >>         int fs_probe, int allow_floppy,
> >> -       int add_rs_codes __attribute__ ((unused))) /* unused on sparc6=
4
> */
> >> +       int add_rs_codes __attribute__ ((unused)), /* unused on sparc6=
4
> */
> >> +       int warn_small)
> >>  {
> >>    char *core_path;
> >>    char *boot_img, *core_img, *boot_path;
> >> @@ -530,7 +531,7 @@ SETUP (const char *dir,
> >>   GRUB_EMBED_PCBIOS, &sectors);
> >>      else if (ctx.dest_partmap)
> >>        err =3D ctx.dest_partmap->embed (dest_dev->disk, &nsec, maxsec,
> >> -      GRUB_EMBED_PCBIOS, &sectors);
> >> +      GRUB_EMBED_PCBIOS, &sectors, warn_small);
> >>      else
> >>        err =3D fs->fs_embed (dest_dev, &nsec, maxsec,
> >>     GRUB_EMBED_PCBIOS, &sectors);
> >
> > ...plus some missing spaces in function names and other places...
> >
> > Additionally, please extend relevant doc section with explanation why w=
e
> > are doing that. And maybe with an schedule for phase out...
> >
> > Daniel
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b1ff7205a097c473
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Wed, Mar 11, 2020, 18:08 Didier Spaier &lt;<a href=
=3D"mailto:didier@slint.fr">didier@slint.fr</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex"><br>
<br>
Le 11/03/2020 =C3=A0 13:43, Daniel Kiper a =C3=A9crit=C2=A0:<br>
&gt; Adding Michael, Mihai, Javier and Peter...<br>
&gt; <br>
&gt; Below you can find what more or less Vladimir and I agreed WRT small M=
BR<br>
&gt; gap. In general Vladimir convinced me to phase out small MBR gaps<br>
&gt; support gradually. This is first step in this journey. We think that w=
e<br>
&gt; have to build some warnings into the code and extend documentation.<br=
>
&gt; Please chime in what you think about that...<br>
&gt; <br>
&gt; On Tue, Mar 10, 2020 at 01:23:10PM +0100, Vladimir &#39;phcoder&#39; S=
erbinenko wrote:<br>
&gt;&gt; Daniel, do you want to adjust the whitelist?<br>
&gt;&gt;<br>
&gt;&gt; We don&#39;t want to support small MBR gap in pair with anything b=
ut<br>
&gt;&gt; the simplest config of biosdisk+part_msdos+simple filesystem. In t=
his<br>
&gt;&gt; path &quot;simple filesystems&quot; are all current filesystems ex=
cept zfs and<br>
&gt;&gt; btrfs<br>
&gt; <br>
&gt; Missing SOB...<br>
&gt; <br>
&gt;&gt; ---<br>
&gt;&gt;=C2=A0 grub-core/partmap/gpt.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 9 +++++++=
+-<br>
&gt;&gt;=C2=A0 grub-core/partmap/msdos.c=C2=A0 =C2=A0|=C2=A0 7 ++++++-<br>
&gt;&gt;=C2=A0 include/grub/partition.h=C2=A0 =C2=A0 |=C2=A0 3 ++-<br>
&gt;&gt;=C2=A0 include/grub/util/install.h |=C2=A0 7 +++++--<br>
&gt;&gt;=C2=A0 util/grub-install-common.c=C2=A0 | 24 ++++++++++++++++++++++=
++<br>
&gt;&gt;=C2=A0 util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 10 ++=
+++++---<br>
&gt;&gt;=C2=A0 util/grub-setup.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
=C2=A0 2 +-<br>
&gt;&gt;=C2=A0 util/setup.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 |=C2=A0 5 +++--<br>
&gt;&gt;=C2=A0 8 files changed, 56 insertions(+), 11 deletions(-)<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c<br>
&gt;&gt; index 103f6796f..25a5a1934 100644<br>
&gt;&gt; --- a/grub-core/partmap/gpt.c<br>
&gt;&gt; +++ b/grub-core/partmap/gpt.c<br>
&gt;&gt; @@ -25,6 +25,9 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/msdos_partition.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/gpt_partition.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt;&gt; +#ifdef GRUB_UTIL<br>
&gt;&gt; +#include &lt;grub/emu/misc.h&gt;<br>
&gt;&gt; +#endif<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;&gt;<br>
&gt;&gt; @@ -169,7 +172,8 @@ static grub_err_t<br>
&gt;&gt;=C2=A0 gpt_partition_map_embed (struct grub_disk *disk, unsigned in=
t *nsectors,<br>
&gt;&gt;=C2=A0 =C2=A0unsigned int max_nsectors,<br>
&gt;&gt;=C2=A0 =C2=A0grub_embed_type_t embed_type,<br>
&gt;&gt; - grub_disk_addr_t **sectors)<br>
&gt;&gt; + grub_disk_addr_t **sectors,<br>
&gt;&gt; + int warn_short)<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 struct gpt_partition_map_embed_ctx ctx =3D {<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 .start =3D 0,<br>
&gt;&gt; @@ -191,6 +195,9 @@ gpt_partition_map_embed (struct grub_disk *dis=
k,<br>
&gt;&gt; unsigned int *nsectors,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;this GPT partition labe=
l contains no BIOS Boot Partition;&quot;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0&quot; embedding won&#39;t be possible&quot;));=
<br>
&gt;&gt;<br>
&gt;&gt; +=C2=A0 if (ctx.len &lt; 450) {<br>
&gt; <br>
&gt; Could you define constant somewhere?<br>
&gt; <br>
&gt; Is it in sectors? Why 450? Should not it be 2048 if 1 MiB below?<br>
<br>
Whichs lead to a question: would the slot between 24K (or maybe<br>
32K or 64K if it is wise to round it?) and 1M still a good fit for<br>
a Bios boot partition in case of a gpt? if not in which cases?<br></blockqu=
ote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">BIOS boot par=
tition should never be under 960K. Just it was never a problem to begin wit=
h.</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">
<br>
&gt; ...and missing &quot;&amp;&amp; warn_short&quot; check...<br>
&gt; <br>
&gt;&gt; +=C2=A0 =C2=A0 grub_util_warn(&quot;Your BIOS Boot Partition is un=
der 1 MiB, please<br>
&gt;&gt; increase its size.&quot;);<br>
&gt;&gt; +=C2=A0 }<br>
&gt;&gt;=C2=A0 =C2=A0 if (ctx.len &lt; *nsectors)<br>
&gt; <br>
&gt; Could not we use this check somehow instead of adding new one?<br>
&gt; <br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_OUT_OF_RANGE,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;your BIOS Boot Partitio=
n is too small;&quot;<br>
&gt;&gt; diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c=
<br>
&gt;&gt; index 7b8e45076..402bce050 100644<br>
&gt;&gt; --- a/grub-core/partmap/msdos.c<br>
&gt;&gt; +++ b/grub-core/partmap/msdos.c<br>
&gt;&gt; @@ -236,7 +236,8 @@ static grub_err_t<br>
&gt;&gt;=C2=A0 pc_partition_map_embed (struct grub_disk *disk, unsigned int=
 *nsectors,<br>
&gt;&gt;=C2=A0 =C2=A0unsigned int max_nsectors,<br>
&gt;&gt;=C2=A0 =C2=A0grub_embed_type_t embed_type,<br>
&gt;&gt; - grub_disk_addr_t **sectors)<br>
&gt;&gt; + grub_disk_addr_t **sectors,<br>
&gt;&gt; + int warn_short)<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 grub_disk_addr_t end =3D ~0ULL;<br>
&gt;&gt;=C2=A0 =C2=A0 struct grub_msdos_partition_mbr mbr;<br>
&gt;&gt; @@ -390,6 +391,10 @@ pc_partition_map_embed (struct grub_disk *dis=
k,<br>
&gt;&gt; unsigned int *nsectors,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt; +=C2=A0 if (end &lt; 450 &amp;&amp; warn_short) {<br>
&gt;&gt; +=C2=A0 =C2=A0 grub_util_warn(&quot;You have a short MBR gap and u=
se advanced config.<br>
&gt;&gt; Please increase post-MBR gap&quot;);<br>
&gt; <br>
&gt; Ditto?<br>
&gt; <br>
&gt;&gt; +=C2=A0 }<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0 if (end &lt;=3D 1)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_FILE_NOT_FOUND,<br=
>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;this msdos-style partit=
ion label has no &quot;<br>
&gt;&gt; diff --git a/include/grub/partition.h b/include/grub/partition.h<b=
r>
&gt;&gt; index 7adb7ec6e..5697e28d5 100644<br>
&gt;&gt; --- a/include/grub/partition.h<br>
&gt;&gt; +++ b/include/grub/partition.h<br>
&gt;&gt; @@ -55,7 +55,8 @@ struct grub_partition_map<br>
&gt;&gt;=C2=A0 =C2=A0 grub_err_t (*embed) (struct grub_disk *disk, unsigned=
 int *nsectors,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned int max_nsectors,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_embed_type_t embed_type,<br=
>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_addr_t **sectors);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_addr_t **sectors,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 int warn_short);<br>
&gt;&gt;=C2=A0 #endif<br>
&gt;&gt;=C2=A0 };<br>
&gt;&gt;=C2=A0 typedef struct grub_partition_map *grub_partition_map_t;<br>
&gt;&gt; diff --git a/include/grub/util/install.h b/include/grub/util/insta=
ll.h<br>
&gt;&gt; index 2631b1074..982115f57 100644<br>
&gt;&gt; --- a/include/grub/util/install.h<br>
&gt;&gt; +++ b/include/grub/util/install.h<br>
&gt;&gt; @@ -193,13 +193,13 @@ grub_util_bios_setup (const char *dir,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *boot_file, const char=
 *core_file,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *dest, int force,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int fs_probe, int allow_floppy,<b=
r>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0int add_rs_codes);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0int add_rs_codes, int warn_short_mbr_g=
ap);<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt;=C2=A0 grub_util_sparc_setup (const char *dir,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *boot_file, const cha=
r *core_file,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *dest, int force,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int fs_probe, int allow_floppy,<=
br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 int add_rs_codes);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 int add_rs_codes, int warn_short_mbr_=
gap);<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 char *<br>
&gt;&gt;=C2=A0 grub_install_get_image_targets_string (void);<br>
&gt;&gt; @@ -265,4 +265,7 @@ grub_util_get_target_name (const struct<br>
&gt;&gt; grub_install_image_target_desc *t);<br>
&gt;&gt;=C2=A0 extern char *grub_install_copy_buffer;<br>
&gt;&gt;=C2=A0 #define GRUB_INSTALL_COPY_BUFFER_SIZE 1048576<br>
&gt;&gt;<br>
&gt;&gt; +int<br>
&gt; <br>
&gt; extern int<br>
&gt; <br>
&gt;&gt; +grub_install_is_short_mgrgap_supported(void);<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 #endif<br>
&gt;&gt; diff --git a/util/grub-install-common.c b/util/grub-install-common=
.c<br>
&gt;&gt; index ca0ac612a..e4cff2871 100644<br>
&gt;&gt; --- a/util/grub-install-common.c<br>
&gt;&gt; +++ b/util/grub-install-common.c<br>
&gt;&gt; @@ -234,6 +234,30 @@ char *grub_install_source_directory =3D NULL;=
<br>
&gt;&gt;=C2=A0 char *grub_install_locale_directory =3D NULL;<br>
&gt;&gt;=C2=A0 char *grub_install_themes_directory =3D NULL;<br>
&gt;&gt;<br>
&gt;&gt; +int<br>
&gt;&gt; +grub_install_is_short_mgrgap_supported()<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 int i, j;<br>
&gt;&gt; +=C2=A0 static const char *whitelist[] =3D<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0&quot;part_msdos&quot;, &quot;biosdisk&quot;,=
 &quot;affs&quot;, &quot;afs&quot;, &quot;bfs&quot;, &quot;archelp&quot;,<b=
r>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0&quot;cpio&quot;, &quot;cpio_be&quot;, &quot;=
newc&quot;, &quot;odc&quot;, &quot;ext2&quot;, &quot;fat&quot;, &quot;exfat=
&quot;,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0&quot;f2fs&quot;, &quot;fshelp&quot;, &quot;h=
fs&quot;, &quot;hfsplus&quot;, &quot;hfspluscomp&quot;,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0&quot;iso9660&quot;, &quot;jfs&quot;, &quot;m=
inix&quot;, &quot;minix2&quot;, &quot;minix3&quot;, &quot;minix_be&quot;,<b=
r>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0&quot;minix2_be&quot;, &quot;minix2_be&quot;,=
 &quot;nilfs2&quot;, &quot;ntfs&quot;, &quot;ntfscomp&quot;,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0&quot;reiserfs&quot;, &quot;romfs&quot;, &quo=
t;sfs&quot;, &quot;squash4&quot;, &quot;tar&quot;, &quot;udf&quot;,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0&quot;ufs1&quot;, &quot;ufs1_be&quot;, &quot;=
ufs2&quot;, &quot;xfs&quot;<br>
&gt;&gt; +=C2=A0 =C2=A0 };<br>
&gt; <br>
&gt; The list LGTM...<br>
&gt; <br>
&gt;&gt; +=C2=A0 for (i =3D 0; i &lt; modules.n_entries; i++) {<br>
&gt;&gt; +=C2=A0 =C2=A0 for (j =3D 0; j &lt; ARRAY_SIZE (whitelist); j++)<b=
r>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (strcmp(modules.entries[i], whitelist[j])=
 =3D=3D 0)<br>
&gt;&gt; + break;<br>
&gt;&gt; +=C2=A0 =C2=A0 if (j =3D=3D ARRAY_SIZE (whitelist))<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt;&gt; +=C2=A0 }<br>
&gt;&gt; +=C2=A0 return 1;<br>
&gt;&gt; +}<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 void<br>
&gt;&gt;=C2=A0 grub_install_push_module (const char *val)<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt; diff --git a/util/grub-install.c b/util/grub-install.c<br>
&gt;&gt; index 8970b73aa..ba27657d9 100644<br>
&gt;&gt; --- a/util/grub-install.c<br>
&gt;&gt; +++ b/util/grub-install.c<br>
&gt;&gt; @@ -1718,10 +1718,14 @@ main (int argc, char *argv[])<br>
&gt;&gt;=C2=A0 =C2=A0install_device);<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0/*=C2=A0 Now perform the installation.=C2=A0 */<br>
&gt;&gt; - if (install_bootsector)<br>
&gt;&gt; + if (install_bootsector) {<br>
&gt;&gt; +=C2=A0 =C2=A0int warn_short_mbr_gap =3D grub_install_is_short_mgr=
gap_supported();<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0grub_util_bios_setup (platdir, &quot;boot.img&q=
uot;, &quot;core.img&quot;,<br>
&gt;&gt;=C2=A0 =C2=A0install_drive, force,<br>
&gt;&gt; - fs_probe, allow_floppy, add_rs_codes);<br>
&gt;&gt; + fs_probe, allow_floppy, add_rs_codes,<br>
&gt;&gt; + warn_short_mbr_gap);<br>
&gt;&gt; + }<br>
&gt;&gt;=C2=A0 =C2=A0break;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:<b=
r>
&gt;&gt; @@ -1748,7 +1752,7 @@ main (int argc, char *argv[])<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0grub_util_sparc_setup (platdir, &quot;boot.img&=
quot;, &quot;core.img&quot;,<br>
&gt;&gt;=C2=A0 =C2=A0install_drive, force,<br>
&gt;&gt;=C2=A0 =C2=A0fs_probe, allow_floppy,<br>
&gt;&gt; - 0 /* unused */ );<br>
&gt;&gt; + 0 /* unused */, 0 /* unused */ );<br>
&gt;&gt;=C2=A0 =C2=A0break;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/util/grub-setup.c b/util/grub-setup.c<br>
&gt;&gt; index 42b98ad3c..1783224dd 100644<br>
&gt;&gt; --- a/util/grub-setup.c<br>
&gt;&gt; +++ b/util/grub-setup.c<br>
&gt;&gt; @@ -315,7 +315,7 @@ main (int argc, char *argv[])<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 arguments.core_file ? : DEFAULT_CORE_FILE,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 dest_dev, arguments.force,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 arguments.fs_probe, arguments.allow_floppy,<br=
>
&gt;&gt; -=C2=A0 =C2=A0 arguments.add_rs_codes);<br>
&gt;&gt; +=C2=A0 =C2=A0 arguments.add_rs_codes, 0);<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0 /* Free resources.=C2=A0 */<br>
&gt;&gt;=C2=A0 =C2=A0 grub_fini_all ();<br>
&gt;&gt; diff --git a/util/setup.c b/util/setup.c<br>
&gt;&gt; index 3be88aae1..da5f2c07f 100644<br>
&gt;&gt; --- a/util/setup.c<br>
&gt;&gt; +++ b/util/setup.c<br>
&gt;&gt; @@ -254,7 +254,8 @@ SETUP (const char *dir,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *boot_file, const char=
 *core_file,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *dest, int force,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int fs_probe, int allow_floppy,<b=
r>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0int add_rs_codes __attribute__ ((unuse=
d))) /* unused on sparc64 */<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0int add_rs_codes __attribute__ ((unuse=
d)), /* unused on sparc64 */<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0int warn_small)<br>
&gt;&gt;=C2=A0 {<br>
&gt;&gt;=C2=A0 =C2=A0 char *core_path;<br>
&gt;&gt;=C2=A0 =C2=A0 char *boot_img, *core_img, *boot_path;<br>
&gt;&gt; @@ -530,7 +531,7 @@ SETUP (const char *dir,<br>
&gt;&gt;=C2=A0 =C2=A0GRUB_EMBED_PCBIOS, &amp;sectors);<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 else if (ctx.dest_partmap)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D ctx.dest_partmap-&gt;embed (des=
t_dev-&gt;disk, &amp;nsec, maxsec,<br>
&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 GRUB_EMBED_PCBIOS, &amp;sectors);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 GRUB_EMBED_PCBIOS, &amp;sectors, warn_small)=
;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 else<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D fs-&gt;fs_embed (dest_dev, &amp=
;nsec, maxsec,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0GRUB_EMBED_PCBIOS, &amp;sectors);<br>
&gt; <br>
&gt; ...plus some missing spaces in function names and other places...<br>
&gt; <br>
&gt; Additionally, please extend relevant doc section with explanation why =
we<br>
&gt; are doing that. And maybe with an schedule for phase out...<br>
&gt; <br>
&gt; Daniel<br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
&gt; <br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000b1ff7205a097c473--

