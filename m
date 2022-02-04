Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nG74P-0001Kg-2T
	for mharc-grub-devel@gnu.org; Fri, 04 Feb 2022 17:28:45 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47066)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nG74L-0001K5-Al
 for grub-devel@gnu.org; Fri, 04 Feb 2022 17:28:42 -0500
Received: from [2607:f8b0:4864:20::729] (port=35753
 helo=mail-qk1-x729.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nG74H-0007Bf-Am
 for grub-devel@gnu.org; Fri, 04 Feb 2022 17:28:40 -0500
Received: by mail-qk1-x729.google.com with SMTP id 200so5969539qki.2
 for <grub-devel@gnu.org>; Fri, 04 Feb 2022 14:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=Vz9UzRiZXXYATY516HqgjE7Vd2X6d1Aufy+xfYdMta0=;
 b=KiXjl4fYKfUqlpQVBK1cFux/nLSpud2Uhm5ahWodJaHtLe5QPaQDjKjSMX8ICKsnLM
 UyqkqeqpB+tSTiO8+8rfL/XCxa8FJ7pHCgqXrfhl4CbLlWkt1s66JzYln9aG9tutz24P
 pfnlrli1OuGpY1It7Diy+Awim3ZPLIq5hNRaAq03Wp0jJSHdswCAzZdw+WJy5kXPBLlr
 21fykvIlz3c39JmBROOQQmtjjbe7vrLz7iR9q4jmxbNExrHwaNs41DaDZOwUQl4JwWoF
 A2Zo7UCYJB9JJw62Mj+F+zzciUhKuRA5tVXPKyN9i+SmJCNigSMa0J6UGxAp1ojOeJv6
 m3Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=Vz9UzRiZXXYATY516HqgjE7Vd2X6d1Aufy+xfYdMta0=;
 b=4UUwD3Etkv0bEgQdaUJzoSs3WSFSwtiaxSvDqpvd7m183IvLlyK9vCaOOJLNO5odgg
 tb476/SDJqNvreoNTpdrTa5ndkvMsioxCu4RFw62snwtP+z1sdovDvhFmcl1VDOv7Bnp
 VPYvsYwH7oZBrIUZ9WJosWiqiisXylz1y9N14VHc29DMzRUlsJDrXz1HXPh/slYPuGHc
 7ENKa7shNDeUV9CTY7AM8CdabfGpxp/x7xNY+T2FaIMggsbuA6uKYgN+IkgPaR2TrAyU
 9ME6mQeWPgDf5gok2XcKZkI+q1P0JDTfZsAm8skyK0Tekgz6cqdFhKfvqokzr4ykPbPV
 Cpsw==
X-Gm-Message-State: AOAM532HBx33esn0Et46vUgipS4cux0N45zjnVgTG56bvQbCHJpdm10E
 mEhp7TiJ2nktXdnvK2rK6GkYcw==
X-Google-Smtp-Source: ABdhPJydFue6NroJoQeujCP+v8Fb4UgSHJiW3yC7GD3WmX6HRPP+UTJ+++m1jKSLN3mDmdwLiBicIQ==
X-Received: by 2002:a37:80c5:: with SMTP id b188mr696134qkd.675.1644013704542; 
 Fri, 04 Feb 2022 14:28:24 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id s2sm1578315qks.60.2022.02.04.14.28.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Feb 2022 14:28:24 -0800 (PST)
Date: Fri, 4 Feb 2022 16:28:12 -0600
From: Glenn Washburn <development@efficientek.com>
To: Renaud =?UTF-8?B?TcOpdHJpY2g=?= <rmetrich@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Robbie Harwood
 <rharwood@redhat.com>, Javier Martinez Canillas <javierm@redhat.com>
Subject: Re: [PATCH] search: new --efidisk-only option on EFI systems
Message-ID: <20220204162812.0a033a60@crass-HP-ZBook-15-G2>
In-Reply-To: <22046ce8-51f6-5206-dea1-0eae0e9b41c6@redhat.com>
References: <22046ce8-51f6-5206-dea1-0eae0e9b41c6@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::729
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::729;
 envelope-from=development@efficientek.com; helo=mail-qk1-x729.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 04 Feb 2022 22:28:42 -0000

On Tue, 1 Feb 2022 11:36:01 +0100
Renaud M=C3=A9trich <rmetrich@redhat.com> wrote:

> When using 'search' on EFI systems, we sometimes want to exclude devices=
=20
> that are not EFI disks (e.g. md, lvm).
> This is typically used when wanting to chainload when having a software=20
> raid (md) for EFI partition:
>=20
> with no option, 'search --file /EFI/redhat/shimx64.efi' sets root envvar=
=20
> to 'md/boot_efi' which cannot be used for chainloading since there is no=
=20
> effective EFI device behind.
>=20
> Example of "grub.cfg" file used to chainload when system boots over the=20
> network:

In the future, please submit patches inline and not attached. Otherwise
it makes it more difficult to respond to its contents. I've added the
patch inline in my response and quoted.

>=20
> ~~~
>=20
> menuentry 'Chainload Grub2 EFI from ESP' --id local {
>=20
>  =C2=A0 unset root
>=20
>  =C2=A0 search --file --no-floppy --efidisk-only --set=3Droot /EFI/BOOT/B=
OOTX64.EFI
>=20
>  =C2=A0 if [ -f ($root)/EFI/BOOT/grubx64.efi ]; then
>=20
>  =C2=A0=C2=A0=C2=A0 chainloader ($root)/EFI/BOOT/grubx64.efi
>=20
>  =C2=A0 elif [ -f ($root)/EFI/redhat/shimx64.efi ]; then
>=20
>  =C2=A0=C2=A0=C2=A0 chainloader ($root)/EFI/redhat/shimx64.efi
>=20
>  =C2=A0 elif [ -f ($root)/EFI/redhat/grubx64.efi ]; then
>=20
>  =C2=A0=C2=A0=C2=A0 chainloader ($root)/EFI/redhat/grubx64.efi
>=20
>  =C2=A0 fi
>=20
> }
>=20
> ~~~
>=20
>=20
> This patch has been tested on QEMU/KVM systems and VMWare VMs (at=20
> hardware level 6.7 and 7.0u2).
>=20
> Related Red Hat BZ (public):=20
> https://bugzilla.redhat.com/show_bug.cgi?id=3D2048904
>=20


> From 46a8693953333e08fd2df4f722483b8db0f7da62 Mon Sep 17 00:00:00 2001
> From: =3D?UTF-8?q?Renaud=3D20M=3DC3=3DA9trich?=3D <rmetrich@redhat.com>
> Date: Tue, 1 Feb 2022 07:17:24 +0100
> Subject: [PATCH] search: new --efidisk-only option on EFI systems
> MIME-Version: 1.0
> Content-Type: text/plain; charset=3DUTF-8
> Content-Transfer-Encoding: 8bit
>=20
> When using 'search' on EFI systems, we sometimes want to exclude
> devices that are not EFI disks (e.g. md, lvm).
> This is typically used when wanting to chainload when having a
> software raid (md) for EFI partition:
> with no option, 'search --file /EFI/redhat/shimx64.efi' sets root
> envvar to 'md/boot_efi' which cannot be used for chainloading since
> there is no effective EFI device behind.
>=20
> Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
>=20
> diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
> index ed090b3af..5e1e88643 100644
> --- a/grub-core/commands/search.c
> +++ b/grub-core/commands/search.c
> @@ -48,6 +48,9 @@ struct search_ctx
>    const char *key;
>    const char *var;
>    int no_floppy;
> +#ifdef GRUB_MACHINE_EFI
> +  int efidisk_only;
> +#endif

I think it would be cleaner to have a "flags" member here where right
now there would only be SEARCH_FLAGS_NO_FLOPPY and
SEARCH_FLAGS_EFIDISK_ONLY. This way if in the future someone wants to
add another filter to search they just add a flag instead of updating
all the function signatures. And for this patch it will remove the need
for most of the #ifdefs.

>    char **hints;
>    unsigned nhints;
>    int count;
> @@ -64,7 +67,28 @@ iterate_device (const char *name, void *data)
>    /* Skip floppy drives when requested.  */
>    if (ctx->no_floppy &&
>        name[0] =3D=3D 'f' && name[1] =3D=3D 'd' && name[2] >=3D '0' && na=
me[2]
> <=3D '9')
> -    return 1;
> +    return 0;

So this function now returns success if --no-floppy was requested and
we've encountered a floppy? Am I missing something? If this is
desirable, perhaps it should be documented.

Glenn

> +
> +#ifdef GRUB_MACHINE_EFI
> +  /* Limit to EFI disks when requested.  */
> +  if (ctx->efidisk_only)
> +    {
> +      grub_device_t dev;
> +      dev =3D grub_device_open (name);
> +      if (! dev)
> +	{
> +	  grub_errno =3D GRUB_ERR_NONE;
> +	  return 0;
> +	}
> +      if (! dev->disk || dev->disk->dev->id !=3D
> GRUB_DISK_DEVICE_EFIDISK_ID)
> +	{
> +	  grub_device_close (dev);
> +	  grub_errno =3D GRUB_ERR_NONE;
> +	  return 0;
> +	}
> +      grub_device_close (dev);
> +    }
> +#endif
> =20
>  #ifdef DO_SEARCH_FS_UUID
>  #define compare_fn grub_strcasecmp
> @@ -262,12 +286,18 @@ try (struct search_ctx *ctx)
> =20
>  void
>  FUNC_NAME (const char *key, const char *var, int no_floppy,
> +#ifdef GRUB_MACHINE_EFI
> +	   int efidisk_only,
> +#endif
>  	   char **hints, unsigned nhints)
>  {
>    struct search_ctx ctx =3D {
>      .key =3D key,
>      .var =3D var,
>      .no_floppy =3D no_floppy,
> +#ifdef GRUB_MACHINE_EFI
> +    .efidisk_only =3D efidisk_only,
> +#endif
>      .hints =3D hints,
>      .nhints =3D nhints,
>      .count =3D 0,
> @@ -303,8 +333,12 @@ grub_cmd_do_search (grub_command_t cmd
> __attribute__ ((unused)), int argc, if (argc =3D=3D 0)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("one argument
> expected"));=20
> -  FUNC_NAME (args[0], argc =3D=3D 1 ? 0 : args[1], 0, (args + 2),
> -	     argc > 2 ? argc - 2 : 0);
> +  FUNC_NAME (args[0], argc =3D=3D 1 ? 0 : args[1], 0,
> +#ifdef GRUB_MACHINE_EFI
> +	     /* efidisk_only */
> +	     0,
> +#endif
> +	     (args + 2), argc > 2 ? argc - 2 : 0);
> =20
>    return grub_errno;
>  }
> diff --git a/grub-core/commands/search_wrap.c
> b/grub-core/commands/search_wrap.c index 47fc8eb99..aed75b236 100644
> --- a/grub-core/commands/search_wrap.c
> +++ b/grub-core/commands/search_wrap.c
> @@ -40,6 +40,9 @@ static const struct grub_arg_option options[] =3D
>       N_("Set a variable to the first device found."), N_("VARNAME"),
>       ARG_TYPE_STRING},
>      {"no-floppy",	'n', 0, N_("Do not probe any floppy
> drive."), 0, 0}, +#ifdef GRUB_MACHINE_EFI
> +    {"efidisk-only",	0, 0, N_("Only probe EFI disks."), 0, 0},
> +#endif
>      {"hint",	        'h', GRUB_ARG_OPTION_REPEATABLE,
>       N_("First try the device HINT. If HINT ends in comma, "
>  	"also try subpartitions"), N_("HINT"), ARG_TYPE_STRING},
> @@ -73,6 +76,9 @@ enum options
>      SEARCH_FS_UUID,
>      SEARCH_SET,
>      SEARCH_NO_FLOPPY,
> +#ifdef GRUB_MACHINE_EFI
> +    SEARCH_EFIDISK_ONLY,
> +#endif
>      SEARCH_HINT,
>      SEARCH_HINT_IEEE1275,
>      SEARCH_HINT_BIOS,
> @@ -182,12 +188,21 @@ grub_cmd_search (grub_extcmd_context_t ctxt,
> int argc, char **args)=20
>    if (state[SEARCH_LABEL].set)
>      grub_search_label (id, var, state[SEARCH_NO_FLOPPY].set,=20
> +#ifdef GRUB_MACHINE_EFI
> +		       state[SEARCH_EFIDISK_ONLY].set,
> +#endif
>  		       hints, nhints);
>    else if (state[SEARCH_FS_UUID].set)
>      grub_search_fs_uuid (id, var, state[SEARCH_NO_FLOPPY].set,
> +#ifdef GRUB_MACHINE_EFI
> +			 state[SEARCH_EFIDISK_ONLY].set,
> +#endif
>  			 hints, nhints);
>    else if (state[SEARCH_FILE].set)
>      grub_search_fs_file (id, var, state[SEARCH_NO_FLOPPY].set,=20
> +#ifdef GRUB_MACHINE_EFI
> +			 state[SEARCH_EFIDISK_ONLY].set,
> +#endif
>  			 hints, nhints);
>    else
>      grub_error (GRUB_ERR_INVALID_COMMAND, "unspecified search type");
> diff --git a/include/grub/search.h b/include/grub/search.h
> index d80347df3..fc058add2 100644
> --- a/include/grub/search.h
> +++ b/include/grub/search.h
> @@ -20,10 +20,19 @@
>  #define GRUB_SEARCH_HEADER 1
> =20
>  void grub_search_fs_file (const char *key, const char *var, int
> no_floppy, +#ifdef GRUB_MACHINE_EFI
> +			  int efidisk_only,
> +#endif
>  			  char **hints, unsigned nhints);
>  void grub_search_fs_uuid (const char *key, const char *var, int
> no_floppy, +#ifdef GRUB_MACHINE_EFI
> +			  int efidisk_only,
> +#endif
>  			  char **hints, unsigned nhints);
>  void grub_search_label (const char *key, const char *var, int
> no_floppy, +#ifdef GRUB_MACHINE_EFI
> +			int efidisk_only,
> +#endif
>  			char **hints, unsigned nhints);
> =20
>  #endif
> --=20
> 2.34.1
>=20


