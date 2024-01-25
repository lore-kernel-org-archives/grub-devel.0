Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E31D4C47258
	for <grub-devel@archiver.kernel.org>; Thu, 25 Jan 2024 23:13:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rT8ts-00017Z-HT; Thu, 25 Jan 2024 18:12:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rT8tr-00017M-JW
 for grub-devel@gnu.org; Thu, 25 Jan 2024 18:12:47 -0500
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rT8to-0005oS-4s
 for grub-devel@gnu.org; Thu, 25 Jan 2024 18:12:47 -0500
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2cf33035d1dso2050431fa.2
 for <grub-devel@gnu.org>; Thu, 25 Jan 2024 15:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1706224362; x=1706829162; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=7O5gKwI9ue4YEJCXMfzCQq3ZZrSXwBRkrIs25H1fP2I=;
 b=jBgKp7gTa8G3HovUOeaEafZXZCqGgYvKO7ZcBy0pKB22slnvDq+VA+AGtciS/klB0e
 nc3faHU/VyFeBJBb5uFrLAuW7bzSMHUcIAbEah/NYxrrAnWshSnRgvmIolKPaeVt3MqO
 U8YxpqlQbP562dqG5SVmVTiFynGSkvQBdwI4reReDa2Mp4aneRLBUjHZbosyB5FgGKwt
 J3n6yjL/31mjAQr5pieTiy7Uiu3PURtHhA/1DsjlVRF0KF07ABnR5SFGszj/gG6iDSYi
 NAq7d1VgzCST48AXqljK+AZfMO2zSgWu+yqiS6xQ6WGAQ7babqrvpYhCOSneAHkPWAfo
 8EwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1706224362; x=1706829162;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=7O5gKwI9ue4YEJCXMfzCQq3ZZrSXwBRkrIs25H1fP2I=;
 b=bHh2zvy52dwgdQEzToisuuCU7UJxmtON4o4kasefRP0OKdf2MjM3vy5ejiRYsA3ezF
 ztEGJn/HrgSArD3vsvu+mcO7mOZYHmfmdK6ydohSUS5nIHXRWLbSk2GE86joUlDDMnVk
 9Yhbt6eUGFQK9FIQkqpV269pXw/GDqGMEmSm23+nEA4jAgflZoAlZw41fSVxHlHS4sD/
 n+FF8CJNYB+JPRXCAt6sY/b9XeL9nbEJHYFKc8MQkMhGHs8EEgPdRHH6kfJW1fou7JCa
 dBsdXYqvLyla1zNV3UQD3cQGuetfPhTilUn+m4FSrHB6BZW/CbkRJJy4aKaWLHcKKMkJ
 dY+Q==
X-Gm-Message-State: AOJu0YxdlWTSU0Leb2SfAhgM+rT/qFcxY/i+QfXPdAjfqkvPO0BjOvnI
 GzTDeibRCEQ0+eZ98pJsSQnBg1Gtpf8fDvDPwrXyCksuB8xDXU4VdnXOATKcK+kk6hSajo77XZ5
 Tt1Jt2CssQNvpy4bl6WrSNcER0jTsspQhjstw89CP
X-Google-Smtp-Source: AGHT+IGh2YLRNYGHpMUN5uuvUH8rKvgB+auZIz1L4SDpbt0LxD3rxmFj02HsfPbMr/DUJ2PCcFpBf/BO+XSsu5C2eg4=
X-Received: by 2002:a2e:a988:0:b0:2cf:2c8f:9042 with SMTP id
 x8-20020a2ea988000000b002cf2c8f9042mr220518ljq.72.1706224361160; Thu, 25 Jan
 2024 15:12:41 -0800 (PST)
MIME-Version: 1.0
References: <20240124062637.2271127-1-alec.r.brown@oracle.com>
In-Reply-To: <20240124062637.2271127-1-alec.r.brown@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Jan 2024 02:12:31 +0300
Message-ID: <CAEaD8JMeuWMKe4UYtXsoP6sGB7dR5QkUKzGWqtD62jfxY43n1w@mail.gmail.com>
Subject: Re: [PATCH] cli_lock: Added build option to block command line
 interface
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2756693319251494188=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2756693319251494188==
Content-Type: multipart/alternative; boundary="000000000000f445f9060fcd50d9"

--000000000000f445f9060fcd50d9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please detail your use case. GRUB already had user framework in the same
problem space.

Le mer. 24 janv. 2024, 09:27, Alec Brown <alec.r.brown@oracle.com> a =C3=A9=
crit :

> Added functionality to disable command line interface access and editing
> of GRUB
> menu entries if GRUB image is built with --disable-cli.
>
> Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
> ---
>  docs/grub.texi                 |  6 ++++--
>  grub-core/kern/main.c          | 28 ++++++++++++++++++++++++++++
>  grub-core/kern/rescue_reader.c | 13 +++++++++++++
>  grub-core/normal/auth.c        |  3 +++
>  grub-core/normal/menu_text.c   | 31 +++++++++++++++++--------------
>  include/grub/kernel.h          |  3 ++-
>  include/grub/misc.h            |  2 ++
>  include/grub/util/install.h    |  8 ++++++--
>  util/grub-install-common.c     | 11 ++++++++---
>  util/grub-mkimage.c            |  9 ++++++++-
>  util/mkimage.c                 | 16 +++++++++++++++-
>  11 files changed, 106 insertions(+), 24 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index a225f9a88..96ab17d5b 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -6412,8 +6412,10 @@ the GRUB command line, edit menu entries, and
> execute any menu entry.  If
>  @samp{superusers} is set, then use of the command line and editing of me=
nu
>  entries are automatically restricted to superusers. Setting
> @samp{superusers}
>  to empty string effectively disables both access to CLI and editing of
> menu
> -entries. Note: The environment variable needs to be exported to also
> affect
> -the section defined by the @samp{submenu} command (@pxref{submenu}).
> +entries. Building a grub image with @samp{--disable-cli} option will als=
o
> +disable access to CLI and editing of menu entries, as well as disabling
> rescue
> +mode. Note: The environment variable needs to be exported to also affect
> the
> +section defined by the @samp{submenu} command (@pxref{submenu}).
>
>  Other users may be allowed to execute specific menu entries by giving a
> list of
>  usernames (as above) using the @option{--users} option to the
> diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c
> index 731c07c29..30643164e 100644
> --- a/grub-core/kern/main.c
> +++ b/grub-core/kern/main.c
> @@ -30,11 +30,14 @@
>  #include <grub/reader.h>
>  #include <grub/parser.h>
>  #include <grub/verify.h>
> +#include <grub/types.h>
>
>  #ifdef GRUB_MACHINE_PCBIOS
>  #include <grub/machine/memory.h>
>  #endif
>
> +static bool cli_disabled =3D false;
> +
>  grub_addr_t
>  grub_modules_get_end (void)
>  {
> @@ -237,6 +240,28 @@ grub_load_normal_mode (void)
>    grub_command_execute ("normal", 0, 0);
>  }
>
> +bool
> +grub_is_cli_disabled (void)
> +{
> +  return cli_disabled;
> +}
> +
> +static void
> +check_is_cli_disabled (void)
> +{
> +  struct grub_module_header *header;
> +  header =3D 0;
> +
> +  FOR_MODULES (header)
> +    {
> +      if (header->type =3D=3D OBJ_TYPE_DISABLE_CLI)
> +       {
> +         cli_disabled =3D true;
> +         return;
> +       }
> +    }
> +}
> +
>  static void
>  reclaim_module_space (void)
>  {
> @@ -294,6 +319,9 @@ grub_main (void)
>
>    grub_boot_time ("After loading embedded modules.");
>
> +  /* Check if the CLI should be disabled */
> +  check_is_cli_disabled ();
> +
>    /* It is better to set the root device as soon as possible,
>       for convenience.  */
>    grub_set_prefix_and_root ();
> diff --git a/grub-core/kern/rescue_reader.c
> b/grub-core/kern/rescue_reader.c
> index dcd7d4439..4259857ba 100644
> --- a/grub-core/kern/rescue_reader.c
> +++ b/grub-core/kern/rescue_reader.c
> @@ -78,6 +78,19 @@ grub_rescue_read_line (char **line, int cont,
>  void __attribute__ ((noreturn))
>  grub_rescue_run (void)
>  {
> +  /* Stall if the CLI has been disabled */
> +  if (grub_is_cli_disabled ())
> +    {
> +      grub_printf ("Rescue mode has been disabled...\n");
> +
> +      do
> +       {
> +         /* Do not optimize out the loop. */
> +         asm volatile ("");
> +       }
> +      while (1);
> +    }
> +
>    grub_printf ("Entering rescue mode...\n");
>
>    while (1)
> diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
> index 517fc623f..d94020186 100644
> --- a/grub-core/normal/auth.c
> +++ b/grub-core/normal/auth.c
> @@ -209,6 +209,9 @@ grub_auth_check_authentication (const char *userlist)
>    char entered[GRUB_AUTH_MAX_PASSLEN];
>    struct grub_auth_user *user;
>
> +  if (grub_is_cli_disabled ())
> +    return GRUB_ACCESS_DENIED;
> +
>    grub_memset (login, 0, sizeof (login));
>
>    if (is_authenticated (userlist))
> diff --git a/grub-core/normal/menu_text.c b/grub-core/normal/menu_text.c
> index b1321eb26..9c383e64a 100644
> --- a/grub-core/normal/menu_text.c
> +++ b/grub-core/normal/menu_text.c
> @@ -178,21 +178,24 @@ command-line or ESC to discard edits and return to
> the GRUB menu."),
>
>        grub_free (msg_translated);
>
> -      if (nested)
> +      if (!grub_is_cli_disabled ())
>         {
> -         ret +=3D grub_print_message_indented_real
> -           (_("Press enter to boot the selected OS, "
> -              "`e' to edit the commands before booting "
> -              "or `c' for a command-line. ESC to return previous menu.")=
,
> -            STANDARD_MARGIN, STANDARD_MARGIN, term, dry_run);
> -       }
> -      else
> -       {
> -         ret +=3D grub_print_message_indented_real
> -           (_("Press enter to boot the selected OS, "
> -              "`e' to edit the commands before booting "
> -              "or `c' for a command-line."),
> -            STANDARD_MARGIN, STANDARD_MARGIN, term, dry_run);
> +         if (nested)
> +           {
> +             ret +=3D grub_print_message_indented_real
> +               (_("Press enter to boot the selected OS, "
> +                  "`e' to edit the commands before booting "
> +                  "or `c' for a command-line. ESC to return previous
> menu."),
> +                STANDARD_MARGIN, STANDARD_MARGIN, term, dry_run);
> +           }
> +         else
> +           {
> +             ret +=3D grub_print_message_indented_real
> +               (_("Press enter to boot the selected OS, "
> +                  "`e' to edit the commands before booting "
> +                  "or `c' for a command-line."),
> +                STANDARD_MARGIN, STANDARD_MARGIN, term, dry_run);
> +           }
>         }
>      }
>    return ret;
> diff --git a/include/grub/kernel.h b/include/grub/kernel.h
> index abbca5ea3..6121c1e66 100644
> --- a/include/grub/kernel.h
> +++ b/include/grub/kernel.h
> @@ -30,7 +30,8 @@ enum
>    OBJ_TYPE_PREFIX,
>    OBJ_TYPE_PUBKEY,
>    OBJ_TYPE_DTB,
> -  OBJ_TYPE_DISABLE_SHIM_LOCK
> +  OBJ_TYPE_DISABLE_SHIM_LOCK,
> +  OBJ_TYPE_DISABLE_CLI
>  };
>
>  /* The module header.  */
> diff --git a/include/grub/misc.h b/include/grub/misc.h
> index 1b35a167f..1578f36c3 100644
> --- a/include/grub/misc.h
> +++ b/include/grub/misc.h
> @@ -391,6 +391,8 @@ grub_uint64_t EXPORT_FUNC(grub_divmod64)
> (grub_uint64_t n,
>                                           grub_uint64_t d,
>                                           grub_uint64_t *r);
>
> +extern bool EXPORT_FUNC(grub_is_cli_disabled) (void);
> +
>  /* Must match softdiv group in gentpl.py.  */
>  #if !defined(GRUB_MACHINE_EMU) && (defined(__arm__) || defined(__ia64__)
> || \
>      (defined(__riscv) && (__riscv_xlen =3D=3D 32)))
> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> index 35cf17a8d..5c0a52ca2 100644
> --- a/include/grub/util/install.h
> +++ b/include/grub/util/install.h
> @@ -67,6 +67,8 @@
>        N_("SBAT metadata"), 0 },
>       \
>    { "disable-shim-lock", GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK, 0, 0, \
>        N_("disable shim_lock verifier"), 0 },                           \
> +  { "disable-cli", GRUB_INSTALL_OPTIONS_DISABLE_CLI, 0, 0,             \
> +    N_("disabled command line interface access"), 0 },                 \
>    { "verbose", 'v', 0, 0,                                              \
>      N_("print verbose messages."), 1 }
>
> @@ -129,7 +131,8 @@ enum grub_install_options {
>    GRUB_INSTALL_OPTIONS_INSTALL_CORE_COMPRESS,
>    GRUB_INSTALL_OPTIONS_DTB,
>    GRUB_INSTALL_OPTIONS_SBAT,
> -  GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK
> +  GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK,
> +  GRUB_INSTALL_OPTIONS_DISABLE_CLI
>  };
>
>  extern char *grub_install_source_directory;
> @@ -191,7 +194,8 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>                              const struct grub_install_image_target_desc
> *image_target,
>                              int note,
>                              grub_compression_t comp, const char *dtb_fil=
e,
> -                            const char *sbat_path, const int
> disable_shim_lock);
> +                            const char *sbat_path, const int
> disable_shim_lock,
> +                            const int disable_cli);
>
>  const struct grub_install_image_target_desc *
>  grub_install_get_image_target (const char *arg);
> diff --git a/util/grub-install-common.c b/util/grub-install-common.c
> index ce854d86f..22bccb6a3 100644
> --- a/util/grub-install-common.c
> +++ b/util/grub-install-common.c
> @@ -466,6 +466,7 @@ static size_t npubkeys;
>  static char *sbat;
>  static int disable_shim_lock;
>  static grub_compression_t compression;
> +static int disable_cli;
>
>  int
>  grub_install_parse (int key, char *arg)
> @@ -504,6 +505,9 @@ grub_install_parse (int key, char *arg)
>      case GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK:
>        disable_shim_lock =3D 1;
>        return 1;
> +    case GRUB_INSTALL_OPTIONS_DISABLE_CLI:
> +      disable_cli =3D 1;
> +      return 1;
>
>      case GRUB_INSTALL_OPTIONS_VERBOSITY:
>        verbosity++;
> @@ -679,11 +683,12 @@ grub_install_make_image_wrap_file (const char *dir,
> const char *prefix,
>    *p =3D '\0';
>
>    grub_util_info ("grub-mkimage --directory '%s' --prefix '%s' --output
> '%s'"
> -                 " --format '%s' --compression '%s'%s%s%s\n",
> +                 " --format '%s' --compression '%s'%s%s%s%s\n",
>                   dir, prefix, outname,
>                   mkimage_target, compnames[compression],
>                   note ? " --note" : "",
> -                 disable_shim_lock ? " --disable-shim-lock" : "", s);
> +                 disable_shim_lock ? " --disable-shim-lock" : "",
> +                 disable_cli ? " --disable-cli" : "", s);
>    free (s);
>
>    tgt =3D grub_install_get_image_target (mkimage_target);
> @@ -694,7 +699,7 @@ grub_install_make_image_wrap_file (const char *dir,
> const char *prefix,
>                                modules.entries, memdisk_path,
>                                pubkeys, npubkeys, config_path, tgt,
>                                note, compression, dtb, sbat,
> -                              disable_shim_lock);
> +                              disable_shim_lock, disable_cli);
>    while (dc--)
>      grub_install_pop_module ();
>  }
> diff --git a/util/grub-mkimage.c b/util/grub-mkimage.c
> index c0d559937..547f7310f 100644
> --- a/util/grub-mkimage.c
> +++ b/util/grub-mkimage.c
> @@ -83,6 +83,7 @@ static struct argp_option options[] =3D {
>    {"compression",  'C', "(xz|none|auto)", 0, N_("choose the compression
> to use for core image"), 0},
>    {"sbat", 's', N_("FILE"), 0, N_("SBAT metadata"), 0},
>    {"disable-shim-lock", GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK, 0, 0,
> N_("disable shim_lock verifier"), 0},
> +  {"disable-cli", GRUB_INSTALL_OPTIONS_DISABLE_CLI, 0, 0, N_("disable
> command line interface access"), 0},
>    {"verbose",     'v', 0,      0, N_("print verbose messages."), 0},
>    { 0, 0, 0, 0, 0, 0 }
>  };
> @@ -128,6 +129,7 @@ struct arguments
>    char *sbat;
>    int note;
>    int disable_shim_lock;
> +  int disable_cli;
>    const struct grub_install_image_target_desc *image_target;
>    grub_compression_t comp;
>  };
> @@ -239,6 +241,10 @@ argp_parser (int key, char *arg, struct argp_state
> *state)
>        arguments->disable_shim_lock =3D 1;
>        break;
>
> +    case GRUB_INSTALL_OPTIONS_DISABLE_CLI:
> +      arguments->disable_cli =3D 1;
> +      break;
> +
>      case 'v':
>        verbosity++;
>        break;
> @@ -325,7 +331,8 @@ main (int argc, char *argv[])
>                                arguments.npubkeys, arguments.config,
>                                arguments.image_target, arguments.note,
>                                arguments.comp, arguments.dtb,
> -                              arguments.sbat,
> arguments.disable_shim_lock);
> +                              arguments.sbat, arguments.disable_shim_loc=
k,
> +                              arguments.disable_cli);
>
>    if (grub_util_file_sync (fp) < 0)
>      grub_util_error (_("cannot sync `%s': %s"), arguments.output ? :
> "stdout",
> diff --git a/util/mkimage.c b/util/mkimage.c
> index 4237383ac..8c5660825 100644
> --- a/util/mkimage.c
> +++ b/util/mkimage.c
> @@ -886,7 +886,8 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>                              size_t npubkeys, char *config_path,
>                              const struct grub_install_image_target_desc
> *image_target,
>                              int note, grub_compression_t comp, const cha=
r
> *dtb_path,
> -                            const char *sbat_path, int disable_shim_lock=
)
> +                            const char *sbat_path, int disable_shim_lock=
,
> +                            int disable_cli)
>  {
>    char *kernel_img, *core_img;
>    size_t total_module_size, core_size;
> @@ -948,6 +949,9 @@ grub_install_generate_image (const char *dir, const
> char *prefix,
>    if (disable_shim_lock)
>      total_module_size +=3D sizeof (struct grub_module_header);
>
> +  if (disable_cli)
> +    total_module_size +=3D sizeof (struct grub_module_header);
> +
>    if (config_path)
>      {
>        config_size =3D ALIGN_ADDR (grub_util_get_image_size (config_path)=
 +
> 1);
> @@ -1094,6 +1098,16 @@ grub_install_generate_image (const char *dir, cons=
t
> char *prefix,
>        offset +=3D sizeof (*header);
>      }
>
> +  if (disable_cli)
> +    {
> +      struct grub_module_header *header;
> +
> +      header =3D (struct grub_module_header *) (kernel_img + offset);
> +      header->type =3D grub_host_to_target32 (OBJ_TYPE_DISABLE_CLI);
> +      header->size =3D grub_host_to_target32 (sizeof (*header));
> +      offset +=3D sizeof (*header);
> +    }
> +
>    if (config_path)
>      {
>        struct grub_module_header *header;
> --
> 2.27.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000f445f9060fcd50d9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Please detail your use case. GRUB already had user framew=
ork in the same problem space.</div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">Le mer. 24 janv. 2024, 09:27, Alec Brown &lt;=
<a href=3D"mailto:alec.r.brown@oracle.com">alec.r.brown@oracle.com</a>&gt; =
a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Added functiona=
lity to disable command line interface access and editing of GRUB<br>
menu entries if GRUB image is built with --disable-cli.<br>
<br>
Signed-off-by: Alec Brown &lt;<a href=3D"mailto:alec.r.brown@oracle.com" ta=
rget=3D"_blank" rel=3D"noreferrer">alec.r.brown@oracle.com</a>&gt;<br>
---<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 6 ++++--<br>
=C2=A0grub-core/kern/main.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 28 ++++++++=
++++++++++++++++++++<br>
=C2=A0grub-core/kern/rescue_reader.c | 13 +++++++++++++<br>
=C2=A0grub-core/normal/auth.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 3 +++<br>
=C2=A0grub-core/normal/menu_text.c=C2=A0 =C2=A0| 31 +++++++++++++++++------=
--------<br>
=C2=A0include/grub/kernel.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 3 ++-=
<br>
=C2=A0include/grub/misc.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
2 ++<br>
=C2=A0include/grub/util/install.h=C2=A0 =C2=A0 |=C2=A0 8 ++++++--<br>
=C2=A0util/grub-install-common.c=C2=A0 =C2=A0 =C2=A0| 11 ++++++++---<br>
=C2=A0util/grub-mkimage.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =
9 ++++++++-<br>
=C2=A0util/mkimage.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0| 16 +++++++++++++++-<br>
=C2=A011 files changed, 106 insertions(+), 24 deletions(-)<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index a225f9a88..96ab17d5b 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -6412,8 +6412,10 @@ the GRUB command line, edit menu entries, and execut=
e any menu entry.=C2=A0 If<br>
=C2=A0@samp{superusers} is set, then use of the command line and editing of=
 menu<br>
=C2=A0entries are automatically restricted to superusers. Setting @samp{sup=
erusers}<br>
=C2=A0to empty string effectively disables both access to CLI and editing o=
f menu<br>
-entries. Note: The environment variable needs to be exported to also affec=
t<br>
-the section defined by the @samp{submenu} command (@pxref{submenu}).<br>
+entries. Building a grub image with @samp{--disable-cli} option will also<=
br>
+disable access to CLI and editing of menu entries, as well as disabling re=
scue<br>
+mode. Note: The environment variable needs to be exported to also affect t=
he<br>
+section defined by the @samp{submenu} command (@pxref{submenu}).<br>
<br>
=C2=A0Other users may be allowed to execute specific menu entries by giving=
 a list of<br>
=C2=A0usernames (as above) using the @option{--users} option to the<br>
diff --git a/grub-core/kern/main.c b/grub-core/kern/main.c<br>
index 731c07c29..30643164e 100644<br>
--- a/grub-core/kern/main.c<br>
+++ b/grub-core/kern/main.c<br>
@@ -30,11 +30,14 @@<br>
=C2=A0#include &lt;grub/reader.h&gt;<br>
=C2=A0#include &lt;grub/parser.h&gt;<br>
=C2=A0#include &lt;grub/verify.h&gt;<br>
+#include &lt;grub/types.h&gt;<br>
<br>
=C2=A0#ifdef GRUB_MACHINE_PCBIOS<br>
=C2=A0#include &lt;grub/machine/memory.h&gt;<br>
=C2=A0#endif<br>
<br>
+static bool cli_disabled =3D false;<br>
+<br>
=C2=A0grub_addr_t<br>
=C2=A0grub_modules_get_end (void)<br>
=C2=A0{<br>
@@ -237,6 +240,28 @@ grub_load_normal_mode (void)<br>
=C2=A0 =C2=A0grub_command_execute (&quot;normal&quot;, 0, 0);<br>
=C2=A0}<br>
<br>
+bool<br>
+grub_is_cli_disabled (void)<br>
+{<br>
+=C2=A0 return cli_disabled;<br>
+}<br>
+<br>
+static void<br>
+check_is_cli_disabled (void)<br>
+{<br>
+=C2=A0 struct grub_module_header *header;<br>
+=C2=A0 header =3D 0;<br>
+<br>
+=C2=A0 FOR_MODULES (header)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (header-&gt;type =3D=3D OBJ_TYPE_DISABLE_CLI)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cli_disabled =3D true;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
=C2=A0static void<br>
=C2=A0reclaim_module_space (void)<br>
=C2=A0{<br>
@@ -294,6 +319,9 @@ grub_main (void)<br>
<br>
=C2=A0 =C2=A0grub_boot_time (&quot;After loading embedded modules.&quot;);<=
br>
<br>
+=C2=A0 /* Check if the CLI should be disabled */<br>
+=C2=A0 check_is_cli_disabled ();<br>
+<br>
=C2=A0 =C2=A0/* It is better to set the root device as soon as possible,<br=
>
=C2=A0 =C2=A0 =C2=A0 for convenience.=C2=A0 */<br>
=C2=A0 =C2=A0grub_set_prefix_and_root ();<br>
diff --git a/grub-core/kern/rescue_reader.c b/grub-core/kern/rescue_reader.=
c<br>
index dcd7d4439..4259857ba 100644<br>
--- a/grub-core/kern/rescue_reader.c<br>
+++ b/grub-core/kern/rescue_reader.c<br>
@@ -78,6 +78,19 @@ grub_rescue_read_line (char **line, int cont,<br>
=C2=A0void __attribute__ ((noreturn))<br>
=C2=A0grub_rescue_run (void)<br>
=C2=A0{<br>
+=C2=A0 /* Stall if the CLI has been disabled */<br>
+=C2=A0 if (grub_is_cli_disabled ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;Rescue mode has been disabled...\n=
&quot;);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Do not optimize out the loop. */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0asm volatile (&quot;&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 while (1);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0grub_printf (&quot;Entering rescue mode...\n&quot;);<br>
<br>
=C2=A0 =C2=A0while (1)<br>
diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c<br>
index 517fc623f..d94020186 100644<br>
--- a/grub-core/normal/auth.c<br>
+++ b/grub-core/normal/auth.c<br>
@@ -209,6 +209,9 @@ grub_auth_check_authentication (const char *userlist)<b=
r>
=C2=A0 =C2=A0char entered[GRUB_AUTH_MAX_PASSLEN];<br>
=C2=A0 =C2=A0struct grub_auth_user *user;<br>
<br>
+=C2=A0 if (grub_is_cli_disabled ())<br>
+=C2=A0 =C2=A0 return GRUB_ACCESS_DENIED;<br>
+<br>
=C2=A0 =C2=A0grub_memset (login, 0, sizeof (login));<br>
<br>
=C2=A0 =C2=A0if (is_authenticated (userlist))<br>
diff --git a/grub-core/normal/menu_text.c b/grub-core/normal/menu_text.c<br=
>
index b1321eb26..9c383e64a 100644<br>
--- a/grub-core/normal/menu_text.c<br>
+++ b/grub-core/normal/menu_text.c<br>
@@ -178,21 +178,24 @@ command-line or ESC to discard edits and return to th=
e GRUB menu.&quot;),<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (msg_translated);<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 if (nested)<br>
+=C2=A0 =C2=A0 =C2=A0 if (!grub_is_cli_disabled ())<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret +=3D grub_print_message_indented_rea=
l<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(_(&quot;Press enter to boot the =
selected OS, &quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;`e&#39; to edit the=
 commands before booting &quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;or `c&#39; for a co=
mmand-line. ESC to return previous menu.&quot;),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 STANDARD_MARGIN, STANDARD_MARGIN=
, term, dry_run);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
-=C2=A0 =C2=A0 =C2=A0 else<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret +=3D grub_print_message_indented_rea=
l<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(_(&quot;Press enter to boot the =
selected OS, &quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;`e&#39; to edit the=
 commands before booting &quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;or `c&#39; for a co=
mmand-line.&quot;),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 STANDARD_MARGIN, STANDARD_MARGIN=
, term, dry_run);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (nested)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret +=3D grub_print_messag=
e_indented_real<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(_(&quot;Press ente=
r to boot the selected OS, &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;`e&#3=
9; to edit the commands before booting &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;or `c=
&#39; for a command-line. ESC to return previous menu.&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 STANDARD_MARGIN, S=
TANDARD_MARGIN, term, dry_run);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret +=3D grub_print_messag=
e_indented_real<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(_(&quot;Press ente=
r to boot the selected OS, &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;`e&#3=
9; to edit the commands before booting &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;or `c=
&#39; for a command-line.&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 STANDARD_MARGIN, S=
TANDARD_MARGIN, term, dry_run);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0return ret;<br>
diff --git a/include/grub/kernel.h b/include/grub/kernel.h<br>
index abbca5ea3..6121c1e66 100644<br>
--- a/include/grub/kernel.h<br>
+++ b/include/grub/kernel.h<br>
@@ -30,7 +30,8 @@ enum<br>
=C2=A0 =C2=A0OBJ_TYPE_PREFIX,<br>
=C2=A0 =C2=A0OBJ_TYPE_PUBKEY,<br>
=C2=A0 =C2=A0OBJ_TYPE_DTB,<br>
-=C2=A0 OBJ_TYPE_DISABLE_SHIM_LOCK<br>
+=C2=A0 OBJ_TYPE_DISABLE_SHIM_LOCK,<br>
+=C2=A0 OBJ_TYPE_DISABLE_CLI<br>
=C2=A0};<br>
<br>
=C2=A0/* The module header.=C2=A0 */<br>
diff --git a/include/grub/misc.h b/include/grub/misc.h<br>
index 1b35a167f..1578f36c3 100644<br>
--- a/include/grub/misc.h<br>
+++ b/include/grub/misc.h<br>
@@ -391,6 +391,8 @@ grub_uint64_t EXPORT_FUNC(grub_divmod64) (grub_uint64_t=
 n,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g=
rub_uint64_t d,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 g=
rub_uint64_t *r);<br>
<br>
+extern bool EXPORT_FUNC(grub_is_cli_disabled) (void);<br>
+<br>
=C2=A0/* Must match softdiv group in gentpl.py.=C2=A0 */<br>
=C2=A0#if !defined(GRUB_MACHINE_EMU) &amp;&amp; (defined(__arm__) || define=
d(__ia64__) || \<br>
=C2=A0 =C2=A0 =C2=A0(defined(__riscv) &amp;&amp; (__riscv_xlen =3D=3D 32)))=
<br>
diff --git a/include/grub/util/install.h b/include/grub/util/install.h<br>
index 35cf17a8d..5c0a52ca2 100644<br>
--- a/include/grub/util/install.h<br>
+++ b/include/grub/util/install.h<br>
@@ -67,6 +67,8 @@<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;SBAT metadata&quot;), 0 },=C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 \<br>
=C2=A0 =C2=A0{ &quot;disable-shim-lock&quot;, GRUB_INSTALL_OPTIONS_DISABLE_=
SHIM_LOCK, 0, 0, \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;disable shim_lock verifier&quot;), 0 },=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0\<br>
+=C2=A0 { &quot;disable-cli&quot;, GRUB_INSTALL_OPTIONS_DISABLE_CLI, 0, 0,=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
+=C2=A0 =C2=A0 N_(&quot;disabled command line interface access&quot;), 0 },=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
=C2=A0 =C2=A0{ &quot;verbose&quot;, &#39;v&#39;, 0, 0,=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
=C2=A0 =C2=A0 =C2=A0N_(&quot;print verbose messages.&quot;), 1 }<br>
<br>
@@ -129,7 +131,8 @@ enum grub_install_options {<br>
=C2=A0 =C2=A0GRUB_INSTALL_OPTIONS_INSTALL_CORE_COMPRESS,<br>
=C2=A0 =C2=A0GRUB_INSTALL_OPTIONS_DTB,<br>
=C2=A0 =C2=A0GRUB_INSTALL_OPTIONS_SBAT,<br>
-=C2=A0 GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK<br>
+=C2=A0 GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK,<br>
+=C2=A0 GRUB_INSTALL_OPTIONS_DISABLE_CLI<br>
=C2=A0};<br>
<br>
=C2=A0extern char *grub_install_source_directory;<br>
@@ -191,7 +194,8 @@ grub_install_generate_image (const char *dir, const cha=
r *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const struct grub_install_image_target_desc =
*image_target,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int note,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_compression_t comp, const char *dtb_fil=
e,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *sbat_path, const int disable_shim_lock=
);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *sbat_path, const int disable_shim_lock=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const int disable_cli);<br>
<br>
=C2=A0const struct grub_install_image_target_desc *<br>
=C2=A0grub_install_get_image_target (const char *arg);<br>
diff --git a/util/grub-install-common.c b/util/grub-install-common.c<br>
index ce854d86f..22bccb6a3 100644<br>
--- a/util/grub-install-common.c<br>
+++ b/util/grub-install-common.c<br>
@@ -466,6 +466,7 @@ static size_t npubkeys;<br>
=C2=A0static char *sbat;<br>
=C2=A0static int disable_shim_lock;<br>
=C2=A0static grub_compression_t compression;<br>
+static int disable_cli;<br>
<br>
=C2=A0int<br>
=C2=A0grub_install_parse (int key, char *arg)<br>
@@ -504,6 +505,9 @@ grub_install_parse (int key, char *arg)<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_INSTALL_OPTIONS_DISABLE_SHIM_LOCK:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0disable_shim_lock =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return 1;<br>
+=C2=A0 =C2=A0 case GRUB_INSTALL_OPTIONS_DISABLE_CLI:<br>
+=C2=A0 =C2=A0 =C2=A0 disable_cli =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 return 1;<br>
<br>
=C2=A0 =C2=A0 =C2=A0case GRUB_INSTALL_OPTIONS_VERBOSITY:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0verbosity++;<br>
@@ -679,11 +683,12 @@ grub_install_make_image_wrap_file (const char *dir, c=
onst char *prefix,<br>
=C2=A0 =C2=A0*p =3D &#39;\0&#39;;<br>
<br>
=C2=A0 =C2=A0grub_util_info (&quot;grub-mkimage --directory &#39;%s&#39; --=
prefix &#39;%s&#39; --output &#39;%s&#39;&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; --for=
mat &#39;%s&#39; --compression &#39;%s&#39;%s%s%s\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; --for=
mat &#39;%s&#39; --compression &#39;%s&#39;%s%s%s%s\n&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dir, prefix,=
 outname,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 mkimage_targ=
et, compnames[compression],<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 note ? &quot=
; --note&quot; : &quot;&quot;,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0disable_shim=
_lock ? &quot; --disable-shim-lock&quot; : &quot;&quot;, s);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0disable_shim=
_lock ? &quot; --disable-shim-lock&quot; : &quot;&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0disable_cli =
? &quot; --disable-cli&quot; : &quot;&quot;, s);<br>
=C2=A0 =C2=A0free (s);<br>
<br>
=C2=A0 =C2=A0tgt =3D grub_install_get_image_target (mkimage_target);<br>
@@ -694,7 +699,7 @@ grub_install_make_image_wrap_file (const char *dir, con=
st char *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0modules.entries, memdisk_path,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pubkeys, npubkeys, config_path, tgt,<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0note, compression, dtb, sbat,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 disable_shim_lock);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 disable_shim_lock, disable_cli);<br>
=C2=A0 =C2=A0while (dc--)<br>
=C2=A0 =C2=A0 =C2=A0grub_install_pop_module ();<br>
=C2=A0}<br>
diff --git a/util/grub-mkimage.c b/util/grub-mkimage.c<br>
index c0d559937..547f7310f 100644<br>
--- a/util/grub-mkimage.c<br>
+++ b/util/grub-mkimage.c<br>
@@ -83,6 +83,7 @@ static struct argp_option options[] =3D {<br>
=C2=A0 =C2=A0{&quot;compression&quot;,=C2=A0 &#39;C&#39;, &quot;(xz|none|au=
to)&quot;, 0, N_(&quot;choose the compression to use for core image&quot;),=
 0},<br>
=C2=A0 =C2=A0{&quot;sbat&quot;, &#39;s&#39;, N_(&quot;FILE&quot;), 0, N_(&q=
uot;SBAT metadata&quot;), 0},<br>
=C2=A0 =C2=A0{&quot;disable-shim-lock&quot;, GRUB_INSTALL_OPTIONS_DISABLE_S=
HIM_LOCK, 0, 0, N_(&quot;disable shim_lock verifier&quot;), 0},<br>
+=C2=A0 {&quot;disable-cli&quot;, GRUB_INSTALL_OPTIONS_DISABLE_CLI, 0, 0, N=
_(&quot;disable command line interface access&quot;), 0},<br>
=C2=A0 =C2=A0{&quot;verbose&quot;,=C2=A0 =C2=A0 =C2=A0&#39;v&#39;, 0,=C2=A0=
 =C2=A0 =C2=A0 0, N_(&quot;print verbose messages.&quot;), 0},<br>
=C2=A0 =C2=A0{ 0, 0, 0, 0, 0, 0 }<br>
=C2=A0};<br>
@@ -128,6 +129,7 @@ struct arguments<br>
=C2=A0 =C2=A0char *sbat;<br>
=C2=A0 =C2=A0int note;<br>
=C2=A0 =C2=A0int disable_shim_lock;<br>
+=C2=A0 int disable_cli;<br>
=C2=A0 =C2=A0const struct grub_install_image_target_desc *image_target;<br>
=C2=A0 =C2=A0grub_compression_t comp;<br>
=C2=A0};<br>
@@ -239,6 +241,10 @@ argp_parser (int key, char *arg, struct argp_state *st=
ate)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0arguments-&gt;disable_shim_lock =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
<br>
+=C2=A0 =C2=A0 case GRUB_INSTALL_OPTIONS_DISABLE_CLI:<br>
+=C2=A0 =C2=A0 =C2=A0 arguments-&gt;disable_cli =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 break;<br>
+<br>
=C2=A0 =C2=A0 =C2=A0case &#39;v&#39;:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0verbosity++;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
@@ -325,7 +331,8 @@ main (int argc, char *argv[])<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0arguments.npubkeys, arguments.config,=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0arguments.image_target, arguments.not=
e,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0arguments.comp, arguments.dtb,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 arguments.sbat, arguments.disable_shim_lock=
);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 arguments.sbat, arguments.disable_shim_lock=
,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 arguments.disable_cli);<br>
<br>
=C2=A0 =C2=A0if (grub_util_file_sync (fp) &lt; 0)<br>
=C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;cannot sync `%s&#39;: %s&quot;=
), arguments.output ? : &quot;stdout&quot;,<br>
diff --git a/util/mkimage.c b/util/mkimage.c<br>
index 4237383ac..8c5660825 100644<br>
--- a/util/mkimage.c<br>
+++ b/util/mkimage.c<br>
@@ -886,7 +886,8 @@ grub_install_generate_image (const char *dir, const cha=
r *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0size_t npubkeys, char *config_path,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const struct grub_install_image_target_desc =
*image_target,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0int note, grub_compression_t comp, const cha=
r *dtb_path,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *sbat_path, int disable_shim_lock)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const char *sbat_path, int disable_shim_lock,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 int disable_cli)<br>
=C2=A0{<br>
=C2=A0 =C2=A0char *kernel_img, *core_img;<br>
=C2=A0 =C2=A0size_t total_module_size, core_size;<br>
@@ -948,6 +949,9 @@ grub_install_generate_image (const char *dir, const cha=
r *prefix,<br>
=C2=A0 =C2=A0if (disable_shim_lock)<br>
=C2=A0 =C2=A0 =C2=A0total_module_size +=3D sizeof (struct grub_module_heade=
r);<br>
<br>
+=C2=A0 if (disable_cli)<br>
+=C2=A0 =C2=A0 total_module_size +=3D sizeof (struct grub_module_header);<b=
r>
+<br>
=C2=A0 =C2=A0if (config_path)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0config_size =3D ALIGN_ADDR (grub_util_get_image_=
size (config_path) + 1);<br>
@@ -1094,6 +1098,16 @@ grub_install_generate_image (const char *dir, const =
char *prefix,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0offset +=3D sizeof (*header);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 if (disable_cli)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 struct grub_module_header *header;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 header =3D (struct grub_module_header *) (kernel_img =
+ offset);<br>
+=C2=A0 =C2=A0 =C2=A0 header-&gt;type =3D grub_host_to_target32 (OBJ_TYPE_D=
ISABLE_CLI);<br>
+=C2=A0 =C2=A0 =C2=A0 header-&gt;size =3D grub_host_to_target32 (sizeof (*h=
eader));<br>
+=C2=A0 =C2=A0 =C2=A0 offset +=3D sizeof (*header);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0if (config_path)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_module_header *header;<br>
-- <br>
2.27.0<br>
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

--000000000000f445f9060fcd50d9--


--===============2756693319251494188==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2756693319251494188==--

