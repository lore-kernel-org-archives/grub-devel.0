Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jeen0-0002El-45
	for mharc-grub-devel@gnu.org; Fri, 29 May 2020 09:11:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39112)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jeemw-0002DC-F4
 for grub-devel@gnu.org; Fri, 29 May 2020 09:11:06 -0400
Received: from mail-ej1-x643.google.com ([2a00:1450:4864:20::643]:40288)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jeemv-0005VY-41
 for grub-devel@gnu.org; Fri, 29 May 2020 09:11:06 -0400
Received: by mail-ej1-x643.google.com with SMTP id d7so2014933eja.7
 for <grub-devel@gnu.org>; Fri, 29 May 2020 06:11:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=Z0npP0rGhc6QuYqpXiCMj31lcZjC7NbRYE4jipt0FdQ=;
 b=GVTZcKktIPhdS74tAM+KcvWzOqLUzcPn/yqU+/Y7jElP3Pylv1kzxoaUKWJqbUPdWD
 fKzKwRvYDwaqgJSGUkXpNiwHFGICpIL6h7dglRIQN8l9Aw3C9S/CYkn1eRMzOhaxBvwt
 mSA14rUHSXmyzYXz56JI2dyMf/x2OwexWuPR+NoKuWdMRmn1zxgkzbw8qjBSEjESjgLz
 YczitveeyOivn4CKAY9WYOTqee3EZg0ud4Mh8hLhVZLaJD5rFSunzEQrnyCfCXZJZK/Z
 C0ErQ0sf0FWI1GhD4vh3EPqRIhBTcz3VC2SaH9WpMDfwnhQtGqiHUqi81dMbxoRg+775
 fAgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=Z0npP0rGhc6QuYqpXiCMj31lcZjC7NbRYE4jipt0FdQ=;
 b=O0fin1fMzjEYZRtJtWD9M2o3lUSXir2CYH1Sn4D/TVDYt1dSbT5SXZ6vpOoOH71qS6
 6vCvVbeHOqKF75UBes53YoOFoELMcPnlXk6dcE6pXmJghZZ3nj0MdJTxJjW9Mh+w3Upc
 9Ig4PQ/zgjy642qSid8L4SyNTFIoR6huLmJhwjBVBA7DZ/Ir0dIIQ3ECyapLkUJ0YGPC
 tN96gOOtEs7ozDm3Hz1kwHtkUQJOP79ZfxMe9v3pkuVie9XwM4zPqEKSh/59UeXNyOFD
 /05Hah4qrp6hEeeYo2BiWhj2Z+nW64+1dXEgXK8K2dtArayp2ihh04Lj6w7Ogb+Aqy/G
 VOow==
X-Gm-Message-State: AOAM533coh3URLcl7BxoGkVuL9OHCDxcJd5AajZWnPmE62mr68EiP6+G
 yniE8sIC43p6UE44yUb1DNqxL7fpvYa7lh9vmrI=
X-Google-Smtp-Source: ABdhPJxy16QGYxBwi64B88gn/wcI3/2nupKuypTES36uxCWyLnj6suL0BvqvGDHfFra9GIlWotfWB22pumJaj7xfqhQ=
X-Received: by 2002:a17:906:2a4d:: with SMTP id
 k13mr7861520eje.253.1590757863412; 
 Fri, 29 May 2020 06:11:03 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JOccNP=xguGn2HvF=CEhUANs8vtOvnLYd5+AwnWOWZgxw@mail.gmail.com>
 <20200512114841.hhfjq5ptprp7gita@tomti.i.net-space.pl>
 <CAEaD8JOJi5h1t+0Y9Zfbm6qisnaY8WU45SOokTrvDbQKSSaE4A@mail.gmail.com>
In-Reply-To: <CAEaD8JOJi5h1t+0Y9Zfbm6qisnaY8WU45SOokTrvDbQKSSaE4A@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 29 May 2020 15:10:51 +0200
Message-ID: <CAEaD8JNz53BwWza-xaZrZicn8QmEcjwkWfphL2cFL1H6ZWwtBQ@mail.gmail.com>
Subject: Re: [PATCH v2] Warn if MBR gap is small and user uses advanced modules
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Mihai Moldovan <ionic@ionic.de>, 
 Javier Martinez Canillas <javierm@redhat.com>, Michael Chang <mchang@suse.com>,
 Peter Jones <pjones@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::643;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x643.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 29 May 2020 13:11:07 -0000

Signed-off-by: Bladimir Serbinenko <phcoder@gmail.com>

On Fri, May 29, 2020 at 3:09 PM Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
>
> On Tue, May 12, 2020 at 1:48 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > On Mon, Apr 27, 2020 at 05:51:34PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> > > We don't want to support small MBR gap in pair with anything but
> > > the simplest config of biosdisk+part_msdos+simple filesystem. In this
> > > path "simple filesystems" are all current filesystems except zfs and
> > > btrfs.
> >
> > The patch LGTM. If there are no objections I will take it in a week or so.
> >
> > Additionally, I hope that Vladimir will be able to prepare a doc patch
> > describing the issue and why we introduced these warnings.
> >
> > Daniel
> >
> > > ---
> > >  grub-core/partmap/gpt.c     |  9 ++++++++-
> > >  grub-core/partmap/msdos.c   |  7 ++++++-
> > >  include/grub/partition.h    |  4 +++-
> > >  include/grub/util/install.h |  7 +++++--
> > >  util/grub-install-common.c  | 24 ++++++++++++++++++++++++
> > >  util/grub-install.c         | 10 +++++++---
> > >  util/grub-setup.c           |  2 +-
> > >  util/setup.c                |  5 +++--
> > >  8 files changed, 57 insertions(+), 11 deletions(-)
> > >
> > > diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
> > > index 103f6796f..6b979f7c3 100644
> > > --- a/grub-core/partmap/gpt.c
> > > +++ b/grub-core/partmap/gpt.c
> > > @@ -25,6 +25,9 @@
> > >  #include <grub/msdos_partition.h>
> > >  #include <grub/gpt_partition.h>
> > >  #include <grub/i18n.h>
> > > +#ifdef GRUB_UTIL
> > > +#include <grub/emu/misc.h>
> > > +#endif
> > >
> > >  GRUB_MOD_LICENSE ("GPLv3+");
> > >
> > > @@ -169,7 +172,8 @@ static grub_err_t
> > >  gpt_partition_map_embed (struct grub_disk *disk, unsigned int *nsectors,
> > >   unsigned int max_nsectors,
> > >   grub_embed_type_t embed_type,
> > > - grub_disk_addr_t **sectors)
> > > + grub_disk_addr_t **sectors,
> > > + int warn_short)
> > >  {
> > >    struct gpt_partition_map_embed_ctx ctx = {
> > >      .start = 0,
> > > @@ -191,6 +195,9 @@ gpt_partition_map_embed (struct grub_disk *disk,
> > > unsigned int *nsectors,
> > >          N_("this GPT partition label contains no BIOS Boot Partition;"
> > >     " embedding won't be possible"));
> > >
> > > +  if (ctx.len < GRUB_MIN_RECOMMENDED_MBRGAP) {
> > > +    grub_util_warn("Your BIOS Boot Partition is under 1 MiB, please
> > > increase its size.");
> > > +  }
> > >    if (ctx.len < *nsectors)
> > >      return grub_error (GRUB_ERR_OUT_OF_RANGE,
> > >          N_("your BIOS Boot Partition is too small;"
> > > diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> > > index 7b8e45076..400d7521d 100644
> > > --- a/grub-core/partmap/msdos.c
> > > +++ b/grub-core/partmap/msdos.c
> > > @@ -236,7 +236,8 @@ static grub_err_t
> > >  pc_partition_map_embed (struct grub_disk *disk, unsigned int *nsectors,
> > >   unsigned int max_nsectors,
> > >   grub_embed_type_t embed_type,
> > > - grub_disk_addr_t **sectors)
> > > + grub_disk_addr_t **sectors,
> > > + int warn_short)
> > >  {
> > >    grub_disk_addr_t end = ~0ULL;
> > >    struct grub_msdos_partition_mbr mbr;
> > > @@ -390,6 +391,10 @@ pc_partition_map_embed (struct grub_disk *disk,
> > > unsigned int *nsectors,
> > >        return GRUB_ERR_NONE;
> > >      }
> > >
> > > +  if (end < GRUB_MIN_RECOMMENDED_MBRGAP && warn_short) {
> > > +    grub_util_warn("You have a short MBR gap and use advanced config.
> > > Please increase post-MBR gap");
> > > +  }
> > > +
> > >    if (end <= 1)
> > >      return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> > >          N_("this msdos-style partition label has no "
> > > diff --git a/include/grub/partition.h b/include/grub/partition.h
> > > index 7adb7ec6e..adc50d680 100644
> > > --- a/include/grub/partition.h
> > > +++ b/include/grub/partition.h
> > > @@ -52,10 +52,12 @@ struct grub_partition_map
> > >   grub_partition_iterate_hook_t hook, void *hook_data);
> > >  #ifdef GRUB_UTIL
> > >    /* Determine sectors available for embedding.  */
> > > +#define GRUB_MIN_RECOMMENDED_MBRGAP 1900
> > >    grub_err_t (*embed) (struct grub_disk *disk, unsigned int *nsectors,
> > >          unsigned int max_nsectors,
> > >          grub_embed_type_t embed_type,
> > > -        grub_disk_addr_t **sectors);
> > > +        grub_disk_addr_t **sectors,
> > > +        int warn_short);
> > >  #endif
> > >  };
> > >  typedef struct grub_partition_map *grub_partition_map_t;
> > > diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> > > index 2631b1074..640c71d28 100644
> > > --- a/include/grub/util/install.h
> > > +++ b/include/grub/util/install.h
> > > @@ -193,13 +193,13 @@ grub_util_bios_setup (const char *dir,
> > >         const char *boot_file, const char *core_file,
> > >         const char *dest, int force,
> > >         int fs_probe, int allow_floppy,
> > > -       int add_rs_codes);
> > > +       int add_rs_codes, int warn_short_mbr_gap);
> > >  void
> > >  grub_util_sparc_setup (const char *dir,
> > >          const char *boot_file, const char *core_file,
> > >          const char *dest, int force,
> > >          int fs_probe, int allow_floppy,
> > > -        int add_rs_codes);
> > > +        int add_rs_codes, int warn_short_mbr_gap);
> > >
> > >  char *
> > >  grub_install_get_image_targets_string (void);
> > > @@ -265,4 +265,7 @@ grub_util_get_target_name (const struct
> > > grub_install_image_target_desc *t);
> > >  extern char *grub_install_copy_buffer;
> > >  #define GRUB_INSTALL_COPY_BUFFER_SIZE 1048576
> > >
> > > +int
> > > +grub_install_is_short_mbrgap_supported(void);
> > > +
> > >  #endif
> > > diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> > > index ca0ac612a..b3100b54a 100644
> > > --- a/util/grub-install-common.c
> > > +++ b/util/grub-install-common.c
> > > @@ -234,6 +234,30 @@ char *grub_install_source_directory = NULL;
> > >  char *grub_install_locale_directory = NULL;
> > >  char *grub_install_themes_directory = NULL;
> > >
> > > +int
> > > +grub_install_is_short_mbrgap_supported()
> > > +{
> > > +  int i, j;
> > > +  static const char *whitelist[] =
> > > +    {
> > > +     "part_msdos", "biosdisk", "affs", "afs", "bfs", "archelp",
> > > +     "cpio", "cpio_be", "newc", "odc", "ext2", "fat", "exfat",
> > > +     "f2fs", "fshelp", "hfs", "hfsplus", "hfspluscomp",
> > > +     "iso9660", "jfs", "minix", "minix2", "minix3", "minix_be",
> > > +     "minix2_be", "minix2_be", "nilfs2", "ntfs", "ntfscomp",
> > > +     "reiserfs", "romfs", "sfs", "squash4", "tar", "udf",
> > > +     "ufs1", "ufs1_be", "ufs2", "xfs"
> > > +    };
> > > +  for (i = 0; i < modules.n_entries; i++) {
> > > +    for (j = 0; j < ARRAY_SIZE (whitelist); j++)
> > > +      if (strcmp(modules.entries[i], whitelist[j]) == 0)
> > > + break;
> > > +    if (j == ARRAY_SIZE (whitelist))
> > > +      return 0;
> > > +  }
> > > +  return 1;
> > > +}
> > > +
> > >  void
> > >  grub_install_push_module (const char *val)
> > >  {
> > > diff --git a/util/grub-install.c b/util/grub-install.c
> > > index 8970b73aa..6db06c99b 100644
> > > --- a/util/grub-install.c
> > > +++ b/util/grub-install.c
> > > @@ -1718,10 +1718,14 @@ main (int argc, char *argv[])
> > >   install_device);
> > >
> > >   /*  Now perform the installation.  */
> > > - if (install_bootsector)
> > > + if (install_bootsector) {
> > > +   int warn_short_mbr_gap = grub_install_is_short_mbrgap_supported();
> > > +
> > >     grub_util_bios_setup (platdir, "boot.img", "core.img",
> > >   install_drive, force,
> > > - fs_probe, allow_floppy, add_rs_codes);
> > > + fs_probe, allow_floppy, add_rs_codes,
> > > + warn_short_mbr_gap);
> > > + }
> > >   break;
> > >        }
> > >      case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:
> > > @@ -1748,7 +1752,7 @@ main (int argc, char *argv[])
> > >     grub_util_sparc_setup (platdir, "boot.img", "core.img",
> > >   install_drive, force,
> > >   fs_probe, allow_floppy,
> > > - 0 /* unused */ );
> > > + 0 /* unused */, 0 /* unused */ );
> > >   break;
> > >        }
> > >
> > > diff --git a/util/grub-setup.c b/util/grub-setup.c
> > > index 42b98ad3c..1783224dd 100644
> > > --- a/util/grub-setup.c
> > > +++ b/util/grub-setup.c
> > > @@ -315,7 +315,7 @@ main (int argc, char *argv[])
> > >      arguments.core_file ? : DEFAULT_CORE_FILE,
> > >      dest_dev, arguments.force,
> > >      arguments.fs_probe, arguments.allow_floppy,
> > > -    arguments.add_rs_codes);
> > > +    arguments.add_rs_codes, 0);
> > >
> > >    /* Free resources.  */
> > >    grub_fini_all ();
> > > diff --git a/util/setup.c b/util/setup.c
> > > index 3be88aae1..da5f2c07f 100644
> > > --- a/util/setup.c
> > > +++ b/util/setup.c
> > > @@ -254,7 +254,8 @@ SETUP (const char *dir,
> > >         const char *boot_file, const char *core_file,
> > >         const char *dest, int force,
> > >         int fs_probe, int allow_floppy,
> > > -       int add_rs_codes __attribute__ ((unused))) /* unused on sparc64 */
> > > +       int add_rs_codes __attribute__ ((unused)), /* unused on sparc64 */
> > > +       int warn_small)
> > >  {
> > >    char *core_path;
> > >    char *boot_img, *core_img, *boot_path;
> > > @@ -530,7 +531,7 @@ SETUP (const char *dir,
> > >   GRUB_EMBED_PCBIOS, &sectors);
> > >      else if (ctx.dest_partmap)
> > >        err = ctx.dest_partmap->embed (dest_dev->disk, &nsec, maxsec,
> > > -      GRUB_EMBED_PCBIOS, &sectors);
> > > +      GRUB_EMBED_PCBIOS, &sectors, warn_small);
> > >      else
> > >        err = fs->fs_embed (dest_dev, &nsec, maxsec,
> > >     GRUB_EMBED_PCBIOS, &sectors);
> > > --
> > > 2.20.1
> > >
> > >
> > > --
> > > Regards
> > > Vladimir 'phcoder' Serbinenko
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> --
> Regards
> Vladimir 'phcoder' Serbinenko



-- 
Regards
Vladimir 'phcoder' Serbinenko

