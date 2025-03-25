Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D0AEC35FFC
	for <grub-devel@archiver.kernel.org>; Tue, 25 Mar 2025 12:26:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tx3M7-0005QJ-N6; Tue, 25 Mar 2025 08:26:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tx3M5-0005Q7-I8
 for grub-devel@gnu.org; Tue, 25 Mar 2025 08:26:05 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1tx3M0-0002vw-4Y
 for grub-devel@gnu.org; Tue, 25 Mar 2025 08:26:05 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-307325f2436so55184351fa.0
 for <grub-devel@gnu.org>; Tue, 25 Mar 2025 05:25:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742905557; x=1743510357; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=rnvfSykKybVZucJHjN40cQsR8wsWXflz48YaIrcN+a0=;
 b=BuKlJa7Xgq+zy0geybuekJ9oakX1ESwhLq3/bWoAv7rftO4nfIjyWpb9YUVgR+9kE4
 cvyNghUzXJfP/4uz5a9JeLUh/JUjOXNg27EqpTYEtri5how5ibg4AnrUPikvJrJ4u1vF
 Wks1TqBCdzdoelVQNlcG7STogSU66GPdqFG8xExCNq597tAdBPveRheGa4pvSabzNejM
 QgZD/82oHr4LNi+faliw3qJ+Cz8tUHfqYIJZxAH0sXr7upMjff+MkjQlGtO7WqgvliKr
 YDfYw72YATapMYG7OyCOrqgQ8UHUl8bDyTVIkJIhGoYsFYuzlMZ7bPOgQ5DKBHkRd6QG
 +r/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742905557; x=1743510357;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=rnvfSykKybVZucJHjN40cQsR8wsWXflz48YaIrcN+a0=;
 b=ksHch9Y9RB77LNW84JUBv4swsiNWy6/oDHIHpDRXKsMUNDUEu2TVcdpj7p6L8uQPTf
 6vlh2uWn5+bRd9KAI3X0BqBiEzXt5GACFfc8AGA4ZMNPeNKhZDxLj6nVEgSSZHS0dJgW
 Ea0CgPLXEL4OrMgebrVuifFiq8PFA8zEukprwmFC93HZNO6/+SXpKkgc0mFfRJW3WUOm
 EM1FRZu8rQcJnRu5D/AKpkPNj7P0SAUVTkIkT46E549sKhJtkiWgNpIp1FckeLn3Ghb3
 XYStTwuI2Lo4GF9UdvU/ZsjMVwn/rwIMw2ARCvCmAwrb64w0Hu6IwRvXJNrBEGP6i9jf
 h1Vw==
X-Gm-Message-State: AOJu0YxNlhRngW0Od+DFZWMuUVayPFhpEhXVBYukyxCgIoyaIPJ+TBd1
 dEn4qZtzzq+mEoBb/FVqIXkJ9zr2CsMFq1o+qHjsLJ1nDmJ0pjFltP7pXRLiW3kBejaI7SSaLpi
 08/5tc381fcOp2Wq8kLGFcM/U+Lo=
X-Gm-Gg: ASbGncsoUlyWUs8MdK3YlhzgQJTwgU5YigTtSEvs+MoV5iN3H0PTu8SMpUPNg2ALs8a
 MX1tWuaners7W6sYADBRSQxgRNeXDjSjuINY7F4jfJzv8SP+YzlI/Y1teeNvnczaakCJTeFTctE
 tWYXZoqQKDLiRgrxFrTINAvXXhd04=
X-Google-Smtp-Source: AGHT+IFAbMBm6dWAx83oIceO9hqxbaWt6rx2HN5bScfBaI9Rkk2Iy1bZ5As931JcWhaOvf5+ElVWEHB6uOlBw254atc=
X-Received: by 2002:a2e:b61a:0:b0:30b:fe62:2329 with SMTP id
 38308e7fff4ca-30d7e21aa03mr50593531fa.11.1742905556834; Tue, 25 Mar 2025
 05:25:56 -0700 (PDT)
MIME-Version: 1.0
References: <20250325071516.1239583-1-alec.r.brown@oracle.com>
 <20250325071516.1239583-3-alec.r.brown@oracle.com>
In-Reply-To: <20250325071516.1239583-3-alec.r.brown@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 25 Mar 2025 15:25:45 +0300
X-Gm-Features: AQ5f1JpSsR2PUapLqQ9xU3wpUpHaLZM6mE4-Cd2vJQuUHs5gS8y5ciA_4yxOKV0
Message-ID: <CAEaD8JMLzHfL-7Q1y5QrRD=rGR7JLbdfQ6+vy+sZ12eX+aL9-A@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] blsuki: Check for mounted /boot in emu
To: Alec Brown <alec.r.brown@oracle.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 christopher.obbard@linaro.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>, 
 Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>, 
 Ross Philipson <ross.philipson@oracle.com>, 93sam@debian.org
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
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
Content-Type: multipart/mixed; boundary="===============2987268253676605129=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2987268253676605129==
Content-Type: multipart/alternative; boundary="00000000000097b287063129d2f8"

--00000000000097b287063129d2f8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 25 mars 2025, 10:15, Alec Brown <alec.r.brown@oracle.com> a =C3=A9c=
rit :

> Irritatingly, BLS defines paths relatives to the mountpoint of the
> filesystem which contains its snippets, not / or any other fixed
> location. So grub2-emu needs to know whether /boot is a separate
> filesystem from / and conditionally prepend a path.
>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
> ---
>  grub-core/Makefile.core.def     |  4 +++
>  grub-core/commands/blsuki.c     | 54 ++++++++++++++++++++++++++++-----
>  grub-core/osdep/linux/getroot.c |  8 +++++
>  grub-core/osdep/unix/getroot.c  | 10 ++++++
>  include/grub/emu/misc.h         |  2 +-
>  5 files changed, 70 insertions(+), 8 deletions(-)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index f3b776c0a..9a0e7bc55 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -367,6 +367,10 @@ kernel =3D {
>    emu =3D kern/emu/cache_s.S;
>    emu =3D kern/emu/hostdisk.c;
>    emu =3D osdep/unix/hostdisk.c;
> +  emu =3D osdep/relpath.c;
> +  emu =3D osdep/getroot.c;
> +  emu =3D osdep/unix/getroot.c;
> +  emu =3D osdep/devmapper/getroot.c;
>    emu =3D osdep/exec.c;
>    extra_dist =3D osdep/unix/exec.c;
>    emu =3D osdep/devmapper/hostdisk.c;
> diff --git a/grub-core/commands/blsuki.c b/grub-core/commands/blsuki.c
> index 0f77fb568..12a9a1ed1 100644
> --- a/grub-core/commands/blsuki.c
> +++ b/grub-core/commands/blsuki.c
> @@ -32,6 +32,13 @@
>  #include <grub/lib/envblk.h>
>  #include <grub/lib/vercmp.h>
>
> +#ifdef GRUB_MACHINE_EMU
> +#include <grub/emu/misc.h>
> +#define GRUB_BOOT_DEVICE "/boot"
> +#else
> +#define GRUB_BOOT_DEVICE ""
> +#endif
> +
>  GRUB_MOD_LICENSE ("GPLv3+");
>
>  #define GRUB_BLS_CONFIG_PATH "/loader/entries/"
> @@ -53,8 +60,40 @@ struct keyval
>
>  static grub_blsuki_entry_t *entries =3D NULL;
>
> +/*
> + * Cache probing in blsuki_update_boot_device(). Used for linux entry
> also.
> + */
> +static int separate_boot =3D -1;
>

On non-emu it's an unused static. It might trigger a warning. I'd prefer
this to be inside ifdef.

+
>  #define FOR_BLSUKI_ENTRIES(var) FOR_LIST_ELEMENTS (var, entries)
>
> +/*
> + * BLS appears to make paths relative to the filesystem that snippets ar=
e
> + * on, not /.  Attempt to cope.
> + */
> +static char *blsuki_update_boot_device (char *tmp)
> +{
> +#ifdef GRUB_MACHINE_EMU
> +  char *ret;
> +
> +  if (separate_boot !=3D -1)
> +    goto probed;
> +
> +  separate_boot =3D 0;
> +
> +  ret =3D grub_make_system_path_relative_to_its_root (GRUB_BOOT_DEVICE);
> +
> +  if (ret !=3D NULL)
> +    separate_boot =3D 1;
>
Are you sure that !=3D NULL is the right check? It looks like it should be
strcmp with "/". How do you get a NULL here? Shouldn't happen if the path
exists.

> +
> + probed:
> +  if (!separate_boot)
> +    return grub_stpcpy (tmp, " ");
> +#endif
> +
> +  return grub_stpcpy (tmp, " " GRUB_BOOT_DEVICE);
> +}
> +
>  static grub_err_t
>  blsuki_add_keyval (grub_blsuki_entry_t *entry, char *key, char *val)
>  {
> @@ -645,7 +684,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)
>
>        for (i =3D 0; early_initrds !=3D NULL && early_initrds[i] !=3D NUL=
L; i++)
>         {
> -         if (grub_add (initrd_size, sizeof (" "), &initrd_size) ||
> +         if (grub_add (initrd_size, sizeof (" " GRUB_BOOT_DEVICE),
> &initrd_size) ||
>               grub_add (initrd_size, grub_strlen (initrd_prefix),
> &initrd_size) ||
>               grub_add (initrd_size, grub_strlen (early_initrds[i]),
> &initrd_size) ||
>               grub_add (initrd_size, 1, &initrd_size))
> @@ -657,7 +696,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)
>
>        for (i =3D 0; initrds !=3D NULL && initrds[i] !=3D NULL; i++)
>         {
> -         if (grub_add (initrd_size, sizeof (" "), &initrd_size) ||
> +         if (grub_add (initrd_size, sizeof (" " GRUB_BOOT_DEVICE),
> &initrd_size) ||
>               grub_add (initrd_size, grub_strlen (initrds[i]),
> &initrd_size) ||
>               grub_add (initrd_size, 1, &initrd_size))
>             {
> @@ -683,7 +722,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)
>        for (i =3D 0; early_initrds !=3D NULL && early_initrds[i] !=3D NUL=
L; i++)
>         {
>           grub_dprintf ("blsuki", "adding early initrd %s\n",
> early_initrds[i]);
> -         tmp =3D grub_stpcpy (tmp, " ");
> +         tmp =3D blsuki_update_boot_device (tmp);
>           tmp =3D grub_stpcpy (tmp, initrd_prefix);
>           tmp =3D grub_stpcpy (tmp, early_initrds[i]);
>           grub_free (early_initrds[i]);
> @@ -692,7 +731,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)
>        for (i =3D 0; initrds !=3D NULL && initrds[i] !=3D NULL; i++)
>         {
>           grub_dprintf ("blsuki", "adding initrd %s\n", initrds[i]);
> -         tmp =3D grub_stpcpy (tmp, " ");
> +         tmp =3D blsuki_update_boot_device (tmp);
>           tmp =3D grub_stpcpy (tmp, initrds[i]);
>         }
>        tmp =3D grub_stpcpy (tmp, "\n");
> @@ -711,7 +750,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)
>             }
>         }
>
> -      if (grub_add (sizeof ("devicetree "), grub_strlen (devicetree),
> &dt_size) ||
> +      if (grub_add (sizeof ("devicetree " GRUB_BOOT_DEVICE), grub_strlen
> (devicetree), &dt_size) ||
>           grub_add (dt_size, 1, &dt_size))
>         {
>           grub_error (GRUB_ERR_OUT_OF_RANGE, "overflow detected
> calculating device tree buffer size");
> @@ -735,7 +774,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)
>         }
>        tmp =3D dt;
>        tmp =3D grub_stpcpy (dt, "devicetree");
> -      tmp =3D grub_stpcpy (tmp, " ");
> +      tmp =3D blsuki_update_boot_device (tmp);
>        if (add_dt_prefix =3D=3D true)
>         tmp =3D grub_stpcpy (tmp, prefix);
>        tmp =3D grub_stpcpy (tmp, devicetree);
> @@ -748,9 +787,10 @@ bls_create_entry (grub_blsuki_entry_t *entry)
>
>    sdval =3D grub_env_get ("save_default");
>    savedefault =3D ((NULL !=3D sdval) && (grub_strcmp (sdval, "true") =3D=
=3D 0));
> -  src =3D grub_xasprintf ("%slinux %s%s%s\n"
> +  src =3D grub_xasprintf ("%slinux %s%s%s%s\n"
>                         "%s%s",
>                         savedefault ? "savedefault\n" : "",
> +                       separate_boot ? GRUB_BOOT_DEVICE : "",
>                         clinux, options ? " " : "", options ? options : "=
",
>                         initrd ? initrd : "", dt ? dt : "");
>
> diff --git a/grub-core/osdep/linux/getroot.c
> b/grub-core/osdep/linux/getroot.c
> index 527d4f0c5..2fc212276 100644
> --- a/grub-core/osdep/linux/getroot.c
> +++ b/grub-core/osdep/linux/getroot.c
> @@ -131,6 +131,7 @@ struct mountinfo_entry
>    char fstype[ESCAPED_PATH_MAX + 1], device[ESCAPED_PATH_MAX + 1];
>  };
>
> +#ifdef GRUB_UTIL
>  static char **
>  grub_util_raid_getmembers (const char *name, int bootable)
>  {
> @@ -191,6 +192,7 @@ grub_util_raid_getmembers (const char *name, int
> bootable)
>
>    return devicelist;
>  }
> +#endif
>
>  /* Statting something on a btrfs filesystem always returns a virtual
> device
>     major/minor pair rather than the real underlying device, because btrf=
s
> @@ -579,6 +581,7 @@ out:
>    return ret;
>  }
>
> +#ifdef GRUB_UTIL
>  static char *
>  get_mdadm_uuid (const char *os_dev)
>  {
> @@ -636,6 +639,7 @@ out:
>
>    return name;
>  }
> +#endif
>
>  static int
>  grub_util_is_imsm (const char *os_dev)
> @@ -968,6 +972,7 @@ grub_util_part_to_disk (const char *os_dev, struct
> stat *st,
>    return path;
>  }
>
> +#ifdef GRUB_UTIL
>  static char *
>  grub_util_get_raid_grub_dev (const char *os_dev)
>  {
> @@ -1070,6 +1075,7 @@ grub_util_get_raid_grub_dev (const char *os_dev)
>    }
>    return grub_dev;
>  }
> +#endif
>
>  enum grub_dev_abstraction_types
>  grub_util_get_dev_abstraction_os (const char *os_dev)
> @@ -1086,6 +1092,7 @@ grub_util_get_dev_abstraction_os (const char *os_de=
v)
>    return GRUB_DEV_ABSTRACTION_NONE;
>  }
>
> +#ifdef GRUB_UTIL
>  int
>  grub_util_pull_device_os (const char *os_dev,
>                           enum grub_dev_abstraction_types ab)
> @@ -1142,6 +1149,7 @@ grub_util_get_grub_dev_os (const char *os_dev)
>
>    return grub_dev;
>  }
> +#endif
>
>  char *
>  grub_make_system_path_relative_to_its_root_os (const char *path)
> diff --git a/grub-core/osdep/unix/getroot.c
> b/grub-core/osdep/unix/getroot.c
> index c7aa202ab..1380638d3 100644
> --- a/grub-core/osdep/unix/getroot.c
> +++ b/grub-core/osdep/unix/getroot.c
> @@ -17,6 +17,14 @@
>   */
>
>  #include <config.h>
> +#undef _GL_INLINE_HEADER_BEGIN
> +#undef _GL_INLINE_HEADER_END
> +#undef _GL_GNUC_PREREQ
> +#undef _GL_ATTRIBUTE_COLD
> +#undef _GL_ATTRIBUTE_CONST
> +#undef _GL_ATTRIBUTE_DEALLOC
> +#undef _GL_ATTRIBUTE_FALLTHROUGH
> +#undef _GL_ATTRIBUTE_MALLOC
>  #include <config-util.h>
>
>  #include <sys/stat.h>
> @@ -566,6 +574,7 @@ grub_guess_root_devices (const char *dir_in)
>
>  #endif
>
> +#ifdef GRUB_UTIL
>  void
>  grub_util_pull_lvm_by_command (const char *os_dev)
>  {
> @@ -662,6 +671,7 @@ out:
>    free (buf);
>    free (vgid);
>  }
> +#endif
>
>  /* ZFS has similar problems to those of btrfs (see above).  */
>  void
> diff --git a/include/grub/emu/misc.h b/include/grub/emu/misc.h
> index fefbec499..542f4c18d 100644
> --- a/include/grub/emu/misc.h
> +++ b/include/grub/emu/misc.h
> @@ -39,7 +39,7 @@ void grub_fini_all (void);
>  void grub_find_zpool_from_dir (const char *dir,
>                                char **poolname, char **poolfs);
>
> -char *grub_make_system_path_relative_to_its_root (const char *path)
> +char * EXPORT_FUNC(grub_make_system_path_relative_to_its_root) (const
> char *path)
>   WARN_UNUSED_RESULT;
>  int
>  grub_util_device_is_mapped (const char *dev);
> --
> 2.27.0
>
>

--00000000000097b287063129d2f8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Le mar. 25 mars 2025, 10:15, Ale=
c Brown &lt;<a href=3D"mailto:alec.r.brown@oracle.com">alec.r.brown@oracle.=
com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Irr=
itatingly, BLS defines paths relatives to the mountpoint of the<br>
filesystem which contains its snippets, not / or any other fixed<br>
location. So grub2-emu needs to know whether /boot is a separate<br>
filesystem from / and conditionally prepend a path.<br>
<br>
Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com" ta=
rget=3D"_blank" rel=3D"noreferrer">rharwood@redhat.com</a>&gt;<br>
Signed-off-by: Alec Brown &lt;<a href=3D"mailto:alec.r.brown@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">alec.r.brown@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0|=C2=A0 4 +++<br>
=C2=A0grub-core/commands/blsuki.c=C2=A0 =C2=A0 =C2=A0| 54 +++++++++++++++++=
+++++++++++-----<br>
=C2=A0grub-core/osdep/linux/getroot.c |=C2=A0 8 +++++<br>
=C2=A0grub-core/osdep/unix/getroot.c=C2=A0 | 10 ++++++<br>
=C2=A0include/grub/emu/misc.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 2 +-=
<br>
=C2=A05 files changed, 70 insertions(+), 8 deletions(-)<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index f3b776c0a..9a0e7bc55 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -367,6 +367,10 @@ kernel =3D {<br>
=C2=A0 =C2=A0emu =3D kern/emu/cache_s.S;<br>
=C2=A0 =C2=A0emu =3D kern/emu/hostdisk.c;<br>
=C2=A0 =C2=A0emu =3D osdep/unix/hostdisk.c;<br>
+=C2=A0 emu =3D osdep/relpath.c;<br>
+=C2=A0 emu =3D osdep/getroot.c;<br>
+=C2=A0 emu =3D osdep/unix/getroot.c;<br>
+=C2=A0 emu =3D osdep/devmapper/getroot.c;<br>
=C2=A0 =C2=A0emu =3D osdep/exec.c;<br>
=C2=A0 =C2=A0extra_dist =3D osdep/unix/exec.c;<br>
=C2=A0 =C2=A0emu =3D osdep/devmapper/hostdisk.c;<br>
diff --git a/grub-core/commands/blsuki.c b/grub-core/commands/blsuki.c<br>
index 0f77fb568..12a9a1ed1 100644<br>
--- a/grub-core/commands/blsuki.c<br>
+++ b/grub-core/commands/blsuki.c<br>
@@ -32,6 +32,13 @@<br>
=C2=A0#include &lt;grub/lib/envblk.h&gt;<br>
=C2=A0#include &lt;grub/lib/vercmp.h&gt;<br>
<br>
+#ifdef GRUB_MACHINE_EMU<br>
+#include &lt;grub/emu/misc.h&gt;<br>
+#define GRUB_BOOT_DEVICE &quot;/boot&quot;<br>
+#else<br>
+#define GRUB_BOOT_DEVICE &quot;&quot;<br>
+#endif<br>
+<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
=C2=A0#define GRUB_BLS_CONFIG_PATH &quot;/loader/entries/&quot;<br>
@@ -53,8 +60,40 @@ struct keyval<br>
<br>
=C2=A0static grub_blsuki_entry_t *entries =3D NULL;<br>
<br>
+/*<br>
+ * Cache probing in blsuki_update_boot_device(). Used for linux entry also=
.<br>
+ */<br>
+static int separate_boot =3D -1;<br></blockquote></div></div><div dir=3D"a=
uto"><br></div><div dir=3D"auto">On non-emu it&#39;s an unused static. It m=
ight trigger a warning. I&#39;d prefer this to be inside ifdef.</div><div d=
ir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quo=
te_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
+<br>
=C2=A0#define FOR_BLSUKI_ENTRIES(var) FOR_LIST_ELEMENTS (var, entries)<br>
<br>
+/*<br>
+ * BLS appears to make paths relative to the filesystem that snippets are<=
br>
+ * on, not /.=C2=A0 Attempt to cope.<br>
+ */<br>
+static char *blsuki_update_boot_device (char *tmp)<br>
+{<br>
+#ifdef GRUB_MACHINE_EMU<br>
+=C2=A0 char *ret;<br>
+<br>
+=C2=A0 if (separate_boot !=3D -1)<br>
+=C2=A0 =C2=A0 goto probed;<br>
+<br>
+=C2=A0 separate_boot =3D 0;<br>
+<br>
+=C2=A0 ret =3D grub_make_system_path_relative_to_its_root (GRUB_BOOT_DEVIC=
E);<br>
+<br>
+=C2=A0 if (ret !=3D NULL)<br>
+=C2=A0 =C2=A0 separate_boot =3D 1;<br></blockquote></div></div><div dir=3D=
"auto">Are you sure that !=3D NULL is the right check? It looks like it sho=
uld be strcmp with &quot;/&quot;. How do you get a NULL here? Shouldn&#39;t=
 happen if the path exists.</div><div dir=3D"auto"><div class=3D"gmail_quot=
e gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+<br>
+ probed:<br>
+=C2=A0 if (!separate_boot)<br>
+=C2=A0 =C2=A0 return grub_stpcpy (tmp, &quot; &quot;);<br>
+#endif<br>
+<br>
+=C2=A0 return grub_stpcpy (tmp, &quot; &quot; GRUB_BOOT_DEVICE);<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0blsuki_add_keyval (grub_blsuki_entry_t *entry, char *key, char *val)<=
br>
=C2=A0{<br>
@@ -645,7 +684,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; early_initrds !=3D NULL &amp;&amp;=
 early_initrds[i] !=3D NULL; i++)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_add (initrd_size, sizeof (&quot=
; &quot;), &amp;initrd_size) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_add (initrd_size, sizeof (&quot=
; &quot; GRUB_BOOT_DEVICE), &amp;initrd_size) ||<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_add (initrd_size, gru=
b_strlen (initrd_prefix), &amp;initrd_size) ||<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_add (initrd_size, gru=
b_strlen (early_initrds[i]), &amp;initrd_size) ||<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_add (initrd_size, 1, =
&amp;initrd_size))<br>
@@ -657,7 +696,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; initrds !=3D NULL &amp;&amp; initr=
ds[i] !=3D NULL; i++)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_add (initrd_size, sizeof (&quot=
; &quot;), &amp;initrd_size) ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_add (initrd_size, sizeof (&quot=
; &quot; GRUB_BOOT_DEVICE), &amp;initrd_size) ||<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_add (initrd_size, gru=
b_strlen (initrds[i]), &amp;initrd_size) ||<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_add (initrd_size, 1, =
&amp;initrd_size))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -683,7 +722,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; early_initrds !=3D NULL &amp;&amp;=
 early_initrds[i] !=3D NULL; i++)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;blsuki&quot;, &quot;=
adding early initrd %s\n&quot;, early_initrds[i]);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (tmp, &quot; &quot;)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D blsuki_update_boot_device (tmp);=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, initrd_prefix)=
;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, early_initrds[=
i]);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free (early_initrds[i]);<br>
@@ -692,7 +731,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; initrds !=3D NULL &amp;&amp; initr=
ds[i] !=3D NULL; i++)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;blsuki&quot;, &quot;=
adding initrd %s\n&quot;, initrds[i]);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (tmp, &quot; &quot;)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D blsuki_update_boot_device (tmp);=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, initrds[i]);<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (tmp, &quot;\n&quot;);<br>
@@ -711,7 +750,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 if (grub_add (sizeof (&quot;devicetree &quot;), grub_=
strlen (devicetree), &amp;dt_size) ||<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_add (sizeof (&quot;devicetree &quot; GRUB_BO=
OT_DEVICE), grub_strlen (devicetree), &amp;dt_size) ||<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_add (dt_size, 1, &amp;dt_size))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_OUT_OF_RANGE, &quot=
;overflow detected calculating device tree buffer size&quot;);<br>
@@ -735,7 +774,7 @@ bls_create_entry (grub_blsuki_entry_t *entry)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D dt;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (dt, &quot;devicetree&quot;)=
;<br>
-=C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, &quot; &quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 tmp =3D blsuki_update_boot_device (tmp);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (add_dt_prefix =3D=3D true)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 tmp =3D grub_stpcpy (tmp, prefix);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D grub_stpcpy (tmp, devicetree);<br>
@@ -748,9 +787,10 @@ bls_create_entry (grub_blsuki_entry_t *entry)<br>
<br>
=C2=A0 =C2=A0sdval =3D grub_env_get (&quot;save_default&quot;);<br>
=C2=A0 =C2=A0savedefault =3D ((NULL !=3D sdval) &amp;&amp; (grub_strcmp (sd=
val, &quot;true&quot;) =3D=3D 0));<br>
-=C2=A0 src =3D grub_xasprintf (&quot;%slinux %s%s%s\n&quot;<br>
+=C2=A0 src =3D grub_xasprintf (&quot;%slinux %s%s%s%s\n&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;%s%s&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 savedefault ? &quot;savedefault\n&quot; : &quot;&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0separate_boot ? GRUB_BOOT_DEVICE : &quot;&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 clinux, options ? &quot; &quot; : &quot;&quot;, options ? option=
s : &quot;&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 initrd ? initrd : &quot;&quot;, dt ? dt : &quot;&quot;);<br>
<br>
diff --git a/grub-core/osdep/linux/getroot.c b/grub-core/osdep/linux/getroo=
t.c<br>
index 527d4f0c5..2fc212276 100644<br>
--- a/grub-core/osdep/linux/getroot.c<br>
+++ b/grub-core/osdep/linux/getroot.c<br>
@@ -131,6 +131,7 @@ struct mountinfo_entry<br>
=C2=A0 =C2=A0char fstype[ESCAPED_PATH_MAX + 1], device[ESCAPED_PATH_MAX + 1=
];<br>
=C2=A0};<br>
<br>
+#ifdef GRUB_UTIL<br>
=C2=A0static char **<br>
=C2=A0grub_util_raid_getmembers (const char *name, int bootable)<br>
=C2=A0{<br>
@@ -191,6 +192,7 @@ grub_util_raid_getmembers (const char *name, int bootab=
le)<br>
<br>
=C2=A0 =C2=A0return devicelist;<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0/* Statting something on a btrfs filesystem always returns a virtual =
device<br>
=C2=A0 =C2=A0 major/minor pair rather than the real underlying device, beca=
use btrfs<br>
@@ -579,6 +581,7 @@ out:<br>
=C2=A0 =C2=A0return ret;<br>
=C2=A0}<br>
<br>
+#ifdef GRUB_UTIL<br>
=C2=A0static char *<br>
=C2=A0get_mdadm_uuid (const char *os_dev)<br>
=C2=A0{<br>
@@ -636,6 +639,7 @@ out:<br>
<br>
=C2=A0 =C2=A0return name;<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0static int<br>
=C2=A0grub_util_is_imsm (const char *os_dev)<br>
@@ -968,6 +972,7 @@ grub_util_part_to_disk (const char *os_dev, struct stat=
 *st,<br>
=C2=A0 =C2=A0return path;<br>
=C2=A0}<br>
<br>
+#ifdef GRUB_UTIL<br>
=C2=A0static char *<br>
=C2=A0grub_util_get_raid_grub_dev (const char *os_dev)<br>
=C2=A0{<br>
@@ -1070,6 +1075,7 @@ grub_util_get_raid_grub_dev (const char *os_dev)<br>
=C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0return grub_dev;<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0enum grub_dev_abstraction_types<br>
=C2=A0grub_util_get_dev_abstraction_os (const char *os_dev)<br>
@@ -1086,6 +1092,7 @@ grub_util_get_dev_abstraction_os (const char *os_dev)=
<br>
=C2=A0 =C2=A0return GRUB_DEV_ABSTRACTION_NONE;<br>
=C2=A0}<br>
<br>
+#ifdef GRUB_UTIL<br>
=C2=A0int<br>
=C2=A0grub_util_pull_device_os (const char *os_dev,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 enum grub_dev_abstraction_types ab)<br>
@@ -1142,6 +1149,7 @@ grub_util_get_grub_dev_os (const char *os_dev)<br>
<br>
=C2=A0 =C2=A0return grub_dev;<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0char *<br>
=C2=A0grub_make_system_path_relative_to_its_root_os (const char *path)<br>
diff --git a/grub-core/osdep/unix/getroot.c b/grub-core/osdep/unix/getroot.=
c<br>
index c7aa202ab..1380638d3 100644<br>
--- a/grub-core/osdep/unix/getroot.c<br>
+++ b/grub-core/osdep/unix/getroot.c<br>
@@ -17,6 +17,14 @@<br>
=C2=A0 */<br>
<br>
=C2=A0#include &lt;config.h&gt;<br>
+#undef _GL_INLINE_HEADER_BEGIN<br>
+#undef _GL_INLINE_HEADER_END<br>
+#undef _GL_GNUC_PREREQ<br>
+#undef _GL_ATTRIBUTE_COLD<br>
+#undef _GL_ATTRIBUTE_CONST<br>
+#undef _GL_ATTRIBUTE_DEALLOC<br>
+#undef _GL_ATTRIBUTE_FALLTHROUGH<br>
+#undef _GL_ATTRIBUTE_MALLOC<br>
=C2=A0#include &lt;config-util.h&gt;<br>
<br>
=C2=A0#include &lt;sys/stat.h&gt;<br>
@@ -566,6 +574,7 @@ grub_guess_root_devices (const char *dir_in)<br>
<br>
=C2=A0#endif<br>
<br>
+#ifdef GRUB_UTIL<br>
=C2=A0void<br>
=C2=A0grub_util_pull_lvm_by_command (const char *os_dev)<br>
=C2=A0{<br>
@@ -662,6 +671,7 @@ out:<br>
=C2=A0 =C2=A0free (buf);<br>
=C2=A0 =C2=A0free (vgid);<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0/* ZFS has similar problems to those of btrfs (see above).=C2=A0 */<b=
r>
=C2=A0void<br>
diff --git a/include/grub/emu/misc.h b/include/grub/emu/misc.h<br>
index fefbec499..542f4c18d 100644<br>
--- a/include/grub/emu/misc.h<br>
+++ b/include/grub/emu/misc.h<br>
@@ -39,7 +39,7 @@ void grub_fini_all (void);<br>
=C2=A0void grub_find_zpool_from_dir (const char *dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char **poolname, char **poolfs);<br>
<br>
-char *grub_make_system_path_relative_to_its_root (const char *path)<br>
+char * EXPORT_FUNC(grub_make_system_path_relative_to_its_root) (const char=
 *path)<br>
=C2=A0 WARN_UNUSED_RESULT;<br>
=C2=A0int<br>
=C2=A0grub_util_device_is_mapped (const char *dev);<br>
-- <br>
2.27.0<br>
<br>
</blockquote></div></div></div>

--00000000000097b287063129d2f8--


--===============2987268253676605129==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2987268253676605129==--

