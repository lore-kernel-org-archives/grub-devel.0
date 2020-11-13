Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kdbWd-0002Cf-VZ
	for mharc-grub-devel@gnu.org; Fri, 13 Nov 2020 11:02:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38976)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kdbWb-0002A6-WC
 for grub-devel@gnu.org; Fri, 13 Nov 2020 11:02:10 -0500
Received: from mail-ej1-x641.google.com ([2a00:1450:4864:20::641]:45220)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kdbWY-0002cu-Uj
 for grub-devel@gnu.org; Fri, 13 Nov 2020 11:02:09 -0500
Received: by mail-ej1-x641.google.com with SMTP id dk16so14130576ejb.12
 for <grub-devel@gnu.org>; Fri, 13 Nov 2020 08:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=hE8JDk0EF/c7BRSua0eLU9IXgwoOrwODZFbEKwqXD54=;
 b=t8zO5C4+57Wm4kpOUMGibpwwulSNIQYVSMVqj5/v6iFtEOWt2OTznO2EM/1EucCoNm
 /ZndAJtkylSi+mHpM4esbAyw8vGPsAFJo5sm5tC5INIXTqPHmIXNaCOPd49tqZzNdoFw
 DWFXFYIkIC/Vyid4Z1KV2kRIlv3kXxzpOlN93Ni9OZgIHaxg6A0BGFNgjJzPdlj7rjFp
 7PPjGJbsH8AmnQyujCvnyGP9ieJxXvk/eNcczkq94/X1XOBfrBwgEDf6gG6y91kb0z9X
 wTF9tHY8FyWMXw2t114fWX/jrdx6Ie46A3CqL2d2ppOly86kzAUHC95TCQq2yzDGxR7l
 qV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=hE8JDk0EF/c7BRSua0eLU9IXgwoOrwODZFbEKwqXD54=;
 b=C7A1eaiswypNaAwamr57JVe5s8uZJa+i9i/aLq2UTXxMHINYHOkiyIAKKRaLRca72m
 2igd76YJAsiPaOViuop7w8p6arEPMU9lZNW/cYMeqw7LHKpk8MMYnMwCwHpXt3gZ0MbA
 eCuZ6vJu9aYcKh+Jqp+DLCMhMr6229KCcrIXz/Uz+tb8u1kH3tr9IYMSXSSc5PyyOGzy
 tRQFpUBmye1C8y7i/7aG6+0YMe3cniuoPSa9gbLj/UlpxkYWFdChDlo5D14St6k0TWfH
 1XFMX+l1Y0qJ0QZ+z/ioLfF1MwE/rgzn+eSjD/U/0jGp3EjmYciiHndLYYLjUtitq+fv
 WFaQ==
X-Gm-Message-State: AOAM531qMfqMZQOqpMbaxh5PQgvxwlkW85T7jop5Jq1/Ctcm6bqS+5gP
 4GfE9DetM3OiGJEKoypiarhEKpx66c+ZXgKnv0NjdlwM
X-Google-Smtp-Source: ABdhPJzD9Iz1FNYxXzKEJN9Dl1qQ1jQqHjVJ4cI7TORZMyVRZZkj7kvhC+FNZA8NzY/ljmfMDibUXn1jTgz/bbzVd+A=
X-Received: by 2002:a17:906:4a98:: with SMTP id
 x24mr2516003eju.304.1605283319505; 
 Fri, 13 Nov 2020 08:01:59 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JMimJVTnPHtYqVKAcnzdb7hKtGwnj3JeuDYEnvjz-bykA@mail.gmail.com>
 <20201111033858.GA6134@mercury>
In-Reply-To: <20201111033858.GA6134@mercury>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 13 Nov 2020 17:01:47 +0100
Message-ID: <CAEaD8JPiDoM6=aiUFvAbw4zq7xDMMR47fqPfJMpz323xv18-TA@mail.gmail.com>
Subject: Re: [PATCH 1/2] Warn on small MBR gaps on complicated setups
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000005e8e305b3ff2675"
Received-SPF: pass client-ip=2a00:1450:4864:20::641;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x641.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Fri, 13 Nov 2020 16:02:10 -0000

--00000000000005e8e305b3ff2675
Content-Type: text/plain; charset="UTF-8"

On Wed, 11 Nov 2020, 04:39 Michael Chang, <mchang@suse.com> wrote:

> On Tue, Nov 10, 2020 at 08:49:52PM +0100, Vladimir 'phcoder' Serbinenko
> wrote:
> > From: Vladimir Serbinenko <phcoder@gmail.com>
> > Date: Tue, 10 Nov 2020 20:42:12 +0100
> > Subject: [PATCH 1/2] Warn on small MBR gaps on complicated setups
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> > ---
> >  grub-core/partmap/gpt.c     |  9 ++++++++-
> >  grub-core/partmap/msdos.c   |  7 ++++++-
> >  include/grub/partition.h    |  3 ++-
> >  include/grub/util/install.h |  7 +++++--
> >  util/grub-install-common.c  | 24 ++++++++++++++++++++++++
> >  util/grub-install.c         |  9 ++++++---
> >  util/grub-setup.c           |  2 +-
> >  util/setup.c                |  5 +++--
> >  8 files changed, 55 insertions(+), 11 deletions(-)
> >
> > diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
> > index 72a2e37cd..38e4eaef8 100644
> > --- a/grub-core/partmap/gpt.c
> > +++ b/grub-core/partmap/gpt.c
> > @@ -25,6 +25,9 @@
> >  #include <grub/msdos_partition.h>
> >  #include <grub/gpt_partition.h>
> >  #include <grub/i18n.h>
> > +#ifdef GRUB_UTIL
> > +#include <grub/emu/misc.h>
> > +#endif
> >
> >  GRUB_MOD_LICENSE ("GPLv3+");
> >
> > @@ -169,7 +172,8 @@ static grub_err_t
> >  gpt_partition_map_embed (struct grub_disk *disk, unsigned int *nsectors,
> >   unsigned int max_nsectors,
> >   grub_embed_type_t embed_type,
> > - grub_disk_addr_t **sectors)
> > + grub_disk_addr_t **sectors,
> > + int warn_short)
> >  {
> >    struct gpt_partition_map_embed_ctx ctx = {
> >      .start = 0,
> > @@ -191,6 +195,9 @@ gpt_partition_map_embed (struct grub_disk *disk,
> > unsigned int *nsectors,
> >          N_("this GPT partition label contains no BIOS Boot Partition;"
> >     " embedding won't be possible"));
> >
> > +  if (ctx.len < 450) {
> > +    grub_util_warn("Your BIOS Boot Partition is under 1 MiB, please
> > increase its size.");
> > +  }
>
> Why did you drop the GRUB_MIN_RECOMMENDED_MBRGAP introduced in v2 patch
> ? Also the limitation is differently put (450 vs 1900) compared with
> previous version.
>
My fault. I have intended to resubmit v2+a small change with additional
docs as v3 but have resubmitted v1+docs. Will resubmit proper version

>
> >    if (ctx.len < *nsectors)
> >      return grub_error (GRUB_ERR_OUT_OF_RANGE,
> >          N_("your BIOS Boot Partition is too small;"
> > diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> > index ee3f24982..d1b81cbd0 100644
> > --- a/grub-core/partmap/msdos.c
> > +++ b/grub-core/partmap/msdos.c
> > @@ -236,7 +236,8 @@ static grub_err_t
> >  pc_partition_map_embed (struct grub_disk *disk, unsigned int *nsectors,
> >   unsigned int max_nsectors,
> >   grub_embed_type_t embed_type,
> > - grub_disk_addr_t **sectors)
> > + grub_disk_addr_t **sectors,
> > + int warn_short)
> >  {
> >    grub_disk_addr_t end = ~0ULL;
> >    struct grub_msdos_partition_mbr mbr;
> > @@ -390,6 +391,10 @@ pc_partition_map_embed (struct grub_disk *disk,
> > unsigned int *nsectors,
> >        return GRUB_ERR_NONE;
> >      }
> >
> > +  if (end < 450 && warn_short) {
> > +    grub_util_warn("You have a short MBR gap and use advanced config.
> > Please increase post-MBR gap");
> > +  }
> > +
>
> Same above.
>
> In addition, the short mbr warning seems to be emitted only if certain
> embedding error happened while it looked to me that the warning should be
> used to remind user the potential issue before any error encountered.
>
> Thanks,
> Michael
>
>
> >    if (end <= 1)
> >      return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> >          N_("this msdos-style partition label has no "
> > diff --git a/include/grub/partition.h b/include/grub/partition.h
> > index 7adb7ec6e..5697e28d5 100644
> > --- a/include/grub/partition.h
> > +++ b/include/grub/partition.h
> > @@ -55,7 +55,8 @@ struct grub_partition_map
> >    grub_err_t (*embed) (struct grub_disk *disk, unsigned int *nsectors,
> >          unsigned int max_nsectors,
> >          grub_embed_type_t embed_type,
> > -        grub_disk_addr_t **sectors);
> > +        grub_disk_addr_t **sectors,
> > +        int warn_short);
> >  #endif
> >  };
> >  typedef struct grub_partition_map *grub_partition_map_t;
> > diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> > index 2631b1074..982115f57 100644
> > --- a/include/grub/util/install.h
> > +++ b/include/grub/util/install.h
> > @@ -193,13 +193,13 @@ grub_util_bios_setup (const char *dir,
> >         const char *boot_file, const char *core_file,
> >         const char *dest, int force,
> >         int fs_probe, int allow_floppy,
> > -       int add_rs_codes);
> > +       int add_rs_codes, int warn_short_mbr_gap);
> >  void
> >  grub_util_sparc_setup (const char *dir,
> >          const char *boot_file, const char *core_file,
> >          const char *dest, int force,
> >          int fs_probe, int allow_floppy,
> > -        int add_rs_codes);
> > +        int add_rs_codes, int warn_short_mbr_gap);
> >
> >  char *
> >  grub_install_get_image_targets_string (void);
> > @@ -265,4 +265,7 @@ grub_util_get_target_name (const struct
> > grub_install_image_target_desc *t);
> >  extern char *grub_install_copy_buffer;
> >  #define GRUB_INSTALL_COPY_BUFFER_SIZE 1048576
> >
> > +int
> > +grub_install_is_short_mgrgap_supported(void);
> > +
> >  #endif
> > diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> > index 277eaf4e2..5696507a9 100644
> > --- a/util/grub-install-common.c
> > +++ b/util/grub-install-common.c
> > @@ -234,6 +234,30 @@ char *grub_install_source_directory = NULL;
> >  char *grub_install_locale_directory = NULL;
> >  char *grub_install_themes_directory = NULL;
> >
> > +int
> > +grub_install_is_short_mgrgap_supported()
> > +{
> > +  int i, j;
> > +  static const char *whitelist[] =
> > +    {
> > +     "part_msdos", "biosdisk", "affs", "afs", "bfs", "archelp",
> > +     "cpio", "cpio_be", "newc", "odc", "ext2", "fat", "exfat",
> > +     "f2fs", "fshelp", "hfs", "hfsplus",
> > +     "iso9660", "jfs", "minix", "minix2", "minix3", "minix_be",
> > +     "minix2_be", "minix2_be", "nilfs2", "ntfs", "ntfscomp",
> > +     "reiserfs", "romfs", "sfs", "tar", "udf",
> > +     "ufs1", "ufs1_be", "ufs2", "xfs"
> > +    };
> > +  for (i = 0; i < modules.n_entries; i++) {
> > +    for (j = 0; j < ARRAY_SIZE (whitelist); j++)
> > +      if (strcmp(modules.entries[i], whitelist[j]) == 0)
> > + break;
> > +    if (j == ARRAY_SIZE (whitelist))
> > +      return 0;
> > +  }
> > +  return 1;
> > +}
> > +
> >  void
> >  grub_install_push_module (const char *val)
> >  {
> > diff --git a/util/grub-install.c b/util/grub-install.c
> > index a35a2e2e8..6813f3144 100644
> > --- a/util/grub-install.c
> > +++ b/util/grub-install.c
> > @@ -1718,10 +1718,13 @@ main (int argc, char *argv[])
> >   install_device);
> >
> >   /*  Now perform the installation.  */
> > - if (install_bootsector)
> > + if (install_bootsector) {
> > +   int support_short_mbr_gap = grub_install_is_short_mgrgap_supported();
> >     grub_util_bios_setup (platdir, "boot.img", "core.img",
> >   install_drive, force,
> > - fs_probe, allow_floppy, add_rs_codes);
> > + fs_probe, allow_floppy, add_rs_codes,
> > + !support_short_mbr_gap);
> > + }
> >   break;
> >        }
> >      case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:
> > @@ -1748,7 +1751,7 @@ main (int argc, char *argv[])
> >     grub_util_sparc_setup (platdir, "boot.img", "core.img",
> >   install_drive, force,
> >   fs_probe, allow_floppy,
> > - 0 /* unused */ );
> > + 0 /* unused */, 0 /* unused */ );
> >   break;
> >        }
> >
> > diff --git a/util/grub-setup.c b/util/grub-setup.c
> > index 42b98ad3c..1783224dd 100644
> > --- a/util/grub-setup.c
> > +++ b/util/grub-setup.c
> > @@ -315,7 +315,7 @@ main (int argc, char *argv[])
> >      arguments.core_file ? : DEFAULT_CORE_FILE,
> >      dest_dev, arguments.force,
> >      arguments.fs_probe, arguments.allow_floppy,
> > -    arguments.add_rs_codes);
> > +    arguments.add_rs_codes, 0);
> >
> >    /* Free resources.  */
> >    grub_fini_all ();
> > diff --git a/util/setup.c b/util/setup.c
> > index 3be88aae1..acba4eca1 100644
> > --- a/util/setup.c
> > +++ b/util/setup.c
> > @@ -254,7 +254,8 @@ SETUP (const char *dir,
> >         const char *boot_file, const char *core_file,
> >         const char *dest, int force,
> >         int fs_probe, int allow_floppy,
> > -       int add_rs_codes __attribute__ ((unused))) /* unused on sparc64
> */
> > +       int add_rs_codes __attribute__ ((unused)), /* unused on sparc64
> */
> > +       int warn_small __attribute__ ((unused))) /* unused on sparc64 */
> >  {
> >    char *core_path;
> >    char *boot_img, *core_img, *boot_path;
> > @@ -530,7 +531,7 @@ SETUP (const char *dir,
> >   GRUB_EMBED_PCBIOS, &sectors);
> >      else if (ctx.dest_partmap)
> >        err = ctx.dest_partmap->embed (dest_dev->disk, &nsec, maxsec,
> > -      GRUB_EMBED_PCBIOS, &sectors);
> > +      GRUB_EMBED_PCBIOS, &sectors, warn_small);
> >      else
> >        err = fs->fs_embed (dest_dev, &nsec, maxsec,
> >     GRUB_EMBED_PCBIOS, &sectors);
> > --
> > 2.20.1
> >
> > --
> > Regards
> > Vladimir 'phcoder' Serbinenko
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000005e8e305b3ff2675
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Wed, 11 Nov 2020, 04:39 Michael Chang, &lt;<a href=
=3D"mailto:mchang@suse.com">mchang@suse.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">On Tue, Nov 10, 2020 at 08:49:52PM +0100, Vladimir =
&#39;phcoder&#39; Serbinenko wrote:<br>
&gt; From: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" tar=
get=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
&gt; Date: Tue, 10 Nov 2020 20:42:12 +0100<br>
&gt; Subject: [PATCH 1/2] Warn on small MBR gaps on complicated setups<br>
&gt; <br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/partmap/gpt.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 9 ++++++++-<b=
r>
&gt;=C2=A0 grub-core/partmap/msdos.c=C2=A0 =C2=A0|=C2=A0 7 ++++++-<br>
&gt;=C2=A0 include/grub/partition.h=C2=A0 =C2=A0 |=C2=A0 3 ++-<br>
&gt;=C2=A0 include/grub/util/install.h |=C2=A0 7 +++++--<br>
&gt;=C2=A0 util/grub-install-common.c=C2=A0 | 24 ++++++++++++++++++++++++<b=
r>
&gt;=C2=A0 util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 9 +=
+++++---<br>
&gt;=C2=A0 util/grub-setup.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 2 +-<br>
&gt;=C2=A0 util/setup.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 5 +++--<br>
&gt;=C2=A0 8 files changed, 55 insertions(+), 11 deletions(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c<br>
&gt; index 72a2e37cd..38e4eaef8 100644<br>
&gt; --- a/grub-core/partmap/gpt.c<br>
&gt; +++ b/grub-core/partmap/gpt.c<br>
&gt; @@ -25,6 +25,9 @@<br>
&gt;=C2=A0 #include &lt;grub/msdos_partition.h&gt;<br>
&gt;=C2=A0 #include &lt;grub/gpt_partition.h&gt;<br>
&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt; +#ifdef GRUB_UTIL<br>
&gt; +#include &lt;grub/emu/misc.h&gt;<br>
&gt; +#endif<br>
&gt; <br>
&gt;=C2=A0 GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt; <br>
&gt; @@ -169,7 +172,8 @@ static grub_err_t<br>
&gt;=C2=A0 gpt_partition_map_embed (struct grub_disk *disk, unsigned int *n=
sectors,<br>
&gt;=C2=A0 =C2=A0unsigned int max_nsectors,<br>
&gt;=C2=A0 =C2=A0grub_embed_type_t embed_type,<br>
&gt; - grub_disk_addr_t **sectors)<br>
&gt; + grub_disk_addr_t **sectors,<br>
&gt; + int warn_short)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 struct gpt_partition_map_embed_ctx ctx =3D {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .start =3D 0,<br>
&gt; @@ -191,6 +195,9 @@ gpt_partition_map_embed (struct grub_disk *disk,<b=
r>
&gt; unsigned int *nsectors,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;this GPT partition label co=
ntains no BIOS Boot Partition;&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0&quot; embedding won&#39;t be possible&quot;));<br>
&gt; <br>
&gt; +=C2=A0 if (ctx.len &lt; 450) {<br>
&gt; +=C2=A0 =C2=A0 grub_util_warn(&quot;Your BIOS Boot Partition is under =
1 MiB, please<br>
&gt; increase its size.&quot;);<br>
&gt; +=C2=A0 }<br>
<br>
Why did you drop the GRUB_MIN_RECOMMENDED_MBRGAP introduced in v2 patch<br>
? Also the limitation is differently put (450 vs 1900) compared with<br>
previous version. <br></blockquote></div></div><div dir=3D"auto">My fault. =
I have intended to resubmit v2+a small change with additional docs as v3 bu=
t have resubmitted v1+docs. Will resubmit proper version</div><div dir=3D"a=
uto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt;=C2=A0 =C2=A0 if (ctx.len &lt; *nsectors)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_OUT_OF_RANGE,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;your BIOS Boot Partition is=
 too small;&quot;<br>
&gt; diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c<br>
&gt; index ee3f24982..d1b81cbd0 100644<br>
&gt; --- a/grub-core/partmap/msdos.c<br>
&gt; +++ b/grub-core/partmap/msdos.c<br>
&gt; @@ -236,7 +236,8 @@ static grub_err_t<br>
&gt;=C2=A0 pc_partition_map_embed (struct grub_disk *disk, unsigned int *ns=
ectors,<br>
&gt;=C2=A0 =C2=A0unsigned int max_nsectors,<br>
&gt;=C2=A0 =C2=A0grub_embed_type_t embed_type,<br>
&gt; - grub_disk_addr_t **sectors)<br>
&gt; + grub_disk_addr_t **sectors,<br>
&gt; + int warn_short)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_disk_addr_t end =3D ~0ULL;<br>
&gt;=C2=A0 =C2=A0 struct grub_msdos_partition_mbr mbr;<br>
&gt; @@ -390,6 +391,10 @@ pc_partition_map_embed (struct grub_disk *disk,<b=
r>
&gt; unsigned int *nsectors,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; <br>
&gt; +=C2=A0 if (end &lt; 450 &amp;&amp; warn_short) {<br>
&gt; +=C2=A0 =C2=A0 grub_util_warn(&quot;You have a short MBR gap and use a=
dvanced config.<br>
&gt; Please increase post-MBR gap&quot;);<br>
&gt; +=C2=A0 }<br>
&gt; +<br>
<br>
Same above.<br>
<br>
In addition, the short mbr warning seems to be emitted only if certain<br>
embedding error happened while it looked to me that the warning should be<b=
r>
used to remind user the potential issue before any error encountered. <br>
<br>
Thanks,<br>
Michael<br>
<br>
<br>
&gt;=C2=A0 =C2=A0 if (end &lt;=3D 1)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_FILE_NOT_FOUND,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;this msdos-style partition =
label has no &quot;<br>
&gt; diff --git a/include/grub/partition.h b/include/grub/partition.h<br>
&gt; index 7adb7ec6e..5697e28d5 100644<br>
&gt; --- a/include/grub/partition.h<br>
&gt; +++ b/include/grub/partition.h<br>
&gt; @@ -55,7 +55,8 @@ struct grub_partition_map<br>
&gt;=C2=A0 =C2=A0 grub_err_t (*embed) (struct grub_disk *disk, unsigned int=
 *nsectors,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned int max_nsectors,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_embed_type_t embed_type,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_addr_t **sectors);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_addr_t **sectors,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 int warn_short);<br>
&gt;=C2=A0 #endif<br>
&gt;=C2=A0 };<br>
&gt;=C2=A0 typedef struct grub_partition_map *grub_partition_map_t;<br>
&gt; diff --git a/include/grub/util/install.h b/include/grub/util/install.h=
<br>
&gt; index 2631b1074..982115f57 100644<br>
&gt; --- a/include/grub/util/install.h<br>
&gt; +++ b/include/grub/util/install.h<br>
&gt; @@ -193,13 +193,13 @@ grub_util_bios_setup (const char *dir,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *boot_file, const char *co=
re_file,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *dest, int force,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int fs_probe, int allow_floppy,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0int add_rs_codes);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0int add_rs_codes, int warn_short_mbr_gap);=
<br>
&gt;=C2=A0 void<br>
&gt;=C2=A0 grub_util_sparc_setup (const char *dir,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *boot_file, const char *c=
ore_file,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *dest, int force,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int fs_probe, int allow_floppy,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 int add_rs_codes);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 int add_rs_codes, int warn_short_mbr_gap)=
;<br>
&gt; <br>
&gt;=C2=A0 char *<br>
&gt;=C2=A0 grub_install_get_image_targets_string (void);<br>
&gt; @@ -265,4 +265,7 @@ grub_util_get_target_name (const struct<br>
&gt; grub_install_image_target_desc *t);<br>
&gt;=C2=A0 extern char *grub_install_copy_buffer;<br>
&gt;=C2=A0 #define GRUB_INSTALL_COPY_BUFFER_SIZE 1048576<br>
&gt; <br>
&gt; +int<br>
&gt; +grub_install_is_short_mgrgap_supported(void);<br>
&gt; +<br>
&gt;=C2=A0 #endif<br>
&gt; diff --git a/util/grub-install-common.c b/util/grub-install-common.c<b=
r>
&gt; index 277eaf4e2..5696507a9 100644<br>
&gt; --- a/util/grub-install-common.c<br>
&gt; +++ b/util/grub-install-common.c<br>
&gt; @@ -234,6 +234,30 @@ char *grub_install_source_directory =3D NULL;<br>
&gt;=C2=A0 char *grub_install_locale_directory =3D NULL;<br>
&gt;=C2=A0 char *grub_install_themes_directory =3D NULL;<br>
&gt; <br>
&gt; +int<br>
&gt; +grub_install_is_short_mgrgap_supported()<br>
&gt; +{<br>
&gt; +=C2=A0 int i, j;<br>
&gt; +=C2=A0 static const char *whitelist[] =3D<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0&quot;part_msdos&quot;, &quot;biosdisk&quot;, &qu=
ot;affs&quot;, &quot;afs&quot;, &quot;bfs&quot;, &quot;archelp&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0&quot;cpio&quot;, &quot;cpio_be&quot;, &quot;newc=
&quot;, &quot;odc&quot;, &quot;ext2&quot;, &quot;fat&quot;, &quot;exfat&quo=
t;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0&quot;f2fs&quot;, &quot;fshelp&quot;, &quot;hfs&q=
uot;, &quot;hfsplus&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0&quot;iso9660&quot;, &quot;jfs&quot;, &quot;minix=
&quot;, &quot;minix2&quot;, &quot;minix3&quot;, &quot;minix_be&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0&quot;minix2_be&quot;, &quot;minix2_be&quot;, &qu=
ot;nilfs2&quot;, &quot;ntfs&quot;, &quot;ntfscomp&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0&quot;reiserfs&quot;, &quot;romfs&quot;, &quot;sf=
s&quot;, &quot;tar&quot;, &quot;udf&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0&quot;ufs1&quot;, &quot;ufs1_be&quot;, &quot;ufs2=
&quot;, &quot;xfs&quot;<br>
&gt; +=C2=A0 =C2=A0 };<br>
&gt; +=C2=A0 for (i =3D 0; i &lt; modules.n_entries; i++) {<br>
&gt; +=C2=A0 =C2=A0 for (j =3D 0; j &lt; ARRAY_SIZE (whitelist); j++)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (strcmp(modules.entries[i], whitelist[j]) =3D=
=3D 0)<br>
&gt; + break;<br>
&gt; +=C2=A0 =C2=A0 if (j =3D=3D ARRAY_SIZE (whitelist))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 return 0;<br>
&gt; +=C2=A0 }<br>
&gt; +=C2=A0 return 1;<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 void<br>
&gt;=C2=A0 grub_install_push_module (const char *val)<br>
&gt;=C2=A0 {<br>
&gt; diff --git a/util/grub-install.c b/util/grub-install.c<br>
&gt; index a35a2e2e8..6813f3144 100644<br>
&gt; --- a/util/grub-install.c<br>
&gt; +++ b/util/grub-install.c<br>
&gt; @@ -1718,10 +1718,13 @@ main (int argc, char *argv[])<br>
&gt;=C2=A0 =C2=A0install_device);<br>
&gt; <br>
&gt;=C2=A0 =C2=A0/*=C2=A0 Now perform the installation.=C2=A0 */<br>
&gt; - if (install_bootsector)<br>
&gt; + if (install_bootsector) {<br>
&gt; +=C2=A0 =C2=A0int support_short_mbr_gap =3D grub_install_is_short_mgrg=
ap_supported();<br>
&gt;=C2=A0 =C2=A0 =C2=A0grub_util_bios_setup (platdir, &quot;boot.img&quot;=
, &quot;core.img&quot;,<br>
&gt;=C2=A0 =C2=A0install_drive, force,<br>
&gt; - fs_probe, allow_floppy, add_rs_codes);<br>
&gt; + fs_probe, allow_floppy, add_rs_codes,<br>
&gt; + !support_short_mbr_gap);<br>
&gt; + }<br>
&gt;=C2=A0 =C2=A0break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:<br>
&gt; @@ -1748,7 +1751,7 @@ main (int argc, char *argv[])<br>
&gt;=C2=A0 =C2=A0 =C2=A0grub_util_sparc_setup (platdir, &quot;boot.img&quot=
;, &quot;core.img&quot;,<br>
&gt;=C2=A0 =C2=A0install_drive, force,<br>
&gt;=C2=A0 =C2=A0fs_probe, allow_floppy,<br>
&gt; - 0 /* unused */ );<br>
&gt; + 0 /* unused */, 0 /* unused */ );<br>
&gt;=C2=A0 =C2=A0break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; <br>
&gt; diff --git a/util/grub-setup.c b/util/grub-setup.c<br>
&gt; index 42b98ad3c..1783224dd 100644<br>
&gt; --- a/util/grub-setup.c<br>
&gt; +++ b/util/grub-setup.c<br>
&gt; @@ -315,7 +315,7 @@ main (int argc, char *argv[])<br>
&gt;=C2=A0 =C2=A0 =C2=A0 arguments.core_file ? : DEFAULT_CORE_FILE,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 dest_dev, arguments.force,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 arguments.fs_probe, arguments.allow_floppy,<br>
&gt; -=C2=A0 =C2=A0 arguments.add_rs_codes);<br>
&gt; +=C2=A0 =C2=A0 arguments.add_rs_codes, 0);<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 /* Free resources.=C2=A0 */<br>
&gt;=C2=A0 =C2=A0 grub_fini_all ();<br>
&gt; diff --git a/util/setup.c b/util/setup.c<br>
&gt; index 3be88aae1..acba4eca1 100644<br>
&gt; --- a/util/setup.c<br>
&gt; +++ b/util/setup.c<br>
&gt; @@ -254,7 +254,8 @@ SETUP (const char *dir,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *boot_file, const char *co=
re_file,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *dest, int force,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int fs_probe, int allow_floppy,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0int add_rs_codes __attribute__ ((unused)))=
 /* unused on sparc64 */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0int add_rs_codes __attribute__ ((unused)),=
 /* unused on sparc64 */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0int warn_small __attribute__ ((unused))) /=
* unused on sparc64 */<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 char *core_path;<br>
&gt;=C2=A0 =C2=A0 char *boot_img, *core_img, *boot_path;<br>
&gt; @@ -530,7 +531,7 @@ SETUP (const char *dir,<br>
&gt;=C2=A0 =C2=A0GRUB_EMBED_PCBIOS, &amp;sectors);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 else if (ctx.dest_partmap)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D ctx.dest_partmap-&gt;embed (dest_de=
v-&gt;disk, &amp;nsec, maxsec,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 GRUB_EMBED_PCBIOS, &amp;sectors);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 GRUB_EMBED_PCBIOS, &amp;sectors, warn_small);<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 else<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D fs-&gt;fs_embed (dest_dev, &amp;nse=
c, maxsec,<br>
&gt;=C2=A0 =C2=A0 =C2=A0GRUB_EMBED_PCBIOS, &amp;sectors);<br>
&gt; -- <br>
&gt; 2.20.1<br>
&gt; <br>
&gt; -- <br>
&gt; Regards<br>
&gt; Vladimir &#39;phcoder&#39; Serbinenko<br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000005e8e305b3ff2675--

