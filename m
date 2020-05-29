Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jeela-0001CO-QV
	for mharc-grub-devel@gnu.org; Fri, 29 May 2020 09:09:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38610)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jeelY-00014k-HS
 for grub-devel@gnu.org; Fri, 29 May 2020 09:09:40 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:33671)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jeelX-0004Ww-2T
 for grub-devel@gnu.org; Fri, 29 May 2020 09:09:40 -0400
Received: by mail-ed1-x544.google.com with SMTP id e10so1713714edq.0
 for <grub-devel@gnu.org>; Fri, 29 May 2020 06:09:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=8Y5/Xmb/FAJaJepP82ETvjgC9YU9Spea4r3zSTz4L0Y=;
 b=cvPFp20MPyO2Ky3+xA2vrw/VPAnZt8NGQdqRBk0+C4Ng+FxV337FSZjH3gVJRVJi71
 jKYofrTHtagCqFLefTOCCtGpHsrKX+O3h+PewMzc6/qGe6lLhpVuf6ohfS1hHftK61wD
 R4BIUon9kvcHTAVQbEwCxkMot5YLcoBfkEERsLc19ApHHD8JFMy4iJi9OzHOSnjp4SLu
 4unmyc9AZLT5qWG6UpoYS+NmGU6gGrli3sBCYMd7PsEJ3UFeY1LRKjRWYF1z2pAtJh+O
 1+vvXC+trFn7RlVyJ0mjk3i5DhQXj7BLwEoDKw5fcZzhczPfZnlehz2S2k05YaZr69Q8
 l6CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=8Y5/Xmb/FAJaJepP82ETvjgC9YU9Spea4r3zSTz4L0Y=;
 b=I1/Lrk/Xss/dwaPKAWOcsDapFMfbNNDuY6tp2EU3m83EdGu2e31/hado4PEYWFPSkB
 mYp7S19TnFEYzmVQXPhyTvWK7g1aVKtN0qfAWo18vsA4ihYH2BcixKLe+GkmZxJ7ZPrp
 DWxv/02njzo/D+0OhqEchp0llaY6DXnLHDK6cwWzFbcsz5G10DMZS1QLQiOOq7K1qyDD
 A6tT6U1jIfyY10CJOQjpz1Ju2ji+8sZBkiysIOMOQ07EnxBTXR2UahmvYu/f0nFaz3Z8
 8cRpFwE9HR3SilvwPE81KHVlGmFKJXSiyvXpXs9GlnCdMsTelZw615G9xnIIscrnkJfW
 5u3w==
X-Gm-Message-State: AOAM530elk7ws+CRoFAcWtm+bgoiPYFUVBN6LBoM2kj1xyo3KEXrFgc9
 ndYTbKYy/2oIeD0vHwCCN/8E8rD5fKqOr/vQRVc=
X-Google-Smtp-Source: ABdhPJypf6Q08kQa9iJPkMNHiHcjLgCVAB2FQ4+qGkUZ6g/9h9cbw1XwPUtw3r6IwkCxkAWRYcCb/Og2OrFRbKsJ2uA=
X-Received: by 2002:aa7:cc84:: with SMTP id p4mr7984809edt.157.1590757776965; 
 Fri, 29 May 2020 06:09:36 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JOccNP=xguGn2HvF=CEhUANs8vtOvnLYd5+AwnWOWZgxw@mail.gmail.com>
 <20200512114841.hhfjq5ptprp7gita@tomti.i.net-space.pl>
In-Reply-To: <20200512114841.hhfjq5ptprp7gita@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 29 May 2020 15:09:24 +0200
Message-ID: <CAEaD8JOJi5h1t+0Y9Zfbm6qisnaY8WU45SOokTrvDbQKSSaE4A@mail.gmail.com>
Subject: Re: [PATCH v2] Warn if MBR gap is small and user uses advanced modules
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Mihai Moldovan <ionic@ionic.de>, 
 Javier Martinez Canillas <javierm@redhat.com>, Michael Chang <mchang@suse.com>,
 Peter Jones <pjones@redhat.com>
Content-Type: multipart/mixed; boundary="00000000000038632705a6c9289f"
Received-SPF: pass client-ip=2a00:1450:4864:20::544;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x544.google.com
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
X-List-Received-Date: Fri, 29 May 2020 13:09:40 -0000

--00000000000038632705a6c9289f
Content-Type: text/plain; charset="UTF-8"

On Tue, May 12, 2020 at 1:48 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Mon, Apr 27, 2020 at 05:51:34PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> > We don't want to support small MBR gap in pair with anything but
> > the simplest config of biosdisk+part_msdos+simple filesystem. In this
> > path "simple filesystems" are all current filesystems except zfs and
> > btrfs.
>
> The patch LGTM. If there are no objections I will take it in a week or so.
>
> Additionally, I hope that Vladimir will be able to prepare a doc patch
> describing the issue and why we introduced these warnings.
>
> Daniel
>
> > ---
> >  grub-core/partmap/gpt.c     |  9 ++++++++-
> >  grub-core/partmap/msdos.c   |  7 ++++++-
> >  include/grub/partition.h    |  4 +++-
> >  include/grub/util/install.h |  7 +++++--
> >  util/grub-install-common.c  | 24 ++++++++++++++++++++++++
> >  util/grub-install.c         | 10 +++++++---
> >  util/grub-setup.c           |  2 +-
> >  util/setup.c                |  5 +++--
> >  8 files changed, 57 insertions(+), 11 deletions(-)
> >
> > diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
> > index 103f6796f..6b979f7c3 100644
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
> > +  if (ctx.len < GRUB_MIN_RECOMMENDED_MBRGAP) {
> > +    grub_util_warn("Your BIOS Boot Partition is under 1 MiB, please
> > increase its size.");
> > +  }
> >    if (ctx.len < *nsectors)
> >      return grub_error (GRUB_ERR_OUT_OF_RANGE,
> >          N_("your BIOS Boot Partition is too small;"
> > diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> > index 7b8e45076..400d7521d 100644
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
> > +  if (end < GRUB_MIN_RECOMMENDED_MBRGAP && warn_short) {
> > +    grub_util_warn("You have a short MBR gap and use advanced config.
> > Please increase post-MBR gap");
> > +  }
> > +
> >    if (end <= 1)
> >      return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> >          N_("this msdos-style partition label has no "
> > diff --git a/include/grub/partition.h b/include/grub/partition.h
> > index 7adb7ec6e..adc50d680 100644
> > --- a/include/grub/partition.h
> > +++ b/include/grub/partition.h
> > @@ -52,10 +52,12 @@ struct grub_partition_map
> >   grub_partition_iterate_hook_t hook, void *hook_data);
> >  #ifdef GRUB_UTIL
> >    /* Determine sectors available for embedding.  */
> > +#define GRUB_MIN_RECOMMENDED_MBRGAP 1900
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
> > index 2631b1074..640c71d28 100644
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
> > +grub_install_is_short_mbrgap_supported(void);
> > +
> >  #endif
> > diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> > index ca0ac612a..b3100b54a 100644
> > --- a/util/grub-install-common.c
> > +++ b/util/grub-install-common.c
> > @@ -234,6 +234,30 @@ char *grub_install_source_directory = NULL;
> >  char *grub_install_locale_directory = NULL;
> >  char *grub_install_themes_directory = NULL;
> >
> > +int
> > +grub_install_is_short_mbrgap_supported()
> > +{
> > +  int i, j;
> > +  static const char *whitelist[] =
> > +    {
> > +     "part_msdos", "biosdisk", "affs", "afs", "bfs", "archelp",
> > +     "cpio", "cpio_be", "newc", "odc", "ext2", "fat", "exfat",
> > +     "f2fs", "fshelp", "hfs", "hfsplus", "hfspluscomp",
> > +     "iso9660", "jfs", "minix", "minix2", "minix3", "minix_be",
> > +     "minix2_be", "minix2_be", "nilfs2", "ntfs", "ntfscomp",
> > +     "reiserfs", "romfs", "sfs", "squash4", "tar", "udf",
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
> > index 8970b73aa..6db06c99b 100644
> > --- a/util/grub-install.c
> > +++ b/util/grub-install.c
> > @@ -1718,10 +1718,14 @@ main (int argc, char *argv[])
> >   install_device);
> >
> >   /*  Now perform the installation.  */
> > - if (install_bootsector)
> > + if (install_bootsector) {
> > +   int warn_short_mbr_gap = grub_install_is_short_mbrgap_supported();
> > +
> >     grub_util_bios_setup (platdir, "boot.img", "core.img",
> >   install_drive, force,
> > - fs_probe, allow_floppy, add_rs_codes);
> > + fs_probe, allow_floppy, add_rs_codes,
> > + warn_short_mbr_gap);
> > + }
> >   break;
> >        }
> >      case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:
> > @@ -1748,7 +1752,7 @@ main (int argc, char *argv[])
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
> > index 3be88aae1..da5f2c07f 100644
> > --- a/util/setup.c
> > +++ b/util/setup.c
> > @@ -254,7 +254,8 @@ SETUP (const char *dir,
> >         const char *boot_file, const char *core_file,
> >         const char *dest, int force,
> >         int fs_probe, int allow_floppy,
> > -       int add_rs_codes __attribute__ ((unused))) /* unused on sparc64 */
> > +       int add_rs_codes __attribute__ ((unused)), /* unused on sparc64 */
> > +       int warn_small)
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
> >
> > --
> > Regards
> > Vladimir 'phcoder' Serbinenko
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

--00000000000038632705a6c9289f
Content-Type: application/octet-stream; 
	name="0001-Warn-if-MBR-gap-is-small-and-user-uses-advanced-modu.patch"
Content-Disposition: attachment; 
	filename="0001-Warn-if-MBR-gap-is-small-and-user-uses-advanced-modu.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_kas83inu0>
X-Attachment-Id: f_kas83inu0

RnJvbSBjYjgyZTE1NWVmMTAwNjkxZTVhOTc3OGI4OGQ0MmUzYzEwNjkzNjY1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdvb2dsZS5j
b20+CkRhdGU6IE1vbiwgMjcgQXByIDIwMjAgMTc6NTA6MDQgKzAyMDAKU3ViamVjdDogW1BBVENI
XSBXYXJuIGlmIE1CUiBnYXAgaXMgc21hbGwgYW5kIHVzZXIgdXNlcyBhZHZhbmNlZCBtb2R1bGVz
CgpXZSBkb24ndCB3YW50IHRvIHN1cHBvcnQgc21hbGwgTUJSIGdhcCBpbiBwYWlyIHdpdGggYW55
dGhpbmcgYnV0CnRoZSBzaW1wbGVzdCBjb25maWcgb2YgYmlvc2Rpc2srcGFydF9tc2RvcytzaW1w
bGUgZmlsZXN5c3RlbS4gSW4gdGhpcwpwYXRoICJzaW1wbGUgZmlsZXN5c3RlbXMiIGFyZSBhbGwg
Y3VycmVudCBmaWxlc3lzdGVtcyBleGNlcHQgemZzIGFuZApidHJmcy4KLS0tCiBncnViLWNvcmUv
cGFydG1hcC9ncHQuYyAgICAgfCAgOSArKysrKysrKy0KIGdydWItY29yZS9wYXJ0bWFwL21zZG9z
LmMgICB8ICA3ICsrKysrKy0KIGluY2x1ZGUvZ3J1Yi9wYXJ0aXRpb24uaCAgICB8ICA0ICsrKy0K
IGluY2x1ZGUvZ3J1Yi91dGlsL2luc3RhbGwuaCB8ICA3ICsrKysrLS0KIHV0aWwvZ3J1Yi1pbnN0
YWxsLWNvbW1vbi5jICB8IDI0ICsrKysrKysrKysrKysrKysrKysrKysrKwogdXRpbC9ncnViLWlu
c3RhbGwuYyAgICAgICAgIHwgMTAgKysrKysrKy0tLQogdXRpbC9ncnViLXNldHVwLmMgICAgICAg
ICAgIHwgIDIgKy0KIHV0aWwvc2V0dXAuYyAgICAgICAgICAgICAgICB8ICA1ICsrKy0tCiA4IGZp
bGVzIGNoYW5nZWQsIDU3IGluc2VydGlvbnMoKyksIDExIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9wYXJ0bWFwL2dwdC5jIGIvZ3J1Yi1jb3JlL3BhcnRtYXAvZ3B0LmMKaW5k
ZXggMTAzZjY3OTZmLi42Yjk3OWY3YzMgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9wYXJ0bWFwL2dw
dC5jCisrKyBiL2dydWItY29yZS9wYXJ0bWFwL2dwdC5jCkBAIC0yNSw2ICsyNSw5IEBACiAjaW5j
bHVkZSA8Z3J1Yi9tc2Rvc19wYXJ0aXRpb24uaD4KICNpbmNsdWRlIDxncnViL2dwdF9wYXJ0aXRp
b24uaD4KICNpbmNsdWRlIDxncnViL2kxOG4uaD4KKyNpZmRlZiBHUlVCX1VUSUwKKyNpbmNsdWRl
IDxncnViL2VtdS9taXNjLmg+CisjZW5kaWYKIAogR1JVQl9NT0RfTElDRU5TRSAoIkdQTHYzKyIp
OwogCkBAIC0xNjksNyArMTcyLDggQEAgc3RhdGljIGdydWJfZXJyX3QKIGdwdF9wYXJ0aXRpb25f
bWFwX2VtYmVkIChzdHJ1Y3QgZ3J1Yl9kaXNrICpkaXNrLCB1bnNpZ25lZCBpbnQgKm5zZWN0b3Jz
LAogCQkJIHVuc2lnbmVkIGludCBtYXhfbnNlY3RvcnMsCiAJCQkgZ3J1Yl9lbWJlZF90eXBlX3Qg
ZW1iZWRfdHlwZSwKLQkJCSBncnViX2Rpc2tfYWRkcl90ICoqc2VjdG9ycykKKwkJCSBncnViX2Rp
c2tfYWRkcl90ICoqc2VjdG9ycywKKwkJCSBpbnQgd2Fybl9zaG9ydCkKIHsKICAgc3RydWN0IGdw
dF9wYXJ0aXRpb25fbWFwX2VtYmVkX2N0eCBjdHggPSB7CiAgICAgLnN0YXJ0ID0gMCwKQEAgLTE5
MSw2ICsxOTUsOSBAQCBncHRfcGFydGl0aW9uX21hcF9lbWJlZCAoc3RydWN0IGdydWJfZGlzayAq
ZGlzaywgdW5zaWduZWQgaW50ICpuc2VjdG9ycywKIAkJICAgICAgIE5fKCJ0aGlzIEdQVCBwYXJ0
aXRpb24gbGFiZWwgY29udGFpbnMgbm8gQklPUyBCb290IFBhcnRpdGlvbjsiCiAJCQkgICIgZW1i
ZWRkaW5nIHdvbid0IGJlIHBvc3NpYmxlIikpOwogCisgIGlmIChjdHgubGVuIDwgR1JVQl9NSU5f
UkVDT01NRU5ERURfTUJSR0FQKSB7CisgICAgZ3J1Yl91dGlsX3dhcm4oIllvdXIgQklPUyBCb290
IFBhcnRpdGlvbiBpcyB1bmRlciAxIE1pQiwgcGxlYXNlIGluY3JlYXNlIGl0cyBzaXplLiIpOwor
ICB9CiAgIGlmIChjdHgubGVuIDwgKm5zZWN0b3JzKQogICAgIHJldHVybiBncnViX2Vycm9yIChH
UlVCX0VSUl9PVVRfT0ZfUkFOR0UsCiAJCSAgICAgICBOXygieW91ciBCSU9TIEJvb3QgUGFydGl0
aW9uIGlzIHRvbyBzbWFsbDsiCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvcGFydG1hcC9tc2Rvcy5j
IGIvZ3J1Yi1jb3JlL3BhcnRtYXAvbXNkb3MuYwppbmRleCA3YjhlNDUwNzYuLjQwMGQ3NTIxZCAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL3BhcnRtYXAvbXNkb3MuYworKysgYi9ncnViLWNvcmUvcGFy
dG1hcC9tc2Rvcy5jCkBAIC0yMzYsNyArMjM2LDggQEAgc3RhdGljIGdydWJfZXJyX3QKIHBjX3Bh
cnRpdGlvbl9tYXBfZW1iZWQgKHN0cnVjdCBncnViX2Rpc2sgKmRpc2ssIHVuc2lnbmVkIGludCAq
bnNlY3RvcnMsCiAJCQl1bnNpZ25lZCBpbnQgbWF4X25zZWN0b3JzLAogCQkJZ3J1Yl9lbWJlZF90
eXBlX3QgZW1iZWRfdHlwZSwKLQkJCWdydWJfZGlza19hZGRyX3QgKipzZWN0b3JzKQorCQkJZ3J1
Yl9kaXNrX2FkZHJfdCAqKnNlY3RvcnMsCisJCQlpbnQgd2Fybl9zaG9ydCkKIHsKICAgZ3J1Yl9k
aXNrX2FkZHJfdCBlbmQgPSB+MFVMTDsKICAgc3RydWN0IGdydWJfbXNkb3NfcGFydGl0aW9uX21i
ciBtYnI7CkBAIC0zOTAsNiArMzkxLDEwIEBAIHBjX3BhcnRpdGlvbl9tYXBfZW1iZWQgKHN0cnVj
dCBncnViX2Rpc2sgKmRpc2ssIHVuc2lnbmVkIGludCAqbnNlY3RvcnMsCiAgICAgICByZXR1cm4g
R1JVQl9FUlJfTk9ORTsKICAgICB9CiAKKyAgaWYgKGVuZCA8IEdSVUJfTUlOX1JFQ09NTUVOREVE
X01CUkdBUCAmJiB3YXJuX3Nob3J0KSB7CisgICAgZ3J1Yl91dGlsX3dhcm4oIllvdSBoYXZlIGEg
c2hvcnQgTUJSIGdhcCBhbmQgdXNlIGFkdmFuY2VkIGNvbmZpZy4gUGxlYXNlIGluY3JlYXNlIHBv
c3QtTUJSIGdhcCIpOworICB9CisKICAgaWYgKGVuZCA8PSAxKQogICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9GSUxFX05PVF9GT1VORCwKIAkJICAgICAgIE5fKCJ0aGlzIG1zZG9zLXN0
eWxlIHBhcnRpdGlvbiBsYWJlbCBoYXMgbm8gIgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3Bh
cnRpdGlvbi5oIGIvaW5jbHVkZS9ncnViL3BhcnRpdGlvbi5oCmluZGV4IDdhZGI3ZWM2ZS4uYWRj
NTBkNjgwIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvcGFydGl0aW9uLmgKKysrIGIvaW5jbHVk
ZS9ncnViL3BhcnRpdGlvbi5oCkBAIC01MiwxMCArNTIsMTIgQEAgc3RydWN0IGdydWJfcGFydGl0
aW9uX21hcAogCQkJIGdydWJfcGFydGl0aW9uX2l0ZXJhdGVfaG9va190IGhvb2ssIHZvaWQgKmhv
b2tfZGF0YSk7CiAjaWZkZWYgR1JVQl9VVElMCiAgIC8qIERldGVybWluZSBzZWN0b3JzIGF2YWls
YWJsZSBmb3IgZW1iZWRkaW5nLiAgKi8KKyNkZWZpbmUgR1JVQl9NSU5fUkVDT01NRU5ERURfTUJS
R0FQIDE5MDAKICAgZ3J1Yl9lcnJfdCAoKmVtYmVkKSAoc3RydWN0IGdydWJfZGlzayAqZGlzaywg
dW5zaWduZWQgaW50ICpuc2VjdG9ycywKIAkJICAgICAgIHVuc2lnbmVkIGludCBtYXhfbnNlY3Rv
cnMsCiAJCSAgICAgICBncnViX2VtYmVkX3R5cGVfdCBlbWJlZF90eXBlLAotCQkgICAgICAgZ3J1
Yl9kaXNrX2FkZHJfdCAqKnNlY3RvcnMpOworCQkgICAgICAgZ3J1Yl9kaXNrX2FkZHJfdCAqKnNl
Y3RvcnMsCisJCSAgICAgICBpbnQgd2Fybl9zaG9ydCk7CiAjZW5kaWYKIH07CiB0eXBlZGVmIHN0
cnVjdCBncnViX3BhcnRpdGlvbl9tYXAgKmdydWJfcGFydGl0aW9uX21hcF90OwpkaWZmIC0tZ2l0
IGEvaW5jbHVkZS9ncnViL3V0aWwvaW5zdGFsbC5oIGIvaW5jbHVkZS9ncnViL3V0aWwvaW5zdGFs
bC5oCmluZGV4IDI2MzFiMTA3NC4uNjQwYzcxZDI4IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIv
dXRpbC9pbnN0YWxsLmgKKysrIGIvaW5jbHVkZS9ncnViL3V0aWwvaW5zdGFsbC5oCkBAIC0xOTMs
MTMgKzE5MywxMyBAQCBncnViX3V0aWxfYmlvc19zZXR1cCAoY29uc3QgY2hhciAqZGlyLAogCQkg
ICAgICBjb25zdCBjaGFyICpib290X2ZpbGUsIGNvbnN0IGNoYXIgKmNvcmVfZmlsZSwKIAkJICAg
ICAgY29uc3QgY2hhciAqZGVzdCwgaW50IGZvcmNlLAogCQkgICAgICBpbnQgZnNfcHJvYmUsIGlu
dCBhbGxvd19mbG9wcHksCi0JCSAgICAgIGludCBhZGRfcnNfY29kZXMpOworCQkgICAgICBpbnQg
YWRkX3JzX2NvZGVzLCBpbnQgd2Fybl9zaG9ydF9tYnJfZ2FwKTsKIHZvaWQKIGdydWJfdXRpbF9z
cGFyY19zZXR1cCAoY29uc3QgY2hhciAqZGlyLAogCQkgICAgICAgY29uc3QgY2hhciAqYm9vdF9m
aWxlLCBjb25zdCBjaGFyICpjb3JlX2ZpbGUsCiAJCSAgICAgICBjb25zdCBjaGFyICpkZXN0LCBp
bnQgZm9yY2UsCiAJCSAgICAgICBpbnQgZnNfcHJvYmUsIGludCBhbGxvd19mbG9wcHksCi0JCSAg
ICAgICBpbnQgYWRkX3JzX2NvZGVzKTsKKwkJICAgICAgIGludCBhZGRfcnNfY29kZXMsIGludCB3
YXJuX3Nob3J0X21icl9nYXApOwogCiBjaGFyICoKIGdydWJfaW5zdGFsbF9nZXRfaW1hZ2VfdGFy
Z2V0c19zdHJpbmcgKHZvaWQpOwpAQCAtMjY1LDQgKzI2NSw3IEBAIGdydWJfdXRpbF9nZXRfdGFy
Z2V0X25hbWUgKGNvbnN0IHN0cnVjdCBncnViX2luc3RhbGxfaW1hZ2VfdGFyZ2V0X2Rlc2MgKnQp
OwogZXh0ZXJuIGNoYXIgKmdydWJfaW5zdGFsbF9jb3B5X2J1ZmZlcjsKICNkZWZpbmUgR1JVQl9J
TlNUQUxMX0NPUFlfQlVGRkVSX1NJWkUgMTA0ODU3NgogCitpbnQKK2dydWJfaW5zdGFsbF9pc19z
aG9ydF9tYnJnYXBfc3VwcG9ydGVkKHZvaWQpOworCiAjZW5kaWYKZGlmZiAtLWdpdCBhL3V0aWwv
Z3J1Yi1pbnN0YWxsLWNvbW1vbi5jIGIvdXRpbC9ncnViLWluc3RhbGwtY29tbW9uLmMKaW5kZXgg
Y2EwYWM2MTJhLi5iMzEwMGI1NGEgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1pbnN0YWxsLWNvbW1v
bi5jCisrKyBiL3V0aWwvZ3J1Yi1pbnN0YWxsLWNvbW1vbi5jCkBAIC0yMzQsNiArMjM0LDMwIEBA
IGNoYXIgKmdydWJfaW5zdGFsbF9zb3VyY2VfZGlyZWN0b3J5ID0gTlVMTDsKIGNoYXIgKmdydWJf
aW5zdGFsbF9sb2NhbGVfZGlyZWN0b3J5ID0gTlVMTDsKIGNoYXIgKmdydWJfaW5zdGFsbF90aGVt
ZXNfZGlyZWN0b3J5ID0gTlVMTDsKIAoraW50CitncnViX2luc3RhbGxfaXNfc2hvcnRfbWJyZ2Fw
X3N1cHBvcnRlZCgpCit7CisgIGludCBpLCBqOworICBzdGF0aWMgY29uc3QgY2hhciAqd2hpdGVs
aXN0W10gPQorICAgIHsKKyAgICAgInBhcnRfbXNkb3MiLCAiYmlvc2Rpc2siLCAiYWZmcyIsICJh
ZnMiLCAiYmZzIiwgImFyY2hlbHAiLAorICAgICAiY3BpbyIsICJjcGlvX2JlIiwgIm5ld2MiLCAi
b2RjIiwgImV4dDIiLCAiZmF0IiwgImV4ZmF0IiwKKyAgICAgImYyZnMiLCAiZnNoZWxwIiwgImhm
cyIsICJoZnNwbHVzIiwgImhmc3BsdXNjb21wIiwKKyAgICAgImlzbzk2NjAiLCAiamZzIiwgIm1p
bml4IiwgIm1pbml4MiIsICJtaW5peDMiLCAibWluaXhfYmUiLAorICAgICAibWluaXgyX2JlIiwg
Im1pbml4Ml9iZSIsICJuaWxmczIiLCAibnRmcyIsICJudGZzY29tcCIsCisgICAgICJyZWlzZXJm
cyIsICJyb21mcyIsICJzZnMiLCAic3F1YXNoNCIsICJ0YXIiLCAidWRmIiwKKyAgICAgInVmczEi
LCAidWZzMV9iZSIsICJ1ZnMyIiwgInhmcyIKKyAgICB9OworICBmb3IgKGkgPSAwOyBpIDwgbW9k
dWxlcy5uX2VudHJpZXM7IGkrKykgeworICAgIGZvciAoaiA9IDA7IGogPCBBUlJBWV9TSVpFICh3
aGl0ZWxpc3QpOyBqKyspCisgICAgICBpZiAoc3RyY21wKG1vZHVsZXMuZW50cmllc1tpXSwgd2hp
dGVsaXN0W2pdKSA9PSAwKQorCWJyZWFrOworICAgIGlmIChqID09IEFSUkFZX1NJWkUgKHdoaXRl
bGlzdCkpCisgICAgICByZXR1cm4gMDsKKyAgfQorICByZXR1cm4gMTsKK30KKwogdm9pZAogZ3J1
Yl9pbnN0YWxsX3B1c2hfbW9kdWxlIChjb25zdCBjaGFyICp2YWwpCiB7CmRpZmYgLS1naXQgYS91
dGlsL2dydWItaW5zdGFsbC5jIGIvdXRpbC9ncnViLWluc3RhbGwuYwppbmRleCA4OTcwYjczYWEu
LjZkYjA2Yzk5YiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWluc3RhbGwuYworKysgYi91dGlsL2dy
dWItaW5zdGFsbC5jCkBAIC0xNzE4LDEwICsxNzE4LDE0IEBAIG1haW4gKGludCBhcmdjLCBjaGFy
ICphcmd2W10pCiAJCQlpbnN0YWxsX2RldmljZSk7CiAJCQkKIAkvKiAgTm93IHBlcmZvcm0gdGhl
IGluc3RhbGxhdGlvbi4gICovCi0JaWYgKGluc3RhbGxfYm9vdHNlY3RvcikKKwlpZiAoaW5zdGFs
bF9ib290c2VjdG9yKSB7CisJICBpbnQgd2Fybl9zaG9ydF9tYnJfZ2FwID0gZ3J1Yl9pbnN0YWxs
X2lzX3Nob3J0X21icmdhcF9zdXBwb3J0ZWQoKTsKKwogCSAgZ3J1Yl91dGlsX2Jpb3Nfc2V0dXAg
KHBsYXRkaXIsICJib290LmltZyIsICJjb3JlLmltZyIsCiAJCQkJaW5zdGFsbF9kcml2ZSwgZm9y
Y2UsCi0JCQkJZnNfcHJvYmUsIGFsbG93X2Zsb3BweSwgYWRkX3JzX2NvZGVzKTsKKwkJCQlmc19w
cm9iZSwgYWxsb3dfZmxvcHB5LCBhZGRfcnNfY29kZXMsCisJCQkJd2Fybl9zaG9ydF9tYnJfZ2Fw
KTsKKwl9CiAJYnJlYWs7CiAgICAgICB9CiAgICAgY2FzZSBHUlVCX0lOU1RBTExfUExBVEZPUk1f
U1BBUkM2NF9JRUVFMTI3NToKQEAgLTE3NDgsNyArMTc1Miw3IEBAIG1haW4gKGludCBhcmdjLCBj
aGFyICphcmd2W10pCiAJICBncnViX3V0aWxfc3BhcmNfc2V0dXAgKHBsYXRkaXIsICJib290Lmlt
ZyIsICJjb3JlLmltZyIsCiAJCQkJIGluc3RhbGxfZHJpdmUsIGZvcmNlLAogCQkJCSBmc19wcm9i
ZSwgYWxsb3dfZmxvcHB5LAotCQkJCSAwIC8qIHVudXNlZCAqLyApOworCQkJCSAwIC8qIHVudXNl
ZCAqLywgMCAvKiB1bnVzZWQgKi8gKTsKIAlicmVhazsKICAgICAgIH0KIApkaWZmIC0tZ2l0IGEv
dXRpbC9ncnViLXNldHVwLmMgYi91dGlsL2dydWItc2V0dXAuYwppbmRleCA0MmI5OGFkM2MuLjE3
ODMyMjRkZCAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLXNldHVwLmMKKysrIGIvdXRpbC9ncnViLXNl
dHVwLmMKQEAgLTMxNSw3ICszMTUsNyBAQCBtYWluIChpbnQgYXJnYywgY2hhciAqYXJndltdKQog
CQkgICBhcmd1bWVudHMuY29yZV9maWxlID8gOiBERUZBVUxUX0NPUkVfRklMRSwKIAkJICAgZGVz
dF9kZXYsIGFyZ3VtZW50cy5mb3JjZSwKIAkJICAgYXJndW1lbnRzLmZzX3Byb2JlLCBhcmd1bWVu
dHMuYWxsb3dfZmxvcHB5LAotCQkgICBhcmd1bWVudHMuYWRkX3JzX2NvZGVzKTsKKwkJICAgYXJn
dW1lbnRzLmFkZF9yc19jb2RlcywgMCk7CiAKICAgLyogRnJlZSByZXNvdXJjZXMuICAqLwogICBn
cnViX2ZpbmlfYWxsICgpOwpkaWZmIC0tZ2l0IGEvdXRpbC9zZXR1cC5jIGIvdXRpbC9zZXR1cC5j
CmluZGV4IDNiZTg4YWFlMS4uZGE1ZjJjMDdmIDEwMDY0NAotLS0gYS91dGlsL3NldHVwLmMKKysr
IGIvdXRpbC9zZXR1cC5jCkBAIC0yNTQsNyArMjU0LDggQEAgU0VUVVAgKGNvbnN0IGNoYXIgKmRp
ciwKICAgICAgICBjb25zdCBjaGFyICpib290X2ZpbGUsIGNvbnN0IGNoYXIgKmNvcmVfZmlsZSwK
ICAgICAgICBjb25zdCBjaGFyICpkZXN0LCBpbnQgZm9yY2UsCiAgICAgICAgaW50IGZzX3Byb2Jl
LCBpbnQgYWxsb3dfZmxvcHB5LAotICAgICAgIGludCBhZGRfcnNfY29kZXMgX19hdHRyaWJ1dGVf
XyAoKHVudXNlZCkpKSAvKiB1bnVzZWQgb24gc3BhcmM2NCAqLworICAgICAgIGludCBhZGRfcnNf
Y29kZXMgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLCAvKiB1bnVzZWQgb24gc3BhcmM2NCAqLwor
ICAgICAgIGludCB3YXJuX3NtYWxsKQogewogICBjaGFyICpjb3JlX3BhdGg7CiAgIGNoYXIgKmJv
b3RfaW1nLCAqY29yZV9pbWcsICpib290X3BhdGg7CkBAIC01MzAsNyArNTMxLDcgQEAgU0VUVVAg
KGNvbnN0IGNoYXIgKmRpciwKIAkJCQkgR1JVQl9FTUJFRF9QQ0JJT1MsICZzZWN0b3JzKTsKICAg
ICBlbHNlIGlmIChjdHguZGVzdF9wYXJ0bWFwKQogICAgICAgZXJyID0gY3R4LmRlc3RfcGFydG1h
cC0+ZW1iZWQgKGRlc3RfZGV2LT5kaXNrLCAmbnNlYywgbWF4c2VjLAotCQkJCSAgICAgR1JVQl9F
TUJFRF9QQ0JJT1MsICZzZWN0b3JzKTsKKwkJCQkgICAgIEdSVUJfRU1CRURfUENCSU9TLCAmc2Vj
dG9ycywgd2Fybl9zbWFsbCk7CiAgICAgZWxzZQogICAgICAgZXJyID0gZnMtPmZzX2VtYmVkIChk
ZXN0X2RldiwgJm5zZWMsIG1heHNlYywKIAkJCSAgR1JVQl9FTUJFRF9QQ0JJT1MsICZzZWN0b3Jz
KTsKLS0gCjIuMjAuMQoK
--00000000000038632705a6c9289f--

