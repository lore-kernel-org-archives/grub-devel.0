Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 71626CED267
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 05:07:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sy2RZ-0005DG-6S; Tue, 08 Oct 2024 01:07:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2RX-0005D0-3S
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:07:31 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2RU-0004yQ-RH
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:07:30 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2fabe5c8c26so46296801fa.2
 for <grub-devel@gnu.org>; Mon, 07 Oct 2024 22:07:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728364046; x=1728968846; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=YJmok3m8P2fTYsuj2VAk2fM1DCYgQ28ZOjznFRVGXKw=;
 b=GdOAWDwQsCcmSKBUp6tPK4Gk1YXMvTWEwsDGcVPj6duIfIyKI/bBxeeU/alScnfavO
 oK422y54WWOeVHxRllxafj5E2CGY1iFBd1fdQtzWGihoVGy/b5nnfxwt+btpW44vacQu
 I/Zs3vIVlynmn/v0ka2J6xy0UwTrIVb5IuKs01Erwqkee14Z6MJDKYy7OL4TcVjog4Uq
 scyejm+KObU42/AxWTv8kmFIpZofIYTrT6G1NDtv6FcGW2irmJ1iHGNVxLao4uP2D9br
 Mbi8kGVkdI/qnmVoorfHXyx0Itx5Os+8cC7OAGvFlij0j0bQMxf8KNuAyRDfJxqjkIzC
 eT0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728364046; x=1728968846;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=YJmok3m8P2fTYsuj2VAk2fM1DCYgQ28ZOjznFRVGXKw=;
 b=viPVTKL2afikTrBky3oc6aYivwOKTgSsRp304UfQfzmw8Ghxm56VH8pECd85IndlkU
 8SvEtOHoD9jj5F3Iadx91BbmaBfUmiYIZgjiBTtgEnpfmvN/fnqLM0mrP0KZzPjfDSwm
 eDNSCDXku6iKy0r9R4ucG95Ps25uqwNjm+f10Z5jUE8HJKGd/GnCcjxP6oct+7HBRIuf
 feppoO9+lmDAHvM/htRdqALJa3MaqkM2K4OyErB31n3YYXQgMDphKlZWw6Ri4Y+gpday
 XZQBGV+bpe1eEcrenFXWwrHER8/0IE1tQSDMCmH8Kb0q8vnlGlMUsaPfyxjayxxt/laW
 aiHA==
X-Gm-Message-State: AOJu0Yw7EyqABysRXOf3Xz9BChvEPL5YBl4PqCnf9PW/jAO/zIllErKM
 6JriYV5NDhG5x4GKOpudHyhqe+kwLtQr50hpvH4hZuO33X4tKU1bhjK12D8tF3lXt+LV4HrKoZd
 RUw839191b5q8hN1qAm1QNbEU1viERkIx
X-Google-Smtp-Source: AGHT+IEE36f238kTKLqv7Rmc2Dk8l4X3nqG1R0+aqg3t16Ag/A1QyLzDf/l3qpj1TDBO26KLtc4bTG9Pah4I2N/Oe/Q=
X-Received: by 2002:a2e:b889:0:b0:2ef:29d4:3d97 with SMTP id
 38308e7fff4ca-2faf3c143aamr64834631fa.5.1728364046168; Mon, 07 Oct 2024
 22:07:26 -0700 (PDT)
MIME-Version: 1.0
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-15-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-15-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 8 Oct 2024 08:07:17 +0300
Message-ID: <CAEaD8JNG=VJo8wshx_CGz+LCuLadQ2aVVvy2XcqBEQLZr5pwfQ@mail.gmail.com>
Subject: Re: [PATCH v1 31/37] btrfs: grub2-btrfs-04-grub2-install
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1633313481615368486=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1633313481615368486==
Content-Type: multipart/alternative; boundary="00000000000003bb020623f01d3a"

--00000000000003bb020623f01d3a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Again, what do you try to achieve? Why aren't absolute paths enough?

Le lun. 7 oct. 2024, 21:23, Leo Sandoval <lsandova@redhat.com> a =C3=A9crit=
 :

> From: Michael Chang <mchang@suse.com>
>
> Signed-off-by: Michael Chang <mchang@suse.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  grub-core/osdep/linux/getroot.c |  7 +++++++
>  grub-core/osdep/unix/config.c   | 17 +++++++++++++++--
>  include/grub/emu/config.h       |  1 +
>  util/config.c                   | 10 ++++++++++
>  util/grub-install.c             | 14 ++++++++++++++
>  util/grub-mkrelpath.c           |  6 ++++++
>  6 files changed, 53 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/osdep/linux/getroot.c
> b/grub-core/osdep/linux/getroot.c
> index 7dd775d2a..7c29b3523 100644
> --- a/grub-core/osdep/linux/getroot.c
> +++ b/grub-core/osdep/linux/getroot.c
> @@ -373,6 +373,7 @@ get_btrfs_fs_prefix (const char *mount_path)
>    return NULL;
>  }
>
> +int use_relative_path_on_btrfs =3D 0;
>
>  char **
>  grub_find_root_devices_from_mountinfo (const char *dir, char **relroot)
> @@ -516,6 +517,12 @@ again:
>         {
>           ret =3D grub_find_root_devices_from_btrfs (dir);
>           fs_prefix =3D get_btrfs_fs_prefix (entries[i].enc_path);
> +         if (use_relative_path_on_btrfs)
> +           {
> +             if (fs_prefix)
> +               free (fs_prefix);
> +             fs_prefix =3D xstrdup ("/");
> +           }
>         }
>        else if (!retry && grub_strcmp (entries[i].fstype, "autofs") =3D=
=3D 0)
>         {
> diff --git a/grub-core/osdep/unix/config.c b/grub-core/osdep/unix/config.=
c
> index 0b1f7618d..0ce0e309a 100644
> --- a/grub-core/osdep/unix/config.c
> +++ b/grub-core/osdep/unix/config.c
> @@ -82,6 +82,19 @@ grub_util_load_config (struct grub_util_config *cfg)
>    if (v)
>      cfg->grub_distributor =3D xstrdup (v);
>
> +  v =3D getenv ("SUSE_BTRFS_SNAPSHOT_BOOTING");
> +  if (v)
> +    {
> +      if (grub_strncmp(v, "true", sizeof ("true") - 1) =3D=3D 0)
> +        {
> +          cfg->is_suse_btrfs_snapshot_enabled =3D 1;
> +        }
> +      else
> +        {
> +          cfg->is_suse_btrfs_snapshot_enabled =3D 0;
> +        }
> +    }
> +
>    cfgfile =3D grub_util_get_config_filename ();
>    if (!grub_util_is_regular (cfgfile))
>      return;
> @@ -105,8 +118,8 @@ grub_util_load_config (struct grub_util_config *cfg)
>        *ptr++ =3D *iptr;
>      }
>
> -  strcpy (ptr, "'; printf
> \"GRUB_ENABLE_CRYPTODISK=3D%s\\nGRUB_DISTRIBUTOR=3D%s\\n\" "
> -         "\"$GRUB_ENABLE_CRYPTODISK\" \"$GRUB_DISTRIBUTOR\"");
> +  strcpy (ptr, "'; printf
> \"GRUB_ENABLE_CRYPTODISK=3D%s\\nGRUB_DISTRIBUTOR=3D%s\\nSUSE_BTRFS_SNAPSH=
OT_BOOTING=3D%s\\n\"
> "
> +         "\"$GRUB_ENABLE_CRYPTODISK\" \"$GRUB_DISTRIBUTOR\"
> \"$SUSE_BTRFS_SNAPSHOT_BOOTING\"");
>
>    argv[2] =3D script;
>    argv[3] =3D '\0';
> diff --git a/include/grub/emu/config.h b/include/grub/emu/config.h
> index 875d5896c..c9a7e5f4a 100644
> --- a/include/grub/emu/config.h
> +++ b/include/grub/emu/config.h
> @@ -37,6 +37,7 @@ struct grub_util_config
>  {
>    int is_cryptodisk_enabled;
>    char *grub_distributor;
> +  int is_suse_btrfs_snapshot_enabled;
>  };
>
>  void
> diff --git a/util/config.c b/util/config.c
> index ebcdd8f5e..f044a880a 100644
> --- a/util/config.c
> +++ b/util/config.c
> @@ -42,6 +42,16 @@ grub_util_parse_config (FILE *f, struct
> grub_util_config *cfg, int simple)
>             cfg->is_cryptodisk_enabled =3D 1;
>           continue;
>         }
> +      if (grub_strncmp (ptr, "SUSE_BTRFS_SNAPSHOT_BOOTING=3D",
> +                       sizeof ("SUSE_BTRFS_SNAPSHOT_BOOTING=3D") - 1) =
=3D=3D 0)
> +       {
> +         ptr +=3D sizeof ("SUSE_BTRFS_SNAPSHOT_BOOTING=3D") - 1;
> +         if (*ptr =3D=3D '"' || *ptr =3D=3D '\'')
> +           ptr++;
> +         if (grub_strncmp(ptr, "true", sizeof ("true") - 1) =3D=3D 0)
> +           cfg->is_suse_btrfs_snapshot_enabled =3D 1;
> +         continue;
> +       }
>        if (grub_strncmp (ptr, "GRUB_DISTRIBUTOR=3D",
>                         sizeof ("GRUB_DISTRIBUTOR=3D") - 1) =3D=3D 0)
>         {
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 7dc5657bb..ec3ed4967 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -843,6 +843,8 @@ try_open (const char *path)
>  }
>  #endif
>
> +extern int use_relative_path_on_btrfs;
> +
>  int
>  main (int argc, char *argv[])
>  {
> @@ -876,6 +878,9 @@ main (int argc, char *argv[])
>
>    grub_util_load_config (&config);
>
> +  if (config.is_suse_btrfs_snapshot_enabled)
> +    use_relative_path_on_btrfs =3D 1;
> +
>    if (!bootloader_id && config.grub_distributor)
>      {
>        char *ptr;
> @@ -1366,6 +1371,15 @@ main (int argc, char *argv[])
>        relative_grubdir =3D xstrdup ("/");
>      }
>
> +  if (config.is_suse_btrfs_snapshot_enabled
> +      && grub_strncmp(grub_fs->name, "btrfs", sizeof ("btrfs") - 1) =3D=
=3D 0)
> +    {
> +      if (!load_cfg_f)
> +        load_cfg_f =3D grub_util_fopen (load_cfg, "wb");
> +      have_load_cfg =3D 1;
> +      fprintf (load_cfg_f, "set btrfs_relative_path=3D'y'\n");
> +    }
> +
>    char *prefix_drive =3D NULL;
>    char *install_drive =3D NULL;
>
> diff --git a/util/grub-mkrelpath.c b/util/grub-mkrelpath.c
> index 47a241a39..5db7a9a7d 100644
> --- a/util/grub-mkrelpath.c
> +++ b/util/grub-mkrelpath.c
> @@ -40,9 +40,12 @@ struct arguments
>  };
>
>  static struct argp_option options[] =3D {
> +  {"relative",  'r', 0, 0, "use relative path on btrfs", 0},
>    { 0, 0, 0, 0, 0, 0 }
>  };
>
> +extern int use_relative_path_on_btrfs;
> +
>  static error_t
>  argp_parser (int key, char *arg, struct argp_state *state)
>  {
> @@ -52,6 +55,9 @@ argp_parser (int key, char *arg, struct argp_state
> *state)
>
>    switch (key)
>      {
> +    case 'r':
> +      use_relative_path_on_btrfs =3D 1;
> +      break;
>      case ARGP_KEY_ARG:
>        if (state->arg_num =3D=3D 0)
>         arguments->pathname =3D xstrdup (arg);
> --
> 2.46.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000003bb020623f01d3a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Again, what do you try to achieve? Why aren&#39;t absolut=
e paths enough?</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">Le lun. 7 oct. 2024, 21:23, Leo Sandoval &lt;<a href=3D"mai=
lto:lsandova@redhat.com">lsandova@redhat.com</a>&gt; a =C3=A9crit=C2=A0:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-=
left:1px #ccc solid;padding-left:1ex">From: Michael Chang &lt;<a href=3D"ma=
ilto:mchang@suse.com" target=3D"_blank" rel=3D"noreferrer">mchang@suse.com<=
/a>&gt;<br>
<br>
Signed-off-by: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" target=
=3D"_blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com" ta=
rget=3D"_blank" rel=3D"noreferrer">rharwood@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/osdep/linux/getroot.c |=C2=A0 7 +++++++<br>
=C2=A0grub-core/osdep/unix/config.c=C2=A0 =C2=A0| 17 +++++++++++++++--<br>
=C2=A0include/grub/emu/config.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 1 +<br>
=C2=A0util/config.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0| 10 ++++++++++<br>
=C2=A0util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| =
14 ++++++++++++++<br>
=C2=A0util/grub-mkrelpath.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0=
 6 ++++++<br>
=C2=A06 files changed, 53 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroo=
t.c<br>
index 7dd775d2a..7c29b3523 100644<br>
--- a/grub-core/osdep/linux/getroot.c<br>
+++ b/grub-core/osdep/linux/getroot.c<br>
@@ -373,6 +373,7 @@ get_btrfs_fs_prefix (const char *mount_path)<br>
=C2=A0 =C2=A0return NULL;<br>
=C2=A0}<br>
<br>
+int use_relative_path_on_btrfs =3D 0;<br>
<br>
=C2=A0char **<br>
=C2=A0grub_find_root_devices_from_mountinfo (const char *dir, char **relroo=
t)<br>
@@ -516,6 +517,12 @@ again:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D grub_find_root_devices_from_btrf=
s (dir);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fs_prefix =3D get_btrfs_fs_prefix (entri=
es[i].enc_path);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (use_relative_path_on_btrfs)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (fs_prefix)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free (fs_prefix);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fs_prefix =3D xstrdup (&qu=
ot;/&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (!retry &amp;&amp; grub_strcmp (entries[=
i].fstype, &quot;autofs&quot;) =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
diff --git a/grub-core/osdep/unix/config.c b/grub-core/osdep/unix/config.c<=
br>
index 0b1f7618d..0ce0e309a 100644<br>
--- a/grub-core/osdep/unix/config.c<br>
+++ b/grub-core/osdep/unix/config.c<br>
@@ -82,6 +82,19 @@ grub_util_load_config (struct grub_util_config *cfg)<br>
=C2=A0 =C2=A0if (v)<br>
=C2=A0 =C2=A0 =C2=A0cfg-&gt;grub_distributor =3D xstrdup (v);<br>
<br>
+=C2=A0 v =3D getenv (&quot;SUSE_BTRFS_SNAPSHOT_BOOTING&quot;);<br>
+=C2=A0 if (v)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_strncmp(v, &quot;true&quot;, sizeof (&quot;t=
rue&quot;) - 1) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cfg-&gt;is_suse_btrfs_snapshot_enabled =
=3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cfg-&gt;is_suse_btrfs_snapshot_enabled =
=3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0cfgfile =3D grub_util_get_config_filename ();<br>
=C2=A0 =C2=A0if (!grub_util_is_regular (cfgfile))<br>
=C2=A0 =C2=A0 =C2=A0return;<br>
@@ -105,8 +118,8 @@ grub_util_load_config (struct grub_util_config *cfg)<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0*ptr++ =3D *iptr;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 strcpy (ptr, &quot;&#39;; printf \&quot;GRUB_ENABLE_CRYPTODISK=3D%s=
\\nGRUB_DISTRIBUTOR=3D%s\\n\&quot; &quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\&quot;$GRUB_ENABLE_CRYPTODISK\&qu=
ot; \&quot;$GRUB_DISTRIBUTOR\&quot;&quot;);<br>
+=C2=A0 strcpy (ptr, &quot;&#39;; printf \&quot;GRUB_ENABLE_CRYPTODISK=3D%s=
\\nGRUB_DISTRIBUTOR=3D%s\\nSUSE_BTRFS_SNAPSHOT_BOOTING=3D%s\\n\&quot; &quot=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\&quot;$GRUB_ENABLE_CRYPTODISK\&qu=
ot; \&quot;$GRUB_DISTRIBUTOR\&quot; \&quot;$SUSE_BTRFS_SNAPSHOT_BOOTING\&qu=
ot;&quot;);<br>
<br>
=C2=A0 =C2=A0argv[2] =3D script;<br>
=C2=A0 =C2=A0argv[3] =3D &#39;\0&#39;;<br>
diff --git a/include/grub/emu/config.h b/include/grub/emu/config.h<br>
index 875d5896c..c9a7e5f4a 100644<br>
--- a/include/grub/emu/config.h<br>
+++ b/include/grub/emu/config.h<br>
@@ -37,6 +37,7 @@ struct grub_util_config<br>
=C2=A0{<br>
=C2=A0 =C2=A0int is_cryptodisk_enabled;<br>
=C2=A0 =C2=A0char *grub_distributor;<br>
+=C2=A0 int is_suse_btrfs_snapshot_enabled;<br>
=C2=A0};<br>
<br>
=C2=A0void<br>
diff --git a/util/config.c b/util/config.c<br>
index ebcdd8f5e..f044a880a 100644<br>
--- a/util/config.c<br>
+++ b/util/config.c<br>
@@ -42,6 +42,16 @@ grub_util_parse_config (FILE *f, struct grub_util_config=
 *cfg, int simple)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cfg-&gt;is_cryptodisk_enabled =3D=
 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_strncmp (ptr, &quot;SUSE_BTRFS_SNAPSHOT_BOOT=
ING=3D&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0sizeof (&quot;SUSE_BTRFS_SNAPSHOT_BOOTING=3D&quot;) - 1) =3D=3D 0=
)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D sizeof (&quot;SUSE_BTRFS_SNAPSH=
OT_BOOTING=3D&quot;) - 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr =3D=3D &#39;&quot;&#39; || *ptr=
 =3D=3D &#39;\&#39;&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strncmp(ptr, &quot;true&quot;, =
sizeof (&quot;true&quot;) - 1) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cfg-&gt;is_suse_btrfs_snapshot_en=
abled =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strncmp (ptr, &quot;GRUB_DISTRIBUTOR=3D=
&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 sizeof (&quot;GRUB_DISTRIBUTOR=3D&quot;) - 1) =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
diff --git a/util/grub-install.c b/util/grub-install.c<br>
index 7dc5657bb..ec3ed4967 100644<br>
--- a/util/grub-install.c<br>
+++ b/util/grub-install.c<br>
@@ -843,6 +843,8 @@ try_open (const char *path)<br>
=C2=A0}<br>
=C2=A0#endif<br>
<br>
+extern int use_relative_path_on_btrfs;<br>
+<br>
=C2=A0int<br>
=C2=A0main (int argc, char *argv[])<br>
=C2=A0{<br>
@@ -876,6 +878,9 @@ main (int argc, char *argv[])<br>
<br>
=C2=A0 =C2=A0grub_util_load_config (&amp;config);<br>
<br>
+=C2=A0 if (config.is_suse_btrfs_snapshot_enabled)<br>
+=C2=A0 =C2=A0 use_relative_path_on_btrfs =3D 1;<br>
+<br>
=C2=A0 =C2=A0if (!bootloader_id &amp;&amp; config.grub_distributor)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0char *ptr;<br>
@@ -1366,6 +1371,15 @@ main (int argc, char *argv[])<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0relative_grubdir =3D xstrdup (&quot;/&quot;);<br=
>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 if (config.is_suse_btrfs_snapshot_enabled<br>
+=C2=A0 =C2=A0 =C2=A0 &amp;&amp; grub_strncmp(grub_fs-&gt;name, &quot;btrfs=
&quot;, sizeof (&quot;btrfs&quot;) - 1) =3D=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (!load_cfg_f)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 load_cfg_f =3D grub_util_fopen (load_cfg, &quo=
t;wb&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 have_load_cfg =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 fprintf (load_cfg_f, &quot;set btrfs_relative_path=3D=
&#39;y&#39;\n&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0char *prefix_drive =3D NULL;<br>
=C2=A0 =C2=A0char *install_drive =3D NULL;<br>
<br>
diff --git a/util/grub-mkrelpath.c b/util/grub-mkrelpath.c<br>
index 47a241a39..5db7a9a7d 100644<br>
--- a/util/grub-mkrelpath.c<br>
+++ b/util/grub-mkrelpath.c<br>
@@ -40,9 +40,12 @@ struct arguments<br>
=C2=A0};<br>
<br>
=C2=A0static struct argp_option options[] =3D {<br>
+=C2=A0 {&quot;relative&quot;,=C2=A0 &#39;r&#39;, 0, 0, &quot;use relative =
path on btrfs&quot;, 0},<br>
=C2=A0 =C2=A0{ 0, 0, 0, 0, 0, 0 }<br>
=C2=A0};<br>
<br>
+extern int use_relative_path_on_btrfs;<br>
+<br>
=C2=A0static error_t<br>
=C2=A0argp_parser (int key, char *arg, struct argp_state *state)<br>
=C2=A0{<br>
@@ -52,6 +55,9 @@ argp_parser (int key, char *arg, struct argp_state *state=
)<br>
<br>
=C2=A0 =C2=A0switch (key)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 case &#39;r&#39;:<br>
+=C2=A0 =C2=A0 =C2=A0 use_relative_path_on_btrfs =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0case ARGP_KEY_ARG:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (state-&gt;arg_num =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 arguments-&gt;pathname =3D xstrdup (arg);<br>
-- <br>
2.46.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000003bb020623f01d3a--


--===============1633313481615368486==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1633313481615368486==--

