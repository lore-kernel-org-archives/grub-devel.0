Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YCrIF-0001pS-JS
	for mharc-grub-devel@gnu.org; Sun, 18 Jan 2015 09:57:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52388)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YCrIB-0001oK-IS
	for grub-devel@gnu.org; Sun, 18 Jan 2015 09:57:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YCrI9-0002rA-4y
	for grub-devel@gnu.org; Sun, 18 Jan 2015 09:57:31 -0500
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:48675)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>)
	id 1YCrI5-0002qS-2G; Sun, 18 Jan 2015 09:57:25 -0500
Received: by mail-lb0-f180.google.com with SMTP id u10so4170400lbd.11;
	Sun, 18 Jan 2015 06:57:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=ki3ko3IgsLsP0IpkYFfpQWJKR6ewi3QAwjpRglrfDOQ=;
	b=cleaYtPhRQm5aLnCNVH+jxgFoloXDoV9yctCQtS1lC1XPQnzxrlbJQTUhrok8tJvMi
	zJUs9P6eeEEFMRE0aTTDtraa9npM8daio18xHmfuEvXhShAAkcC/ZDRz5MzzDTahCPO5
	UXZ82nRKwCRdfgP7CCca9Ol0QPLV78oaCiBDCiJfXl3ULVU9gZAuEc1rn7TMZdOfcjss
	mqwSra3AFx7vdSto5jlF3pHUkfiEn5UjyMZcNhHFfCUycaUZ1uuJ/117fcUegX5S/soQ
	IJiOmrXb1MdF20y8mmgXHCfPoHNpZ36+s0bQ/17xuzEeFw9wowXIc0BZy7Zw2uGIP5rh
	HDwQ==
X-Received: by 10.112.135.99 with SMTP id pr3mr18042139lbb.61.1421593043742;
	Sun, 18 Jan 2015 06:57:23 -0800 (PST)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	p10sm2938791lap.10.2015.01.18.06.57.22
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Jan 2015 06:57:22 -0800 (PST)
Date: Sun, 18 Jan 2015 17:57:19 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Alexandre Oliva <oliva@gnu.org>
Subject: Re: enable cryptomount to read passphrase from file
Message-ID: <20150118175719.5ddabee5@opensuse.site>
In-Reply-To: <orfvb8kbpy.fsf@livre.home>
References: <orfvb8kbpy.fsf@livre.home>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::234
Cc: grub-devel@gnu.org, John Lane <grub@jelmail.com>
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
X-List-Received-Date: Sun, 18 Jan 2015 14:57:34 -0000

=D0=92 Sun, 18 Jan 2015 01:29:45 -0200
Alexandre Oliva <oliva@gnu.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> Here's a compile-tested patch that attempts to add '-p FILE' support to
> cryptomount, so that the passphrase can be read from a usb key or
> somesuch.
>=20

I suggest you cooperate with John for this; he has a set of patches to
support it as well. See also http://grub.johnlane.ie/.

> I was unsure about how much to massage or verify the file, say, dropping
> a trailing newline or truncating the passphrase at the first newline or
> whatever.  I ended up deciding to keep it simple and just use the file
> contents unchanged in any way (though the passphrase users will use it
> as a C string, so any NUL in the file will effectively truncate the
> passphrase).  Thoughts?
>=20

Just pass in passphrase+len. Do not expect anything about content of
passphrase file at all.

>=20
> I've only checked that it builds, but I haven't really tested it yet
> I'm not sure yet how to go about that without risking rendering my
> boxes unbootable :-)  Suggestions are welcome.
>=20

You can always unlock encrypted filesystem manually, right?

> Thanks,
>=20
> Index: docs/grub.texi
> --- grub.orig/docs/grub.texi	2014-10-14 23:30:59.000000000 -0300
> +++ grub/docs/grub.texi	2015-01-18 01:26:49.499924206 -0200
> @@ -4073,9 +4073,12 @@ Alias for @code{hashsum --hash crc32 arg
>  @node cryptomount
>  @subsection cryptomount
> =20
> -@deffn Command cryptomount device|@option{-u} uuid|@option{-a}|@option{-=
b}
> -Setup access to encrypted device. If necessary, passphrase
> -is requested interactively. Option @var{device} configures specific grub=
 device
> +@deffn Command cryptomount [@option{-p} file] device|@option{-u} uuid|@o=
ption{-a}|@option{-b}
> +Setup access to encrypted device.  The passphrase will be asked
> +interactively, unless @option{-p} @var{file} is specified and the
> +passphrase read from the file succeeds.  The file should contain
> +@emph{only} the passphrase, not even a trailing line break.  Option
> +@var{device} configures specific grub device

Hmm ... I'm not sure whether we should fallback to asking user. The whole
point of using keyfile is to avoid user interaction in the first place,
right? May be it makes more sense to simply fail boot in this case?
This allows you to continue with nexct boot option.

>  (@pxref{Naming convention}); option @option{-u} @var{uuid} configures de=
vice
>  with specified @var{uuid}; option @option{-a} configures all detected en=
crypted
>  devices; option @option{-b} configures all geli containers that have boo=
t flag set.

> Index: grub-core/disk/cryptodisk.c
> --- grub.orig/grub-core/disk/cryptodisk.c	2014-10-14 23:30:57.000000000 -=
0300
> +++ grub/grub-core/disk/cryptodisk.c	2015-01-18 01:08:27.506796052 -0200
>   =20
> @@ -916,10 +920,49 @@ static grub_err_t
>  grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int argc, char **args)
>  {
>    struct grub_arg_list *state =3D ctxt->state;
> +  char *key =3D NULL;
> +  char buf[GRUB_CRYPTODISK_MAX_PASSPHRASE];
> =20
>    if (argc < 1 && !state[1].set && !state[2].set)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
> =20
> +  /* Read key from file.  */
> +  if (ctxt->state[3].set)
> +    {
> +      char *fname =3D ctxt->state[3].arg;
> +      grub_file_t file;
> +      file =3D grub_file_open (fname);
> +      if (!file)
> +	grub_printf_ (N_("Failed to open passphrase file\n"));
> +      else if (file)

Comparison is redundant; it was already checked to be !NULL.

> +	{
> +	  grub_ssize_t size;
> +	  size =3D grub_file_read (file, buf, sizeof (buf));
> +	  if (size < 0)
> +	    grub_printf_ (N_("Error reading from passphrase file\n"));
> +	  else if (size =3D=3D 0)
> +	    grub_printf_ (N_("Passphrase file is empty\n"));
> +	  else if ((grub_size_t)size >=3D sizeof (buf))

Can it be larger than sizeof(buf)?

> +	    grub_printf_ (N_("Passphrase file is too big\n"));

With my non-native English I find "too long" sounds better.

> +	  else
> +	    {
> +#if 0
> +	      int count;
> +	      for (count =3D 0; count < size; count++)
> +		if (buf[count] =3D=3D 0
> +		    || buf[count] =3D=3D '\n'
> +		    || buf[count] =3D=3D '\r')
> +		  break;
> +	      if (count !=3D size)
> +		grub_printf_ (N_("Extraneous byte in passphrase file!\n"));
> +#endif

Is it prohibited to have new line or carriage return in passphrase file?

> +	      grub_memset (buf + size, 0, sizeof (buf) - size);
> +	      key =3D buf;
> +	    }
> +	}
> +      grub_file_close (file);
> +    }
> +
>    have_it =3D 0;
>    if (state[0].set)
>      {
> @@ -935,7 +978,7 @@ grub_cmd_cryptomount (grub_extcmd_contex
> =20
>        check_boot =3D state[2].set;
>        search_uuid =3D args[0];
> -      grub_device_iterate (&grub_cryptodisk_scan_device, NULL);
> +      grub_device_iterate (&grub_cryptodisk_scan_device, key);
>        search_uuid =3D NULL;
> =20
>        if (!have_it)
> @@ -946,7 +989,7 @@ grub_cmd_cryptomount (grub_extcmd_contex
>      {
>        search_uuid =3D NULL;
>        check_boot =3D state[2].set;
> -      grub_device_iterate (&grub_cryptodisk_scan_device, NULL);
> +      grub_device_iterate (&grub_cryptodisk_scan_device, key);
>        search_uuid =3D NULL;
>        return GRUB_ERR_NONE;
>      }
> @@ -980,7 +1023,7 @@ grub_cmd_cryptomount (grub_extcmd_contex
>  	  return GRUB_ERR_NONE;
>  	}
> =20
> -      err =3D grub_cryptodisk_scan_device_real (args[0], disk);
> +      err =3D grub_cryptodisk_scan_device_real (args[0], disk, key);
> =20
>        grub_disk_close (disk);
> =20
> @@ -1117,7 +1160,7 @@ GRUB_MOD_INIT (cryptodisk)
>  {
>    grub_disk_dev_register (&grub_cryptodisk_dev);
>    cmd =3D grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
> -			      N_("SOURCE|-u UUID|-a|-b"),
> +			      N_("[-p FILE] SOURCE|-u UUID|-a|-b"),
>  			      N_("Mount a crypto device."), options);
>    grub_procfs_register ("luks_script", &luks_script);
>  }
> Index: include/grub/cryptodisk.h
> --- grub.orig/include/grub/cryptodisk.h	2014-10-14 23:31:00.000000000 -03=
00
> +++ grub/include/grub/cryptodisk.h	2015-01-18 00:14:22.572709178 -0200
> @@ -54,6 +54,10 @@ typedef enum
>  #define GRUB_CRYPTODISK_GF_BYTES (1U << GRUB_CRYPTODISK_GF_LOG_BYTES)
>  #define GRUB_CRYPTODISK_MAX_KEYLEN 128
> =20
> +/* Backends may limit passphrases to smaller sizes, but this should be
> +   the max among them all.  */
> +#define GRUB_CRYPTODISK_MAX_PASSPHRASE 256
> +
>  struct grub_cryptodisk;
> =20
>  typedef gcry_err_code_t
> @@ -107,7 +111,8 @@ struct grub_cryptodisk_dev
> =20
>    grub_cryptodisk_t (*scan) (grub_disk_t disk, const char *check_uuid,
>  			     int boot_only);
> -  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev);
> +  grub_err_t (*recover_key) (grub_disk_t disk, grub_cryptodisk_t dev,
> +			     const char *key);
>  };
>  typedef struct grub_cryptodisk_dev *grub_cryptodisk_dev_t;
> =20
> Index: grub-core/disk/geli.c
> --- grub.orig/grub-core/disk/geli.c	2014-10-14 23:30:57.000000000 -0300
> +++ grub/grub-core/disk/geli.c	2015-01-18 01:06:31.422050391 -0200
> @@ -135,7 +135,7 @@ const char *algorithms[] =3D {
>    [0x16] =3D "aes"
>  };
> =20
> -#define MAX_PASSPHRASE 256
> +#define MAX_PASSPHRASE GRUB_CRYPTODISK_MAX_PASSPHRASE
> =20
>  static gcry_err_code_t
>  geli_rekey (struct grub_cryptodisk *dev, grub_uint64_t zoneno)
> @@ -384,7 +384,7 @@ configure_ciphers (grub_disk_t disk, con
>  }
> =20
>  static grub_err_t
> -recover_key (grub_disk_t source, grub_cryptodisk_t dev)
> +recover_key (grub_disk_t source, grub_cryptodisk_t dev, const char *key)
>  {
>    grub_size_t keysize;
>    grub_uint8_t digest[GRUB_CRYPTO_MAX_MDLEN];
> @@ -419,16 +419,31 @@ recover_key (grub_disk_t source, grub_cr
> =20
>    grub_puts_ (N_("Attempting to decrypt master key..."));
> =20
> -  /* Get the passphrase from the user.  */
> + retry:
>    tmp =3D NULL;
> -  if (source->partition)
> -    tmp =3D grub_partition_get_name (source->partition);
> -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> -		source->partition ? "," : "", tmp ? : "",
> -		dev->uuid);
> -  grub_free (tmp);
> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> -    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not supplied");
> +  if (key && grub_strlen (key) >=3D MAX_PASSPHRASE)
> +    {
> +      grub_printf_ (N_("Discarding too-long supplied passphrase\n"));

passphrase file?

> +      key =3D NULL;
> +    }
> +  if (key)
> +    {
> +      grub_size_t len =3D grub_strlen (key);
> +      grub_memcpy (passphrase, key, len);
> +      grub_memset (passphrase + len, 0, sizeof (passphrase) - len);
> +    }
> +  else
> +    {
> +      /* Get the passphrase from the user.  */
> +      if (source->partition)
> +	tmp =3D grub_partition_get_name (source->partition);
> +      grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->na=
me,
> +		    source->partition ? "," : "", tmp ? : "",
> +		    dev->uuid);
> +      grub_free (tmp);
> +      if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> +	return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not supplied");
> +    }
> =20
>    /* Calculate the PBKDF2 of the user supplied passphrase.  */
>    if (grub_le_to_cpu32 (header.niter) !=3D 0)
> @@ -548,6 +563,13 @@ recover_key (grub_disk_t source, grub_cr
>        return GRUB_ERR_NONE;
>      }
> =20
> +  if (key)
> +    {
> +      grub_printf_ (N_("Supplied passphrase failed to unlock key\n"));

"Passphrase file failed to unlock key"?

> +      key =3D NULL;
> +      goto retry;
> +    }
> +
>    return GRUB_ACCESS_DENIED;
>  }
> =20
> Index: grub-core/disk/luks.c
> --- grub.orig/grub-core/disk/luks.c	2014-10-14 23:30:57.000000000 -0300
> +++ grub/grub-core/disk/luks.c	2015-01-18 01:06:26.336192968 -0200
> @@ -29,7 +29,7 @@
> =20
>  GRUB_MOD_LICENSE ("GPLv3+");
> =20
> -#define MAX_PASSPHRASE 256
> +#define MAX_PASSPHRASE GRUB_CRYPTODISK_MAX_PASSPHRASE
> =20
>  #define LUKS_KEY_ENABLED  0x00AC71F3
> =20
> @@ -297,7 +297,8 @@ configure_ciphers (grub_disk_t disk, con
> =20
>  static grub_err_t
>  luks_recover_key (grub_disk_t source,
> -		  grub_cryptodisk_t dev)
> +		  grub_cryptodisk_t dev,
> +		  const char *key)
>  {
>    struct grub_luks_phdr header;
>    grub_size_t keysize;
> @@ -328,18 +329,33 @@ luks_recover_key (grub_disk_t source,
>    if (!split_key)
>      return grub_errno;
> =20
> -  /* Get the passphrase from the user.  */
> + retry:
>    tmp =3D NULL;
> -  if (source->partition)
> -    tmp =3D grub_partition_get_name (source->partition);
> -  grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->name,
> -	       source->partition ? "," : "", tmp ? : "",
> -	       dev->uuid);
> -  grub_free (tmp);
> -  if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> +  if (key && grub_strlen (key) >=3D MAX_PASSPHRASE)
>      {
> -      grub_free (split_key);
> -      return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not supplied=
");
> +      grub_printf_ (N_("Discarding too-long supplied passphrase\n"));

passphrase file?

> +      key =3D NULL;
> +    }
> +  if (key)
> +    {
> +      grub_size_t len =3D grub_strlen (key);
> +      grub_memcpy (passphrase, key, len);
> +      grub_memset (passphrase + len, 0, sizeof (passphrase) - len);
> +    }
> +  else
> +    {
> +      /* Get the passphrase from the user.  */
> +      if (source->partition)
> +	tmp =3D grub_partition_get_name (source->partition);
> +      grub_printf_ (N_("Enter passphrase for %s%s%s (%s): "), source->na=
me,
> +		    source->partition ? "," : "", tmp ? : "",
> +		    dev->uuid);
> +      grub_free (tmp);
> +      if (!grub_password_get (passphrase, MAX_PASSPHRASE))
> +	{
> +	  grub_free (split_key);
> +	  return grub_error (GRUB_ERR_BAD_ARGUMENT, "Passphrase not supplied");
> +	}
>      }
> =20
>    /* Try to recover master key from each active keyslot.  */
> @@ -451,6 +467,13 @@ luks_recover_key (grub_disk_t source,
>        return GRUB_ERR_NONE;
>      }
> =20
> +  if (key)
> +    {
> +      grub_printf_ (N_("Supplied passphrase failed to unlock key\n"));

passhprase file

> +      key =3D NULL;
> +      goto retry;
> +    }
> +
>    return GRUB_ACCESS_DENIED;
>  }
> =20
>=20
>=20
> --=20
> Alexandre Oliva, freedom fighter    http://FSFLA.org/~lxoliva/
> You must be the change you wish to see in the world. -- Gandhi
> Be Free! -- http://FSFLA.org/   FSF Latin America board member
> Free Software Evangelist|Red Hat Brasil GNU Toolchain Engineer
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

