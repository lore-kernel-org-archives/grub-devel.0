Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlKsL-0007ix-BT
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 10:48:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59477)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VlKsE-0007bq-Fw
	for grub-devel@gnu.org; Tue, 26 Nov 2013 10:48:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VlKsB-0007Cw-Cc
	for grub-devel@gnu.org; Tue, 26 Nov 2013 10:48:26 -0500
Received: from mail-ie0-x233.google.com ([2607:f8b0:4001:c03::233]:43979)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VlKsB-0007Cf-3i
	for grub-devel@gnu.org; Tue, 26 Nov 2013 10:48:23 -0500
Received: by mail-ie0-f179.google.com with SMTP id x13so9763860ief.10
	for <grub-devel@gnu.org>; Tue, 26 Nov 2013 07:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=IWuq/nvAexeE3V49J6mloY32fWIJtWdcNTVx4d/GNCI=;
	b=Xg13k0TMwe3bNoSXVanwtplBHkxS01+ZUthhX4oSdjNj4aN/t8EaVjqPvMvL+v0Yt+
	5I6QmCdzo+Oljqa/zED+kxyu4bSoVtfk0KPrUsOLh2T09mef8QFv+VjsWjkxjTiPS2zg
	SLUM2NtR7a2pXrrkEVLUsDD2v2299Qejfv1z4Hiqvrx6uJkESHSHBMET9ktODPhP5Nt0
	d4KnHkKHxq6STnlRn7ixElocjB1z8kFYjtvRcWjr/23crMaEo1bo/P2yGBSAcwhZbbQo
	XrGavU7dkHyUEU0QU5X+MzST9AE19bu99MQlV9JXTchnO43aV/tOwRT+C/GNlG7DXPj+
	k3fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=IWuq/nvAexeE3V49J6mloY32fWIJtWdcNTVx4d/GNCI=;
	b=AzzSIKfufWx2+sMizMEqcqKwSLbchLNfAxmrs1Gpv5Hx4FJus1XL7Ojh8jarmZxcVB
	TUiPf5y9LN5m9ZxFmKLFMWHFQUTP/h4lfNAitwhcakD5044Nd9uGVKvd9sbXTZ19U7El
	5x85UIGQYPwJCh7CTL++TC1FOkbxskWmUAw9O6SSc90d9iFxzgoR/yamU/9t5k5zMMGv
	Vy6LD31o9DV0kNd4kNaWt/HD2JC9j+PYITb44rnpw6h37UVGAWc+u86XDxXdr/nhAMbT
	WbygYoqBE6N9Vbh21wLW2Rw6TXDQ6bJ3YxEjB/OwJxZLg/o41DYmGVLIVFu0TgtBWO8L
	AM7A==
X-Gm-Message-State: ALoCoQnc3uA7mh3Z+glZj1K/Qto1q/8dX/DwyGOZc4P6F77rAh8DonsfG+wjWZTdIveaRBXU+7PlTGeXZZw+yaoCAD9QbUOBZ0HmgOl9zvcizwt1dxj2UeP89S1f7IP1IwWOJJIThPEEi9RGDoeNIT9iUzLIBh/D0SS/zPE6TDo5d5J0FX9wjqW/TFTkHS2wlkmh8fUqECqc
MIME-Version: 1.0
X-Received: by 10.50.98.10 with SMTP id ee10mr17586652igb.30.1385480902281;
	Tue, 26 Nov 2013 07:48:22 -0800 (PST)
Received: by 10.64.232.9 with HTTP; Tue, 26 Nov 2013 07:48:22 -0800 (PST)
In-Reply-To: <5293EFA7.2000002@gmail.com>
References: <1385419038-23566-1-git-send-email-jonmccune@google.com>
	<5293EFA7.2000002@gmail.com>
Date: Tue, 26 Nov 2013 07:48:22 -0800
Message-ID: <CADtfRCU10SfFWM-6MgpAMdqGaoC9jHAOKQ2MR80xdc7ioCM_HA@mail.gmail.com>
Subject: Re: [PATCH v2] Support to disable reed-solomon codes
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b2e10d306248904ec166972
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::233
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
X-List-Received-Date: Tue, 26 Nov 2013 15:48:29 -0000

--047d7b2e10d306248904ec166972
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 25, 2013 at 4:47 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko=
 <
phcoder@gmail.com> wrote:

> On 25.11.2013 23:37, Jon McCune wrote:
> >  [v0] new grub-*-setup flag to disable insertion of reed solomon codes
> >  [v0] grub-install support for option --no-rs-codes
> >  [v1] bugfix: also change the maxsec value in util/setup.c
> >  [v2] Modified to support new C-language install utilities, added
> documentation
> >
> > Signed-off-by: Jon McCune <jonmccune@google.com>
> > ---
> >  docs/grub.texi              | 12 +++++++++-
> >  include/grub/util/install.h |  4 ++--
> >  util/grub-install.c         | 20 ++++++++++++-----
> >  util/grub-setup.c           | 11 ++++++++--
> >  util/setup.c                | 53
> +++++++++++++++++++++++++--------------------
> >  5 files changed, 66 insertions(+), 34 deletions(-)
> >
> > diff --git a/docs/grub.texi b/docs/grub.texi
> > index 6aee292..29547cd 100644
> > --- a/docs/grub.texi
> > +++ b/docs/grub.texi
> > @@ -5937,8 +5937,18 @@ mounted on
> >  Recheck the device map, even if @file{/boot/grub/device.map} already
> >  exists. You should use this option whenever you add/remove a disk
> >  into/from your computer.
> > -@end table
> >
> > +@item --no-rs-codes
> > +By default, @command{grub-install} will use some extra space in the
> It must be clear that you speak about BIOS only.
>

Noted in v3.


> > +bootloader embedding area for Reed-Solomon error-correcting
> > +codes. This enables GRUB to still boot successfully if one single
> > +block is corrupted.
> We can survive more than one defective sector. If we have r sectors of
> redundancy we can survive up to r/2 corrupted ones
>

Noted in v3.


> >  This redundancy may be cumbersome if attempting
> > +to cryptographically validate the contents of the bootloader embedding
> > +area, or in more modern systems with GPT-style partition tables
> > +(@pxref{BIOS installation}) where GRUB does not reside in any
> > +unpartitioned space outside of the MBR.  Disable the Reed-Solomon
> What's the reasonning behind GPT part?
>

I looked at these archived threads discussing the reasoning behind
including RS codes in the first place:
http://lists.gnu.org/archive/html/grub-devel/2010-09/msg00218.html
http://lists.gnu.org/archive/html/grub-devel/2010-09/msg00205.html
... and the motivation appeared to prioritize tolerating bad behavior from
proprietary software over actual disk errors.  I'm not aware of weird
proprietary software stealing blocks from a GPT BIOS boot partition.


> > +codes with this option.
> > +@end table
> >
> >  @node Invoking grub-mkconfig
> >  @chapter Invoking grub-mkconfig
> > diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> > index 5cb33fc..2bfd2ec 100644
> > --- a/include/grub/util/install.h
> > +++ b/include/grub/util/install.h
> > @@ -176,12 +176,12 @@ void
> >  grub_util_bios_setup (const char *dir,
> >                     const char *boot_file, const char *core_file,
> >                     const char *dest, int force,
> > -                   int fs_probe, int allow_floppy);
> > +                   int fs_probe, int allow_floppy, int no_rs_codes);
> >  void
> >  grub_util_sparc_setup (const char *dir,
> >                      const char *boot_file, const char *core_file,
> >                      const char *dest, int force,
> > -                    int fs_probe, int allow_floppy);
> > +                    int fs_probe, int allow_floppy, int no_rs_codes);
> >
> >  char *
> >  grub_install_get_image_targets_string (void);
> > diff --git a/util/grub-install.c b/util/grub-install.c
> > index 5354a6d..12d0bc2 100644
> > --- a/util/grub-install.c
> > +++ b/util/grub-install.c
> > @@ -68,6 +68,7 @@ static int have_load_cfg =3D 0;
> >  static FILE * load_cfg_f =3D NULL;
> >  static char *load_cfg;
> >  static int install_bootsector =3D 1;
> > +static int no_rs_codes =3D 0;
> >
>
>  Negative logic variables are unreadable and prone to errors. Could you
> use positive logic?
>

Sure, changed in v3.  I left the actual option as --no-rs-codes, and it
changes an option variable from its default of 1 to 0.


>  >  enum
> >    {
> > @@ -93,7 +94,8 @@ enum
> >      OPTION_DEBUG_IMAGE,
> >      OPTION_NO_FLOPPY,
> >      OPTION_DISK_MODULE,
> > -    OPTION_NO_BOOTSECTOR
> > +    OPTION_NO_BOOTSECTOR,
> > +    OPTION_NO_RS_CODES,
> >    };
> >
> >  static int fs_probe =3D 1;
> > @@ -180,6 +182,10 @@ argp_parser (int key, char *arg, struct argp_state
> *state)
> >        install_bootsector =3D 0;
> >        return 0;
> >
> > +    case OPTION_NO_RS_CODES:
> > +      no_rs_codes =3D 1;
> > +      return 0;
> > +
> >      case OPTION_DEBUG:
> >        verbosity++;
> >        return 0;
> > @@ -238,6 +244,8 @@ static struct argp_option options[] =3D {
> >     N_("do not probe for filesystems in DEVICE"), 0},
> >    {"no-bootsector", OPTION_NO_BOOTSECTOR, 0, 0,
> >     N_("do not install bootsector"), 0},
> > +  {"no-rs-codes", OPTION_NO_RS_CODES, 0, 0,
> > +   N_("Do not apply any reed-solomon codes when embedding core.img,
> even if there is enough space."), 0},
> >
> >    {"debug", OPTION_DEBUG, 0, OPTION_HIDDEN, 0, 2},
> >    {"no-floppy", OPTION_NO_FLOPPY, 0, OPTION_HIDDEN, 0, 2},
> > @@ -1412,12 +1420,13 @@ main (int argc, char *argv[])
> >                                             "boot.img");
> >       grub_install_copy_file (boot_img_src, boot_img, 1);
> >
> > -     grub_util_info ("%sgrub-bios-setup %s %s %s %s --directory=3D'%s'
> --device-map=3D'%s' '%s'",
> > +     grub_util_info ("%sgrub-bios-setup %s %s %s %s %s --directory=3D'=
%s'
> --device-map=3D'%s' '%s'",
> >                       install_bootsector ? "" : "NOT RUNNING: ",
> >                       allow_floppy ? "--allow-floppy " : "",
> >                       verbosity ? "--verbose " : "",
> >                       force ? "--force " : "",
> >                       !fs_probe ? "--skip-fs-probe" : "",
> > +                     no_rs_codes ? "--no-rs-codes" : "",
> >                       platdir,
> >                       device_map,
> >                       install_device);
> > @@ -1426,7 +1435,7 @@ main (int argc, char *argv[])
> >       if (install_bootsector)
> >         grub_util_bios_setup (platdir, "boot.img", "core.img",
> >                               install_drive, force,
> > -                             fs_probe, allow_floppy);
> > +                             fs_probe, allow_floppy, no_rs_codes);
> >       break;
> >        }
> >      case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:
> > @@ -1438,12 +1447,13 @@ main (int argc, char *argv[])
> >                                             "boot.img");
> >       grub_install_copy_file (boot_img_src, boot_img, 1);
> >
> > -     grub_util_info ("%sgrub-sparc64-setup %s %s %s %s --directory=3D'=
%s'
> --device-map=3D'%s' '%s'",
> > +     grub_util_info ("%sgrub-sparc64-setup %s %s %s %s %s
> --directory=3D'%s' --device-map=3D'%s' '%s'",
> >                       install_bootsector ? "" : "NOT RUNNING: ",
> >                       allow_floppy ? "--allow-floppy " : "",
> >                       verbosity ? "--verbose " : "",
> >                       force ? "--force " : "",
> >                       !fs_probe ? "--skip-fs-probe" : "",
> > +                     no_rs_codes ? "--no-rs-codes" : "",
> On sparc it has no effect.
>

Okay, added __attribute__ ((unused)) and a comment where it gets passed a 0
on sparc64.  The way setup.c is written it would be more invasive to
actually drop the parameter.


> >                       platdir,
> >                       device_map,
> >                       install_drive);
> > @@ -1452,7 +1462,7 @@ main (int argc, char *argv[])
> >       if (install_bootsector)
> >         grub_util_sparc_setup (platdir, "boot.img", "core.img",
> >                                install_device, force,
> > -                              fs_probe, allow_floppy);
> > +                              fs_probe, allow_floppy, no_rs_codes);
> >       break;
> >        }
> >
> > diff --git a/util/grub-setup.c b/util/grub-setup.c
> > index 90b9de0..41344d2 100644
> > --- a/util/grub-setup.c
> > +++ b/util/grub-setup.c
> > @@ -82,7 +82,8 @@ static struct argp_option options[] =3D {
> >     /* TRANSLATORS: The potential breakage isn't limited to floppies bu=
t
> it's
> >        likely to make the install unbootable from HDD.  */
> >     N_("make the drive also bootable as floppy (default for fdX
> devices). May break on some BIOSes."), 0},
> > -
> > +  {"no-rs-codes", 'n', 0,      0,
> > +   N_("Do not apply any reed-solomon codes when embedding core.img,
> even if there is enough space."), 0},
> It doesn't seem to be important enough to give it a letter of its own.
>

Okay, dropped.  Not sure if the way I #defined a NO_RS_CODES_KEY -1 is the
right way to do an option with no short form.


> >    { 0, 0, 0, 0, 0, 0 }
> >  };
> >
> Don't add it on sparc, it doesn't have any effect there.
> > @@ -118,6 +119,7 @@ struct arguments
> >    int  fs_probe;
> >    int allow_floppy;
> >    char *device;
> > +  int no_rs_codes;
> >  };
> >
> >  static error_t
> > @@ -173,6 +175,10 @@ argp_parser (int key, char *arg, struct argp_state
> *state)
> >          verbosity++;
> >          break;
> >
> > +      case 'n':
> > +        arguments->no_rs_codes =3D 1;
> > +        break;
> > +
> >        case ARGP_KEY_ARG:
> >          if (state->arg_num =3D=3D 0)
> >            arguments->device =3D xstrdup(arg);
> > @@ -292,7 +298,8 @@ main (int argc, char *argv[])
> >                  arguments.boot_file ? : DEFAULT_BOOT_FILE,
> >                  arguments.core_file ? : DEFAULT_CORE_FILE,
> >                  dest_dev, arguments.force,
> > -                arguments.fs_probe, arguments.allow_floppy);
> > +                arguments.fs_probe, arguments.allow_floppy,
> > +                arguments.no_rs_codes);
> >
> >    /* Free resources.  */
> >    grub_fini_all ();
> > diff --git a/util/setup.c b/util/setup.c
> > index 337c304..b60a109 100644
> > --- a/util/setup.c
> > +++ b/util/setup.c
> > @@ -248,7 +248,7 @@ void
> >  SETUP (const char *dir,
> >         const char *boot_file, const char *core_file,
> >         const char *dest, int force,
> > -       int fs_probe, int allow_floppy)
> > +       int fs_probe, int allow_floppy, int no_rs_codes)
> >  {
> >    char *core_path;
> >    char *boot_img, *core_img, *boot_path;
> > @@ -486,7 +486,11 @@ SETUP (const char *dir,
> >
> >      nsec =3D core_sectors;
> >
> > -    maxsec =3D 2 * core_sectors;
> > +    if (!no_rs_codes)
> > +      maxsec =3D 2 * core_sectors;
> > +    else
> > +      maxsec =3D core_sectors;
> > +
> >      if (maxsec > ((0x78000 - GRUB_KERNEL_I386_PC_LINK_ADDR)
> >               >> GRUB_DISK_SECTOR_BITS))
> >        maxsec =3D ((0x78000 - GRUB_KERNEL_I386_PC_LINK_ADDR)
> > @@ -547,27 +551,29 @@ SETUP (const char *dir,
> >      bl.first_block =3D (struct grub_boot_blocklist *) (core_img
> >                                                    +
> GRUB_DISK_SECTOR_SIZE
> >                                                    - sizeof (*bl.block)=
);
> > -
> > -    grub_size_t no_rs_length;
> > -    grub_set_unaligned32 ((core_img + GRUB_DISK_SECTOR_SIZE
> > -                        + GRUB_KERNEL_I386_PC_REED_SOLOMON_REDUNDANCY)=
,
> > -                       grub_host_to_target32 (nsec *
> GRUB_DISK_SECTOR_SIZE - core_size));
> > -    no_rs_length =3D grub_target_to_host16
> > -      (grub_get_unaligned16 (core_img
> > -                          + GRUB_DISK_SECTOR_SIZE
> > -                          +
> GRUB_KERNEL_I386_PC_NO_REED_SOLOMON_LENGTH));
> > -
> > -    if (no_rs_length =3D=3D 0xffff)
> > -      grub_util_error ("%s", _("core.img version mismatch"));
> > -
> > -    void *tmp =3D xmalloc (core_size);
> > -    grub_memcpy (tmp, core_img, core_size);
> > -    grub_reed_solomon_add_redundancy (core_img + no_rs_length +
> GRUB_DISK_SECTOR_SIZE,
> > -                                   core_size - no_rs_length -
> GRUB_DISK_SECTOR_SIZE,
> > -                                   nsec * GRUB_DISK_SECTOR_SIZE
> > -                                   - core_size);
> > -    assert (grub_memcmp (tmp, core_img, core_size) =3D=3D 0);
> > -    free (tmp);
> > +    if (!no_rs_codes)
> > +      {
> > +        grub_size_t no_rs_length;
> > +        grub_set_unaligned32 ((core_img + GRUB_DISK_SECTOR_SIZE
> > +                               +
> GRUB_KERNEL_I386_PC_REED_SOLOMON_REDUNDANCY),
> > +                              grub_host_to_target32 (nsec *
> GRUB_DISK_SECTOR_SIZE - core_size));
> > +        no_rs_length =3D grub_target_to_host16
> > +            (grub_get_unaligned16 (core_img
> > +                                   + GRUB_DISK_SECTOR_SIZE
> > +                                   +
> GRUB_KERNEL_I386_PC_NO_REED_SOLOMON_LENGTH));
> > +
> > +        if (no_rs_length =3D=3D 0xffff)
> > +          grub_util_error ("%s", _("core.img version mismatch"));
> > +
> I'd keep this check
>

Okay, moved it outside.


> > +        void *tmp =3D xmalloc (core_size);
> > +        grub_memcpy (tmp, core_img, core_size);
> > +        grub_reed_solomon_add_redundancy (core_img + no_rs_length +
> GRUB_DISK_SECTOR_SIZE,
> > +                                          core_size - no_rs_length -
> GRUB_DISK_SECTOR_SIZE,
> > +                                          nsec * GRUB_DISK_SECTOR_SIZE
> > +                                          - core_size);
> > +        assert (grub_memcmp (tmp, core_img, core_size) =3D=3D 0);
> > +        free (tmp);
> > +      }
> >
> >      /* Write the core image onto the disk.  */
> >      for (i =3D 0; i < nsec; i++)
> > @@ -762,4 +768,3 @@ unable_to_embed:
> >    grub_device_close (dest_dev);
> >    grub_device_close (root_dev);
> >  }
> > -
> >
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--047d7b2e10d306248904ec166972
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On M=
on, Nov 25, 2013 at 4:47 PM, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenk=
o <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_bla=
nk">phcoder@gmail.com</a>&gt;</span> wrote:<br>

<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex"><div>On 25.11.2013 23:37, Jon McCune wrote:<br>

&gt; =A0[v0] new grub-*-setup flag to disable insertion of reed solomon cod=
es<br>
&gt; =A0[v0] grub-install support for option --no-rs-codes<br>
&gt; =A0[v1] bugfix: also change the maxsec value in util/setup.c<br>
&gt; =A0[v2] Modified to support new C-language install utilities, added do=
cumentation<br>
&gt;<br>
&gt; Signed-off-by: Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com" =
target=3D"_blank">jonmccune@google.com</a>&gt;<br>
&gt; ---<br>
&gt; =A0docs/grub.texi =A0 =A0 =A0 =A0 =A0 =A0 =A0| 12 +++++++++-<br>
&gt; =A0include/grub/util/install.h | =A04 ++--<br>
&gt; =A0util/grub-install.c =A0 =A0 =A0 =A0 | 20 ++++++++++++-----<br>
&gt; =A0util/grub-setup.c =A0 =A0 =A0 =A0 =A0 | 11 ++++++++--<br>
&gt; =A0util/setup.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0| 53 ++++++++++++++++++=
+++++++--------------------<br>
&gt; =A05 files changed, 66 insertions(+), 34 deletions(-)<br>
&gt;<br>
&gt; diff --git a/docs/grub.texi b/docs/grub.texi<br>
&gt; index 6aee292..29547cd 100644<br>
&gt; --- a/docs/grub.texi<br>
&gt; +++ b/docs/grub.texi<br>
&gt; @@ -5937,8 +5937,18 @@ mounted on<br>
&gt; =A0Recheck the device map, even if @file{/boot/grub/device.map} alread=
y<br>
&gt; =A0exists. You should use this option whenever you add/remove a disk<b=
r>
&gt; =A0into/from your computer.<br>
&gt; -@end table<br>
&gt;<br>
&gt; +@item --no-rs-codes<br>
&gt; +By default, @command{grub-install} will use some extra space in the<b=
r>
</div>It must be clear that you speak about BIOS only.<br></blockquote><div=
><br></div><div>Noted in v3.</div><div>=A0</div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-=
color:rgb(204,204,204);border-left-style:solid;padding-left:1ex">


<div>&gt; +bootloader embedding area for Reed-Solomon error-correcting<br>
&gt; +codes. This enables GRUB to still boot successfully if one single<br>
&gt; +block is corrupted.<br>
</div>We can survive more than one defective sector. If we have r sectors o=
f<br>
redundancy we can survive up to r/2 corrupted ones<br></blockquote><div><br=
></div><div>Noted in v3.</div><div>=A0</div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-colo=
r:rgb(204,204,204);border-left-style:solid;padding-left:1ex">


<div>&gt; =A0This redundancy may be cumbersome if attempting<br>
&gt; +to cryptographically validate the contents of the bootloader embeddin=
g<br>
&gt; +area, or in more modern systems with GPT-style partition tables<br>
&gt; +(@pxref{BIOS installation}) where GRUB does not reside in any<br>
&gt; +unpartitioned space outside of the MBR. =A0Disable the Reed-Solomon<b=
r>
</div>What&#39;s the reasonning behind GPT part?<br></blockquote><div><br><=
/div><div>I looked at these archived threads discussing the reasoning behin=
d including RS codes in the first place:</div><div><a href=3D"http://lists.=
gnu.org/archive/html/grub-devel/2010-09/msg00218.html" target=3D"_blank">ht=
tp://lists.gnu.org/archive/html/grub-devel/2010-09/msg00218.html</a><br>

</div><div><a href=3D"http://lists.gnu.org/archive/html/grub-devel/2010-09/=
msg00205.html" target=3D"_blank">http://lists.gnu.org/archive/html/grub-dev=
el/2010-09/msg00205.html</a><br></div><div>... and the motivation appeared =
to prioritize tolerating bad behavior from proprietary software over actual=
 disk errors. =A0I&#39;m not aware of weird proprietary software stealing b=
locks from a GPT BIOS boot partition.</div>

<div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-left=
-style:solid;padding-left:1ex">
<div><div>&gt; +codes with this option.<br>
&gt; +@end table<br>
&gt;<br>
&gt; =A0@node Invoking grub-mkconfig<br>
&gt; =A0@chapter Invoking grub-mkconfig<br>
&gt; diff --git a/include/grub/util/install.h b/include/grub/util/install.h=
<br>
&gt; index 5cb33fc..2bfd2ec 100644<br>
&gt; --- a/include/grub/util/install.h<br>
&gt; +++ b/include/grub/util/install.h<br>
&gt; @@ -176,12 +176,12 @@ void<br>
&gt; =A0grub_util_bios_setup (const char *dir,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 const char *boot_file, const c=
har *core_file,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 const char *dest, int force,<b=
r>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 int fs_probe, int allow_floppy);=
<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 int fs_probe, int allow_floppy, =
int no_rs_codes);<br>
&gt; =A0void<br>
&gt; =A0grub_util_sparc_setup (const char *dir,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0const char *boot_file, cons=
t char *core_file,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0const char *dest, int force=
,<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0int fs_probe, int allow_flopp=
y);<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0int fs_probe, int allow_flopp=
y, int no_rs_codes);<br>
&gt;<br>
&gt; =A0char *<br>
&gt; =A0grub_install_get_image_targets_string (void);<br>
&gt; diff --git a/util/grub-install.c b/util/grub-install.c<br>
&gt; index 5354a6d..12d0bc2 100644<br>
&gt; --- a/util/grub-install.c<br>
&gt; +++ b/util/grub-install.c<br>
&gt; @@ -68,6 +68,7 @@ static int have_load_cfg =3D 0;<br>
&gt; =A0static FILE * load_cfg_f =3D NULL;<br>
&gt; =A0static char *load_cfg;<br>
&gt; =A0static int install_bootsector =3D 1;<br>
&gt; +static int no_rs_codes =3D 0;<br>
&gt;<br>
<br>
</div></div>=A0Negative logic variables are unreadable and prone to errors.=
 Could you<br>
use positive logic?<br></blockquote><div><br></div><div>Sure, changed in v3=
. =A0I left the actual option as --no-rs-codes, and it changes an option va=
riable from its default of 1 to 0.</div><div>=A0</div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border=
-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex">

<div><div>
&gt; =A0enum<br>
&gt; =A0 =A0{<br>
&gt; @@ -93,7 +94,8 @@ enum<br>
&gt; =A0 =A0 =A0OPTION_DEBUG_IMAGE,<br>
&gt; =A0 =A0 =A0OPTION_NO_FLOPPY,<br>
&gt; =A0 =A0 =A0OPTION_DISK_MODULE,<br>
&gt; - =A0 =A0OPTION_NO_BOOTSECTOR<br>
&gt; + =A0 =A0OPTION_NO_BOOTSECTOR,<br>
&gt; + =A0 =A0OPTION_NO_RS_CODES,<br>
&gt; =A0 =A0};<br>
&gt;<br>
&gt; =A0static int fs_probe =3D 1;<br>
&gt; @@ -180,6 +182,10 @@ argp_parser (int key, char *arg, struct argp_stat=
e *state)<br>
&gt; =A0 =A0 =A0 =A0install_bootsector =3D 0;<br>
&gt; =A0 =A0 =A0 =A0return 0;<br>
&gt;<br>
&gt; + =A0 =A0case OPTION_NO_RS_CODES:<br>
&gt; + =A0 =A0 =A0no_rs_codes =3D 1;<br>
&gt; + =A0 =A0 =A0return 0;<br>
&gt; +<br>
&gt; =A0 =A0 =A0case OPTION_DEBUG:<br>
&gt; =A0 =A0 =A0 =A0verbosity++;<br>
&gt; =A0 =A0 =A0 =A0return 0;<br>
&gt; @@ -238,6 +244,8 @@ static struct argp_option options[] =3D {<br>
&gt; =A0 =A0 N_(&quot;do not probe for filesystems in DEVICE&quot;), 0},<br=
>
&gt; =A0 =A0{&quot;no-bootsector&quot;, OPTION_NO_BOOTSECTOR, 0, 0,<br>
&gt; =A0 =A0 N_(&quot;do not install bootsector&quot;), 0},<br>
&gt; + =A0{&quot;no-rs-codes&quot;, OPTION_NO_RS_CODES, 0, 0,<br>
&gt; + =A0 N_(&quot;Do not apply any reed-solomon codes when embedding core=
.img, even if there is enough space.&quot;), 0},<br>
&gt;<br>
&gt; =A0 =A0{&quot;debug&quot;, OPTION_DEBUG, 0, OPTION_HIDDEN, 0, 2},<br>
&gt; =A0 =A0{&quot;no-floppy&quot;, OPTION_NO_FLOPPY, 0, OPTION_HIDDEN, 0, =
2},<br>
&gt; @@ -1412,12 +1420,13 @@ main (int argc, char *argv[])<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 &quot;boot.img&quot;);<br>
&gt; =A0 =A0 =A0 grub_install_copy_file (boot_img_src, boot_img, 1);<br>
&gt;<br>
&gt; - =A0 =A0 grub_util_info (&quot;%sgrub-bios-setup %s %s %s %s --direct=
ory=3D&#39;%s&#39; --device-map=3D&#39;%s&#39; &#39;%s&#39;&quot;,<br>
&gt; + =A0 =A0 grub_util_info (&quot;%sgrub-bios-setup %s %s %s %s %s --dir=
ectory=3D&#39;%s&#39; --device-map=3D&#39;%s&#39; &#39;%s&#39;&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 install_bootsector ? &quot=
;&quot; : &quot;NOT RUNNING: &quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 allow_floppy ? &quot;--all=
ow-floppy &quot; : &quot;&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 verbosity ? &quot;--verbos=
e &quot; : &quot;&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 force ? &quot;--force &quo=
t; : &quot;&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 !fs_probe ? &quot;--skip-f=
s-probe&quot; : &quot;&quot;,<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 no_rs_codes ? &quot;--no-rs-=
codes&quot; : &quot;&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 platdir,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 device_map,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 install_device);<br>
&gt; @@ -1426,7 +1435,7 @@ main (int argc, char *argv[])<br>
&gt; =A0 =A0 =A0 if (install_bootsector)<br>
&gt; =A0 =A0 =A0 =A0 grub_util_bios_setup (platdir, &quot;boot.img&quot;, &=
quot;core.img&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 install_dr=
ive, force,<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 fs_probe, al=
low_floppy);<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 fs_probe, al=
low_floppy, no_rs_codes);<br>
&gt; =A0 =A0 =A0 break;<br>
&gt; =A0 =A0 =A0 =A0}<br>
&gt; =A0 =A0 =A0case GRUB_INSTALL_PLATFORM_SPARC64_IEEE1275:<br>
&gt; @@ -1438,12 +1447,13 @@ main (int argc, char *argv[])<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 &quot;boot.img&quot;);<br>
&gt; =A0 =A0 =A0 grub_install_copy_file (boot_img_src, boot_img, 1);<br>
&gt;<br>
&gt; - =A0 =A0 grub_util_info (&quot;%sgrub-sparc64-setup %s %s %s %s --dir=
ectory=3D&#39;%s&#39; --device-map=3D&#39;%s&#39; &#39;%s&#39;&quot;,<br>
&gt; + =A0 =A0 grub_util_info (&quot;%sgrub-sparc64-setup %s %s %s %s %s --=
directory=3D&#39;%s&#39; --device-map=3D&#39;%s&#39; &#39;%s&#39;&quot;,<br=
>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 install_bootsector ? &quot=
;&quot; : &quot;NOT RUNNING: &quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 allow_floppy ? &quot;--all=
ow-floppy &quot; : &quot;&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 verbosity ? &quot;--verbos=
e &quot; : &quot;&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 force ? &quot;--force &quo=
t; : &quot;&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 !fs_probe ? &quot;--skip-f=
s-probe&quot; : &quot;&quot;,<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 no_rs_codes ? &quot;--no-rs-=
codes&quot; : &quot;&quot;,<br>
</div></div>On sparc it has no effect.<br></blockquote><div><br></div><div>=
Okay, added __attribute__ ((unused)) and a comment where it gets passed a 0=
 on sparc64. =A0The way setup.c is written it would be more invasive to act=
ually drop the parameter.</div>
<div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-left=
-style:solid;padding-left:1ex">

<div>&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 platdir,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 device_map,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 install_drive);<br>
&gt; @@ -1452,7 +1462,7 @@ main (int argc, char *argv[])<br>
&gt; =A0 =A0 =A0 if (install_bootsector)<br>
&gt; =A0 =A0 =A0 =A0 grub_util_sparc_setup (platdir, &quot;boot.img&quot;, =
&quot;core.img&quot;,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0install=
_device, force,<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0fs_probe,=
 allow_floppy);<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0fs_probe,=
 allow_floppy, no_rs_codes);<br>
&gt; =A0 =A0 =A0 break;<br>
&gt; =A0 =A0 =A0 =A0}<br>
&gt;<br>
&gt; diff --git a/util/grub-setup.c b/util/grub-setup.c<br>
&gt; index 90b9de0..41344d2 100644<br>
&gt; --- a/util/grub-setup.c<br>
&gt; +++ b/util/grub-setup.c<br>
&gt; @@ -82,7 +82,8 @@ static struct argp_option options[] =3D {<br>
&gt; =A0 =A0 /* TRANSLATORS: The potential breakage isn&#39;t limited to fl=
oppies but it&#39;s<br>
&gt; =A0 =A0 =A0 =A0likely to make the install unbootable from HDD. =A0*/<b=
r>
&gt; =A0 =A0 N_(&quot;make the drive also bootable as floppy (default for f=
dX devices). May break on some BIOSes.&quot;), 0},<br>
&gt; -<br>
&gt; + =A0{&quot;no-rs-codes&quot;, &#39;n&#39;, 0, =A0 =A0 =A00,<br>
&gt; + =A0 N_(&quot;Do not apply any reed-solomon codes when embedding core=
.img, even if there is enough space.&quot;), 0},<br>
</div>It doesn&#39;t seem to be important enough to give it a letter of its=
 own.<br></blockquote><div><br></div><div>Okay, dropped. =A0Not sure if the=
 way I #defined a NO_RS_CODES_KEY -1 is the right way to do an option with =
no short form.</div>

<div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-left=
-style:solid;padding-left:1ex">
<div>&gt; =A0 =A0{ 0, 0, 0, 0, 0, 0 }<br>
&gt; =A0};<br>
&gt;<br>
</div>Don&#39;t add it on sparc, it doesn&#39;t have any effect there.<br>
<div><div>&gt; @@ -118,6 +119,7 @@ struct arguments<br>
&gt; =A0 =A0int =A0fs_probe;<br>
&gt; =A0 =A0int allow_floppy;<br>
&gt; =A0 =A0char *device;<br>
&gt; + =A0int no_rs_codes;<br>
&gt; =A0};<br>
&gt;<br>
&gt; =A0static error_t<br>
&gt; @@ -173,6 +175,10 @@ argp_parser (int key, char *arg, struct argp_stat=
e *state)<br>
&gt; =A0 =A0 =A0 =A0 =A0verbosity++;<br>
&gt; =A0 =A0 =A0 =A0 =A0break;<br>
&gt;<br>
&gt; + =A0 =A0 =A0case &#39;n&#39;:<br>
&gt; + =A0 =A0 =A0 =A0arguments-&gt;no_rs_codes =3D 1;<br>
&gt; + =A0 =A0 =A0 =A0break;<br>
&gt; +<br>
&gt; =A0 =A0 =A0 =A0case ARGP_KEY_ARG:<br>
&gt; =A0 =A0 =A0 =A0 =A0if (state-&gt;arg_num =3D=3D 0)<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0arguments-&gt;device =3D xstrdup(arg);<br>
&gt; @@ -292,7 +298,8 @@ main (int argc, char *argv[])<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0arguments.boot_file ? : DEFAULT_BOO=
T_FILE,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0arguments.core_file ? : DEFAULT_COR=
E_FILE,<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0dest_dev, arguments.force,<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0arguments.fs_probe, arguments.allow_f=
loppy);<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0arguments.fs_probe, arguments.allow_f=
loppy,<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0arguments.no_rs_codes);<br>
&gt;<br>
&gt; =A0 =A0/* Free resources. =A0*/<br>
&gt; =A0 =A0grub_fini_all ();<br>
&gt; diff --git a/util/setup.c b/util/setup.c<br>
&gt; index 337c304..b60a109 100644<br>
&gt; --- a/util/setup.c<br>
&gt; +++ b/util/setup.c<br>
&gt; @@ -248,7 +248,7 @@ void<br>
&gt; =A0SETUP (const char *dir,<br>
&gt; =A0 =A0 =A0 =A0 const char *boot_file, const char *core_file,<br>
&gt; =A0 =A0 =A0 =A0 const char *dest, int force,<br>
&gt; - =A0 =A0 =A0 int fs_probe, int allow_floppy)<br>
&gt; + =A0 =A0 =A0 int fs_probe, int allow_floppy, int no_rs_codes)<br>
&gt; =A0{<br>
&gt; =A0 =A0char *core_path;<br>
&gt; =A0 =A0char *boot_img, *core_img, *boot_path;<br>
&gt; @@ -486,7 +486,11 @@ SETUP (const char *dir,<br>
&gt;<br>
&gt; =A0 =A0 =A0nsec =3D core_sectors;<br>
&gt;<br>
&gt; - =A0 =A0maxsec =3D 2 * core_sectors;<br>
&gt; + =A0 =A0if (!no_rs_codes)<br>
&gt; + =A0 =A0 =A0maxsec =3D 2 * core_sectors;<br>
&gt; + =A0 =A0else<br>
&gt; + =A0 =A0 =A0maxsec =3D core_sectors;<br>
&gt; +<br>
&gt; =A0 =A0 =A0if (maxsec &gt; ((0x78000 - GRUB_KERNEL_I386_PC_LINK_ADDR)<=
br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 &gt;&gt; GRUB_DISK_SECTOR_BITS))<br>
&gt; =A0 =A0 =A0 =A0maxsec =3D ((0x78000 - GRUB_KERNEL_I386_PC_LINK_ADDR)<b=
r>
&gt; @@ -547,27 +551,29 @@ SETUP (const char *dir,<br>
&gt; =A0 =A0 =A0bl.first_block =3D (struct grub_boot_blocklist *) (core_img=
<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0+ GRUB_DISK_SECTOR_SIZE<br>
&gt; =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0- sizeof (*bl.block));<br>
&gt; -<br>
&gt; - =A0 =A0grub_size_t no_rs_length;<br>
&gt; - =A0 =A0grub_set_unaligned32 ((core_img + GRUB_DISK_SECTOR_SIZE<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0+ GRUB_KERNEL_I386_PC=
_REED_SOLOMON_REDUNDANCY),<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 grub_host_to_target32 (n=
sec * GRUB_DISK_SECTOR_SIZE - core_size));<br>
&gt; - =A0 =A0no_rs_length =3D grub_target_to_host16<br>
&gt; - =A0 =A0 =A0(grub_get_unaligned16 (core_img<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0+ GRUB_DISK_SECTO=
R_SIZE<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0+ GRUB_KERNEL_I38=
6_PC_NO_REED_SOLOMON_LENGTH));<br>
&gt; -<br>
&gt; - =A0 =A0if (no_rs_length =3D=3D 0xffff)<br>
&gt; - =A0 =A0 =A0grub_util_error (&quot;%s&quot;, _(&quot;core.img version=
 mismatch&quot;));<br>
&gt; -<br>
&gt; - =A0 =A0void *tmp =3D xmalloc (core_size);<br>
&gt; - =A0 =A0grub_memcpy (tmp, core_img, core_size);<br>
&gt; - =A0 =A0grub_reed_solomon_add_redundancy (core_img + no_rs_length + G=
RUB_DISK_SECTOR_SIZE,<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
core_size - no_rs_length - GRUB_DISK_SECTOR_SIZE,<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
nsec * GRUB_DISK_SECTOR_SIZE<br>
&gt; - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
- core_size);<br>
&gt; - =A0 =A0assert (grub_memcmp (tmp, core_img, core_size) =3D=3D 0);<br>
&gt; - =A0 =A0free (tmp);<br>
&gt; + =A0 =A0if (!no_rs_codes)<br>
&gt; + =A0 =A0 =A0{<br>
&gt; + =A0 =A0 =A0 =A0grub_size_t no_rs_length;<br>
&gt; + =A0 =A0 =A0 =A0grub_set_unaligned32 ((core_img + GRUB_DISK_SECTOR_SI=
ZE<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 + GRUB_K=
ERNEL_I386_PC_REED_SOLOMON_REDUNDANCY),<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_host=
_to_target32 (nsec * GRUB_DISK_SECTOR_SIZE - core_size));<br>
&gt; + =A0 =A0 =A0 =A0no_rs_length =3D grub_target_to_host16<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0(grub_get_unaligned16 (core_img<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
+ GRUB_DISK_SECTOR_SIZE<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
+ GRUB_KERNEL_I386_PC_NO_REED_SOLOMON_LENGTH));<br>
&gt; +<br>
&gt; + =A0 =A0 =A0 =A0if (no_rs_length =3D=3D 0xffff)<br>
&gt; + =A0 =A0 =A0 =A0 =A0grub_util_error (&quot;%s&quot;, _(&quot;core.img=
 version mismatch&quot;));<br>
&gt; +<br>
</div></div>I&#39;d keep this check<br></blockquote><div><br></div><div>Oka=
y, moved it outside.</div><div>=A0</div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-color:rg=
b(204,204,204);border-left-style:solid;padding-left:1ex">


<div><div>&gt; + =A0 =A0 =A0 =A0void *tmp =3D xmalloc (core_size);<br>
&gt; + =A0 =A0 =A0 =A0grub_memcpy (tmp, core_img, core_size);<br>
&gt; + =A0 =A0 =A0 =A0grub_reed_solomon_add_redundancy (core_img + no_rs_le=
ngth + GRUB_DISK_SECTOR_SIZE,<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0core_size - no_rs_length - GRUB_DISK_SECTOR_SIZE,<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0nsec * GRUB_DISK_SECTOR_SIZE<br>
&gt; + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0- core_size);<br>
&gt; + =A0 =A0 =A0 =A0assert (grub_memcmp (tmp, core_img, core_size) =3D=3D=
 0);<br>
&gt; + =A0 =A0 =A0 =A0free (tmp);<br>
&gt; + =A0 =A0 =A0}<br>
&gt;<br>
&gt; =A0 =A0 =A0/* Write the core image onto the disk. =A0*/<br>
&gt; =A0 =A0 =A0for (i =3D 0; i &lt; nsec; i++)<br>
&gt; @@ -762,4 +768,3 @@ unable_to_embed:<br>
&gt; =A0 =A0grub_device_close (dest_dev);<br>
&gt; =A0 =A0grub_device_close (root_dev);<br>
&gt; =A0}<br>
&gt; -<br>
&gt;<br>
<br>
<br>
</div></div><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div></div>

--047d7b2e10d306248904ec166972--

