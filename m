Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 43B42CED270
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 07:15:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sy4RF-0000yd-9I; Tue, 08 Oct 2024 03:15:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy4RD-0000xc-Kt
 for grub-devel@gnu.org; Tue, 08 Oct 2024 03:15:19 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy4R9-0000Ut-Uv
 for grub-devel@gnu.org; Tue, 08 Oct 2024 03:15:18 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2fac187eef2so62210781fa.3
 for <grub-devel@gnu.org>; Tue, 08 Oct 2024 00:15:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728371709; x=1728976509; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=SacAR3sBiGy2CyHtcjn3/ULjwn0LOgvFJ5NAEEEAgE8=;
 b=mTnrEeHRVMsJMOGwQZGTvvgVbgQbIuMxsjsHsGNQa3kdg7jp3qJzKnGRJMqSnFURnl
 Sdga9JEeun5jNcl9nXFy377e8ztyiEXiLoNB4BMXQc18Rwef6WFvLoyNshIeAAcu54WF
 s5JwPaeL7Oa+WQvyTz/PxGW8SsoVGhKN0lRAmuj3Zg32Qq15jViUCehyT+L7g0Fq7/g5
 5+JPBlUzwuIn4S87mn4vAy/Menw29eMoBh9sy4KHrNA108Z/07LvO/k34LJWwJs2gISK
 CIy+3U0npKF7s7p/1rImI4rK/TIvHQvsKlLW6Z5T+Gz/m+VfAYdY1E3Raf5UduFsJYs2
 w4jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728371709; x=1728976509;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=SacAR3sBiGy2CyHtcjn3/ULjwn0LOgvFJ5NAEEEAgE8=;
 b=cU1gA7kU/6nETlIa2eTVQWI5kOyhh7HTgTfqbhLZzSS4Fst9PupYufcL2XGxaNxQjA
 SfZJu2aBXm6Sungu0EcMfybfDW+RNyNyQwqwHED20w3Ne1cptxYIeXBO5UTVSgzD3Aip
 sEqBkz5eDR7bV8jpQ054hPvcxgPRGp78+L2TP2FQcl+c6vh/mm+2EF2J7ooYBreqOs9C
 c42uw0V50zhg5euosukGMkH0cLWRZEKmWvGBp2rwkTxyHtY0j20USFsi4WHtS2t0QlhB
 ML5/2/nXcrbfpuBoutRCsjL1QUnblH/VTL1FhYc5FhNlTgwv3blLWvhfAepidO4WUISV
 xnsA==
X-Gm-Message-State: AOJu0YwET42CmSnQ1BIet1v2Y88jsKpwiaOEGi27lUqBBbCszsHq8Xyn
 VJS3ajFfI/aNt9aHd8wWPNg9zxIdbL6VHiQ/mStWjSTMiBMsIadbAFjFz9txKCqcdh7b9DSeL42
 McO+njZQKOQlgSmB5weygnhCfB+1/ZYkH
X-Google-Smtp-Source: AGHT+IFShJwSWf1e0Y7ZgF0NpY33RZ50ljxzosrZdTwIy1UXZZIiG4iwYrSV39JarH8Fy+CRbdHd5fIR3maPWuxVwQA=
X-Received: by 2002:a2e:be9e:0:b0:2f9:cf71:363a with SMTP id
 38308e7fff4ca-2faf3c721a8mr72279791fa.23.1728371708823; Tue, 08 Oct 2024
 00:15:08 -0700 (PDT)
MIME-Version: 1.0
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-15-lsandova@redhat.com>
 <CAEaD8JNG=VJo8wshx_CGz+LCuLadQ2aVVvy2XcqBEQLZr5pwfQ@mail.gmail.com>
 <kewuiqbt26g6xfv6fe3wtfflpqy7ltwf6akyfj3gwuzykp5b34@25xmdjdxoihf>
In-Reply-To: <kewuiqbt26g6xfv6fe3wtfflpqy7ltwf6akyfj3gwuzykp5b34@25xmdjdxoihf>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 8 Oct 2024 10:14:59 +0300
Message-ID: <CAEaD8JNU7Nzya9b5JN8NTGxRWyV8ZYsv-p9zBX9DaxvacxrVFQ@mail.gmail.com>
Subject: Re: [PATCH v1 31/37] btrfs: grub2-btrfs-04-grub2-install
To: The development of GNU GRUB <grub-devel@gnu.org>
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
Content-Type: multipart/mixed; boundary="===============3704372988518318131=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3704372988518318131==
Content-Type: multipart/alternative; boundary="000000000000be8edd0623f1e5f9"

--000000000000be8edd0623f1e5f9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 8 oct. 2024, 09:53, Michael Chang via Grub-devel <grub-devel@gnu.or=
g>
a =C3=A9crit :

> On Tue, Oct 08, 2024 at 08:07:17AM GMT, Vladimir 'phcoder' Serbinenko
> wrote:
> > Again, what do you try to achieve? Why aren't absolute paths enough?
>
> The absolute path does not align with the default subvolume. As a
> result, after running btrfs set-default <SUBVOLID>, the system does not
> boot the new default subvolume as expected. Instead, it continues to
> boot from a fixed subvolume.
>
Yes, this is the intended behavior. When you change mount points or mount
options they are not propagated either. We can have a command to retrieve
default subvolume:
btrfs_default_subvolume --set=3Dsubvol /
linux /$subvol/boot/vmlinuz
This way you can still e.g. do operations with different subvols like:
if cmp /$subvol/grub.cfg /vol2/grub.cfg; then
...
fi

>
> Thanks,
> Michael
>
> >
> > Le lun. 7 oct. 2024, 21:23, Leo Sandoval <lsandova@redhat.com> a =C3=A9=
crit :
> >
> > > From: Michael Chang <mchang@suse.com>
> > >
> > > Signed-off-by: Michael Chang <mchang@suse.com>
> > > Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> > > ---
> > >  grub-core/osdep/linux/getroot.c |  7 +++++++
> > >  grub-core/osdep/unix/config.c   | 17 +++++++++++++++--
> > >  include/grub/emu/config.h       |  1 +
> > >  util/config.c                   | 10 ++++++++++
> > >  util/grub-install.c             | 14 ++++++++++++++
> > >  util/grub-mkrelpath.c           |  6 ++++++
> > >  6 files changed, 53 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/grub-core/osdep/linux/getroot.c
> > > b/grub-core/osdep/linux/getroot.c
> > > index 7dd775d2a..7c29b3523 100644
> > > --- a/grub-core/osdep/linux/getroot.c
> > > +++ b/grub-core/osdep/linux/getroot.c
> > > @@ -373,6 +373,7 @@ get_btrfs_fs_prefix (const char *mount_path)
> > >    return NULL;
> > >  }
> > >
> > > +int use_relative_path_on_btrfs =3D 0;
> > >
> > >  char **
> > >  grub_find_root_devices_from_mountinfo (const char *dir, char
> **relroot)
> > > @@ -516,6 +517,12 @@ again:
> > >         {
> > >           ret =3D grub_find_root_devices_from_btrfs (dir);
> > >           fs_prefix =3D get_btrfs_fs_prefix (entries[i].enc_path);
> > > +         if (use_relative_path_on_btrfs)
> > > +           {
> > > +             if (fs_prefix)
> > > +               free (fs_prefix);
> > > +             fs_prefix =3D xstrdup ("/");
> > > +           }
> > >         }
> > >        else if (!retry && grub_strcmp (entries[i].fstype, "autofs") =
=3D=3D
> 0)
> > >         {
> > > diff --git a/grub-core/osdep/unix/config.c
> b/grub-core/osdep/unix/config.c
> > > index 0b1f7618d..0ce0e309a 100644
> > > --- a/grub-core/osdep/unix/config.c
> > > +++ b/grub-core/osdep/unix/config.c
> > > @@ -82,6 +82,19 @@ grub_util_load_config (struct grub_util_config *cf=
g)
> > >    if (v)
> > >      cfg->grub_distributor =3D xstrdup (v);
> > >
> > > +  v =3D getenv ("SUSE_BTRFS_SNAPSHOT_BOOTING");
> > > +  if (v)
> > > +    {
> > > +      if (grub_strncmp(v, "true", sizeof ("true") - 1) =3D=3D 0)
> > > +        {
> > > +          cfg->is_suse_btrfs_snapshot_enabled =3D 1;
> > > +        }
> > > +      else
> > > +        {
> > > +          cfg->is_suse_btrfs_snapshot_enabled =3D 0;
> > > +        }
> > > +    }
> > > +
> > >    cfgfile =3D grub_util_get_config_filename ();
> > >    if (!grub_util_is_regular (cfgfile))
> > >      return;
> > > @@ -105,8 +118,8 @@ grub_util_load_config (struct grub_util_config
> *cfg)
> > >        *ptr++ =3D *iptr;
> > >      }
> > >
> > > -  strcpy (ptr, "'; printf
> > > \"GRUB_ENABLE_CRYPTODISK=3D%s\\nGRUB_DISTRIBUTOR=3D%s\\n\" "
> > > -         "\"$GRUB_ENABLE_CRYPTODISK\" \"$GRUB_DISTRIBUTOR\"");
> > > +  strcpy (ptr, "'; printf
> > >
> \"GRUB_ENABLE_CRYPTODISK=3D%s\\nGRUB_DISTRIBUTOR=3D%s\\nSUSE_BTRFS_SNAPSH=
OT_BOOTING=3D%s\\n\"
> > > "
> > > +         "\"$GRUB_ENABLE_CRYPTODISK\" \"$GRUB_DISTRIBUTOR\"
> > > \"$SUSE_BTRFS_SNAPSHOT_BOOTING\"");
> > >
> > >    argv[2] =3D script;
> > >    argv[3] =3D '\0';
> > > diff --git a/include/grub/emu/config.h b/include/grub/emu/config.h
> > > index 875d5896c..c9a7e5f4a 100644
> > > --- a/include/grub/emu/config.h
> > > +++ b/include/grub/emu/config.h
> > > @@ -37,6 +37,7 @@ struct grub_util_config
> > >  {
> > >    int is_cryptodisk_enabled;
> > >    char *grub_distributor;
> > > +  int is_suse_btrfs_snapshot_enabled;
> > >  };
> > >
> > >  void
> > > diff --git a/util/config.c b/util/config.c
> > > index ebcdd8f5e..f044a880a 100644
> > > --- a/util/config.c
> > > +++ b/util/config.c
> > > @@ -42,6 +42,16 @@ grub_util_parse_config (FILE *f, struct
> > > grub_util_config *cfg, int simple)
> > >             cfg->is_cryptodisk_enabled =3D 1;
> > >           continue;
> > >         }
> > > +      if (grub_strncmp (ptr, "SUSE_BTRFS_SNAPSHOT_BOOTING=3D",
> > > +                       sizeof ("SUSE_BTRFS_SNAPSHOT_BOOTING=3D") - 1=
)
> =3D=3D 0)
> > > +       {
> > > +         ptr +=3D sizeof ("SUSE_BTRFS_SNAPSHOT_BOOTING=3D") - 1;
> > > +         if (*ptr =3D=3D '"' || *ptr =3D=3D '\'')
> > > +           ptr++;
> > > +         if (grub_strncmp(ptr, "true", sizeof ("true") - 1) =3D=3D 0=
)
> > > +           cfg->is_suse_btrfs_snapshot_enabled =3D 1;
> > > +         continue;
> > > +       }
> > >        if (grub_strncmp (ptr, "GRUB_DISTRIBUTOR=3D",
> > >                         sizeof ("GRUB_DISTRIBUTOR=3D") - 1) =3D=3D 0)
> > >         {
> > > diff --git a/util/grub-install.c b/util/grub-install.c
> > > index 7dc5657bb..ec3ed4967 100644
> > > --- a/util/grub-install.c
> > > +++ b/util/grub-install.c
> > > @@ -843,6 +843,8 @@ try_open (const char *path)
> > >  }
> > >  #endif
> > >
> > > +extern int use_relative_path_on_btrfs;
> > > +
> > >  int
> > >  main (int argc, char *argv[])
> > >  {
> > > @@ -876,6 +878,9 @@ main (int argc, char *argv[])
> > >
> > >    grub_util_load_config (&config);
> > >
> > > +  if (config.is_suse_btrfs_snapshot_enabled)
> > > +    use_relative_path_on_btrfs =3D 1;
> > > +
> > >    if (!bootloader_id && config.grub_distributor)
> > >      {
> > >        char *ptr;
> > > @@ -1366,6 +1371,15 @@ main (int argc, char *argv[])
> > >        relative_grubdir =3D xstrdup ("/");
> > >      }
> > >
> > > +  if (config.is_suse_btrfs_snapshot_enabled
> > > +      && grub_strncmp(grub_fs->name, "btrfs", sizeof ("btrfs") - 1)
> =3D=3D 0)
> > > +    {
> > > +      if (!load_cfg_f)
> > > +        load_cfg_f =3D grub_util_fopen (load_cfg, "wb");
> > > +      have_load_cfg =3D 1;
> > > +      fprintf (load_cfg_f, "set btrfs_relative_path=3D'y'\n");
> > > +    }
> > > +
> > >    char *prefix_drive =3D NULL;
> > >    char *install_drive =3D NULL;
> > >
> > > diff --git a/util/grub-mkrelpath.c b/util/grub-mkrelpath.c
> > > index 47a241a39..5db7a9a7d 100644
> > > --- a/util/grub-mkrelpath.c
> > > +++ b/util/grub-mkrelpath.c
> > > @@ -40,9 +40,12 @@ struct arguments
> > >  };
> > >
> > >  static struct argp_option options[] =3D {
> > > +  {"relative",  'r', 0, 0, "use relative path on btrfs", 0},
> > >    { 0, 0, 0, 0, 0, 0 }
> > >  };
> > >
> > > +extern int use_relative_path_on_btrfs;
> > > +
> > >  static error_t
> > >  argp_parser (int key, char *arg, struct argp_state *state)
> > >  {
> > > @@ -52,6 +55,9 @@ argp_parser (int key, char *arg, struct argp_state
> > > *state)
> > >
> > >    switch (key)
> > >      {
> > > +    case 'r':
> > > +      use_relative_path_on_btrfs =3D 1;
> > > +      break;
> > >      case ARGP_KEY_ARG:
> > >        if (state->arg_num =3D=3D 0)
> > >         arguments->pathname =3D xstrdup (arg);
> > > --
> > > 2.46.2
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
>
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000be8edd0623f1e5f9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mar. 8 oct. 2024, 09:53, Michael Chang via Grub-dev=
el &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Tue, Oct 08, 2=
024 at 08:07:17AM GMT, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Again, what do you try to achieve? Why aren&#39;t absolute paths enoug=
h?<br>
<br>
The absolute path does not align with the default subvolume. As a<br>
result, after running btrfs set-default &lt;SUBVOLID&gt;, the system does n=
ot<br>
boot the new default subvolume as expected. Instead, it continues to<br>
boot from a fixed subvolume.<br></blockquote></div></div><div dir=3D"auto">=
Yes, this is the intended behavior. When you change mount points or mount o=
ptions they are not propagated either. We can have a command to retrieve de=
fault subvolume:</div><div dir=3D"auto">btrfs_default_subvolume --set=3Dsub=
vol /</div><div dir=3D"auto">linux /$subvol/boot/vmlinuz=C2=A0</div><div di=
r=3D"auto">This way you can still e.g. do operations with different subvols=
 like:</div><div dir=3D"auto">if cmp /$subvol/grub.cfg /vol2/grub.cfg; then=
</div><div dir=3D"auto">...</div><div dir=3D"auto">fi</div><div dir=3D"auto=
"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Thanks,<br>
Michael<br>
<br>
&gt; <br>
&gt; Le lun. 7 oct. 2024, 21:23, Leo Sandoval &lt;<a href=3D"mailto:lsandov=
a@redhat.com" target=3D"_blank" rel=3D"noreferrer">lsandova@redhat.com</a>&=
gt; a =C3=A9crit :<br>
&gt; <br>
&gt; &gt; From: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" target=
=3D"_blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: Michael Chang &lt;<a href=3D"mailto:mchang@suse.co=
m" target=3D"_blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
&gt; &gt; Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redh=
at.com" target=3D"_blank" rel=3D"noreferrer">rharwood@redhat.com</a>&gt;<br=
>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/osdep/linux/getroot.c |=C2=A0 7 +++++++<br>
&gt; &gt;=C2=A0 grub-core/osdep/unix/config.c=C2=A0 =C2=A0| 17 ++++++++++++=
+++--<br>
&gt; &gt;=C2=A0 include/grub/emu/config.h=C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0=
 1 +<br>
&gt; &gt;=C2=A0 util/config.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0| 10 ++++++++++<br>
&gt; &gt;=C2=A0 util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0| 14 ++++++++++++++<br>
&gt; &gt;=C2=A0 util/grub-mkrelpath.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 6 ++++++<br>
&gt; &gt;=C2=A0 6 files changed, 53 insertions(+), 2 deletions(-)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/osdep/linux/getroot.c<br>
&gt; &gt; b/grub-core/osdep/linux/getroot.c<br>
&gt; &gt; index 7dd775d2a..7c29b3523 100644<br>
&gt; &gt; --- a/grub-core/osdep/linux/getroot.c<br>
&gt; &gt; +++ b/grub-core/osdep/linux/getroot.c<br>
&gt; &gt; @@ -373,6 +373,7 @@ get_btrfs_fs_prefix (const char *mount_path)<=
br>
&gt; &gt;=C2=A0 =C2=A0 return NULL;<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt; +int use_relative_path_on_btrfs =3D 0;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 char **<br>
&gt; &gt;=C2=A0 grub_find_root_devices_from_mountinfo (const char *dir, cha=
r **relroot)<br>
&gt; &gt; @@ -516,6 +517,12 @@ again:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D grub_find_root_de=
vices_from_btrfs (dir);<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fs_prefix =3D get_btrfs_f=
s_prefix (entries[i].enc_path);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (use_relative_path_on_btrfs=
)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (fs_prefix)<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free (fs_=
prefix);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fs_prefix =3D xs=
trdup (&quot;/&quot;);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (!retry &amp;&amp; grub_strcmp=
 (entries[i].fstype, &quot;autofs&quot;) =3D=3D 0)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt; diff --git a/grub-core/osdep/unix/config.c b/grub-core/osdep/unix=
/config.c<br>
&gt; &gt; index 0b1f7618d..0ce0e309a 100644<br>
&gt; &gt; --- a/grub-core/osdep/unix/config.c<br>
&gt; &gt; +++ b/grub-core/osdep/unix/config.c<br>
&gt; &gt; @@ -82,6 +82,19 @@ grub_util_load_config (struct grub_util_config=
 *cfg)<br>
&gt; &gt;=C2=A0 =C2=A0 if (v)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 cfg-&gt;grub_distributor =3D xstrdup (v);<br>
&gt; &gt;<br>
&gt; &gt; +=C2=A0 v =3D getenv (&quot;SUSE_BTRFS_SNAPSHOT_BOOTING&quot;);<b=
r>
&gt; &gt; +=C2=A0 if (v)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_strncmp(v, &quot;true&quot;, sizeo=
f (&quot;true&quot;) - 1) =3D=3D 0)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cfg-&gt;is_suse_btrfs_snapsho=
t_enabled =3D 1;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cfg-&gt;is_suse_btrfs_snapsho=
t_enabled =3D 0;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 =C2=A0 cfgfile =3D grub_util_get_config_filename ();<br>
&gt; &gt;=C2=A0 =C2=A0 if (!grub_util_is_regular (cfgfile))<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 return;<br>
&gt; &gt; @@ -105,8 +118,8 @@ grub_util_load_config (struct grub_util_confi=
g *cfg)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 *ptr++ =3D *iptr;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt; -=C2=A0 strcpy (ptr, &quot;&#39;; printf<br>
&gt; &gt; \&quot;GRUB_ENABLE_CRYPTODISK=3D%s\\nGRUB_DISTRIBUTOR=3D%s\\n\&qu=
ot; &quot;<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\&quot;$GRUB_ENABLE_CRYP=
TODISK\&quot; \&quot;$GRUB_DISTRIBUTOR\&quot;&quot;);<br>
&gt; &gt; +=C2=A0 strcpy (ptr, &quot;&#39;; printf<br>
&gt; &gt; \&quot;GRUB_ENABLE_CRYPTODISK=3D%s\\nGRUB_DISTRIBUTOR=3D%s\\nSUSE=
_BTRFS_SNAPSHOT_BOOTING=3D%s\\n\&quot;<br>
&gt; &gt; &quot;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot;\&quot;$GRUB_ENABLE_CRYP=
TODISK\&quot; \&quot;$GRUB_DISTRIBUTOR\&quot;<br>
&gt; &gt; \&quot;$SUSE_BTRFS_SNAPSHOT_BOOTING\&quot;&quot;);<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 argv[2] =3D script;<br>
&gt; &gt;=C2=A0 =C2=A0 argv[3] =3D &#39;\0&#39;;<br>
&gt; &gt; diff --git a/include/grub/emu/config.h b/include/grub/emu/config.=
h<br>
&gt; &gt; index 875d5896c..c9a7e5f4a 100644<br>
&gt; &gt; --- a/include/grub/emu/config.h<br>
&gt; &gt; +++ b/include/grub/emu/config.h<br>
&gt; &gt; @@ -37,6 +37,7 @@ struct grub_util_config<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt;=C2=A0 =C2=A0 int is_cryptodisk_enabled;<br>
&gt; &gt;=C2=A0 =C2=A0 char *grub_distributor;<br>
&gt; &gt; +=C2=A0 int is_suse_btrfs_snapshot_enabled;<br>
&gt; &gt;=C2=A0 };<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 void<br>
&gt; &gt; diff --git a/util/config.c b/util/config.c<br>
&gt; &gt; index ebcdd8f5e..f044a880a 100644<br>
&gt; &gt; --- a/util/config.c<br>
&gt; &gt; +++ b/util/config.c<br>
&gt; &gt; @@ -42,6 +42,16 @@ grub_util_parse_config (FILE *f, struct<br>
&gt; &gt; grub_util_config *cfg, int simple)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cfg-&gt;is_cryptod=
isk_enabled =3D 1;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_strncmp (ptr, &quot;SUSE_BTRFS_SNA=
PSHOT_BOOTING=3D&quot;,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0sizeof (&quot;SUSE_BTRFS_SNAPSHOT_BOOTING=3D&quot;) - 1=
) =3D=3D 0)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr +=3D sizeof (&quot;SUSE_BT=
RFS_SNAPSHOT_BOOTING=3D&quot;) - 1;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (*ptr =3D=3D &#39;&quot;&#3=
9; || *ptr =3D=3D &#39;\&#39;&#39;)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ptr++;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strncmp(ptr, &quot;tr=
ue&quot;, sizeof (&quot;true&quot;) - 1) =3D=3D 0)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cfg-&gt;is_suse_btrfs_s=
napshot_enabled =3D 1;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_strncmp (ptr, &quot;GRUB_DIST=
RIBUTOR=3D&quot;,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0sizeof (&quot;GRUB_DISTRIBUTOR=3D&quot;) - 1) =3D=
=3D 0)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt; diff --git a/util/grub-install.c b/util/grub-install.c<br>
&gt; &gt; index 7dc5657bb..ec3ed4967 100644<br>
&gt; &gt; --- a/util/grub-install.c<br>
&gt; &gt; +++ b/util/grub-install.c<br>
&gt; &gt; @@ -843,6 +843,8 @@ try_open (const char *path)<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt;=C2=A0 #endif<br>
&gt; &gt;<br>
&gt; &gt; +extern int use_relative_path_on_btrfs;<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 int<br>
&gt; &gt;=C2=A0 main (int argc, char *argv[])<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt; @@ -876,6 +878,9 @@ main (int argc, char *argv[])<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 grub_util_load_config (&amp;config);<br>
&gt; &gt;<br>
&gt; &gt; +=C2=A0 if (config.is_suse_btrfs_snapshot_enabled)<br>
&gt; &gt; +=C2=A0 =C2=A0 use_relative_path_on_btrfs =3D 1;<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 =C2=A0 if (!bootloader_id &amp;&amp; config.grub_distributo=
r)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 char *ptr;<br>
&gt; &gt; @@ -1366,6 +1371,15 @@ main (int argc, char *argv[])<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 relative_grubdir =3D xstrdup (&quot;/&=
quot;);<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt; +=C2=A0 if (config.is_suse_btrfs_snapshot_enabled<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 &amp;&amp; grub_strncmp(grub_fs-&gt;name, &=
quot;btrfs&quot;, sizeof (&quot;btrfs&quot;) - 1) =3D=3D 0)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (!load_cfg_f)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 load_cfg_f =3D grub_util_fopen (load=
_cfg, &quot;wb&quot;);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 have_load_cfg =3D 1;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 fprintf (load_cfg_f, &quot;set btrfs_relati=
ve_path=3D&#39;y&#39;\n&quot;);<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 =C2=A0 char *prefix_drive =3D NULL;<br>
&gt; &gt;=C2=A0 =C2=A0 char *install_drive =3D NULL;<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/util/grub-mkrelpath.c b/util/grub-mkrelpath.c<br>
&gt; &gt; index 47a241a39..5db7a9a7d 100644<br>
&gt; &gt; --- a/util/grub-mkrelpath.c<br>
&gt; &gt; +++ b/util/grub-mkrelpath.c<br>
&gt; &gt; @@ -40,9 +40,12 @@ struct arguments<br>
&gt; &gt;=C2=A0 };<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 static struct argp_option options[] =3D {<br>
&gt; &gt; +=C2=A0 {&quot;relative&quot;,=C2=A0 &#39;r&#39;, 0, 0, &quot;use=
 relative path on btrfs&quot;, 0},<br>
&gt; &gt;=C2=A0 =C2=A0 { 0, 0, 0, 0, 0, 0 }<br>
&gt; &gt;=C2=A0 };<br>
&gt; &gt;<br>
&gt; &gt; +extern int use_relative_path_on_btrfs;<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 static error_t<br>
&gt; &gt;=C2=A0 argp_parser (int key, char *arg, struct argp_state *state)<=
br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt; @@ -52,6 +55,9 @@ argp_parser (int key, char *arg, struct argp_st=
ate<br>
&gt; &gt; *state)<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 switch (key)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 case &#39;r&#39;:<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 use_relative_path_on_btrfs =3D 1;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 case ARGP_KEY_ARG:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (state-&gt;arg_num =3D=3D 0)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0arguments-&gt;pathname =3D xstrd=
up (arg);<br>
&gt; &gt; --<br>
&gt; &gt; 2.46.2<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"no=
referrer">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/=
listinfo/grub-devel</a><br>
&gt; &gt;<br>
<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000be8edd0623f1e5f9--


--===============3704372988518318131==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3704372988518318131==--

