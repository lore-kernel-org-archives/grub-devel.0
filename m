Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmRsW-00016k-Le
	for mharc-grub-devel@gnu.org; Wed, 04 May 2022 23:10:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57136)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmRsU-00016L-6m
 for grub-devel@gnu.org; Wed, 04 May 2022 23:10:06 -0400
Received: from mail-vs1-xe35.google.com ([2607:f8b0:4864:20::e35]:37828)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmRsQ-0005mt-C0
 for grub-devel@gnu.org; Wed, 04 May 2022 23:10:05 -0400
Received: by mail-vs1-xe35.google.com with SMTP id t85so3026490vst.4
 for <grub-devel@gnu.org>; Wed, 04 May 2022 20:10:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=XJptIMSXJiYAWmr22GsJuuCMX/YLe6GzgwpGdoUn4hs=;
 b=A3tL5s8FIRz/KffFqQOiZiz/2Funh1BMrTeZMecoXBta3Nk+sKBWgLgtK0x/i6Zz20
 7Z6wA+Ed4jF7NEbsp6DyhbOyAVo21b3Dmqqjwamq4otR83Z1aPLwacTJOETtl9D+rPkQ
 Vbca0RHL6QPURXIarstUzzuLupuwwODdXw4H8vUQTPJkP+jEe2PN/7dyX6vb6ikIdeHl
 tqAiNuaGMgyThIT+ywYdDW7IoGJol40OAE0/hgvnLC0rci+ZA8R8Yy9YPd0trtdv7Exz
 VuU/LgBhnXplByraR3vcU2SZoa3bnF8yh33U+TEpLioaEZ7KnqUuOGlLwYKcTRSWKdIs
 HnUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=XJptIMSXJiYAWmr22GsJuuCMX/YLe6GzgwpGdoUn4hs=;
 b=PuCjDLbJFHyfectaJpS5JTySqUVVtPORao5DY9sJ9cPLBUT0r/AmCIje5poHegODzX
 GupkA2RwegjMhAuLOpTW7F3J4If00otygfkghC6M20yHGTCAjiG1V6xkdbKOymBSgnZx
 k0lIVjoONiurA3TPuVfsPuV/hqK1ss1LBrDwBuWI9iX64BlthybgWnYcrhnSGSrWdPJr
 wALVy9/FXYT40nd+lBU4I+l4eBml/Lzyy8cLxB5bPZbcz8CIJKDigO3ZvJqGeGGcgsqs
 Xfd4+YW9857i3tHf5Dx+ZdYXmw0PDC/mA4aHFm9jCfdRWONmAM59JHYj7EAkWB4w+Unb
 vaYA==
X-Gm-Message-State: AOAM530wvpV1SGuZJxCBfE1PLz601wcVJA1+pkAY388LAIhhtcqLtQev
 IYMmFu0NcHrIaNN97D9+ogX574gystrjzGBT
X-Google-Smtp-Source: ABdhPJzZ3c0tAT+NQmlvxV7rFZbsJ5Q4xrjfs575tLIzN4KzW8H5+AFP6AZC6vqKxWuZ6PgWuJWNYg==
X-Received: by 2002:a05:6102:153:b0:32c:fe5a:3d3a with SMTP id
 a19-20020a056102015300b0032cfe5a3d3amr7739625vsr.55.1651720200774; 
 Wed, 04 May 2022 20:10:00 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 c8-20020ac5c768000000b0034e6f1fd060sm39571vkn.42.2022.05.04.20.09.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 04 May 2022 20:10:00 -0700 (PDT)
Date: Wed, 4 May 2022 22:09:51 -0500
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v2 0/1] plainmount: Support plain encryption mode.
Message-ID: <20220504220951.7951d551@crass-HP-ZBook-15-G2>
In-Reply-To: <htTS73EoL7cySih0hVYfdV-ZcSaUkasq2EykejgpowVef0w4dRDCFTEs3dJvHjnBlBZk4t_Coa_7TyLwPWnTs-wMtS9MJf03Z4B-dHIUTUA=@fomin.one>
References: <htTS73EoL7cySih0hVYfdV-ZcSaUkasq2EykejgpowVef0w4dRDCFTEs3dJvHjnBlBZk4t_Coa_7TyLwPWnTs-wMtS9MJf03Z4B-dHIUTUA=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e35;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe35.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 05 May 2022 03:10:06 -0000

Hi Maxim,

I just want to reiterate Daniel, for v3, please use --threaded when
using format-patch and send-email. It'll help reviewers see all the
emails in the patch series together.

On Sat, 02 Apr 2022 20:02:17 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> ---
>  docs/grub.texi              |  47 ++++
>  grub-core/Makefile.core.def |   5 +
>  grub-core/disk/plainmount.c | 511 ++++++++++++++++++++++++++++++++++++
>  3 files changed, 563 insertions(+)
>  create mode 100644 grub-core/disk/plainmount.c
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index caba8befb..1e4126569 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4071,6 +4071,7 @@ you forget a command, you can run the command @command{help}
>  * parttool::                    Modify partition table entries
>  * password::                    Set a clear-text password
>  * password_pbkdf2::             Set a hashed password
> +* plainmount::                  Open device encrypted in plain mode.
>  * play::                        Play a tune
>  * probe::                       Retrieve device info
>  * rdmsr::                       Read values from model-specific registers
> @@ -4363,6 +4364,9 @@ function is supported, as Argon2 is not yet supported.
> 
>  Also, note that, unlike filesystem UUIDs, UUIDs for encrypted devices must be
>  specified without dash separators.
> +
> +Support for plain encryption mode (plain dm-crypt) is provided via separate
> +plainmount command.
>  @end deffn
> 
>  @node cutmem
> @@ -4929,6 +4933,49 @@ to generate password hashes.  @xref{Security}.
>  @end deffn
> 
> 
> +@node plainmount
> +@subsection plainmount
> +
> +@deffn Command plainmount device [@option{-h} hash] [@option{-c} cipher] [@option{-o} offset] [@option{-b} disk size] [@option{-s} key size] [@option{-S} sector size] [@option{-p} password] [@option{-d} keyfile] [@option{-O} keyfile offset]

This doesn't seem correct according to the desciptions below. This
seems more correct (although still not completely correct):

@deffn Command plainmount device @option{-c} cipher @option{-s} key
size [@option{-h} hash] [@option{-o} offset] [@option{-b} disk size]
[@option{-S} sector size] [@option{-p} password] [@option{-d}
keyfile [@option{-O} keyfile offset]]

> +
> +Setup access to encrypted in plain mode device. Password can be specified in
> +two ways: as a secret passphrase or as a byte array from keyfile or device
> +block with the option @option{-d}. Passphrase can be provided interactively
> +from console or with option @option{-p}. Keyfile/device block can be a regular
> +file or some partition/disk. The length of the key from keyfile/device block

I think instead of "device block" you mean "block device" here. I think
the above should be rewritten as:

  Setup access to encrypted in plain mode device. Password can be
  specified in two ways: as a secret passphrase or as a byte array from
  a keyfile with the option @option{-d}. Passphrase can be provided
  interactively from console or with option @option{-p}. The keyfile
  can be either a path to a regular file or a block device. The length
  of the key from keyfile

> +is limited by @option{-O} (offset of device first block) and @option{-s} (key

s/offset of device first block/byte offset of start of key data/

> +size) options and cannot be larger than cryptomount limit (currently 128 bytes).
> +
> +Cipher @option{-c} and keysize @option{-s} options are mandatory. Hash option

If -c and -s are mandatory, they should not be enclosed in brackets.

> +@option{-h} is mandatory if keyfile/disk block is not specified. The keyfile

s|/disk block||

> +parameter @option{-d} has higher priority than option @option{-p}.
> +
> +Option @option{-S} determines encrypted disk block size and can be 512 (default)

s/block/sector/

> +or 1024, 2048, 4096 bytes. Note: disk sector size in plain mode is set at encryption
> +time, attempt to decrypt already created device with diffferent sector size will
> +result in error.
> +
> +Options @option{-o}, @option{-b} and @option{-O} are interpreted as size in
> +term of bytes where suffixes 'K', 'M' and 'G' (1024^N) are available.

There's no mention of what -o or -b is used for. At least a sentence
should be addded for this. It should be noted that -o is in bytes and
only the nearest sector will be used if not a multiple of sector size.

> +
> +Options @option{-s} must be specified in bits (for example: -s 256 or -s 512).
> +
> +The plainmount command can report internal cryptographic errors. If it happens,
> +check hash, key size and cipher options - they should match each other.
> +Successfully decrypted disks are named as (cryptoX) and have linear numeration
> +with other decrypted devices opened by cryptodisk.
> +
> +Note, all encryption arguments (cipher, hash, key size, disk offset and disk
> +sector size) must match those which were used to setup encrypted device. If
> +any of them does not match actual argument used during initial encryption,

"does not match the actual arguments used during the initial encryption"

> +plainmount will return garbage data and GRUB will report unknown filesystem
> +of opened disk. Note, writing data to such virtual device will result in data

s/of/for the/
s/to such virtual/to such a virtual/

> +loss if underlying partition hosted some filesystem. If encrypted disk hosts

s/if underlying partition hosted some filesystem/if the underlying
partition contained desired data/

s/If encrypted/If the encrypted/

> +some high level abstraction (like LVM2 or MDRAID) it will be created under
> +separate name.

s/separate name/separate device name/

> +@end deffn
> +
> +
>  @node play
>  @subsection play
> 
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 8022e1c0a..ce8478055 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1184,6 +1184,11 @@ module = {
>    common = disk/luks.c;
>  };
> 
> +module = {
> +  name = plainmount;
> +  common = disk/plainmount.c;
> +};
> +
>  module = {
>    name = luks2;
>    common = disk/luks2.c;
> diff --git a/grub-core/disk/plainmount.c b/grub-core/disk/plainmount.c
> new file mode 100644
> index 000000000..1e467bcc8
> --- /dev/null
> +++ b/grub-core/disk/plainmount.c
> @@ -0,0 +1,511 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2003,2007,2010,2011,2019  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/cryptodisk.h>
> +#include <grub/dl.h>
> +#include <grub/err.h>
> +#include <grub/extcmd.h>
> +#include <grub/partition.h>
> +#include <grub/file.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +static const struct grub_arg_option options[] =
> +  {
> +    /* TRANSLATORS: It's still restricted to this module only.  */
> +    {"hash", 'h', 0, N_("Password hash"), 0, ARG_TYPE_STRING},
> +    {"cipher", 'c', 0, N_("Password cipher"), 0, ARG_TYPE_STRING},
> +    {"offset", 'o', 0, N_("Device offset"), 0, ARG_TYPE_STRING},
> +    {"disk-size", 'b', 0, N_("Device size"), 0, ARG_TYPE_STRING},

I'm failing to see why this option is needed. What's the reasoning
behind wanting this? Would it be sufficient to create a loopback device
of the required size using the blocklist syntax?

> +    {"key-size", 's', 0, N_("Key size (in bits)"), 0, ARG_TYPE_INT},
> +    {"sector-size", 'S', 0, N_("Device sector size"), 0, ARG_TYPE_INT},
> +    {"password", 'p', 0, N_("Password (key)"), 0, ARG_TYPE_STRING},
> +    {"keyfile", 'd', 0, N_("Keyfile/disk path"), 0, ARG_TYPE_STRING},
> +    {"keyfile-offset", 'O', 0, N_("Keyfile offset."), 0, ARG_TYPE_STRING},
> +    {0, 0, 0, 0, 0, 0}
> +  };
> +
> +struct grub_plainmount_args
> +{
> +  char *key_data, *cipher, *mode, *hash, *keyfile;
> +  grub_size_t offset, size, key_size, sector_size, keyfile_offset;
> +  grub_disk_t disk;
> +};
> +typedef struct grub_plainmount_args *grub_plainmount_args_t;

The reason that I created the cargs code in cryptomount was to not have
to change the backend function interfaces when new features were added.
I don't think this quite applies here, since there are not backends. I
don't really like that this struct is being used instead of decent
function signatures. I'm not adamantly opposed to using this struct,
but I would prefer that it not be used and only pass in needed data to
each function.

> +
> +
> +/* Cryptodisk setkey() function wrapper */
> +static grub_err_t
> +plainmount_setkey (grub_cryptodisk_t dev, grub_uint8_t *data,
> +                   grub_size_t size)
> +{
> +  gcry_err_code_t code = grub_cryptodisk_setkey (dev, data, size);
> +  if (code != GPG_ERR_NO_ERROR)
> +    {
> +      grub_dprintf ("plainmount", "password crypto status is %d\n", code);

For grub_dprintf we don't need trailing "\n", and its undesirable
because it wastes a line of precious screen real-estate.

> +      return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                         N_("cannot set key from password. "
> +                            "Check keysize/hash/cipher options."));
> +    }
> +  return GRUB_ERR_NONE;
> +}
> +
> +
> +/* Parse disk size suffix */
> +static grub_size_t plainmount_parse_suffix (char *arg)
> +{
> +  const char *p = NULL;
> +  grub_errno = GRUB_ERR_NONE;
> +  grub_size_t val = grub_strtoull (arg, &p, 0);
> +  switch (*p)
> +    {
> +      case 'K':
> +      case 'k':
> +        val = val * 1024;
> +        break;
> +      case 'M':
> +      case 'm':
> +        val = val * 1024*1024;
> +        break;
> +      case 'G':
> +      case 'g':
> +        val = val * 1024*1024*1024;
> +        break;
> +      case '\0':
> +        break;
> +      default:
> +        val = (grub_size_t) -1;
> +    }

If there is are non-NULL characters after p[0], they will be silently
ignored. Its not the most terrible thing, and it would allow for 'KB'
and other cases where the user didn't read the documentation closely. On
the otherhand, it doesn't sit well with me that "100GiB" is parsed fine
and will not error nor do what the user expects.

> +  return val;
> +}
> +
> +/* Configure cryptodisk uuid */
> +static void plainmount_set_uuid (grub_cryptodisk_t dev)
> +{
> +  grub_size_t pos = 0;
> +  static const char *uuid = "00000000-0000-0000-0000-000000000000";
> +  grub_snprintf (dev->uuid, sizeof (dev->uuid)-1, "%32lu", dev->id+1);

So this generates a UUID based on the cryptodisk device id. This means
it will be potentially different on different boots where there are
multiple cryptodisk devices and they are opened in differing orders.
That doesn't seem like a great idea. On the otherhand, I'm not coming
up with a better solution right now. Any ideas?

Also what do you think about creating a random 16 byte prefix to use
for the UUID for plain mounts (this you would generate once and put in
the source). It seems more likely (although still unlikely) that a user
might created a LUKS volume and set a UUID in the range used above
(since its not very random).

> +  while (dev->uuid[pos++] == ' ');

I'm failing to see where dev->uuid gets filled with spaces. It seems to
me that it should be NULL filled from when dev was created using
grub_zalloc().

> +  grub_memcpy (dev->uuid, uuid, pos-1);
> +  COMPILE_TIME_ASSERT (sizeof (dev->uuid) >= sizeof (uuid));
> +}
> +
> +
> +/* Configure cryptodevice sector size (-S option) */
> +static grub_err_t
> +plainmount_configure_sectors (grub_cryptodisk_t dev, grub_plainmount_args_t cargs)
> +{
> +  grub_disk_addr_t total_sectors;
> +
> +  /* cryptsetup allows only 512/1024/2048/4096 byte sectors */
> +  if (!(cargs->sector_size == 512 || cargs->sector_size == 1024 ||
> +        cargs->sector_size == 2048 || cargs->sector_size == 4096))
> +        return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                           N_("invalid sector size -S %"PRIuGRUB_SIZE
> +                              ", only 512/1024/2048/4096 are allowed"),
> +                           cargs->sector_size);

This check is true for LUKS2, but is it true here? Shouldn't plainmount
support arbitrary power of 2 sector sizes? It may be the case that
cryptsetup only supports these sector sizes, but do we care? Someone
could have a plain mount not created by cryptsetup. I do think we
should check for power of 2.

> +  switch (cargs->sector_size)
> +    {
> +      case 1024:
> +        dev->log_sector_size = 10;
> +        break;
> +      case 2048:
> +        dev->log_sector_size = 11;
> +        break;
> +      case 4096:
> +        dev->log_sector_size = 12;
> +        break;
> +      default:
> +        dev->log_sector_size = 9;
> +    }

Instead of this switch, do:
  dev->log_sector_size = grub_log2ull(cargs->sector_size);

> +
> +  /* Convert size to sectors */
> +  if (cargs->size)
> +    total_sectors = cargs->size / 512;

s/512/GRUB_DISK_SECTOR_SIZE/

> +  else
> +    {
> +      total_sectors = grub_disk_native_sectors (cargs->disk);
> +      if (total_sectors == GRUB_DISK_SIZE_UNKNOWN)
> +        return grub_error (GRUB_ERR_BAD_DEVICE,
> +                           N_("cannot determine disk %s size"),
> +                           cargs->disk->name);
> +    }
> +  total_sectors = grub_convert_sector (total_sectors, GRUB_DISK_SECTOR_BITS,
> +                                       dev->log_sector_size);
> +  if (total_sectors == 0)
> +    return grub_error (GRUB_ERR_BAD_DEVICE,
> +                       N_("cannot determine disk size"));
> +  dev->offset_sectors = grub_divmod64 (cargs->offset, cargs->sector_size, NULL);
> +  if (total_sectors <= dev->offset_sectors)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                       N_("specified disk offset is larger than disk size"));
> +  dev->total_sectors = total_sectors - dev->offset_sectors;
> +  grub_dprintf ("plainmount", "log_sector_size=%d, total_sectors=%"PRIuGRUB_SIZE
> +                ", offset_sectors=%"PRIuGRUB_SIZE"\n", dev->log_sector_size,

s/\n//

> +                dev->total_sectors, dev->offset_sectors);
> +  return GRUB_ERR_NONE;
> +}
> +
> +
> +/* Hashes a password into a key and stores it with cipher. */
> +static grub_err_t
> +plainmount_configure_password (grub_cryptodisk_t dev, grub_plainmount_args_t cargs)
> +{
> +  const gcry_md_spec_t *hash = NULL;
> +  grub_uint8_t derived_hash[GRUB_CRYPTODISK_MAX_KEYLEN * 2], *dh = derived_hash;
> +  char *p;
> +  unsigned int round, i;
> +  unsigned int len, size;
> +
> +  /* Check hash */
> +  hash = grub_crypto_lookup_md_by_name (cargs->hash);

Perhaps it should be checked here first if cargs->hash == "plain" and
if so, not to hash the password. This is what cryptosetup does
apparently[1]. And document this.

[1]
https://man7.org/linux/man-pages/man8/cryptsetup.8.html#NOTES_ON_PASSPHRASE_PROCESSING_FOR_PLAIN_MODE

> +  if (!hash)
> +    return grub_error (GRUB_ERR_FILE_NOT_FOUND,
> +                       N_("couldn't load %s hash (perhaps a typo?)"),
> +                       cargs->hash);
> +
> +  if (hash->mdlen > GRUB_CRYPTODISK_MAX_KEYLEN)
> +        return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                           N_("hash length %"PRIuGRUB_SIZE
> +                              " exceeds maximum %d bits"),
> +                           hash->mdlen, GRUB_CRYPTODISK_MAX_KEYLEN * 8);

s/8/BITS_PER_BYTE/

Its odd here that the first number is hash length in bytes and the next
number, max hash size, is in bits. The first number should be in bits
and have "bits" after it.


> +  dev->hash = hash;
> +
> +  /* Hack to support the "none" hash */
> +  if (dev->hash)
> +    len = dev->hash->mdlen;
> +  else
> +    len = cargs->key_size;
> +
> +  /* Option -p was not set */
> +  if (cargs->key_data[0] == '\0')
> +  {
> +    grub_disk_t source = cargs->disk;
> +    char *part = grub_partition_get_name (source->partition);
> +    grub_printf_ (N_("Enter passphrase for %s%s%s: "), source->name,
> +                  source->partition != NULL ? "," : "",
> +                  part != NULL ? part : N_("UNKNOWN"));
> +    grub_free (part);
> +
> +    if (!grub_password_get (cargs->key_data, GRUB_CRYPTODISK_MAX_PASSPHRASE-1))
> +        grub_error (GRUB_ERR_BAD_ARGUMENT, N_("password not supplied"));
> +  }
> +
> +  p = grub_malloc (cargs->key_size + 2 + cargs->key_size / len);
> +  if (!p)
> +    return GRUB_ERR_OUT_OF_MEMORY;
> +
> +  /* Hash password */

This comment should probably be exapand to at least include that this
is adapted from cryptsetup. Looking at the function hash() in
lib/crypt_plain.c[2] as a reference, the below appears to be correct.

[2]
https://gitlab.com/cryptsetup/cryptsetup/-/blob/main/lib/crypt_plain.c

> +  for (round = 0, size = cargs->key_size; size; round++, dh += len, size -= len)
> +    {
> +      for (i = 0; i < round; i++)
> +	p[i] = 'A';
> +
> +      grub_strcpy (p + i, cargs->key_data);
> +
> +      if (len > size)
> +	len = size;
> +
> +      grub_crypto_hash (dev->hash, dh, p, grub_strlen (p));
> +    }
> +  grub_free (p);
> +  return plainmount_setkey (dev, derived_hash, cargs->key_size);
> +}
> +
> +
> +/* Read keyfile as a file */
> +static grub_err_t
> +plainmount_configure_keyfile (grub_cryptodisk_t dev, grub_plainmount_args_t cargs)
> +{
> +  grub_file_t keyfile = grub_file_open (cargs->keyfile, GRUB_FILE_TYPE_NONE);
> +  if (!keyfile)
> +      return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("cannot open keyfile %s"),
> +                       cargs->keyfile);
> +
> +  if (grub_file_seek (keyfile, cargs->keyfile_offset) == (grub_off_t)-1)
> +      return grub_error (GRUB_ERR_FILE_READ_ERROR,
> +                        N_("cannot seek keyfile at offset %"PRIuGRUB_SIZE),
> +                        cargs->keyfile_offset);
> +
> +  if (cargs->key_size > (keyfile->size - cargs->keyfile_offset))
> +      return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                         N_("Specified key size (%"PRIuGRUB_SIZE") is too small"
> +                            " for keyfile size (%"PRIuGRUB_SIZE") and offset (%"
> +                            PRIuGRUB_SIZE")"),
> +                         cargs->key_size, keyfile->size,
> +                         cargs->keyfile_offset);
> +  else
> +    cargs->key_size = keyfile->size - cargs->keyfile_offset;

Why is cargs->key_size clobbered here? Shouldn't cargs->key_size only
get set if its not already set? If I set -s 512 -k (dev)/some/file -O
16, where (dev)/some/file is 4096 bytes, does this mean that
cargs->key_size is getting set to (4096 - 16)?

Its probably prudent to have cargs->key_size be set to
grub_min(cargs->key_size, GRUB_CRYPTODISK_MAX_PASSPHRASE).

> +
> +  if (grub_file_read (keyfile, cargs->key_data, cargs->key_size) !=
> +       (grub_ssize_t) cargs->key_size)

Since cargs->key_data is a buffer of size
GRUB_CRYPTODISK_MAX_PASSPHRASE (128 bytes), but in the above example
cargs->key_size is 4080, I'm overflowing the buffer. Or am I missing
something here?

> +     return grub_error (GRUB_ERR_FILE_READ_ERROR, N_("error reading key file"));
> +
> +  return plainmount_setkey (dev, (grub_uint8_t*)cargs->key_data, cargs->key_size);
> +}
> +
> +
> +/* Read keyfile as a disk segment */
> +static grub_err_t
> +plainmount_configure_keydisk (grub_cryptodisk_t dev, grub_plainmount_args_t cargs)
> +{
> +  grub_err_t err;
> +
> +  char *keydisk_name = grub_file_get_device_name (cargs->keyfile);
> +  grub_disk_t keydisk = grub_disk_open (cargs->keyfile);
> +  if (!keydisk)
> +    {
> +      err = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unable to open disk %s"),
> +                         keydisk_name);
> +      goto cleanup;
> +    }
> +  if (grub_disk_read (keydisk, 0, cargs->keyfile_offset,
> +                      cargs->key_size, cargs->key_data) != GRUB_ERR_NONE)
> +    {
> +      err = grub_error (GRUB_ERR_READ_ERROR, N_("failed to read from disk %s"),
> +                        keydisk_name);
> +      goto cleanup;
> +    }
> +  err = plainmount_setkey (dev, (grub_uint8_t*)cargs->key_data, cargs->key_size);
> +
> +cleanup:
> +  grub_free (keydisk_name);
> +  if (keydisk)
> +    grub_disk_close (keydisk);
> +  return err;
> +}
> +
> +
> +/* Plainmount command entry point */
> +static grub_err_t
> +grub_cmd_plainmount (grub_extcmd_context_t ctxt, int argc, char **args)
> +{
> +  struct grub_arg_list *state = ctxt->state;
> +  struct grub_plainmount_args cargs = {0};
> +  grub_cryptodisk_t dev = NULL;
> +  char *diskname = NULL, *disklast = NULL;
> +  grub_size_t len;
> +  grub_err_t err = GRUB_ERR_BUG;
> +  const char *p = NULL;
> +
> +  if (argc < 1)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("device name required"));
> +
> +  /* Open SOURCE disk */
> +  diskname = args[0];
> +  len = grub_strlen (diskname);
> +  if (len && diskname[0] == '(' && diskname[len - 1] == ')')
> +    {
> +      disklast = &diskname[len - 1];
> +      *disklast = '\0';
> +      diskname++;
> +    }
> +  cargs.disk = grub_disk_open (diskname);
> +  if (!cargs.disk)
> +    {
> +      if (disklast)
> +        *disklast = ')';
> +      err = grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                        N_("cannot open disk %s"), diskname);
> +      goto exit;

This can be a "return grub_error (...)".

> +    }

The opening of the source disk should be done as late as we can, after
all the poential argument parsing failures.

> +
> +  /* Check whether required arguments are specified */
> +  if (!state[1].set || !state[4].set)
> +    {
> +      err = grub_error (GRUB_ERR_BAD_ARGUMENT, "cipher/key size must be set");
> +      goto exit;
> +    }
> +  if (!state[0].set && !state[7].set)
> +    {
> +      err = grub_error (GRUB_ERR_BAD_ARGUMENT, "hash algorithm must be set");
> +      goto exit;
> +    }
> +
> +  /* Allocate all stuff here */
> +  cargs.hash =  state[0].set ? grub_strdup (state[0].arg) : NULL;
> +  cargs.cipher = grub_strdup (state[1].arg);
> +  cargs.keyfile = state[7].set ? grub_strdup (state[7].arg) : NULL;
> +  dev = grub_zalloc (sizeof *dev);
> +  cargs.key_data = grub_zalloc (GRUB_CRYPTODISK_MAX_PASSPHRASE);
> +  if ((!cargs.hash && state[0].set) || !cargs.cipher ||
> +      (!cargs.keyfile && state[7].set) || !dev || !cargs.key_data)
> +    {
> +      err = grub_error (GRUB_ERR_OUT_OF_MEMORY, "out of memory");
> +      goto exit;
> +    }

Let's do this cargs allocation stuff as late as we can also, after
most of the argument parsing.

> +
> +  /* Parse cmdline arguments */
> +  if (state[2].set)
> +    {
> +      cargs.offset = plainmount_parse_suffix (state[2].arg);
> +      if (cargs.offset == (grub_size_t)-1)
> +        {
> +          err = grub_error (GRUB_ERR_BAD_ARGUMENT,
> +	                    N_("unrecognized offset suffix"));
> +          goto exit;
> +        }
> +    }
> +  if (state[3].set)
> +  {
> +    cargs.size = grub_strtoull (state[3].arg, &p, 0);
> +    cargs.size = plainmount_parse_suffix (state[3].arg);
> +    if (cargs.size == (grub_size_t)-1)
> +      {
> +        err = grub_error (GRUB_ERR_BAD_ARGUMENT,
> +	                  N_("unrecognized disk size suffix"));
> +        goto exit;
> +      }
> +  }
> +  grub_errno = GRUB_ERR_NONE;
> +  cargs.key_size = grub_strtoull (state[4].arg, &p, 0) / 8;

s/8/BITS_PER_BYTE/

And define BITS_PER_BYTE at the top of the file. I considered using
GRUB_CHAR_BITS, but I don't think that's semantically correct.

Also calling grub_strtoull() on state[4].arg when state[4].set == 0,
seems like not a good idea.

> +  if (state[4].set && (*p != '\0' || grub_errno != GRUB_ERR_NONE))
> +   {
> +     err = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized key size"));
> +     goto exit;
> +   }
> +  cargs.sector_size = state[5].set ? grub_strtoull (state[5].arg, &p, 0) : 512;

s/512/PLAINMOUNT_DEFAULT_SECTOR_SIZE/

And define PLAINMOUNT_DEFAULT_SECTOR_SIZE at the top of this file.

> +  if (state[5].set && (*p != '\0' || grub_errno != GRUB_ERR_NONE))
> +   {
> +     err = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("unrecognized sector size"));
> +     goto exit;
> +   }
> +  if (state[8].set)
> +  {
> +    cargs.keyfile_offset = plainmount_parse_suffix (state[8].arg);
> +    if (cargs.keyfile_offset == (grub_size_t)-1)
> +      {
> +        err = grub_error (GRUB_ERR_BAD_ARGUMENT,
> +	                  N_("unrecognized keyfile offset suffix"));
> +        goto exit;
> +      }
> +  }
> +
> +  /* Check key size */
> +  if (cargs.key_size > GRUB_CRYPTODISK_MAX_KEYLEN)
> +    {
> +      err = grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                        N_("invalid key size %"PRIuGRUB_SIZE
> +                           " (exceeds maximum %d bits)"),
> +                        cargs.key_size, GRUB_CRYPTODISK_MAX_KEYLEN * 8);

s/8/BITS_PER_BYTE/

Its odd here that the first number is key size in bytes and the next
number, max key size, is in bits. The first number should be in bits
and have "bits" after it.

> +      goto exit;
> +    }
> +
> +   /* Check password size */
> +   if (state[6].set && grub_strlen (state[6].arg) + 1 >

This is a weird place to have a line break. The next line should be on
the line above.

> +       GRUB_CRYPTODISK_MAX_PASSPHRASE)
> +     {
> +       err = grub_error (GRUB_ERR_BAD_ARGUMENT,
> +		         N_("password exceeds maximium size"));
> +       goto exit;
> +     }

Do the cargs allocation code here.

> +   if (state[6].set)
> +    grub_strcpy (cargs.key_data, state[6].arg);
> +
> +  /* Check cipher mode */
> +  cargs.mode = grub_strchr (cargs.cipher,'-');
> +  if (!cargs.mode)
> +    {
> +      err = grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid cipher mode"));

s/mode/mode, must be of format cipher-mode/

> +      goto exit;
> +    }
> +  else
> +    *cargs.mode++ = '\0';
> +
> +  /* Check cipher */
> +  if (grub_cryptodisk_setcipher (dev, cargs.cipher, cargs.mode)!= GRUB_ERR_NONE)

s/!/ !/

> +    {
> +      err = grub_error (GRUB_ERR_BAD_ARGUMENT,
> +		        N_("invalid cipher %s"), cargs.cipher);
> +      goto exit;
> +    }
> +
> +  /* Warn if hash and keyfile are both provided */
> +  if (cargs.keyfile && state[0].arg)
> +    grub_printf_ (N_("warning: hash is ignored if keyfile is specified\n"));
> +
> +  /* Warn if key file offset is provided without key file */
> +  if (!state[7].set && state[8].set)
> +    grub_printf_ (N_("warning: keyfile offset without keyfile is ignored\n"));
> +
> +  /* Warn if -p option is specified with keyfile */
> +  if (state[6].set && state[7].set)
> +    grub_printf_ (N_("warning: password specified with -p option"
> +                     "is ignored if keyfile is provided\n"));
> +
> +  grub_dprintf ("plainmount",
> +              "parameters: cipher=%s, hash=%s, key_size=%"PRIuGRUB_SIZE
> +	      ", keyfile=%s, keyfile offset=%"PRIuGRUB_SIZE"\n",

s/\n//

> +              cargs.cipher, cargs.hash, cargs.key_size,
> +              cargs.keyfile ? cargs.keyfile : NULL,

This tertiary operator does nothing useful. If cargs.keyfile == NULL,
then it returns NULL, otherwise cargs.keyfile. This is the same as not
having the tertiary operator and just passing cargs.keyfile.

> +              cargs.keyfile_offset);
> +
> +  err = plainmount_configure_sectors (dev, &cargs);
> +  if (err != GRUB_ERR_NONE)
> +    goto exit;
> +
> +  /* Configure keyfile/keydisk/password */
> +  if (cargs.keyfile)
> +    if (grub_strchr (cargs.keyfile, '/'))

This isn't a good test to see if cargs.keyfile refers to a file path.
For instance, -k (cryptouuid/...), and LVM devices names also have
slashes in them. A better test would be something like:
  (cargs.keyfile[0] == '/' ||
    (grub_strchr (cargs.keyfile, ')') < grub_strrchr(cargs.keyfile,
'/')))

> +      err = plainmount_configure_keyfile (dev, &cargs);
> +    else
> +      err = plainmount_configure_keydisk (dev, &cargs);
> +  else
> +    err = plainmount_configure_password (dev, &cargs);
> +  if (err != GRUB_ERR_NONE)
> +    goto exit;
> +
> +  err = grub_cryptodisk_insert (dev, diskname, cargs.disk);
> +  if (err != GRUB_ERR_NONE)
> +    {
> +      grub_printf_ (N_("cannot initialize cryptodisk. "
> +                    "Check cipher/key size/hash arguments.\n"));
> +      goto exit;
> +    }
> +
> +  dev->modname = "plainmount";
> +  dev->source_disk = cargs.disk;
> +  plainmount_set_uuid (dev);
> +
> +exit:
> +  grub_free (cargs.hash);
> +  grub_free (cargs.cipher);
> +  grub_free (cargs.keyfile);
> +  grub_free (cargs.key_data);
> +  if (err != GRUB_ERR_NONE && cargs.disk)
> +    grub_disk_close (cargs.disk);
> +  if (err != GRUB_ERR_NONE && dev)
> +    grub_free (dev);
> +  return err;
> +}
> +
> +static grub_extcmd_t cmd;
> +GRUB_MOD_INIT (plainmount)
> +{
> +  cmd = grub_register_extcmd ("plainmount", grub_cmd_plainmount, 0,
> +			      N_("[-h hash] [-c cipher] [-o offset] [-b disk-size]"
> +			      " [-s key-size] [-S sector-size] [-p password] "
> +			      "[[-d keyfile] [-O keyfile offset]] <SOURCE>"),
> +			      N_("Open partition encrypted in plain mode."),
> +			      options);

This should reflect comment above in the documentation patch.

> +}
> +
> +GRUB_MOD_FINI (plainmount)
> +{
> +  grub_unregister_extcmd (cmd);
> +}

This was a fair amount to review, hopefully I didn't miss anything.

Glenn

