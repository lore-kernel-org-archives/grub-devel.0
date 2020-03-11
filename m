Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jC4px-0004EH-0b
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2020 13:08:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54284)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <didier@slint.fr>) id 1jC4ps-0004At-S7
 for grub-devel@gnu.org; Wed, 11 Mar 2020 13:08:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <didier@slint.fr>) id 1jC4pq-0006Y8-Vx
 for grub-devel@gnu.org; Wed, 11 Mar 2020 13:08:00 -0400
Received: from darkstar.slint.fr ([172.105.89.79]:44272)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <didier@slint.fr>) id 1jC4pq-0006OZ-Lk
 for grub-devel@gnu.org; Wed, 11 Mar 2020 13:07:58 -0400
Received: from darkstar.slint.fr
 (men75-h08-176-172-247-100.dsl.sta.abo.bbox.fr [176.172.247.100])
 by darkstar.slint.fr (Postfix) with ESMTPSA id 88735BE791
 for <grub-devel@gnu.org>; Wed, 11 Mar 2020 17:07:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=slint.fr; s=default;
 t=1583942863; bh=dkVZEUW4dGTw1iemB3pB7UvlZ2oVxZ4wjN5RNxNR/tg=;
 h=Subject:To:References:From:Date:In-Reply-To:From;
 b=uRGHdwJSxHy4/0tx7mjk/sWc/5RukuXUok+rQo0+FfwPnzvw+Zup+JBzNxGEIL/1B
 pxG2AUd0nSjUAXdByw9FPzUcz1DKArL4IVmYqjVw4xROjD5BhFCI0Kplq1vShxfTXq
 JNYnt1oZQgqxVNW9esG/XD5Zow3m0micrD6B0367SsvGRIUPLu12NIxjHQiTEZA54H
 lcNMzCEaqdb03TTmvZ9x/imwyhCtTGKUz6ie6yWpEGA4svaeaXAo7XifsDZeOg6eFc
 IFpJjPtTV/bqIvUQJMyh5K+9oxHRhL167w6P444fieXYGzmA4etIBnsSDzrSnHse6d
 Evmt8yv6gi+tw==
Subject: Re: [PATCH] Warn if MBR gap is small and user uses advanced modules
To: grub-devel@gnu.org
References: <CAEaD8JNeCdWj=roOc-i-MiVunq3WbjJF2c4tSexnqUZLzS4w-A@mail.gmail.com>
 <20200311124314.mvk3luylog4r2af6@tomti.i.net-space.pl>
From: Didier Spaier <didier@slint.fr>
Autocrypt: addr=didier@slint.fr; prefer-encrypt=mutual; keydata=
 xsBNBFY6fG8BCADH4Hf/OaE2MwXRFMrU/9oDd+YPqR/wkhmIv0veDio84fsWA5qMz1De7TEv
 dNuxIVYTznuVOd/9lpdfxQ1KV9rgD7yoBPLmjbQA1vVjB+1QylIQUV0B9AYFUsxZP32Ic2pg
 TS3US/WiZyx+/jS50ri4kvT9iDtIEu7WBWFr8YMOoq3oLkHI8Y7gBG0WsK9XYN09glhtI+bA
 jLPr/ezwEg5M3FDb4U7XFq7GcA6EEzanKMAOHdZl3lta7dv5gpgdj+38j5jPfV1cJW+J1fha
 63X72xxXGs7V6J7NGpnW7SAKfTAMXsPXZwwGIuqMQs1Z89I+2ZPJPOoV8zMncTsWzHStABEB
 AAHNH0RpZGllciBTcGFpZXIgPGRpZGllckBzbGludC5mcj7CwH8EEwEKACkCGwMHCwkIBwMC
 AQYVCAIJCgsEFgIDAQIeAQIXgAUCXcBjnwUJGlHqEgAKCRDVAgLvYMA+6v/ICAC8Oa2zXOne
 zyuFrPtNsciJWYwWamW+g5TNaY9NPnyMRNKDi7IcP6PoDwHRI8YBgo+Z9w0qFKQ/WVSI/O6s
 gm7LnOX7OEHjnub4sjrr5PHcsPRjm6iJFIgGgD+waz0K5fxcc65ti3lgHLH1tkhORyiT5EFp
 0VllWDQfPHw5avm9oopJv1FuPfZhSlFT6QhjD2ARmOrxfFBjELQZjDidckOYf/8Stoh+aK5F
 5q69DpF+bSZzOtCht+S6LT+Im5zqMgq1Dfqb3FpnVO3MyhSLeGI2nB+OFNTBGByRFKHYRsHc
 VaQBjtfsr4HnC0UR2P/bDIk/oxLnIN9nHJuL6btcf9M6zsBNBFY6fG8BCACqDQKHSw0ElDkw
 PPpNguL0ujOyygO30xlLyfW9pWOEycHSLhLzvDTlFkvr5IxvyCDBIFBdzpkeQqh1+ZxrFliw
 Wyj+9/roJlIjxeAyNs2xQZ7tQM6K5xtbUs8O5YtkCCO3OegAiLgmzzgxes79Qy+V3ciKbl+v
 rsNu7T9ro3zZhyinci1eOCcKEtXFPQW5P4woB+6+JheN9pIiDkjojmdC+xkvDadP7kJYKp19
 Itys/CbNvxEoOLsgeJhsZSmNU2QNhXkLfr7+AC99fb/c5ZDTNPRBqgLJCp+gTxn1QVJrAbq2
 OP3refmSRxdA3yUDMjxEeHwDNZJL9aEtTDlTzPk5ABEBAAHCwGUEGAEKAA8CGwwFAl1EQo4F
 CQjq+XYACgkQ1QIC72DAPurGhAf+LKNM5AajZNNnccq3bWawqsY1P5ZtFvZLPxMbx2xsnYaM
 8UPe/tGfuxp+q1ouCRKgvtefjd2eBLGXaysCA5r3Jv+hgdjPKEJut3rARhTJMaDwjKOcOTHG
 AhFtpsjBkVXuCBxEpNBEypyis3w4kQUCxP7nro4yzdXY7s6EbadNd8nG4B8qFt4JxnqJnZWl
 97mBQFJjFXlkAM+0eAkpF+rYzL6QKCKydO2Xcz7UTSMe/blXtZUjHxyr8Nh1G+ywEbkmQP+l
 QhcxJYJbK+q4zNM0U64zzLRwIvVknpdEzJKiFXsydnm9VFE9tzC6a+h40du2OdhkoNDVuFSq
 aG2M5OmN/Q==
Message-ID: <e0648e8c-2593-aa26-9f95-71f43a2c930a@slint.fr>
Date: Wed, 11 Mar 2020 18:07:56 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.5.0
MIME-Version: 1.0
In-Reply-To: <20200311124314.mvk3luylog4r2af6@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: fr
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 172.105.89.79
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
X-List-Received-Date: Wed, 11 Mar 2020 17:08:03 -0000



Le 11/03/2020 =C3=A0 13:43, Daniel Kiper a =C3=A9crit=C2=A0:
> Adding Michael, Mihai, Javier and Peter...
>=20
> Below you can find what more or less Vladimir and I agreed WRT small MB=
R
> gap. In general Vladimir convinced me to phase out small MBR gaps
> support gradually. This is first step in this journey. We think that we
> have to build some warnings into the code and extend documentation.
> Please chime in what you think about that...
>=20
> On Tue, Mar 10, 2020 at 01:23:10PM +0100, Vladimir 'phcoder' Serbinenko=
 wrote:
>> Daniel, do you want to adjust the whitelist?
>>
>> We don't want to support small MBR gap in pair with anything but
>> the simplest config of biosdisk+part_msdos+simple filesystem. In this
>> path "simple filesystems" are all current filesystems except zfs and
>> btrfs
>=20
> Missing SOB...
>=20
>> ---
>>  grub-core/partmap/gpt.c     |  9 ++++++++-
>>  grub-core/partmap/msdos.c   |  7 ++++++-
>>  include/grub/partition.h    |  3 ++-
>>  include/grub/util/install.h |  7 +++++--
>>  util/grub-install-common.c  | 24 ++++++++++++++++++++++++
>>  util/grub-install.c         | 10 +++++++---
>>  util/grub-setup.c           |  2 +-
>>  util/setup.c                |  5 +++--
>>  8 files changed, 56 insertions(+), 11 deletions(-)
>>
>> diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
>> index 103f6796f..25a5a1934 100644
>> --- a/grub-core/partmap/gpt.c
>> +++ b/grub-core/partmap/gpt.c
>> @@ -25,6 +25,9 @@
>>  #include <grub/msdos_partition.h>
>>  #include <grub/gpt_partition.h>
>>  #include <grub/i18n.h>
>> +#ifdef GRUB_UTIL
>> +#include <grub/emu/misc.h>
>> +#endif
>>
>>  GRUB_MOD_LICENSE ("GPLv3+");
>>
>> @@ -169,7 +172,8 @@ static grub_err_t
>>  gpt_partition_map_embed (struct grub_disk *disk, unsigned int *nsecto=
rs,
>>   unsigned int max_nsectors,
>>   grub_embed_type_t embed_type,
>> - grub_disk_addr_t **sectors)
>> + grub_disk_addr_t **sectors,
>> + int warn_short)
>>  {
>>    struct gpt_partition_map_embed_ctx ctx =3D {
>>      .start =3D 0,
>> @@ -191,6 +195,9 @@ gpt_partition_map_embed (struct grub_disk *disk,
>> unsigned int *nsectors,
>>          N_("this GPT partition label contains no BIOS Boot Partition;=
"
>>     " embedding won't be possible"));
>>
>> +  if (ctx.len < 450) {
>=20
> Could you define constant somewhere?
>=20
> Is it in sectors? Why 450? Should not it be 2048 if 1 MiB below?

Whichs lead to a question: would the slot between 24K (or maybe
32K or 64K if it is wise to round it?) and 1M still a good fit for
a Bios boot partition in case of a gpt? if not in which cases?

> ...and missing "&& warn_short" check...
>=20
>> +    grub_util_warn("Your BIOS Boot Partition is under 1 MiB, please
>> increase its size.");
>> +  }
>>    if (ctx.len < *nsectors)
>=20
> Could not we use this check somehow instead of adding new one?
>=20
>>      return grub_error (GRUB_ERR_OUT_OF_RANGE,
>>          N_("your BIOS Boot Partition is too small;"
>> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
>> index 7b8e45076..402bce050 100644
>> --- a/grub-core/partmap/msdos.c
>> +++ b/grub-core/partmap/msdos.c
>> @@ -236,7 +236,8 @@ static grub_err_t
>>  pc_partition_map_embed (struct grub_disk *disk, unsigned int *nsector=
s,
>>   unsigned int max_nsectors,
>>   grub_embed_type_t embed_type,
>> - grub_disk_addr_t **sectors)
>> + grub_disk_addr_t **sectors,
>> + int warn_short)
>>  {
>>    grub_disk_addr_t end =3D ~0ULL;
>>    struct grub_msdos_partition_mbr mbr;
>> @@ -390,6 +391,10 @@ pc_partition_map_embed (struct grub_disk *disk,
>> unsigned int *nsectors,
>>        return GRUB_ERR_NONE;
>>      }
>>
>> +  if (end < 450 && warn_short) {
>> +    grub_util_warn("You have a short MBR gap and use advanced config.
>> Please increase post-MBR gap");
>=20
> Ditto?
>=20
>> +  }
>> +
>>    if (end <=3D 1)
>>      return grub_error (GRUB_ERR_FILE_NOT_FOUND,
>>          N_("this msdos-style partition label has no "
>> diff --git a/include/grub/partition.h b/include/grub/partition.h
>> index 7adb7ec6e..5697e28d5 100644
>> --- a/include/grub/partition.h
>> +++ b/include/grub/partition.h
>> @@ -55,7 +55,8 @@ struct grub_partition_map
>>    grub_err_t (*embed) (struct grub_disk *disk, unsigned int *nsectors=
,
>>          unsigned int max_nsectors,
>>          grub_embed_type_t embed_type,
>> -        grub_disk_addr_t **sectors);
>> +        grub_disk_addr_t **sectors,
>> +        int warn_short);
>>  #endif
>>  };
>>  typedef struct grub_partition_map *grub_partition_map_t;
>> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
>> index 2631b1074..982115f57 100644
>> --- a/include/grub/util/install.h
>> +++ b/include/grub/util/install.h
>> @@ -193,13 +193,13 @@ grub_util_bios_setup (const char *dir,
>>         const char *boot_file, const char *core_file,
>>         const char *dest, int force,
>>         int fs_probe, int allow_floppy,
>> -       int add_rs_codes);
>> +       int add_rs_codes, int warn_short_mbr_gap);
>>  void
>>  grub_util_sparc_setup (const char *dir,
>>          const char *boot_file, const char *core_file,
>>          const char *dest, int force,
>>          int fs_probe, int allow_floppy,
>> -        int add_rs_codes);
>> +        int add_rs_codes, int warn_short_mbr_gap);
>>
>>  char *
>>  grub_install_get_image_targets_string (void);
>> @@ -265,4 +265,7 @@ grub_util_get_target_name (const struct
>> grub_install_image_target_desc *t);
>>  extern char *grub_install_copy_buffer;
>>  #define GRUB_INSTALL_COPY_BUFFER_SIZE 1048576
>>
>> +int
>=20
> extern int
>=20
>> +grub_install_is_short_mgrgap_supported(void);
>> +
>>  #endif
>> diff --git a/util/grub-install-common.c b/util/grub-install-common.c
>> index ca0ac612a..e4cff2871 100644
>> --- a/util/grub-install-common.c
>> +++ b/util/grub-install-common.c
>> @@ -234,6 +234,30 @@ char *grub_install_source_directory =3D NULL;
>>  char *grub_install_locale_directory =3D NULL;
>>  char *grub_install_themes_directory =3D NULL;
>>
>> +int
>> +grub_install_is_short_mgrgap_supported()
>> +{
>> +  int i, j;
>> +  static const char *whitelist[] =3D
>> +    {
>> +     "part_msdos", "biosdisk", "affs", "afs", "bfs", "archelp",
>> +     "cpio", "cpio_be", "newc", "odc", "ext2", "fat", "exfat",
>> +     "f2fs", "fshelp", "hfs", "hfsplus", "hfspluscomp",
>> +     "iso9660", "jfs", "minix", "minix2", "minix3", "minix_be",
>> +     "minix2_be", "minix2_be", "nilfs2", "ntfs", "ntfscomp",
>> +     "reiserfs", "romfs", "sfs", "squash4", "tar", "udf",
>> +     "ufs1", "ufs1_be", "ufs2", "xfs"
>> +    };
>=20
> The list LGTM...
>=20
>> +  for (i =3D 0; i < modules.n_entries; i++) {
>> +    for (j =3D 0; j < ARRAY_SIZE (whitelist); j++)
>> +      if (strcmp(modules.entries[i], whitelist[j]) =3D=3D 0)
>> + break;
>> +    if (j =3D=3D ARRAY_SIZE (whitelist))
>> +      return 0;
>> +  }
>> +  return 1;
>> +}
>> +
>>  void
>>  grub_install_push_module (const char *val)
>>  {
>> diff --git a/util/grub-install.c b/util/grub-install.c
>> index 8970b73aa..ba27657d9 100644
>> --- a/util/grub-install.c
>> +++ b/util/grub-install.c
>> @@ -1718,10 +1718,14 @@ main (int argc, char *argv[])
>>   install_device);
>>
>>   /*  Now perform the installation.  */
>> - if (install_bootsector)
>> + if (install_bootsector) {
>> +   int warn_short_mbr_gap =3D grub_install_is_short_mgrgap_supported(=
);
>> +
>>     grub_util_bios_setup (platdir, "boot.img", "core.img",
>>   install_drive, force,
>> - fs_probe, allow_floppy, add_rs_codes);
>> + fs_probe, allow_floppy, add_rs_codes,
>> + warn_short_mbr_gap);
>> + }
>>   break;
>>        }
>>      case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:
>> @@ -1748,7 +1752,7 @@ main (int argc, char *argv[])
>>     grub_util_sparc_setup (platdir, "boot.img", "core.img",
>>   install_drive, force,
>>   fs_probe, allow_floppy,
>> - 0 /* unused */ );
>> + 0 /* unused */, 0 /* unused */ );
>>   break;
>>        }
>>
>> diff --git a/util/grub-setup.c b/util/grub-setup.c
>> index 42b98ad3c..1783224dd 100644
>> --- a/util/grub-setup.c
>> +++ b/util/grub-setup.c
>> @@ -315,7 +315,7 @@ main (int argc, char *argv[])
>>      arguments.core_file ? : DEFAULT_CORE_FILE,
>>      dest_dev, arguments.force,
>>      arguments.fs_probe, arguments.allow_floppy,
>> -    arguments.add_rs_codes);
>> +    arguments.add_rs_codes, 0);
>>
>>    /* Free resources.  */
>>    grub_fini_all ();
>> diff --git a/util/setup.c b/util/setup.c
>> index 3be88aae1..da5f2c07f 100644
>> --- a/util/setup.c
>> +++ b/util/setup.c
>> @@ -254,7 +254,8 @@ SETUP (const char *dir,
>>         const char *boot_file, const char *core_file,
>>         const char *dest, int force,
>>         int fs_probe, int allow_floppy,
>> -       int add_rs_codes __attribute__ ((unused))) /* unused on sparc6=
4 */
>> +       int add_rs_codes __attribute__ ((unused)), /* unused on sparc6=
4 */
>> +       int warn_small)
>>  {
>>    char *core_path;
>>    char *boot_img, *core_img, *boot_path;
>> @@ -530,7 +531,7 @@ SETUP (const char *dir,
>>   GRUB_EMBED_PCBIOS, &sectors);
>>      else if (ctx.dest_partmap)
>>        err =3D ctx.dest_partmap->embed (dest_dev->disk, &nsec, maxsec,
>> -      GRUB_EMBED_PCBIOS, &sectors);
>> +      GRUB_EMBED_PCBIOS, &sectors, warn_small);
>>      else
>>        err =3D fs->fs_embed (dest_dev, &nsec, maxsec,
>>     GRUB_EMBED_PCBIOS, &sectors);
>=20
> ...plus some missing spaces in function names and other places...
>=20
> Additionally, please extend relevant doc section with explanation why w=
e
> are doing that. And maybe with an schedule for phase out...
>=20
> Daniel
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20

