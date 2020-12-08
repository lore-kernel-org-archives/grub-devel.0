Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmW1e-0005jG-Mh
	for mharc-grub-devel@gnu.org; Tue, 08 Dec 2020 00:59:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34498)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1kmW1c-0005j0-Ot
 for grub-devel@gnu.org; Tue, 08 Dec 2020 00:59:00 -0500
Received: from mail-ot1-f42.google.com ([209.85.210.42]:42258)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1kmW1W-00077M-Iw
 for grub-devel@gnu.org; Tue, 08 Dec 2020 00:59:00 -0500
Received: by mail-ot1-f42.google.com with SMTP id 11so14874913oty.9
 for <grub-devel@gnu.org>; Mon, 07 Dec 2020 21:58:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=NwQF+/0DoxaO0fF/l1gwlj1htrh9BAoALZyT37l0r04=;
 b=f5+vSRGEuurj52ga+LG6WT/NEVVXQmjRpsEJ3lxQQkWg0bbrjfZsyQ3BwDu4wKepOT
 3+HdbRj71viq52mn9Hw3QcXIDDOb/KAWCEOwCdQJRsqF3sblja/Joi+rM7XMn15zNfUG
 Wucf7GBM7F5DU7RvXOjhxpa2i8GAytcN+d0AMJFE3PKNadnyen5a5Ax6Ckes7enMJsVg
 +5BfGaq8IgUUnRYhDYVcbYs7fu4T8rYBj/4Gzx3lBr2SjKqmkuOwB7I0pwIkrgpnrGpq
 zaV/NdIpMy7bkY0Boz3jIqkzXbk+E09XCgcAwXRgftQ5faXVOH0/XgIekWGbRjzbKm2s
 B1PQ==
X-Gm-Message-State: AOAM530nZhQvCTHtdz++LYn46rzL1tuyddkVkuP6v5vsXusp/3octg9O
 +9mq/x6IZcPR31QFrSvpEUsv9rrO/pz9N+gaVNL1dw==
X-Google-Smtp-Source: ABdhPJzn2362Dkpb+9FGlBsTxGUDcbkuGZEGE2QNYnAxdB3DluqRnQzmNc9xXnh3JpR6uSrRQMJrw1OV+kaUdD2Vq8g=
X-Received: by 2002:a9d:7f81:: with SMTP id t1mr10670544otp.166.1607407132676; 
 Mon, 07 Dec 2020 21:58:52 -0800 (PST)
MIME-Version: 1.0
References: <20200825233820.315098-1-xnox@ubuntu.com>
 <20201207123728.100393-1-xnox@ubuntu.com>
 <20201208031700.GA10094@mercury>
In-Reply-To: <20201208031700.GA10094@mercury>
From: Dimitri John Ledkov <xnox@ubuntu.com>
Date: Tue, 8 Dec 2020 05:58:40 +0000
Message-ID: <CANBHLUgV2h5JoXyx7LhDNm2WmD89o=0N-xotOpMSZFzm6L9X6Q@mail.gmail.com>
Subject: Re: [PATCHv2] grub-install: Add backup and restore
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000027258805b5eda3a5"
Received-SPF: pass client-ip=209.85.210.42;
 envelope-from=dimitri.ledkov@surgut.co.uk; helo=mail-ot1-f42.google.com
X-Spam_score_int: -15
X-Spam_score: -1.6
X-Spam_bar: -
X-Spam_report: (-1.6 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.25, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_PASS=-0.001, T_SPF_HELO_TEMPERROR=0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 08 Dec 2020 05:59:01 -0000

--00000000000027258805b5eda3a5
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2020, 03:17 Michael Chang, <mchang@suse.com> wrote:

> On Mon, Dec 07, 2020 at 12:37:28PM +0000, Dimitri John Ledkov wrote:
> > Refactor clean_grub_dir to create a backup of all the files, instead
> > of just irrevocably removing them as the first action. If available,
> > register on_exit handle to restore the backup if any errors occur, or
> > remove the backup if everything was successful. If on_exit is not
> > available, the backup remains on disk for manual recovery.
> >
> > This allows safer upgrades of MBR & modules, such that
> > modules/images/fonts/translations are consistent with MBR in case of
> > errors. For example accidental grub-install /dev/non-existent-disk
> > currently clobbers and upgrades modules in /boot/grub, despite not
> > actually updating any MBR. This increases peak disk-usage slightly, by
> > requiring temporarily twice the disk space to complete grub-install.
>
> I'd love to have the described problem fixed too, as it helps a lot in
> the update path to survive grub-install error which can be contributed
> by many different reasons, even though grub has to stay with old version
> but still much better than unbootable system.
>
> But here I have a concern, as to what will happen if the error comes
> after image installation ? For example, the efibootmgr may fail to
> register boot entry after copying the images to efi partition. It looks
> to me that the restoring backup would be triggerd incorrectly for the
> new image to load restored old backups.
>
> Would you please help to clarify that ?
>


On Ubuntu we install secureboot signed prebuilt EFI images only which
prohibit module loading. Hence usually it is irrelevant if the EFI grub
modules are old or new.

And we do not call efibootmgr at all, as it does excessive writes to
efivars. Instead we don't even try to update efivars if there is no need.
It was submitted to this mailing list but I am not sure on the acceptance
status https://lists.gnu.org/archive/html/grub-devel/2019-03/msg00123.html

Above two things make EFI updates less fatal, as it is harder for a
prebuilt signed grub, which does not use modules, to fail booting. Unlike
i386-pc case.

And to answer your immediate question - the new EFI image will be used for
boot without rolling back.

Also, I am not sure how everyone installs signed grubs. Thus adding support
for ESP backup and restore might be futile upstream. As far as I can tell
it is safe to call grub-install on Ubuntu, whereas it might not be on other
distros. As Ubuntu preserves / reinstalls signed grub EFI images, instead
of generating a new random one and putting it on ESP thus causing failure
to boot with secureboot due to effectively replacing signed grub with an
unsigned one. And for resilient boot we have support for maintaining and
synchronising multiple ESP for Linux raid.

I kind of wish we'd prebuilt more core images at package build time and
simply copy them around. Not just the ones that have signing. Instead of
invoking mkimage on every installed system.

Nonetheless, it should be possible to hook up more files and directories to
perform backup, cleanup and restore on. Is there is a desire. The function
calls simply need to be added in the appropriate places.


> >
> > Also add modinfo.sh to the cleanup/backup/restore codepath, to ensure
> > it is also cleaned / backed up / restored.
> >
> > Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
> > ---
> >
> >  Changes since v1: as reported on linux-ext4 mailing list and debugged
> >  by Colin Watson, the grub_util_path_concat_ext call was incorrect in
> >  the restore backup case as there was no extention needed. Instead the
> >  call is corrected to just grub_util_path_concat.
> >
> >  This patch is now shipped in Ubuntu & Debian in multiple series. It
> >  would be nice to have this merged upstream, as it greatly improves
> >  grub upgrades and prevents missmatches of MBR & modules.
> >
> >  configure.ac               |   2 +-
> >  util/grub-install-common.c | 105 +++++++++++++++++++++++++++++++------
> >  2 files changed, 91 insertions(+), 16 deletions(-)
> >
> > diff --git a/configure.ac b/configure.ac
> > index 7c10a4db7..71cd414c3 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -419,7 +419,7 @@ else
> >  fi
> >
> >  # Check for functions and headers.
> > -AC_CHECK_FUNCS(posix_memalign memalign getextmntent)
> > +AC_CHECK_FUNCS(posix_memalign memalign getextmntent on_exit)
> >  AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h limits.h)
> >
> >  # glibc 2.25 still includes sys/sysmacros.h in sys/types.h but emits
> deprecation
> > diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> > index 277eaf4e2..74584b92b 100644
> > --- a/util/grub-install-common.c
> > +++ b/util/grub-install-common.c
> > @@ -185,38 +185,113 @@ grub_install_mkdir_p (const char *dst)
> >    free (t);
> >  }
> >
> > +static int
> > +strcmp_ext (const char *a, const char *b, const char *ext)
> > +{
> > +  char *bsuffix = grub_util_path_concat_ext (1, b, ext);
> > +  int r = strcmp (a, bsuffix);
> > +  free (bsuffix);
> > +  return r;
> > +}
> > +
> > +enum clean_grub_dir_mode
> > +{
> > +  CLEAN = 0,
> > +  CLEAN_BACKUP = 1,
> > +  CREATE_BACKUP = 2,
> > +  RESTORE_BACKUP = 3,
> > +};
> > +
> >  static void
> > -clean_grub_dir (const char *di)
> > +clean_grub_dir_real (const char *di, enum clean_grub_dir_mode mode)
> >  {
> >    grub_util_fd_dir_t d;
> >    grub_util_fd_dirent_t de;
> > +  char suffix[2] = "";
> > +
> > +  if ((mode == CLEAN_BACKUP) || (mode == RESTORE_BACKUP))
> > +    {
> > +      strcpy (suffix, "-");
> > +    }
> >
> >    d = grub_util_fd_opendir (di);
> >    if (!d)
> > -    grub_util_error (_("cannot open directory `%s': %s"),
> > -                  di, grub_util_fd_strerror ());
> > +    {
> > +      if (mode == CLEAN_BACKUP)
> > +     return;
> > +      grub_util_error (_("cannot open directory `%s': %s"),
> > +                    di, grub_util_fd_strerror ());
> > +    }
> >
> >    while ((de = grub_util_fd_readdir (d)))
> >      {
> >        const char *ext = strrchr (de->d_name, '.');
> > -      if ((ext && (strcmp (ext, ".mod") == 0
> > -                || strcmp (ext, ".lst") == 0
> > -                || strcmp (ext, ".img") == 0
> > -                || strcmp (ext, ".mo") == 0)
> > -        && strcmp (de->d_name, "menu.lst") != 0)
> > -       || strcmp (de->d_name, "efiemu32.o") == 0
> > -       || strcmp (de->d_name, "efiemu64.o") == 0)
> > +      if ((ext && (strcmp_ext (ext, ".mod", suffix) == 0
> > +                || strcmp_ext (ext, ".lst", suffix) == 0
> > +                || strcmp_ext (ext, ".img", suffix) == 0
> > +                || strcmp_ext (ext, ".mo", suffix) == 0)
> > +        && strcmp_ext (de->d_name, "menu.lst", suffix) != 0)
> > +       || strcmp_ext (de->d_name, "modinfo.sh", suffix) == 0
> > +       || strcmp_ext (de->d_name, "efiemu32.o", suffix) == 0
> > +       || strcmp_ext (de->d_name, "efiemu64.o", suffix) == 0)
> >       {
> > -       char *x = grub_util_path_concat (2, di, de->d_name);
> > -       if (grub_util_unlink (x) < 0)
> > -         grub_util_error (_("cannot delete `%s': %s"), x,
> > -                          grub_util_fd_strerror ());
> > -       free (x);
> > +       char *srcf = grub_util_path_concat (2, di, de->d_name);
> > +
> > +       if (mode == CREATE_BACKUP)
> > +         {
> > +           char *dstf = grub_util_path_concat_ext (2, di, de->d_name,
> "-");
> > +           if (grub_util_rename (srcf, dstf) < 0)
> > +             grub_util_error (_("cannot backup `%s': %s"), srcf,
> > +                              grub_util_fd_strerror ());
> > +           free (dstf);
> > +         }
> > +       else if (mode == RESTORE_BACKUP)
> > +         {
> > +           char *dstf = grub_util_path_concat (2, di, de->d_name);
> > +           dstf[strlen (dstf) - 1] = 0;
> > +           if (grub_util_rename (srcf, dstf) < 0)
> > +             grub_util_error (_("cannot restore `%s': %s"), dstf,
> > +                              grub_util_fd_strerror ());
> > +           free (dstf);
> > +         }
> > +       else
> > +         {
> > +           if (grub_util_unlink (srcf) < 0)
> > +             grub_util_error (_("cannot delete `%s': %s"), srcf,
> > +                              grub_util_fd_strerror ());
> > +         }
> > +       free (srcf);
> >       }
> >      }
> >    grub_util_fd_closedir (d);
> >  }
> >
> > +static void
> > +restore_backup_on_exit (int status, void *arg)
> > +{
> > +  if (status == 0)
> > +    {
> > +      clean_grub_dir_real ((char *) arg, CLEAN_BACKUP);
> > +    }
> > +  else
> > +    {
> > +      clean_grub_dir_real ((char *) arg, CLEAN);
> > +      clean_grub_dir_real ((char *) arg, RESTORE_BACKUP);
> > +    }
> > +  free (arg);
> > +  arg = NULL;
> > +}
> > +
> > +static void
> > +clean_grub_dir (const char *di)
> > +{
> > +  clean_grub_dir_real (di, CLEAN_BACKUP);
> > +  clean_grub_dir_real (di, CREATE_BACKUP);
> > +#if defined(HAVE_ON_EXIT)
> > +  on_exit (restore_backup_on_exit, strdup (di));
> > +#endif
> > +}
> > +
> >  struct install_list
> >  {
> >    int is_default;
> > --
> > 2.27.0
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--00000000000027258805b5eda3a5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Tue, 8 Dec 2020, 03:17 Michael Chang, &lt;<a href=
=3D"mailto:mchang@suse.com">mchang@suse.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">On Mon, Dec 07, 2020 at 12:37:28PM +0000, Dimitri J=
ohn Ledkov wrote:<br>
&gt; Refactor clean_grub_dir to create a backup of all the files, instead<b=
r>
&gt; of just irrevocably removing them as the first action. If available,<b=
r>
&gt; register on_exit handle to restore the backup if any errors occur, or<=
br>
&gt; remove the backup if everything was successful. If on_exit is not<br>
&gt; available, the backup remains on disk for manual recovery.<br>
&gt; <br>
&gt; This allows safer upgrades of MBR &amp; modules, such that<br>
&gt; modules/images/fonts/translations are consistent with MBR in case of<b=
r>
&gt; errors. For example accidental grub-install /dev/non-existent-disk<br>
&gt; currently clobbers and upgrades modules in /boot/grub, despite not<br>
&gt; actually updating any MBR. This increases peak disk-usage slightly, by=
<br>
&gt; requiring temporarily twice the disk space to complete grub-install.<b=
r>
<br>
I&#39;d love to have the described problem fixed too, as it helps a lot in<=
br>
the update path to survive grub-install error which can be contributed<br>
by many different reasons, even though grub has to stay with old version<br=
>
but still much better than unbootable system.<br>
<br>
But here I have a concern, as to what will happen if the error comes<br>
after image installation ? For example, the efibootmgr may fail to<br>
register boot entry after copying the images to efi partition. It looks<br>
to me that the restoring backup would be triggerd incorrectly for the<br>
new image to load restored old backups.<br>
<br>
Would you please help to clarify that ?<br></blockquote></div></div><div di=
r=3D"auto"><br></div><div dir=3D"auto"><br></div><div dir=3D"auto">On Ubunt=
u we install secureboot signed prebuilt EFI images only which prohibit modu=
le loading. Hence usually it is irrelevant if the EFI grub modules are old =
or new.</div><div dir=3D"auto"><br></div><div dir=3D"auto">And we do not ca=
ll efibootmgr at all, as it does excessive writes to efivars. Instead we do=
n&#39;t even try to update efivars if there is no need. It was submitted to=
 this mailing list but I am not sure on the acceptance status=C2=A0<a href=
=3D"https://lists.gnu.org/archive/html/grub-devel/2019-03/msg00123.html">ht=
tps://lists.gnu.org/archive/html/grub-devel/2019-03/msg00123.html</a></div>=
<div dir=3D"auto"><br></div><div dir=3D"auto">Above two things make EFI upd=
ates less fatal, as it is harder for a prebuilt signed grub, which does not=
 use modules, to fail booting. Unlike i386-pc case.</div><div dir=3D"auto">=
<br></div><div dir=3D"auto">And to answer your immediate question - the new=
 EFI image will be used for boot without rolling back.</div><div dir=3D"aut=
o"><br></div><div dir=3D"auto">Also, I am not sure how everyone installs si=
gned grubs. Thus adding support for ESP backup and restore might be futile =
upstream. As far as I can tell it is safe to call grub-install on Ubuntu, w=
hereas it might not be on other distros. As Ubuntu preserves / reinstalls s=
igned grub EFI images, instead of generating a new random one and putting i=
t on ESP thus causing failure to boot with secureboot due to effectively re=
placing signed grub with an unsigned one. And for resilient boot we have su=
pport for maintaining and synchronising multiple ESP for Linux raid.</div><=
div dir=3D"auto"><br></div><div dir=3D"auto">I kind of wish we&#39;d prebui=
lt more core images at package build time and simply copy them around. Not =
just the ones that have signing. Instead of invoking mkimage on every insta=
lled system.</div><div dir=3D"auto"><br></div><div dir=3D"auto">Nonetheless=
, it should be possible to hook up more files and directories to perform ba=
ckup, cleanup and restore on. Is there is a desire. The function calls simp=
ly need to be added in the appropriate places.</div><div dir=3D"auto"><br><=
/div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex"><br>
&gt; <br>
&gt; Also add modinfo.sh to the cleanup/backup/restore codepath, to ensure<=
br>
&gt; it is also cleaned / backed up / restored.<br>
&gt; <br>
&gt; Signed-off-by: Dimitri John Ledkov &lt;<a href=3D"mailto:xnox@ubuntu.c=
om" target=3D"_blank" rel=3D"noreferrer">xnox@ubuntu.com</a>&gt;<br>
&gt; ---<br>
&gt; <br>
&gt;=C2=A0 Changes since v1: as reported on linux-ext4 mailing list and deb=
ugged<br>
&gt;=C2=A0 by Colin Watson, the grub_util_path_concat_ext call was incorrec=
t in<br>
&gt;=C2=A0 the restore backup case as there was no extention needed. Instea=
d the<br>
&gt;=C2=A0 call is corrected to just grub_util_path_concat.<br>
&gt; <br>
&gt;=C2=A0 This patch is now shipped in Ubuntu &amp; Debian in multiple ser=
ies. It<br>
&gt;=C2=A0 would be nice to have this merged upstream, as it greatly improv=
es<br>
&gt;=C2=A0 grub upgrades and prevents missmatches of MBR &amp; modules.<br>
&gt; <br>
&gt;=C2=A0 <a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">configure.ac</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0|=C2=A0 =C2=A02 +-<br>
&gt;=C2=A0 util/grub-install-common.c | 105 +++++++++++++++++++++++++++++++=
------<br>
&gt;=C2=A0 2 files changed, 91 insertions(+), 16 deletions(-)<br>
&gt; <br>
&gt; diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer norefer=
rer" target=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" r=
el=3D"noreferrer noreferrer" target=3D"_blank">configure.ac</a><br>
&gt; index 7c10a4db7..71cd414c3 100644<br>
&gt; --- a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">configure.ac</a><br>
&gt; +++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">configure.ac</a><br>
&gt; @@ -419,7 +419,7 @@ else<br>
&gt;=C2=A0 fi<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 # Check for functions and headers.<br>
&gt; -AC_CHECK_FUNCS(posix_memalign memalign getextmntent)<br>
&gt; +AC_CHECK_FUNCS(posix_memalign memalign getextmntent on_exit)<br>
&gt;=C2=A0 AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h limits.h)<=
br>
&gt;=C2=A0 <br>
&gt;=C2=A0 # glibc 2.25 still includes sys/sysmacros.h in sys/types.h but e=
mits deprecation<br>
&gt; diff --git a/util/grub-install-common.c b/util/grub-install-common.c<b=
r>
&gt; index 277eaf4e2..74584b92b 100644<br>
&gt; --- a/util/grub-install-common.c<br>
&gt; +++ b/util/grub-install-common.c<br>
&gt; @@ -185,38 +185,113 @@ grub_install_mkdir_p (const char *dst)<br>
&gt;=C2=A0 =C2=A0 free (t);<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +static int<br>
&gt; +strcmp_ext (const char *a, const char *b, const char *ext)<br>
&gt; +{<br>
&gt; +=C2=A0 char *bsuffix =3D grub_util_path_concat_ext (1, b, ext);<br>
&gt; +=C2=A0 int r =3D strcmp (a, bsuffix);<br>
&gt; +=C2=A0 free (bsuffix);<br>
&gt; +=C2=A0 return r;<br>
&gt; +}<br>
&gt; +<br>
&gt; +enum clean_grub_dir_mode<br>
&gt; +{<br>
&gt; +=C2=A0 CLEAN =3D 0,<br>
&gt; +=C2=A0 CLEAN_BACKUP =3D 1,<br>
&gt; +=C2=A0 CREATE_BACKUP =3D 2,<br>
&gt; +=C2=A0 RESTORE_BACKUP =3D 3,<br>
&gt; +};<br>
&gt; +<br>
&gt;=C2=A0 static void<br>
&gt; -clean_grub_dir (const char *di)<br>
&gt; +clean_grub_dir_real (const char *di, enum clean_grub_dir_mode mode)<b=
r>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_util_fd_dir_t d;<br>
&gt;=C2=A0 =C2=A0 grub_util_fd_dirent_t de;<br>
&gt; +=C2=A0 char suffix[2] =3D &quot;&quot;;<br>
&gt; +<br>
&gt; +=C2=A0 if ((mode =3D=3D CLEAN_BACKUP) || (mode =3D=3D RESTORE_BACKUP)=
)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 strcpy (suffix, &quot;-&quot;);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 d =3D grub_util_fd_opendir (di);<br>
&gt;=C2=A0 =C2=A0 if (!d)<br>
&gt; -=C2=A0 =C2=A0 grub_util_error (_(&quot;cannot open directory `%s&#39;=
: %s&quot;),<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 di, gr=
ub_util_fd_strerror ());<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (mode =3D=3D CLEAN_BACKUP)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0return;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_util_error (_(&quot;cannot open directory `=
%s&#39;: %s&quot;),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 di, grub_util_fd_strerror ());<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 while ((de =3D grub_util_fd_readdir (d)))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *ext =3D strrchr (de-&gt;d_name,=
 &#39;.&#39;);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if ((ext &amp;&amp; (strcmp (ext, &quot;.mod&quo=
t;) =3D=3D 0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || strcmp (ex=
t, &quot;.lst&quot;) =3D=3D 0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || strcmp (ex=
t, &quot;.img&quot;) =3D=3D 0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || strcmp (ex=
t, &quot;.mo&quot;) =3D=3D 0)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; strcmp (de-&gt;d_name, &quot;m=
enu.lst&quot;) !=3D 0)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0|| strcmp (de-&gt;d_name, &quot;efiemu32.o=
&quot;) =3D=3D 0<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0|| strcmp (de-&gt;d_name, &quot;efiemu64.o=
&quot;) =3D=3D 0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if ((ext &amp;&amp; (strcmp_ext (ext, &quot;.mod=
&quot;, suffix) =3D=3D 0<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || strcmp_ext=
 (ext, &quot;.lst&quot;, suffix) =3D=3D 0<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || strcmp_ext=
 (ext, &quot;.img&quot;, suffix) =3D=3D 0<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 || strcmp_ext=
 (ext, &quot;.mo&quot;, suffix) =3D=3D 0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; strcmp_ext (de-&gt;d_name, &qu=
ot;menu.lst&quot;, suffix) !=3D 0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0|| strcmp_ext (de-&gt;d_name, &quot;modinf=
o.sh&quot;, suffix) =3D=3D 0<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0|| strcmp_ext (de-&gt;d_name, &quot;efiemu=
32.o&quot;, suffix) =3D=3D 0<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0|| strcmp_ext (de-&gt;d_name, &quot;efiemu=
64.o&quot;, suffix) =3D=3D 0)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0char *x =3D grub_util_path_concat (2, di, =
de-&gt;d_name);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_util_unlink (x) &lt; 0)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;cannot del=
ete `%s&#39;: %s&quot;), x,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 grub_util_fd_strerror ());<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0free (x);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0char *srcf =3D grub_util_path_concat (2, d=
i, de-&gt;d_name);<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (mode =3D=3D CREATE_BACKUP)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *dstf =3D grub_util_pat=
h_concat_ext (2, di, de-&gt;d_name, &quot;-&quot;);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_util_rename (srcf, =
dstf) &lt; 0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&q=
uot;cannot backup `%s&#39;: %s&quot;), srcf,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_fd_strerror ());<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free (dstf);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0else if (mode =3D=3D RESTORE_BACKUP)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *dstf =3D grub_util_pat=
h_concat (2, di, de-&gt;d_name);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dstf[strlen (dstf) - 1] =3D =
0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_util_rename (srcf, =
dstf) &lt; 0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&q=
uot;cannot restore `%s&#39;: %s&quot;), dstf,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_fd_strerror ());<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0free (dstf);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_util_unlink (srcf) =
&lt; 0)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&q=
uot;cannot delete `%s&#39;: %s&quot;), srcf,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_fd_strerror ());<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0free (srcf);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 =C2=A0 grub_util_fd_closedir (d);<br>
&gt;=C2=A0 }<br>
&gt;=C2=A0 <br>
&gt; +static void<br>
&gt; +restore_backup_on_exit (int status, void *arg)<br>
&gt; +{<br>
&gt; +=C2=A0 if (status =3D=3D 0)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 clean_grub_dir_real ((char *) arg, CLEAN_BACKUP)=
;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 else<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 clean_grub_dir_real ((char *) arg, CLEAN);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 clean_grub_dir_real ((char *) arg, RESTORE_BACKU=
P);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 free (arg);<br>
&gt; +=C2=A0 arg =3D NULL;<br>
&gt; +}<br>
&gt; +<br>
&gt; +static void<br>
&gt; +clean_grub_dir (const char *di)<br>
&gt; +{<br>
&gt; +=C2=A0 clean_grub_dir_real (di, CLEAN_BACKUP);<br>
&gt; +=C2=A0 clean_grub_dir_real (di, CREATE_BACKUP);<br>
&gt; +#if defined(HAVE_ON_EXIT)<br>
&gt; +=C2=A0 on_exit (restore_backup_on_exit, strdup (di));<br>
&gt; +#endif<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 struct install_list<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 int is_default;<br>
&gt; -- <br>
&gt; 2.27.0<br>
&gt; <br>
&gt; <br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
<br>
</blockquote></div></div></div>

--00000000000027258805b5eda3a5--

