Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oLAX7-0007CP-5W
	for mharc-grub-devel@gnu.org; Mon, 08 Aug 2022 17:43:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59100)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oLAX4-0007BO-Od
 for grub-devel@gnu.org; Mon, 08 Aug 2022 17:43:31 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d]:38599)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oLAX1-0002j8-Ch
 for grub-devel@gnu.org; Mon, 08 Aug 2022 17:43:30 -0400
Received: by mail-ed1-x52d.google.com with SMTP id a89so12958562edf.5
 for <grub-devel@gnu.org>; Mon, 08 Aug 2022 14:43:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=WOREGVudCL0UlWlowoI45j3nhKR3KkDw2C0at4HbOxI=;
 b=Dp+b66iW4LVYlJe5Bg0BSYO5aH1gNG+IZpV+KvVGn9QcSB+Y3LJ1TrJ90B3HCEMEzL
 rkMQJE6Jne6HlBtbsrBMG9ntqwJv3HxTmFto9ngpzrRMAbI36y5+jvGzhXReAp4GtSGA
 oGB1ICF69nWAkBsVPWSBoYfMqFyYHDnhK3krgIjY6X4MvcpZYHME7QTHRiArtB47Wevm
 lvWtryG/ffDudYSsU3zUzJeGYFTU/jDKuOETozw1WQ4C8zdI5cOQJYXkiaJYOsSLxAs0
 dZsR1nwBKhq2v+45WkM7LfgfFpY7uYvtEeug+wSWEgcni5UFVA/GPiKKC4EYJjOrJiYJ
 xZVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=WOREGVudCL0UlWlowoI45j3nhKR3KkDw2C0at4HbOxI=;
 b=4pKMp9J7lJ35JO3wFHR1X6NYxFlFHUoa4U15pNHX05QOp862ZXpW6pzfPFkyLFvDgk
 RWnp6jqSJYEh6fVJq21QMZaIUk6TQrIRSURyuJTB2+Dus/3og9GdZJOH4A+o1J6Txnwk
 FrJDQO9JP6ma3AVLmIUFsneEWcLCZMXD4ZL3FxLDvOvkbyJcC/KshN7+v0pSjG53qFq4
 C5mpe07+4ah/AA0C+DpWI8tjzJZny7ymEBFZQL9iy0gYSRDu+vaYNO4llK7T7LYxenXz
 RjA+Cx39yO2m2KCi0h7wcsRNsynP7BRym7DhhDLeMCtScp0XS7HFtqitkwBOB841lhbg
 65qg==
X-Gm-Message-State: ACgBeo3bOsnAJEerNDTVi4fJWCEvblLX9t2UjfdhrJ2SYtTC1VYOHj9K
 jCF6B1niRw6kDeoqKjd9GkiPTMaPI76KlQ19lx5txc18
X-Google-Smtp-Source: AA6agR4uUm73lhX5NWTo6EjYFvU7ZbNth42P3DXz6AKcZGB0knGqmEi+7LBopBnvYmQJszc9pxQL06378pBncSz7d74=
X-Received: by 2002:a05:6402:328a:b0:43d:f295:f14c with SMTP id
 f10-20020a056402328a00b0043df295f14cmr19467483eda.299.1659995004950; Mon, 08
 Aug 2022 14:43:24 -0700 (PDT)
MIME-Version: 1.0
References: <20220719203934.319797-1-rharwood@redhat.com>
In-Reply-To: <20220719203934.319797-1-rharwood@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 8 Aug 2022 23:43:15 +0200
Message-ID: <CAEaD8JNOnW20W1LYCES2b5TVyfPynfzY2fu2gbdX-_YBxerrDg@mail.gmail.com>
Subject: Re: [PATCH v2 1/1] Add support for grub-emu to kexec Linux menu
 entries
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000995b5205e5c1b4e3"
Received-SPF: pass client-ip=2a00:1450:4864:20::52d;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 08 Aug 2022 21:43:31 -0000

--000000000000995b5205e5c1b4e3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I like it in general however I had a comment: in future GRUB could be able
to do the same through second approach: load a constructed kexec blob with
all the parts. This would allow to e.g. kexec FreeBSD. This didn't have to
be implemented now. Meanwhile can we use "kexec" as command name? It's fine
to have aliases "linux" and co, just let's have a command line that won't
be broken if second approach becomes a reality

Le mar. 19 juil. 2022, 22:40, Robbie Harwood <rharwood@redhat.com> a =C3=A9=
crit :

> From: Raymund Will <rw@suse.com>
>
> The GRUB emulator is used as a debugging utility but it could also be use=
d
> as a user-space bootloader if there is support to boot an operating syste=
m.
>
> The Linux kernel is already able to (re)boot another kernel via the kexec
> boot mechanism. So the grub-emu tool could rely on this feature and have
> linux and initrd commands that are used to pass a kernel, initramfs image
> and command line parameters to kexec for booting a selected menu entry.
>
> By default the systemctl kexec option is used so systemd can shutdown all
> of the running services before doing a reboot using kexec. But if this is
> not present, it fallbacks to executing the kexec user-space tool directly=
.
>
> Signed-off-by: Raymund Will <rw@suse.com>
> Signed-off-by: John Jolly <jjolly@suse.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  grub-core/Makefile.am        |   1 +
>  grub-core/Makefile.core.def  |   2 +-
>  grub-core/kern/emu/main.c    |   4 +
>  grub-core/kern/emu/misc.c    |  18 +++-
>  grub-core/loader/emu/linux.c | 182 +++++++++++++++++++++++++++++++++++
>  include/grub/emu/exec.h      |   4 +-
>  include/grub/emu/hostfile.h  |   3 +-
>  include/grub/emu/misc.h      |   3 +
>  8 files changed, 213 insertions(+), 4 deletions(-)
>  create mode 100644 grub-core/loader/emu/linux.c
>
> diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am
> index ee88e44e97..80e7a83edf 100644
> --- a/grub-core/Makefile.am
> +++ b/grub-core/Makefile.am
> @@ -307,6 +307,7 @@ KERNEL_HEADER_FILES +=3D
> $(top_srcdir)/include/grub/emu/net.h
>  KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/emu/hostdisk.h
>  KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/emu/hostfile.h
>  KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/extcmd.h
> +KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/emu/exec.h
>  if COND_GRUB_EMU_SDL
>  KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/sdl.h
>  endif
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 7159948721..5350408601 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1816,9 +1816,9 @@ module =3D {
>    arm64 =3D loader/arm64/linux.c;
>    riscv32 =3D loader/riscv/linux.c;
>    riscv64 =3D loader/riscv/linux.c;
> +  emu =3D loader/emu/linux.c;
>    common =3D loader/linux.c;
>    common =3D lib/cmdline.c;
> -  enable =3D noemu;
>  };
>
>  module =3D {
> diff --git a/grub-core/kern/emu/main.c b/grub-core/kern/emu/main.c
> index 44e087e988..b4da9d21cf 100644
> --- a/grub-core/kern/emu/main.c
> +++ b/grub-core/kern/emu/main.c
> @@ -107,6 +107,7 @@ static struct argp_option options[] =3D {
>     N_("use GRUB files in the directory DIR [default=3D%s]"), 0},
>    {"verbose",     'v', 0,      0, N_("print verbose messages."), 0},
>    {"hold",     'H', N_("SECS"),      OPTION_ARG_OPTIONAL, N_("wait until
> a debugger will attach"), 0},
> +  {"kexec",       'X', 0,      0, N_("use kexec to boot Linux kernels.")=
,
> 0},
>    { 0, 0, 0, 0, 0, 0 }
>  };
>
> @@ -164,6 +165,9 @@ argp_parser (int key, char *arg, struct argp_state
> *state)
>      case 'v':
>        verbosity++;
>        break;
> +    case 'X':
> +      grub_util_set_kexecute ();
> +      break;
>
>      case ARGP_KEY_ARG:
>        {
> diff --git a/grub-core/kern/emu/misc.c b/grub-core/kern/emu/misc.c
> index d0e7a107e7..521220b49d 100644
> --- a/grub-core/kern/emu/misc.c
> +++ b/grub-core/kern/emu/misc.c
> @@ -39,6 +39,7 @@
>  #include <grub/emu/misc.h>
>
>  int verbosity;
> +int kexecute;
>
>  void
>  grub_util_warn (const char *fmt, ...)
> @@ -82,7 +83,7 @@ grub_util_error (const char *fmt, ...)
>    vfprintf (stderr, fmt, ap);
>    va_end (ap);
>    fprintf (stderr, ".\n");
> -  exit (1);
> +  grub_exit ();
>  }
>
>  void *
> @@ -153,6 +154,9 @@ xasprintf (const char *fmt, ...)
>  void
>  grub_exit (void)
>  {
> +#if defined (GRUB_KERNEL)
> +  grub_reboot ();
> +#endif
>    exit (1);
>  }
>  #endif
> @@ -214,3 +218,15 @@ grub_util_load_image (const char *path, char *buf)
>
>    fclose (fp);
>  }
> +
> +void
> +grub_util_set_kexecute (void)
> +{
> +  kexecute++;
> +}
> +
> +int
> +grub_util_get_kexecute (void)
> +{
> +  return kexecute;
> +}
> diff --git a/grub-core/loader/emu/linux.c b/grub-core/loader/emu/linux.c
> new file mode 100644
> index 0000000000..020cf56cd1
> --- /dev/null
> +++ b/grub-core/loader/emu/linux.c
> @@ -0,0 +1,182 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2006,2007,2008,2009,2010  Free Software Foundation, In=
c.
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
> +#include <grub/loader.h>
> +#include <grub/dl.h>
> +#include <grub/command.h>
> +#include <grub/time.h>
> +
> +#include <grub/emu/exec.h>
> +#include <grub/emu/hostfile.h>
> +#include <grub/emu/misc.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +static grub_dl_t my_mod;
> +
> +static char *kernel_path;
> +static char *initrd_path;
> +static char *boot_cmdline;
> +
> +static grub_err_t
> +grub_linux_boot (void)
> +{
> +  grub_err_t rc =3D GRUB_ERR_NONE;
> +  char *initrd_param;
> +  const char *kexec[] =3D { "kexec", "-l", kernel_path, boot_cmdline, NU=
LL,
> NULL };
> +  const char *systemctl[] =3D { "systemctl", "kexec", NULL };
> +  int kexecute =3D grub_util_get_kexecute ();
> +
> +  if (initrd_path)
> +    {
> +      initrd_param =3D grub_xasprintf ("--initrd=3D%s", initrd_path);
> +      kexec[3] =3D initrd_param;
> +      kexec[4] =3D boot_cmdline;
> +    }
> +  else
> +    {
> +      initrd_param =3D grub_xasprintf ("%s", "");
> +    }
> +
> +  grub_dprintf ("linux", "%serforming 'kexec -l %s %s %s'\n",
> +                (kexecute) ? "P" : "Not p",
> +                kernel_path, initrd_param, boot_cmdline);
> +
> +  if (kexecute)
> +    rc =3D grub_util_exec (kexec);
> +
> +  grub_free(initrd_param);
> +
> +  if (rc !=3D GRUB_ERR_NONE)
> +    {
> +      grub_error (rc, N_("Error trying to perform kexec load
> operation."));
> +      grub_sleep (3);
> +      return rc;
> +    }
> +
> +  if (kexecute < 1)
> +    grub_fatal (N_("Use '"PACKAGE"-emu --kexec' to force a system
> restart."));
> +
> +  grub_dprintf ("linux", "Performing 'systemctl kexec' (%s) ",
> +               (kexecute=3D=3D1) ? "do-or-die" : "just-in-case");
> +  rc =3D grub_util_exec (systemctl);
> +
> +  if (rc =3D=3D GRUB_ERR_NONE)
> +    return rc;
> +
> +  grub_error (rc, N_("Error trying to perform 'systemctl kexec'"));
> +
> +  /* need to check read-only root before resetting hard!? */
> +  grub_dprintf ("linux", "Performing 'kexec -e -x'");
> +  kexec[1] =3D "-e";
> +  kexec[2] =3D "-x";
> +  kexec[3] =3D NULL;
> +  rc =3D grub_util_exec (kexec);
> +  if ( rc !=3D GRUB_ERR_NONE )
> +    grub_fatal (N_("Error trying to directly perform 'kexec -e'."));
> +
> +  return rc;
> +}
> +
> +static grub_err_t
> +grub_linux_unload (void)
> +{
> +  grub_dl_unref (my_mod);
> +  if ( boot_cmdline !=3D NULL )
> +    grub_free (boot_cmdline);
> +  boot_cmdline =3D NULL;
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)), int argc,
> char *argv[])
> +{
> +  int i;
> +  char *tempstr;
> +
> +  grub_dl_ref (my_mod);
> +
> +  if (argc =3D=3D 0)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> +
> +  if ( !grub_util_is_regular (argv[0]) )
> +    return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("Cannot find kernel
> file %s"), argv[0]);
> +
> +  if ( kernel_path !=3D NULL )
> +    grub_free (kernel_path);
> +
> +  kernel_path =3D grub_xasprintf ("%s", argv[0]);
> +
> +  if ( boot_cmdline !=3D NULL )
> +    {
> +      grub_free(boot_cmdline);
> +      boot_cmdline =3D NULL;
> +    }
> +
> +  if ( argc > 1 )
> +    {
> +      boot_cmdline =3D grub_xasprintf("--command-line=3D%s", argv[1]);
> +      for ( i =3D 2; i < argc; i++ )
> +        {
> +          tempstr =3D grub_xasprintf("%s %s", boot_cmdline, argv[i]);
> +          grub_free(boot_cmdline);
> +          boot_cmdline =3D tempstr;
> +        }
> +    }
> +
> +  grub_loader_set (grub_linux_boot, grub_linux_unload, 0);
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)), int argc,
> char *argv[])
> +{
> +  if (argc =3D=3D 0)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> +
> +  if ( !grub_util_is_regular (argv[0]) )
> +    return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("Cannot find initrd
> file %s"), argv[0]);
> +
> +  if ( initrd_path !=3D NULL )
> +    grub_free (initrd_path);
> +
> +  initrd_path =3D grub_xasprintf("%s", argv[0]);
> +
> +  grub_dl_unref (my_mod);
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_command_t cmd_linux, cmd_initrd;
> +
> +GRUB_MOD_INIT (linux)
> +{
> +  cmd_linux =3D grub_register_command ("linux", grub_cmd_linux, 0, N_("L=
oad
> Linux."));
> +  cmd_initrd =3D grub_register_command ("initrd", grub_cmd_initrd, 0,
> N_("Load initrd."));
> +  my_mod =3D mod;
> +  kernel_path =3D NULL;
> +  initrd_path =3D NULL;
> +  boot_cmdline =3D NULL;
> +}
> +
> +GRUB_MOD_FINI (linux)
> +{
> +  grub_unregister_command (cmd_linux);
> +  grub_unregister_command (cmd_initrd);
> +}
> diff --git a/include/grub/emu/exec.h b/include/grub/emu/exec.h
> index d1073ef86a..1b61b4a2e5 100644
> --- a/include/grub/emu/exec.h
> +++ b/include/grub/emu/exec.h
> @@ -23,6 +23,8 @@
>  #include <stdarg.h>
>
>  #include <sys/types.h>
> +#include <grub/symbol.h>
> +
>  pid_t
>  grub_util_exec_pipe (const char *const *argv, int *fd);
>  pid_t
> @@ -32,7 +34,7 @@ int
>  grub_util_exec_redirect_all (const char *const *argv, const char
> *stdin_file,
>                              const char *stdout_file, const char
> *stderr_file);
>  int
> -grub_util_exec (const char *const *argv);
> +EXPORT_FUNC(grub_util_exec) (const char *const *argv);
>  int
>  grub_util_exec_redirect (const char *const *argv, const char *stdin_file=
,
>                          const char *stdout_file);
> diff --git a/include/grub/emu/hostfile.h b/include/grub/emu/hostfile.h
> index cfb1e2b566..a61568e36e 100644
> --- a/include/grub/emu/hostfile.h
> +++ b/include/grub/emu/hostfile.h
> @@ -22,6 +22,7 @@
>  #include <grub/disk.h>
>  #include <grub/partition.h>
>  #include <sys/types.h>
> +#include <grub/symbol.h>
>  #include <grub/osdep/hostfile.h>
>
>  int
> @@ -29,7 +30,7 @@ grub_util_is_directory (const char *path);
>  int
>  grub_util_is_special_file (const char *path);
>  int
> -grub_util_is_regular (const char *path);
> +EXPORT_FUNC(grub_util_is_regular) (const char *path);
>
>  char *
>  grub_util_path_concat (size_t n, ...);
> diff --git a/include/grub/emu/misc.h b/include/grub/emu/misc.h
> index ff9c48a649..01056954b9 100644
> --- a/include/grub/emu/misc.h
> +++ b/include/grub/emu/misc.h
> @@ -57,6 +57,9 @@ void EXPORT_FUNC(grub_util_warn) (const char *fmt, ...)
> __attribute__ ((format (
>  void EXPORT_FUNC(grub_util_info) (const char *fmt, ...) __attribute__
> ((format (GNU_PRINTF, 1, 2)));
>  void EXPORT_FUNC(grub_util_error) (const char *fmt, ...) __attribute__
> ((format (GNU_PRINTF, 1, 2), noreturn));
>
> +void EXPORT_FUNC(grub_util_set_kexecute) (void);
> +int EXPORT_FUNC(grub_util_get_kexecute) (void) WARN_UNUSED_RESULT;
> +
>  grub_uint64_t EXPORT_FUNC (grub_util_get_cpu_time_ms) (void);
>
>  #ifdef HAVE_DEVICE_MAPPER
> --
> 2.35.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000995b5205e5c1b4e3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I like it in general however I had a comment: in future G=
RUB could be able to do the same through second approach: load a constructe=
d kexec blob with all the parts. This would allow to e.g. kexec FreeBSD. Th=
is didn&#39;t have to be implemented now. Meanwhile can we use &quot;kexec&=
quot; as command name? It&#39;s fine to have aliases &quot;linux&quot; and =
co, just let&#39;s have a command line that won&#39;t be broken if second a=
pproach becomes a reality</div><br><div class=3D"gmail_quote"><div dir=3D"l=
tr" class=3D"gmail_attr">Le mar. 19 juil. 2022, 22:40, Robbie Harwood &lt;<=
a href=3D"mailto:rharwood@redhat.com">rharwood@redhat.com</a>&gt; a =C3=A9c=
rit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Raymund Will &lt;<=
a href=3D"mailto:rw@suse.com" target=3D"_blank" rel=3D"noreferrer">rw@suse.=
com</a>&gt;<br>
<br>
The GRUB emulator is used as a debugging utility but it could also be used<=
br>
as a user-space bootloader if there is support to boot an operating system.=
<br>
<br>
The Linux kernel is already able to (re)boot another kernel via the kexec<b=
r>
boot mechanism. So the grub-emu tool could rely on this feature and have<br=
>
linux and initrd commands that are used to pass a kernel, initramfs image<b=
r>
and command line parameters to kexec for booting a selected menu entry.<br>
<br>
By default the systemctl kexec option is used so systemd can shutdown all<b=
r>
of the running services before doing a reboot using kexec. But if this is<b=
r>
not present, it fallbacks to executing the kexec user-space tool directly.<=
br>
<br>
Signed-off-by: Raymund Will &lt;<a href=3D"mailto:rw@suse.com" target=3D"_b=
lank" rel=3D"noreferrer">rw@suse.com</a>&gt;<br>
Signed-off-by: John Jolly &lt;<a href=3D"mailto:jjolly@suse.com" target=3D"=
_blank" rel=3D"noreferrer">jjolly@suse.com</a>&gt;<br>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br>
Signed-off-by: Robbie Harwood &lt;<a href=3D"mailto:rharwood@redhat.com" ta=
rget=3D"_blank" rel=3D"noreferrer">rharwood@redhat.com</a>&gt;<br>
---<br>
=C2=A0grub-core/Makefile.am=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A01 +<br=
>
=C2=A0grub-core/Makefile.core.def=C2=A0 |=C2=A0 =C2=A02 +-<br>
=C2=A0grub-core/kern/emu/main.c=C2=A0 =C2=A0 |=C2=A0 =C2=A04 +<br>
=C2=A0grub-core/kern/emu/misc.c=C2=A0 =C2=A0 |=C2=A0 18 +++-<br>
=C2=A0grub-core/loader/emu/linux.c | 182 ++++++++++++++++++++++++++++++++++=
+<br>
=C2=A0include/grub/emu/exec.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A04 +-<br>
=C2=A0include/grub/emu/hostfile.h=C2=A0 |=C2=A0 =C2=A03 +-<br>
=C2=A0include/grub/emu/misc.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A03 +<br>
=C2=A08 files changed, 213 insertions(+), 4 deletions(-)<br>
=C2=A0create mode 100644 grub-core/loader/emu/linux.c<br>
<br>
diff --git a/grub-core/Makefile.am b/grub-core/Makefile.am<br>
index ee88e44e97..80e7a83edf 100644<br>
--- a/grub-core/Makefile.am<br>
+++ b/grub-core/Makefile.am<br>
@@ -307,6 +307,7 @@ KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/emu=
/net.h<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/emu/hostdisk.h<br=
>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/emu/hostfile.h<br=
>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/extcmd.h<br>
+KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/emu/exec.h<br>
=C2=A0if COND_GRUB_EMU_SDL<br>
=C2=A0KERNEL_HEADER_FILES +=3D $(top_srcdir)/include/grub/sdl.h<br>
=C2=A0endif<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 7159948721..5350408601 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -1816,9 +1816,9 @@ module =3D {<br>
=C2=A0 =C2=A0arm64 =3D loader/arm64/linux.c;<br>
=C2=A0 =C2=A0riscv32 =3D loader/riscv/linux.c;<br>
=C2=A0 =C2=A0riscv64 =3D loader/riscv/linux.c;<br>
+=C2=A0 emu =3D loader/emu/linux.c;<br>
=C2=A0 =C2=A0common =3D loader/linux.c;<br>
=C2=A0 =C2=A0common =3D lib/cmdline.c;<br>
-=C2=A0 enable =3D noemu;<br>
=C2=A0};<br>
<br>
=C2=A0module =3D {<br>
diff --git a/grub-core/kern/emu/main.c b/grub-core/kern/emu/main.c<br>
index 44e087e988..b4da9d21cf 100644<br>
--- a/grub-core/kern/emu/main.c<br>
+++ b/grub-core/kern/emu/main.c<br>
@@ -107,6 +107,7 @@ static struct argp_option options[] =3D {<br>
=C2=A0 =C2=A0 N_(&quot;use GRUB files in the directory DIR [default=3D%s]&q=
uot;), 0},<br>
=C2=A0 =C2=A0{&quot;verbose&quot;,=C2=A0 =C2=A0 =C2=A0&#39;v&#39;, 0,=C2=A0=
 =C2=A0 =C2=A0 0, N_(&quot;print verbose messages.&quot;), 0},<br>
=C2=A0 =C2=A0{&quot;hold&quot;,=C2=A0 =C2=A0 =C2=A0&#39;H&#39;, N_(&quot;SE=
CS&quot;),=C2=A0 =C2=A0 =C2=A0 OPTION_ARG_OPTIONAL, N_(&quot;wait until a d=
ebugger will attach&quot;), 0},<br>
+=C2=A0 {&quot;kexec&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;X&#39;, 0,=C2=A0=
 =C2=A0 =C2=A0 0, N_(&quot;use kexec to boot Linux kernels.&quot;), 0},<br>
=C2=A0 =C2=A0{ 0, 0, 0, 0, 0, 0 }<br>
=C2=A0};<br>
<br>
@@ -164,6 +165,9 @@ argp_parser (int key, char *arg, struct argp_state *sta=
te)<br>
=C2=A0 =C2=A0 =C2=A0case &#39;v&#39;:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0verbosity++;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
+=C2=A0 =C2=A0 case &#39;X&#39;:<br>
+=C2=A0 =C2=A0 =C2=A0 grub_util_set_kexecute ();<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
<br>
=C2=A0 =C2=A0 =C2=A0case ARGP_KEY_ARG:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
diff --git a/grub-core/kern/emu/misc.c b/grub-core/kern/emu/misc.c<br>
index d0e7a107e7..521220b49d 100644<br>
--- a/grub-core/kern/emu/misc.c<br>
+++ b/grub-core/kern/emu/misc.c<br>
@@ -39,6 +39,7 @@<br>
=C2=A0#include &lt;grub/emu/misc.h&gt;<br>
<br>
=C2=A0int verbosity;<br>
+int kexecute;<br>
<br>
=C2=A0void<br>
=C2=A0grub_util_warn (const char *fmt, ...)<br>
@@ -82,7 +83,7 @@ grub_util_error (const char *fmt, ...)<br>
=C2=A0 =C2=A0vfprintf (stderr, fmt, ap);<br>
=C2=A0 =C2=A0va_end (ap);<br>
=C2=A0 =C2=A0fprintf (stderr, &quot;.\n&quot;);<br>
-=C2=A0 exit (1);<br>
+=C2=A0 grub_exit ();<br>
=C2=A0}<br>
<br>
=C2=A0void *<br>
@@ -153,6 +154,9 @@ xasprintf (const char *fmt, ...)<br>
=C2=A0void<br>
=C2=A0grub_exit (void)<br>
=C2=A0{<br>
+#if defined (GRUB_KERNEL)<br>
+=C2=A0 grub_reboot ();<br>
+#endif<br>
=C2=A0 =C2=A0exit (1);<br>
=C2=A0}<br>
=C2=A0#endif<br>
@@ -214,3 +218,15 @@ grub_util_load_image (const char *path, char *buf)<br>
<br>
=C2=A0 =C2=A0fclose (fp);<br>
=C2=A0}<br>
+<br>
+void<br>
+grub_util_set_kexecute (void)<br>
+{<br>
+=C2=A0 kexecute++;<br>
+}<br>
+<br>
+int<br>
+grub_util_get_kexecute (void)<br>
+{<br>
+=C2=A0 return kexecute;<br>
+}<br>
diff --git a/grub-core/loader/emu/linux.c b/grub-core/loader/emu/linux.c<br=
>
new file mode 100644<br>
index 0000000000..020cf56cd1<br>
--- /dev/null<br>
+++ b/grub-core/loader/emu/linux.c<br>
@@ -0,0 +1,182 @@<br>
+/*<br>
+ *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
+ *=C2=A0 Copyright (C) 2006,2007,2008,2009,2010=C2=A0 Free Software Founda=
tion, Inc.<br>
+ *<br>
+ *=C2=A0 GRUB is free software: you can redistribute it and/or modify<br>
+ *=C2=A0 it under the terms of the GNU General Public License as published=
 by<br>
+ *=C2=A0 the Free Software Foundation, either version 3 of the License, or=
<br>
+ *=C2=A0 (at your option) any later version.<br>
+ *<br>
+ *=C2=A0 GRUB is distributed in the hope that it will be useful,<br>
+ *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warranty of<br=
>
+ *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=A0 See th=
e<br>
+ *=C2=A0 GNU General Public License for more details.<br>
+ *<br>
+ *=C2=A0 You should have received a copy of the GNU General Public License=
<br>
+ *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www.gnu.=
org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://www.g=
nu.org/licenses/</a>&gt;.<br>
+ */<br>
+<br>
+#include &lt;grub/loader.h&gt;<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/command.h&gt;<br>
+#include &lt;grub/time.h&gt;<br>
+<br>
+#include &lt;grub/emu/exec.h&gt;<br>
+#include &lt;grub/emu/hostfile.h&gt;<br>
+#include &lt;grub/emu/misc.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
+<br>
+static grub_dl_t my_mod;<br>
+<br>
+static char *kernel_path;<br>
+static char *initrd_path;<br>
+static char *boot_cmdline;<br>
+<br>
+static grub_err_t<br>
+grub_linux_boot (void)<br>
+{<br>
+=C2=A0 grub_err_t rc =3D GRUB_ERR_NONE;<br>
+=C2=A0 char *initrd_param;<br>
+=C2=A0 const char *kexec[] =3D { &quot;kexec&quot;, &quot;-l&quot;, kernel=
_path, boot_cmdline, NULL, NULL };<br>
+=C2=A0 const char *systemctl[] =3D { &quot;systemctl&quot;, &quot;kexec&qu=
ot;, NULL };<br>
+=C2=A0 int kexecute =3D grub_util_get_kexecute ();<br>
+<br>
+=C2=A0 if (initrd_path)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 initrd_param =3D grub_xasprintf (&quot;--initrd=3D%s&=
quot;, initrd_path);<br>
+=C2=A0 =C2=A0 =C2=A0 kexec[3] =3D initrd_param;<br>
+=C2=A0 =C2=A0 =C2=A0 kexec[4] =3D boot_cmdline;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 initrd_param =3D grub_xasprintf (&quot;%s&quot;, &quo=
t;&quot;);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;%serforming &#39;kexec -l %s=
 %s %s&#39;\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (kexecute) ? &quot=
;P&quot; : &quot;Not p&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 kernel_path, initr=
d_param, boot_cmdline);<br>
+<br>
+=C2=A0 if (kexecute)<br>
+=C2=A0 =C2=A0 rc =3D grub_util_exec (kexec);<br>
+<br>
+=C2=A0 grub_free(initrd_param);<br>
+<br>
+=C2=A0 if (rc !=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (rc, N_(&quot;Error trying to perform kexe=
c load operation.&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 grub_sleep (3);<br>
+=C2=A0 =C2=A0 =C2=A0 return rc;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (kexecute &lt; 1)<br>
+=C2=A0 =C2=A0 grub_fatal (N_(&quot;Use &#39;&quot;PACKAGE&quot;-emu --kexe=
c&#39; to force a system restart.&quot;));<br>
+<br>
+=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;Performing &#39;systemctl ke=
xec&#39; (%s) &quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(kexecute=3D=3D1) ?=
 &quot;do-or-die&quot; : &quot;just-in-case&quot;);<br>
+=C2=A0 rc =3D grub_util_exec (systemctl);<br>
+<br>
+=C2=A0 if (rc =3D=3D GRUB_ERR_NONE)<br>
+=C2=A0 =C2=A0 return rc;<br>
+<br>
+=C2=A0 grub_error (rc, N_(&quot;Error trying to perform &#39;systemctl kex=
ec&#39;&quot;));<br>
+<br>
+=C2=A0 /* need to check read-only root before resetting hard!? */<br>
+=C2=A0 grub_dprintf (&quot;linux&quot;, &quot;Performing &#39;kexec -e -x&=
#39;&quot;);<br>
+=C2=A0 kexec[1] =3D &quot;-e&quot;;<br>
+=C2=A0 kexec[2] =3D &quot;-x&quot;;<br>
+=C2=A0 kexec[3] =3D NULL;<br>
+=C2=A0 rc =3D grub_util_exec (kexec);<br>
+=C2=A0 if ( rc !=3D GRUB_ERR_NONE )<br>
+=C2=A0 =C2=A0 grub_fatal (N_(&quot;Error trying to directly perform &#39;k=
exec -e&#39;.&quot;));<br>
+<br>
+=C2=A0 return rc;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_linux_unload (void)<br>
+{<br>
+=C2=A0 grub_dl_unref (my_mod);<br>
+=C2=A0 if ( boot_cmdline !=3D NULL )<br>
+=C2=A0 =C2=A0 grub_free (boot_cmdline);<br>
+=C2=A0 boot_cmdline =3D NULL;<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)), int argc, cha=
r *argv[])<br>
+{<br>
+=C2=A0 int i;<br>
+=C2=A0 char *tempstr;<br>
+<br>
+=C2=A0 grub_dl_ref (my_mod);<br>
+<br>
+=C2=A0 if (argc =3D=3D 0)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;filename =
expected&quot;));<br>
+<br>
+=C2=A0 if ( !grub_util_is_regular (argv[0]) )<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_(&quot;Cannot =
find kernel file %s&quot;), argv[0]);<br>
+<br>
+=C2=A0 if ( kernel_path !=3D NULL )<br>
+=C2=A0 =C2=A0 grub_free (kernel_path);<br>
+<br>
+=C2=A0 kernel_path =3D grub_xasprintf (&quot;%s&quot;, argv[0]);<br>
+<br>
+=C2=A0 if ( boot_cmdline !=3D NULL )<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free(boot_cmdline);<br>
+=C2=A0 =C2=A0 =C2=A0 boot_cmdline =3D NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if ( argc &gt; 1 )<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 boot_cmdline =3D grub_xasprintf(&quot;--command-line=
=3D%s&quot;, argv[1]);<br>
+=C2=A0 =C2=A0 =C2=A0 for ( i =3D 2; i &lt; argc; i++ )<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 tempstr =3D grub_xasprintf(&quot;%s %s&=
quot;, boot_cmdline, argv[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(boot_cmdline);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 boot_cmdline =3D tempstr;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_loader_set (grub_linux_boot, grub_linux_unload, 0);<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)), int argc, ch=
ar *argv[])<br>
+{<br>
+=C2=A0 if (argc =3D=3D 0)<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;filename =
expected&quot;));<br>
+<br>
+=C2=A0 if ( !grub_util_is_regular (argv[0]) )<br>
+=C2=A0 =C2=A0 return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_(&quot;Cannot =
find initrd file %s&quot;), argv[0]);<br>
+<br>
+=C2=A0 if ( initrd_path !=3D NULL )<br>
+=C2=A0 =C2=A0 grub_free (initrd_path);<br>
+<br>
+=C2=A0 initrd_path =3D grub_xasprintf(&quot;%s&quot;, argv[0]);<br>
+<br>
+=C2=A0 grub_dl_unref (my_mod);<br>
+<br>
+=C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_command_t cmd_linux, cmd_initrd;<br>
+<br>
+GRUB_MOD_INIT (linux)<br>
+{<br>
+=C2=A0 cmd_linux =3D grub_register_command (&quot;linux&quot;, grub_cmd_li=
nux, 0, N_(&quot;Load Linux.&quot;));<br>
+=C2=A0 cmd_initrd =3D grub_register_command (&quot;initrd&quot;, grub_cmd_=
initrd, 0, N_(&quot;Load initrd.&quot;));<br>
+=C2=A0 my_mod =3D mod;<br>
+=C2=A0 kernel_path =3D NULL;<br>
+=C2=A0 initrd_path =3D NULL;<br>
+=C2=A0 boot_cmdline =3D NULL;<br>
+}<br>
+<br>
+GRUB_MOD_FINI (linux)<br>
+{<br>
+=C2=A0 grub_unregister_command (cmd_linux);<br>
+=C2=A0 grub_unregister_command (cmd_initrd);<br>
+}<br>
diff --git a/include/grub/emu/exec.h b/include/grub/emu/exec.h<br>
index d1073ef86a..1b61b4a2e5 100644<br>
--- a/include/grub/emu/exec.h<br>
+++ b/include/grub/emu/exec.h<br>
@@ -23,6 +23,8 @@<br>
=C2=A0#include &lt;stdarg.h&gt;<br>
<br>
=C2=A0#include &lt;sys/types.h&gt;<br>
+#include &lt;grub/symbol.h&gt;<br>
+<br>
=C2=A0pid_t<br>
=C2=A0grub_util_exec_pipe (const char *const *argv, int *fd);<br>
=C2=A0pid_t<br>
@@ -32,7 +34,7 @@ int<br>
=C2=A0grub_util_exec_redirect_all (const char *const *argv, const char *std=
in_file,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const char *stdout_file, const char *stderr_=
file);<br>
=C2=A0int<br>
-grub_util_exec (const char *const *argv);<br>
+EXPORT_FUNC(grub_util_exec) (const char *const *argv);<br>
=C2=A0int<br>
=C2=A0grub_util_exec_redirect (const char *const *argv, const char *stdin_f=
ile,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0const char *stdout_file);<br>
diff --git a/include/grub/emu/hostfile.h b/include/grub/emu/hostfile.h<br>
index cfb1e2b566..a61568e36e 100644<br>
--- a/include/grub/emu/hostfile.h<br>
+++ b/include/grub/emu/hostfile.h<br>
@@ -22,6 +22,7 @@<br>
=C2=A0#include &lt;grub/disk.h&gt;<br>
=C2=A0#include &lt;grub/partition.h&gt;<br>
=C2=A0#include &lt;sys/types.h&gt;<br>
+#include &lt;grub/symbol.h&gt;<br>
=C2=A0#include &lt;grub/osdep/hostfile.h&gt;<br>
<br>
=C2=A0int<br>
@@ -29,7 +30,7 @@ grub_util_is_directory (const char *path);<br>
=C2=A0int<br>
=C2=A0grub_util_is_special_file (const char *path);<br>
=C2=A0int<br>
-grub_util_is_regular (const char *path);<br>
+EXPORT_FUNC(grub_util_is_regular) (const char *path);<br>
<br>
=C2=A0char *<br>
=C2=A0grub_util_path_concat (size_t n, ...);<br>
diff --git a/include/grub/emu/misc.h b/include/grub/emu/misc.h<br>
index ff9c48a649..01056954b9 100644<br>
--- a/include/grub/emu/misc.h<br>
+++ b/include/grub/emu/misc.h<br>
@@ -57,6 +57,9 @@ void EXPORT_FUNC(grub_util_warn) (const char *fmt, ...) _=
_attribute__ ((format (<br>
=C2=A0void EXPORT_FUNC(grub_util_info) (const char *fmt, ...) __attribute__=
 ((format (GNU_PRINTF, 1, 2)));<br>
=C2=A0void EXPORT_FUNC(grub_util_error) (const char *fmt, ...) __attribute_=
_ ((format (GNU_PRINTF, 1, 2), noreturn));<br>
<br>
+void EXPORT_FUNC(grub_util_set_kexecute) (void);<br>
+int EXPORT_FUNC(grub_util_get_kexecute) (void) WARN_UNUSED_RESULT;<br>
+<br>
=C2=A0grub_uint64_t EXPORT_FUNC (grub_util_get_cpu_time_ms) (void);<br>
<br>
=C2=A0#ifdef HAVE_DEVICE_MAPPER<br>
-- <br>
2.35.1<br>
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

--000000000000995b5205e5c1b4e3--

