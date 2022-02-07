Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHBdL-00060d-Na
	for mharc-grub-devel@gnu.org; Mon, 07 Feb 2022 16:33:15 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47658)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHBdJ-0005yg-J3
 for grub-devel@gnu.org; Mon, 07 Feb 2022 16:33:13 -0500
Received: from [2607:f8b0:4864:20::731] (port=40812
 helo=mail-qk1-x731.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHBdH-0004BV-HN
 for grub-devel@gnu.org; Mon, 07 Feb 2022 16:33:13 -0500
Received: by mail-qk1-x731.google.com with SMTP id o25so12140419qkj.7
 for <grub-devel@gnu.org>; Mon, 07 Feb 2022 13:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=A7aCbl9RHaXQlhRG6j4dsxfEu4g43hctxmrC7EDV+jw=;
 b=knS3sQOoeRWXG6oG3Mf+E7WYNk3wk7ZNzZAQEgGnQaUjoFXVvw6A6FjRfBCQW7zWHf
 rxftA/+YPW7Ge7gzzS+mL9YQ/+zDMCDKLhzXgdO0XdILQ+PrlrfqlvCu3cYeraJjBkrr
 GBS1G3+pyCtCC8FHf44+ZbnpP/YiSzMgUA1A4ljrMtNzcsfCNEo012tdDzOatLNTEYwu
 mXHJvgKfrxyapakw+ssxE4C7AhZ4rMyCiq4BEHAqUQdsgQQPzCFpp0G37rvIRwuM18km
 gn5PscHuLxqucqWryGr5dtaMNYEKPmeh0L4mE/clwSsjfsjg3/M2pgIEr6RrC06/dyDO
 rv6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=A7aCbl9RHaXQlhRG6j4dsxfEu4g43hctxmrC7EDV+jw=;
 b=EKmkhGphPmaahplj79S80ftJKGKf8F7gJdcX0qwNka+Kre+dZ/N1eiPeAaSyoBoYzE
 /OubjZ9E+Bv46B7O0V8wyu+amvGieZec70uh30Pl8x8ym8zSc1rBi/kvBpuUl/6vXAYD
 lmXziG7mh6kOBaTF/TwLU5RswD/PnDUMo6UkWrh6rSvIoBBMg0GwmLZAlW67umJo7JUY
 63z0TRTI9D6ON1RjDUUHtRWxlXZyHLBiWtZ6FTXq3afLMg/KO7gBgkujZtz+czK5Z4lI
 J4To2nZeqxsHWP8j9cbVq9up7u5KJmGsYvnJKezrQ6E7HNv00dHKrUYWuPqAZRHpm55o
 pk8A==
X-Gm-Message-State: AOAM532uqbCU0fFrQ3CPOEKKlaARuWoD/rhlzo0J5yxSkEoCJjkvvqh7
 3iQxnnrn5Fsf+x0shvvl8rtq1t3kfz4s3g==
X-Google-Smtp-Source: ABdhPJyDkzpPVfzN7ioTlkQ32pp1mMAeU3ja7pNuzXIOb2tB74QRPg3gfmuESo5WPauWfGXNAlb6Hg==
X-Received: by 2002:a05:620a:288a:: with SMTP id
 j10mr1016348qkp.729.1644269589537; 
 Mon, 07 Feb 2022 13:33:09 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id h5sm6180752qti.95.2022.02.07.13.33.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Feb 2022 13:33:09 -0800 (PST)
Date: Mon, 7 Feb 2022 15:32:50 -0600
From: Glenn Washburn <development@efficientek.com>
To: Renaud =?UTF-8?B?TcOpdHJpY2g=?= <rmetrich@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] search: new --efidisk-only option on EFI systems
Message-ID: <20220207153250.112d1e5a@crass-HP-ZBook-15-G2>
In-Reply-To: <9959db21-af72-eb0a-11ad-5d2c5b1d213d@redhat.com>
References: <22046ce8-51f6-5206-dea1-0eae0e9b41c6@redhat.com>
 <20220204162812.0a033a60@crass-HP-ZBook-15-G2>
 <4d2840ab-8c38-52c0-f697-69d5b1fb80e0@redhat.com>
 <9959db21-af72-eb0a-11ad-5d2c5b1d213d@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::731
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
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
X-List-Received-Date: Mon, 07 Feb 2022 21:33:14 -0000

On Mon, 7 Feb 2022 12:12:14 +0100
Renaud M=C3=A9trich <rmetrich@redhat.com> wrote:

> Please find inline the new patch integrating Glenn's comments (new=20
> "flags" option instead of "no-floppy" / "efidisk-only").

Thanks for making this inline, but its still not in a great format for
maintainers. Please use "git format-patch" and "git send-email" for the
next iteration. Its pretty easy to setup.

Also, please use the -v option to format-patch to increment the version
of the patch we're on (the next should be v3). Also create a new thread
for each new patch series sent to this list.

I suspect tht Daniel will also request that it be documented in the
commit message that no-floppy handling was changed. Perhaps a line like
"Refactor handling of --no-floppy option as well." Daniel might have
other ideas though.

> When using 'search' on EFI systems, we sometimes want to exclude devices
> that are not EFI disks (e.g. md, lvm).
> This is typically used when wanting to chainload when having a software
> raid (md) for EFI partition:
> with no option, 'search --file /EFI/redhat/shimx64.efi' sets root envvar
> to 'md/boot_efi' which cannot be used for chainloading since there is no
> effective EFI device behind.
>=20
> Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
>=20
> diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
> index ed090b3af..57d26ced8 100644
> --- a/grub-core/commands/search.c
> +++ b/grub-core/commands/search.c
> @@ -47,7 +47,7 @@ struct search_ctx
>  =C2=A0{
>  =C2=A0=C2=A0 const char *key;
>  =C2=A0=C2=A0 const char *var;
> -=C2=A0 int no_floppy;
> +=C2=A0 enum search_flags flags;
>  =C2=A0=C2=A0 char **hints;
>  =C2=A0=C2=A0 unsigned nhints;
>  =C2=A0=C2=A0 int count;
> @@ -62,9 +62,28 @@ iterate_device (const char *name, void *data)
>  =C2=A0=C2=A0 int found =3D 0;
>=20
>  =C2=A0=C2=A0 /* Skip floppy drives when requested.=C2=A0 */
> -=C2=A0 if (ctx->no_floppy &&
> +=C2=A0 if (ctx->flags & SEARCH_FLAGS_NO_FLOPPY &&
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 name[0] =3D=3D 'f' && name[1] =3D=
=3D 'd' && name[2] >=3D '0' && name[2] <=3D=20
> '9')
> -=C2=A0=C2=A0=C2=A0 return 1;
> +=C2=A0=C2=A0=C2=A0 return 0;

Ok, so this fixes a bug. At a minimum, that needs to be documented in
the commit message. I think there should be a separate patch with this
bug fix, since its unrelated. Daniel may accept it all as one patch.
I'll let him chime in.

> +
> +=C2=A0 /* Limit to EFI disks when requested.=C2=A0 */
> +=C2=A0 if (ctx->flags & SEARCH_FLAGS_EFIDISK_ONLY)
> +=C2=A0=C2=A0=C2=A0 {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_device_t dev;
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dev =3D grub_device_open (name);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (! dev)
> +=C2=A0=C2=A0=C2=A0 {
> +=C2=A0=C2=A0=C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;
> +=C2=A0=C2=A0=C2=A0 =C2=A0 return 0;
> +=C2=A0=C2=A0=C2=A0 }

This indent formatting looks off. I think some tabs are getting
converted to 4 spaces.

> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (! dev->disk || dev->disk->dev->id !=
=3D GRUB_DISK_DEVICE_EFIDISK_ID)
> +=C2=A0=C2=A0=C2=A0 {
> +=C2=A0=C2=A0=C2=A0 =C2=A0 grub_device_close (dev);
> +=C2=A0=C2=A0=C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;
> +=C2=A0=C2=A0=C2=A0 =C2=A0 return 0;
> +=C2=A0=C2=A0=C2=A0 }

Ditto.

> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 grub_device_close (dev);
> +=C2=A0=C2=A0=C2=A0 }
>=20
>  =C2=A0#ifdef DO_SEARCH_FS_UUID
>  =C2=A0#define compare_fn grub_strcasecmp
> @@ -261,13 +280,13 @@ try (struct search_ctx *ctx)
>  =C2=A0}
>=20
>  =C2=A0void
> -FUNC_NAME (const char *key, const char *var, int no_floppy,
> +FUNC_NAME (const char *key, const char *var, enum search_flags flags,
>  =C2=A0=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0 char **hints, unsigned nhints)
>  =C2=A0{
>  =C2=A0=C2=A0 struct search_ctx ctx =3D {
>  =C2=A0=C2=A0=C2=A0=C2=A0 .key =3D key,
>  =C2=A0=C2=A0=C2=A0=C2=A0 .var =3D var,
> -=C2=A0=C2=A0=C2=A0 .no_floppy =3D no_floppy,
> +=C2=A0=C2=A0=C2=A0 .flags =3D flags,
>  =C2=A0=C2=A0=C2=A0=C2=A0 .hints =3D hints,
>  =C2=A0=C2=A0=C2=A0=C2=A0 .nhints =3D nhints,
>  =C2=A0=C2=A0=C2=A0=C2=A0 .count =3D 0,
> diff --git a/grub-core/commands/search_wrap.c=20
> b/grub-core/commands/search_wrap.c
> index 47fc8eb99..464e6ebb1 100644
> --- a/grub-core/commands/search_wrap.c
> +++ b/grub-core/commands/search_wrap.c
> @@ -40,6 +40,7 @@ static const struct grub_arg_option options[] =3D
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 N_("Set a variable to the first device fo=
und."), N_("VARNAME"),
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARG_TYPE_STRING},
>  =C2=A0=C2=A0=C2=A0=C2=A0 {"no-floppy",=C2=A0=C2=A0=C2=A0 'n', 0, N_("Do =
not probe any floppy drive."), 0, 0},
> +=C2=A0=C2=A0=C2=A0 {"efidisk-only",=C2=A0=C2=A0=C2=A0 0, 0, N_("Only pro=
be EFI disks."), 0, 0},
>  =C2=A0=C2=A0=C2=A0=C2=A0 {"hint",=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 'h', GRUB_ARG_OPTION_REPEATABLE,
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 N_("First try the device HINT. If HINT en=
ds in comma, "
>  =C2=A0=C2=A0=C2=A0=C2=A0 "also try subpartitions"), N_("HINT"), ARG_TYPE=
_STRING},
> @@ -73,6 +74,7 @@ enum options
>  =C2=A0=C2=A0=C2=A0=C2=A0 SEARCH_FS_UUID,
>  =C2=A0=C2=A0=C2=A0=C2=A0 SEARCH_SET,
>  =C2=A0=C2=A0=C2=A0=C2=A0 SEARCH_NO_FLOPPY,
> +=C2=A0=C2=A0=C2=A0 SEARCH_EFIDISK_ONLY,
>  =C2=A0=C2=A0=C2=A0=C2=A0 SEARCH_HINT,
>  =C2=A0=C2=A0=C2=A0=C2=A0 SEARCH_HINT_IEEE1275,
>  =C2=A0=C2=A0=C2=A0=C2=A0 SEARCH_HINT_BIOS,
> @@ -89,6 +91,7 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc,=
=20
> char **args)
>  =C2=A0=C2=A0 const char *id =3D 0;
>  =C2=A0=C2=A0 int i =3D 0, j =3D 0, nhints =3D 0;
>  =C2=A0=C2=A0 char **hints =3D NULL;
> +=C2=A0 enum search_flags flags;
>=20
>  =C2=A0=C2=A0 if (state[SEARCH_HINT].set)
>  =C2=A0=C2=A0=C2=A0=C2=A0 for (i =3D 0; state[SEARCH_HINT].args[i]; i++)
> @@ -180,15 +183,18 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int=20
> argc, char **args)
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 goto out;
>  =C2=A0=C2=A0=C2=A0=C2=A0 }
>=20
> +=C2=A0 if (state[SEARCH_NO_FLOPPY].set)
> +=C2=A0=C2=A0=C2=A0 flags |=3D SEARCH_FLAGS_NO_FLOPPY;
> +
> +=C2=A0 if (state[SEARCH_EFIDISK_ONLY].set)
> +=C2=A0=C2=A0=C2=A0 flags |=3D SEARCH_FLAGS_EFIDISK_ONLY;
> +
>  =C2=A0=C2=A0 if (state[SEARCH_LABEL].set)
> -=C2=A0=C2=A0=C2=A0 grub_search_label (id, var, state[SEARCH_NO_FLOPPY].s=
et,
> -=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 hints, nhints);
> +=C2=A0=C2=A0=C2=A0 grub_search_label (id, var, flags, hints, nhints);
>  =C2=A0=C2=A0 else if (state[SEARCH_FS_UUID].set)
> -=C2=A0=C2=A0=C2=A0 grub_search_fs_uuid (id, var, state[SEARCH_NO_FLOPPY]=
.set,
> -=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0hints, nh=
ints);
> +=C2=A0=C2=A0=C2=A0 grub_search_fs_uuid (id, var, flags, hints, nhints);
>  =C2=A0=C2=A0 else if (state[SEARCH_FILE].set)
> -=C2=A0=C2=A0=C2=A0 grub_search_fs_file (id, var, state[SEARCH_NO_FLOPPY]=
.set,
> -=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0hints, nh=
ints);
> +=C2=A0=C2=A0=C2=A0 grub_search_fs_file (id, var, flags, hints, nhints);
>  =C2=A0=C2=A0 else
>  =C2=A0=C2=A0=C2=A0=C2=A0 grub_error (GRUB_ERR_INVALID_COMMAND, "unspecif=
ied search type");
>=20
> diff --git a/include/grub/search.h b/include/grub/search.h
> index d80347df3..4190aeb2c 100644
> --- a/include/grub/search.h
> +++ b/include/grub/search.h
> @@ -19,11 +19,20 @@
>  =C2=A0#ifndef GRUB_SEARCH_HEADER
>  =C2=A0#define GRUB_SEARCH_HEADER 1
>=20
> -void grub_search_fs_file (const char *key, const char *var, int no_flopp=
y,
> +enum search_flags
> +=C2=A0 {
> +=C2=A0=C2=A0=C2=A0 SEARCH_FLAGS_NO_FLOPPY=C2=A0=C2=A0=C2=A0 =3D 1,
> +=C2=A0=C2=A0=C2=A0 SEARCH_FLAGS_EFIDISK_ONLY=C2=A0=C2=A0=C2=A0 =3D 2
> +=C2=A0 };
> +
> +void grub_search_fs_file (const char *key, const char *var,
> +=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0 enum sea=
rch_flags flags,
>  =C2=A0=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0 ch=
ar **hints, unsigned nhints);
> -void grub_search_fs_uuid (const char *key, const char *var, int no_flopp=
y,
> +void grub_search_fs_uuid (const char *key, const char *var,
> +=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0 enum sea=
rch_flags flags,
>  =C2=A0=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0 ch=
ar **hints, unsigned nhints);
> -void grub_search_label (const char *key, const char *var, int no_floppy,
> +void grub_search_label (const char *key, const char *var,
> +=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 enum search_fla=
gs flags,
>  =C2=A0=C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 =C2=A0=C2=A0=C2=A0 char **hi=
nts, unsigned nhints);
>=20
>  =C2=A0#endif

This is weird here. It looks like the #endif has a space before it
on the line (but it doesn't in master). Perhaps an artifact of how you
did the inline? Using git to format and send the patch should fix these
issues.

Glenn

