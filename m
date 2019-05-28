Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVgPy-0001M3-Fd
	for mharc-grub-devel@gnu.org; Tue, 28 May 2019 14:01:46 -0400
Received: from eggs.gnu.org ([209.51.188.92]:48447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1hVgPu-0001JM-Jy
	for grub-devel@gnu.org; Tue, 28 May 2019 14:01:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1hVgPb-0004sl-O8
	for grub-devel@gnu.org; Tue, 28 May 2019 14:01:30 -0400
Received: from mail-pf1-x444.google.com ([2607:f8b0:4864:20::444]:45909)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1hVgPW-0004gn-JA
	for grub-devel@gnu.org; Tue, 28 May 2019 14:01:19 -0400
Received: by mail-pf1-x444.google.com with SMTP id s11so11943986pfm.12
	for <grub-devel@gnu.org>; Tue, 28 May 2019 11:01:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:openpgp:autocrypt:message-id:date
	:user-agent:mime-version:in-reply-to;
	bh=7/DRmewkudAyBchA9ulKnDYk/jJxFza6djqnPmgg1fE=;
	b=n+G8okancik7Wrs9szqYbgVWxdO9ysUOHmHWdKtr/avVAf1iIDz+OpXEbn+cS2Clr5
	sBK76Qw/nNRaQKcmKaUX0yu4B8MEAwq2D37ennsgkDg0ywFZUUvitWqouLVSQwZzjxby
	/JVAzJzBAyRb1mmIw2n5esZ58NuKn3VwteQFS01O9nK3k6/NTyi5yo/732INzOMARGIV
	k37xWv5mnBr0VxgA07DySVpeoUU3a86zfI0yvlJ89MjqWnLE4aa23J8OZt74q0Qla0hX
	GN7rRPH8krIdO3/CPHt+lEaFlXFFu//QSKRxmnmdwjly9RrhaPhjylC941sd3sQKsMYW
	cCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:openpgp:autocrypt
	:message-id:date:user-agent:mime-version:in-reply-to;
	bh=7/DRmewkudAyBchA9ulKnDYk/jJxFza6djqnPmgg1fE=;
	b=nQzn04sJkILJh3+1e28E9QOQvUWMpHewugdp7FeKI0OK+2FvmkKficQZIkvXSyemRW
	Nu0vAPbosFfm9Yovt0cWYVvtUnclwIa4XnP0X21Ip8+B9fl0nuBO0BnhMo8M6f/k7k1R
	RfpUaFLvfxmP9kfHUeE7dYlGk+m0z19vnZOaBUnTh4HMLzIbb7q1HiFgjspzlva3h1+Y
	05O+1vvxJtyP95A24PpPSMG2xPz8/rhlAx+x2qH0S5s8aZLK/sJF4Lg7wJfbaeyVzI0M
	IDaWZFFJ+Xf9yFDtn3uiW7j8B+cFq7kE580BQ+2AnlBPIE6wErXfWhlzoxmkQfdt5Y4b
	B4JQ==
X-Gm-Message-State: APjAAAVy9/n3xh150Gu4+XJm3v1QR98bvxEbV3JxI0tEocybMpz95EBc
	wdt2C70xO9kKNflAxy+u+NvzhTI/
X-Google-Smtp-Source: APXvYqyU2xbFAIubqB9+5j8l0V+ee/4c0m1NU5oXTeLhHAoDgc6/ExtK1zgeKYbPUj4NBNdaWKCMDg==
X-Received: by 2002:aa7:8acb:: with SMTP id
	b11mr143842296pfd.115.1559066472818; 
	Tue, 28 May 2019 11:01:12 -0700 (PDT)
Received: from ?IPv6:2602:ae:1550:1900:1754:201e:4f93:49bb?
	([2602:ae:1550:1900:1754:201e:4f93:49bb])
	by smtp.googlemail.com with ESMTPSA id
	d10sm9582229pgh.43.2019.05.28.11.01.10 for <grub-devel@gnu.org>
	(version=TLS1_3 cipher=AEAD-AES128-GCM-SHA256 bits=128/128);
	Tue, 28 May 2019 11:01:11 -0700 (PDT)
Subject: Re: [PATCH] grub2: add support to search for partuuid
To: grub-devel@gnu.org
References: <20190527080739.13208-1-m.grzeschik@pengutronix.de>
From: Nick Vinson <nvinson234@gmail.com>
Openpgp: preference=signencrypt
Autocrypt: addr=nvinson234@gmail.com; prefer-encrypt=mutual; keydata=
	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
Message-ID: <644de3f7-3bc9-100d-b15d-1f6aa08c82c1@gmail.com>
Date: Tue, 28 May 2019 11:01:03 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <20190527080739.13208-1-m.grzeschik@pengutronix.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature";
	boundary="CaeA4ZAwO36Wsao8FcIs8BsNeMtdjUHWT"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::444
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
X-List-Received-Date: Tue, 28 May 2019 18:01:45 -0000

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--CaeA4ZAwO36Wsao8FcIs8BsNeMtdjUHWT
Content-Type: multipart/mixed; boundary="a6HrVeikRgqKsKwfYrteKvMf3Iwl4hkfa";
 protected-headers="v1"
From: Nick Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Message-ID: <644de3f7-3bc9-100d-b15d-1f6aa08c82c1@gmail.com>
Subject: Re: [PATCH] grub2: add support to search for partuuid
References: <20190527080739.13208-1-m.grzeschik@pengutronix.de>
In-Reply-To: <20190527080739.13208-1-m.grzeschik@pengutronix.de>

--a6HrVeikRgqKsKwfYrteKvMf3Iwl4hkfa
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable



On 5/27/19 1:07 AM, Michael Grzeschik wrote:
> With this feature the grub-shell is able to search for partuuid strings=
=2E
> This reduces the complexity to find the correct boot partition on
> systems with unspecified device connectivity.
>=20
> Signed-off-by: Michael Grzeschik <m.grzeschik@pengutronix.de>
> ---
>  grub-core/Makefile.core.def          |  5 +++++
>  grub-core/commands/search.c          | 25 ++++++++++++++++++++++++-
>  grub-core/commands/search_partuuid.c |  5 +++++
>  grub-core/commands/search_wrap.c     |  8 +++++++-
>  grub-core/partmap/msdos.c            |  9 +++++++++
>  include/grub/disk.h                  |  2 ++
>  6 files changed, 52 insertions(+), 2 deletions(-)
>  create mode 100644 grub-core/commands/search_partuuid.c
>=20
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 474a63e68..208feb934 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1070,6 +1070,11 @@ module =3D {
>    common =3D commands/search_file.c;
>  };
> =20
> +module =3D {
> +  name =3D search_partuuid;
> +  common =3D commands/search_partuuid.c;
> +};
> +
>  module =3D {
>    name =3D search_fs_uuid;
>    common =3D commands/search_uuid.c;
> diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
> index ed090b3af..3ac93943b 100644
> --- a/grub-core/commands/search.c
> +++ b/grub-core/commands/search.c
> @@ -72,7 +72,26 @@ iterate_device (const char *name, void *data)
>  #define compare_fn grub_strcmp
>  #endif
> =20
> -#ifdef DO_SEARCH_FILE
> +#ifdef (DO_SEARCH_PARTUUID)

Typo here.  DO_SEARCH_PARTUUID should not be wrapped with parentheses.

> +    {
> +      grub_disk_t disk;
> +      char *part_uuid;
> +      char *uuid;
> +
> +      disk =3D grub_disk_open (name);
> +      if (disk && disk->partition)
> +	{
> +          part_uuid =3D grub_xasprintf ("%08x-%02x", disk->nt_disk_sig=
,
> +                                      disk->partition->index + 1);
> +          if (compare_fn (part_uuid, ctx->key) =3D=3D 0)
> +		    found =3D 1;
> +          if (part_uuid)
> +            grub_free (part_uuid);
> +        }
> +      if (disk)
> +        grub_disk_close (disk);
> +    }

Did you intend to omit GPT support for this command?  Asking because it
would be a bit weird in my opinion to add support for PARTUUIDs but omit
the most commonly used partition scheme that actually supports them.

Thanks,
Nicholas Vinson

> +#elif defined (DO_SEARCH_FILE)
>      {
>        char *buf;
>        grub_file_t file;
> @@ -313,6 +332,8 @@ static grub_command_t cmd;
> =20
>  #ifdef DO_SEARCH_FILE
>  GRUB_MOD_INIT(search_fs_file)
> +#elif defined (DO_SEARCH_PARTUUID)
> +GRUB_MOD_INIT(search_partuuid)
>  #elif defined (DO_SEARCH_FS_UUID)
>  GRUB_MOD_INIT(search_fs_uuid)
>  #else
> @@ -327,6 +348,8 @@ GRUB_MOD_INIT(search_label)
> =20
>  #ifdef DO_SEARCH_FILE
>  GRUB_MOD_FINI(search_fs_file)
> +#elif defined (DO_SEARCH_PARTUUID)
> +GRUB_MOD_FINI(search_partuuid)
>  #elif defined (DO_SEARCH_FS_UUID)
>  GRUB_MOD_FINI(search_fs_uuid)
>  #else
> diff --git a/grub-core/commands/search_partuuid.c b/grub-core/commands/=
search_partuuid.c
> new file mode 100644
> index 000000000..e4aa20b5f
> --- /dev/null
> +++ b/grub-core/commands/search_partuuid.c
> @@ -0,0 +1,5 @@
> +#define DO_SEARCH_PARTUUID 1
> +#define FUNC_NAME grub_search_partuuid
> +#define COMMAND_NAME "search.partuuid"
> +#define HELP_MESSAGE N_("Search devices by PARTUUID. If VARIABLE is sp=
ecified, the first device found is set to a variable.")
> +#include "search.c"
> diff --git a/grub-core/commands/search_wrap.c b/grub-core/commands/sear=
ch_wrap.c
> index d7fd26b94..ba36dbac2 100644
> --- a/grub-core/commands/search_wrap.c
> +++ b/grub-core/commands/search_wrap.c
> @@ -36,6 +36,8 @@ static const struct grub_arg_option options[] =3D
>       0, 0},
>      {"fs-uuid",		'u', 0, N_("Search devices by a filesystem UUID."),
>       0, 0},
> +    {"partuuid",	'p', 0, N_("Search devices by a PARTUUID."),
> +     0, 0},
>      {"set",		's', GRUB_ARG_OPTION_OPTIONAL,
>       N_("Set a variable to the first device found."), N_("VARNAME"),
>       ARG_TYPE_STRING},
> @@ -71,6 +73,7 @@ enum options
>      SEARCH_FILE,
>      SEARCH_LABEL,
>      SEARCH_FS_UUID,
> +    SEARCH_PARTUUID,
>      SEARCH_SET,
>      SEARCH_NO_FLOPPY,
>      SEARCH_HINT,
> @@ -186,6 +189,9 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int ar=
gc, char **args)
>    else if (state[SEARCH_FS_UUID].set)
>      grub_search_fs_uuid (id, var, state[SEARCH_NO_FLOPPY].set,
>  			 hints, nhints);
> +  else if (state[SEARCH_PARTUUID].set)
> +    grub_search_partuuid (id, var, state[SEARCH_NO_FLOPPY].set,
> +			 hints, nhints);
>    else if (state[SEARCH_FILE].set)
>      grub_search_fs_file (id, var, state[SEARCH_NO_FLOPPY].set,=20
>  			 hints, nhints);
> @@ -207,7 +213,7 @@ GRUB_MOD_INIT(search)
>  			  N_("[-f|-l|-u|-s|-n] [--hint HINT [--hint HINT] ...]"
>  			     " NAME"),
>  			  N_("Search devices by file, filesystem label"
> -			     " or filesystem UUID."
> +			     " PARTUUID or filesystem UUID."
>  			     " If --set is specified, the first device found is"
>  			     " set to a variable. If no variable name is"
>  			     " specified, `root' is used."),
> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> index 7b8e45076..8a4af5931 100644
> --- a/grub-core/partmap/msdos.c
> +++ b/grub-core/partmap/msdos.c
> @@ -19,6 +19,7 @@
> =20
>  #include <grub/partition.h>
>  #include <grub/msdos_partition.h>
> +#include <grub/i386/pc/boot.h>
>  #include <grub/disk.h>
>  #include <grub/mm.h>
>  #include <grub/misc.h>
> @@ -134,6 +135,14 @@ grub_partition_msdos_iterate (grub_disk_t disk,
>       first loop.  */
>    lastaddr =3D !p.offset;
> =20
> +  if (!disk->nt_disk_sig) {
> +    grub_uint32_t nt_disk_sig;
> +
> +    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
> +                     sizeof(nt_disk_sig), &nt_disk_sig) =3D=3D 0)
> +      disk->nt_disk_sig =3D grub_le_to_cpu32(nt_disk_sig);
> +  }
> +
>    while (1)
>      {
>        int i;
> diff --git a/include/grub/disk.h b/include/grub/disk.h
> index 316659fee..b489f957b 100644
> --- a/include/grub/disk.h
> +++ b/include/grub/disk.h
> @@ -133,6 +133,8 @@ struct grub_disk
>    /* The id used by the disk cache manager.  */
>    unsigned long id;
> =20
> +  grub_uint32_t nt_disk_sig;
> +
>    /* The partition information. This is machine-specific.  */
>    struct grub_partition *partition;
> =20
>=20


--a6HrVeikRgqKsKwfYrteKvMf3Iwl4hkfa--

--CaeA4ZAwO36Wsao8FcIs8BsNeMtdjUHWT
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCAAdFiEE18QFYzlwGKI8bhHQAGpoeGzkaOIFAlztd2YACgkQAGpoeGzk
aOJtORAAoCk3iTkrqsNxHUfKOHeZqe/foyvzNenIMP7VXvTqzlP3zVB6hI4SpgN/
926mGWigSJ0oZi3JkVn4smPlXpwt/FgjHlG0HG9FQB0zSZrkqJawh8B05SJHNlPq
kDDVGYsgMp3Q1b/LoSOriarnhMyaGELNrrJ3Qo7Ey5X9xZ8P5lJdAg6da74i7ECz
xVZ0nRPsMeY7qwQ/0JgBk98Ax6r6y5rOKCgap4cHdnkhIXS6engNd7mUfzlyDSdi
TZxgwRmRnY4Yk6IC/Kk+p8fKNLyNTb0mLSxMKhxWHxU81cK4ox0+t+Gpm4SMn60w
7X2rNyrfCSWQCOzY80HUjgF8FtKq9CSbJijmckSAZDV4R5knwfSDvq0E4jURZNmS
Zv/U4yeej0knOFTVYhUYkbqksVJSXI5QwrkAhdkqLqzjRdHxDOQ50r0ITQ+tNpCR
t4VCXHmm4xPLJUg1tyRlZ04TkOs5Dz9hfvMbhPHPJkKfRyrcoKD4P2/F37X221sC
7WHh8hdvpRaBCjSVhX2CmJwJwD6AGGj18aeX2DN9nZU20+swf6y6TvgBuR+upc9F
iSoHF6gIb3U2g0PfI4EwAsD5EwsbV6y09g77jKmlTIQ2psDINPzjKvIqKixm2uUG
RobKbIhTOk/EQ5vIMpQ5m01DrYUenXwKDx881uB8ZBvhO8MejdY=
=1Wn0
-----END PGP SIGNATURE-----

--CaeA4ZAwO36Wsao8FcIs8BsNeMtdjUHWT--

