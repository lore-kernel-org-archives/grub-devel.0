Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hjY4e-0000VG-PK
	for mharc-grub-devel@gnu.org; Fri, 05 Jul 2019 19:57:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43799)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <jasonkushmaul@gmail.com>) id 1hjY4a-0000Uw-Vo
 for grub-devel@gnu.org; Fri, 05 Jul 2019 19:57:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <jasonkushmaul@gmail.com>) id 1hjY4Y-0001Hf-51
 for grub-devel@gnu.org; Fri, 05 Jul 2019 19:57:00 -0400
Received: from mail-io1-xd31.google.com ([2607:f8b0:4864:20::d31]:36681)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <jasonkushmaul@gmail.com>)
 id 1hjY4X-0001HB-RD
 for grub-devel@gnu.org; Fri, 05 Jul 2019 19:56:58 -0400
Received: by mail-io1-xd31.google.com with SMTP id o9so6896427iom.3
 for <grub-devel@gnu.org>; Fri, 05 Jul 2019 16:56:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=szGYMvFR+878pXBuvthhjMQXzq1joSlazTmzuFXPKL0=;
 b=H/hRERRyvIw8tqxSQ1KurlQqvytWCQreGjnuIdAJD4bIZg/j3oQ4NpkxyPfrUEVjZH
 Bilh4uvYZTmhEgmAkxi3z31mjbBoelkTk8Ezfv8YmpL00JfvAhtb8kZ/LFusu6FCFLwM
 3si7LPKWe+jgSJkPD61CFMdN7/lsF29JsW2J9Fe+xTlC0tIRJupdpECmScqQnK4Bf32T
 kCPQ6yLfy55tCTzzveyPrr14k8T++qRJ/CjqVo+oty5uWhA8VfT0lGhdf1G7Sr6xb8pD
 GiwotbjF52vOvQR+RaOkgjeo38zWSShMWDxe8wksGbbaGFy7BRbVAID8oYKtDODOYCtX
 nGtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=szGYMvFR+878pXBuvthhjMQXzq1joSlazTmzuFXPKL0=;
 b=XcX4SVM8VKnDP/7MtLo912VOzqhywHcbLyn7xDASLm1jE58u5sF2Bv9MiTJbZGjSKd
 gl4q2hl7G935JP7muxjh1B0S1dI+ci9DbqBxZDju+cgpOgVq1db9iy9jcCPYi+xJ8JGq
 4LiaseBNy+p7N0/iwAOVQD7AYd0LG2Q90EDI0rcvxQMiIZiZwszUogR8fdCxPCpSp660
 jQNyu+5omRkd5P8ao14pKPtmNO1xS1wV+KLXR5PSCYYVn+Haw8fD9ssM3nJts/DEDllK
 unB2OHelPHWAmwgb9ksFbODgAgU3QmnSzpQKDGhYn1wRtJY+ukNEWuxa1CLv3rcV/zMc
 r3iQ==
X-Gm-Message-State: APjAAAVWvREb8lW5ymwpgNlXxPhCAOINrEvcuw6RazrgcjYLILjH3nCP
 MwHLQIRP8sJZIwur1XYH2Fn6p8fZcxRQZ9WuOA0n/Q==
X-Google-Smtp-Source: APXvYqzf4Gm6hbvLb/Z6pLd5kaeODVGy5T+q8eEYuW3CtCbz9msoCrJ+JL/KIfhQcKDokZQ6FFuAhWuVCB+Wa/DY374=
X-Received: by 2002:a6b:7602:: with SMTP id g2mr542622iom.82.1562371015908;
 Fri, 05 Jul 2019 16:56:55 -0700 (PDT)
MIME-Version: 1.0
References: <CAOvZ_VjWjfKrK_OYk6jMi-zVG0u9FaGXSqs_f=FqY0KaY=riBA@mail.gmail.com>
In-Reply-To: <CAOvZ_VjWjfKrK_OYk6jMi-zVG0u9FaGXSqs_f=FqY0KaY=riBA@mail.gmail.com>
From: Jason Kushmaul <jasonkushmaul@gmail.com>
Date: Fri, 5 Jul 2019 19:56:45 -0400
Message-ID: <CAOvZ_VgRAjPJ5i1o0CoPvN+H2rnDA7rG0JUKfaDMK62NJ2kPjg@mail.gmail.com>
Subject: Re: [PATCH] cryptodisk: add luks_recover_key attempts
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000692366058cf7d979"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::d31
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
X-List-Received-Date: Fri, 05 Jul 2019 23:57:04 -0000

--000000000000692366058cf7d979
Content-Type: text/plain; charset="UTF-8"

Hi,

This is a pretty simple patch - I was hoping someone could review and
consider this patch, as well as provide me feedback if I've submitted it to
the list incorrectly or missed something in my patch.

This is my first contribution to grub so it's quite likely I missed
something you may require.

Jason

On Sat, Jun 29, 2019 at 9:44 PM Jason Kushmaul <jasonkushmaul@gmail.com>
wrote:

> Add a configurable option for luks key recovery.  Existing
> users will continue to have the default of 1 attempt.
>
> Cryptodisk is not accessible to motor impaired individuals
> who may need the extra attempts without having to reboot or
> manually rescue only to be asked again.
>
> Reported-by: Jason J. Kushmaul <jasonkushmaul@gmail.com>
> ---
>  docs/grub.texi                   | 10 +++++++--
>  grub-core/disk/cryptodisk.c      | 24 +++++++++++++++++++---
>  grub-core/disk/luks.c            | 35 +++++++++++++++++++++++++-------
>  grub-core/osdep/aros/config.c    | 16 +++++++++++++++
>  grub-core/osdep/unix/config.c    | 20 ++++++++++++++++--
>  grub-core/osdep/windows/config.c | 16 +++++++++++++++
>  include/grub/emu/config.h        |  1 +
>  util/config.c                    | 14 +++++++++++++
>  util/grub-install.c              | 12 +++++------
>  9 files changed, 128 insertions(+), 20 deletions(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 308b25074..00df49fa1 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1508,6 +1508,11 @@ check for encrypted disks and generate additional
> commands needed to access
>  them during boot.  Note that in this case unattended boot is not possible
>  because GRUB will wait for passphrase to unlock encrypted container.
>
> +@item GRUB_CRYPTODISK_ATTEMPTS
> +If set, @command{grub-install} will allow the provided number of attempts
> +on key recovery.  The default if not present, or outside of [1,256] is 1.
> +Currently only supported for LUKS.
> +
>  @item GRUB_INIT_TUNE
>  Play a tune on the speaker when GRUB starts.  This is particularly useful
>  for users unable to see the screen.  The value of this option is passed
> @@ -4194,12 +4199,13 @@ Alias for @code{hashsum --hash crc32 arg @dots{}}.
> See command @command{hashsum}
>  @node cryptomount
>  @subsection cryptomount
>
> -@deffn Command cryptomount device|@option{-u} uuid|@option{-a}|@option{-b}
> +@deffn Command cryptomount [@option{-t} tries] device|@option{-u}
> uuid|@option{-a}|@option{-b}
>  Setup access to encrypted device. If necessary, passphrase
>  is requested interactively. Option @var{device} configures specific grub
> device
>  (@pxref{Naming convention}); option @option{-u} @var{uuid} configures
> device
>  with specified @var{uuid}; option @option{-a} configures all detected
> encrypted
> -devices; option @option{-b} configures all geli containers that have boot
> flag set.
> +devices; option @option{-b} configures all geli containers that have boot
> flag set;
> +option @option{-t}, luks only, configures passphrase retry attempts,
> defaulting to 1.
>
>  GRUB suports devices encrypted using LUKS and geli. Note that necessary
> modules (@var{luks} and @var{geli}) have to be loaded manually before this
> command can
>  be used.
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 5037768fc..3b90e550e 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -41,6 +41,7 @@ static const struct grub_arg_option options[] =
>      /* TRANSLATORS: It's still restricted to cryptodisks only.  */
>      {"all", 'a', 0, N_("Mount all."), 0, 0},
>      {"boot", 'b', 0, N_("Mount all volumes with `boot' flag set."), 0, 0},
> +    {"tries", 't', 0, N_("Max passphrase attempts."), 0, GRUB_KEY_ARG},
>      {0, 0, 0, 0, 0, 0}
>    };
>
> @@ -807,6 +808,7 @@ grub_util_cryptodisk_get_uuid (grub_disk_t disk)
>
>  #endif
>
> +unsigned max_attempts;
>  static int check_boot, have_it;
>  static char *search_uuid;
>
> @@ -820,7 +822,7 @@ cryptodisk_close (grub_cryptodisk_t dev)
>  }
>
>  static grub_err_t
> -grub_cryptodisk_scan_device_real (const char *name, grub_disk_t source)
> +grub_cryptodisk_scan_device_real(const char *name, grub_disk_t source)
>  {
>    grub_err_t err;
>    grub_cryptodisk_t dev;
> @@ -933,7 +935,23 @@ grub_cmd_cryptomount (grub_extcmd_context_t ctxt, int
> argc, char **args)
>
>    if (argc < 1 && !state[1].set && !state[2].set)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, "device name required");
> -
> +
> +  /* Default to original behavior of 1 attempt */
> +  max_attempts = 1;
> +  if (state[3].set)
> +  {
> +      const char *max_attempts_str = state[3].arg;
> +      if (max_attempts_str)
> +      {
> +          char *end = NULL;
> +          long  tmpl = grub_strtol (max_attempts_str, &end, 10);
> +          if (tmpl > 0 && tmpl <= 256)
> +          {
> +              max_attempts = (unsigned) tmpl;
> +          }
> +      }
> +  }
> +
>    have_it = 0;
>    if (state[0].set)
>      {
> @@ -1141,7 +1159,7 @@ GRUB_MOD_INIT (cryptodisk)
>  {
>    grub_disk_dev_register (&grub_cryptodisk_dev);
>    cmd = grub_register_extcmd ("cryptomount", grub_cmd_cryptomount, 0,
> -      N_("SOURCE|-u UUID|-a|-b"),
> +                             N_("[-t] SOURCE|-u UUID|-a|-b"),
>        N_("Mount a crypto device."), options);
>    grub_procfs_register ("luks_script", &luks_script);
>  }
> diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
> index 86c50c612..02b999f07 100644
> --- a/grub-core/disk/luks.c
> +++ b/grub-core/disk/luks.c
> @@ -308,10 +308,10 @@ configure_ciphers (grub_disk_t disk, const char
> *check_uuid,
>  }
>
>  static grub_err_t
> -luks_recover_key (grub_disk_t source,
> -  grub_cryptodisk_t dev)
> +luks_recover_key_attempt (grub_disk_t source,
> +                          grub_cryptodisk_t dev,
> +                          struct grub_luks_phdr header)
>  {
> -  struct grub_luks_phdr header;
>    grub_size_t keysize;
>    grub_uint8_t *split_key = NULL;
>    char passphrase[MAX_PASSPHRASE] = "";
> @@ -322,10 +322,6 @@ luks_recover_key (grub_disk_t source,
>    grub_size_t max_stripes = 1;
>    char *tmp;
>
> -  err = grub_disk_read (source, 0, 0, sizeof (header), &header);
> -  if (err)
> -    return err;
> -
>    grub_puts_ (N_("Attempting to decrypt master key..."));
>    keysize = grub_be_to_cpu32 (header.keyBytes);
>    if (keysize > GRUB_CRYPTODISK_MAX_KEYLEN)
> @@ -467,6 +463,31 @@ luks_recover_key (grub_disk_t source,
>    return GRUB_ACCESS_DENIED;
>  }
>
> +
> +extern unsigned max_attempts;
> +static grub_err_t
> +luks_recover_key (grub_disk_t source,
> +                  grub_cryptodisk_t dev)
> +{
> +    grub_err_t err;
> +    struct grub_luks_phdr header;
> +    err = grub_disk_read (source, 0, 0, sizeof (header), &header);
> +    if (err)
> +        return err;
> +
> +    if (!max_attempts || max_attempts > 256)
> +      max_attempts = 1;
> +    err = GRUB_ERR_FILE_NOT_FOUND;
> +    for (unsigned attempt = 0; attempt < max_attempts; attempt++)
> +    {
> +        grub_errno = GRUB_ERR_NONE;
> +        err = luks_recover_key_attempt(source, dev, header);
> +        if (err != GRUB_ERR_ACCESS_DENIED)
> +            break;
> +    }
> +    return err;
> +}
> +
>  struct grub_cryptodisk_dev luks_crypto = {
>    .scan = configure_ciphers,
>    .recover_key = luks_recover_key
> diff --git a/grub-core/osdep/aros/config.c b/grub-core/osdep/aros/config.c
> index c82d0ea8e..683823233 100644
> --- a/grub-core/osdep/aros/config.c
> +++ b/grub-core/osdep/aros/config.c
> @@ -73,6 +73,22 @@ grub_util_load_config (struct grub_util_config *cfg)
>    v = getenv ("GRUB_ENABLE_CRYPTODISK");
>    if (v && v[0] == 'y' && v[1] == '\0')
>      cfg->is_cryptodisk_enabled = 1;
> +
> +  cfg->cryptodisk_attempts = 1;
> +  v = getenv("GRUB_CRYPTODISK_ATTEMPTS");
> +  if (v)
> +    {
> +      char *end = NULL;
> +      long attempts = grub_strtol(v, &end, 10);
> +      if (attempts > 0 && attempts <= 256)
> +        {
> +          cfg->cryptodisk_attempts = (unsigned) attempts;
> +        }
> +      else
> +        {
> +          grub_util_warn (_("grub_util_load_config:
> GRUB_CRYPTODISK_ATTEMPTS must be postive and less than 256"));
> +        }
> +    }
>
>    v = getenv ("GRUB_DISTRIBUTOR");
>    if (v)
> diff --git a/grub-core/osdep/unix/config.c b/grub-core/osdep/unix/config.c
> index 65effa9f3..3cf0f21c6 100644
> --- a/grub-core/osdep/unix/config.c
> +++ b/grub-core/osdep/unix/config.c
> @@ -78,6 +78,22 @@ grub_util_load_config (struct grub_util_config *cfg)
>    if (v && v[0] == 'y' && v[1] == '\0')
>      cfg->is_cryptodisk_enabled = 1;
>
> +  cfg->cryptodisk_attempts = 1;
> +  v = getenv("GRUB_CRYPTODISK_ATTEMPTS");
> +  if (v)
> +  {
> +      char *end = NULL;
> +      long attempts = grub_strtol(v, &end, 10);
> +      if (attempts > 0 && attempts <= 256)
> +      {
> +          cfg->cryptodisk_attempts = (unsigned) attempts;
> +      }
> +      else
> +      {
> +          grub_util_warn (_("grub_util_load_config:
> GRUB_CRYPTODISK_ATTEMPTS must be postive and less than 256"));
> +      }
> +  }
> +
>    v = getenv ("GRUB_DISTRIBUTOR");
>    if (v)
>      cfg->grub_distributor = xstrdup (v);
> @@ -105,8 +121,8 @@ grub_util_load_config (struct grub_util_config *cfg)
>        *ptr++ = *iptr;
>      }
>
> -  strcpy (ptr, "'; printf
> \"GRUB_ENABLE_CRYPTODISK=%s\\nGRUB_DISTRIBUTOR=%s\\n\" "
> -  "\"$GRUB_ENABLE_CRYPTODISK\" \"$GRUB_DISTRIBUTOR\"");
> +  strcpy (ptr, "'; printf
> \"GRUB_CRYPTODISK_ATTEMPTS=%s\\nGRUB_ENABLE_CRYPTODISK=%s\\nGRUB_DISTRIBUTOR=%s\\n\"
> "
> +  "\"$GRUB_CRYPTODISK_ATTEMPTS\" \"$GRUB_ENABLE_CRYPTODISK\"
> \"$GRUB_DISTRIBUTOR\"");
>
>    argv[2] = script;
>    argv[3] = '\0';
> diff --git a/grub-core/osdep/windows/config.c
> b/grub-core/osdep/windows/config.c
> index 928ab1a49..2e3808f22 100644
> --- a/grub-core/osdep/windows/config.c
> +++ b/grub-core/osdep/windows/config.c
> @@ -41,6 +41,22 @@ grub_util_load_config (struct grub_util_config *cfg)
>    if (v && v[0] == 'y' && v[1] == '\0')
>      cfg->is_cryptodisk_enabled = 1;
>
> +  cfg->cryptodisk_attempts = 1;
> +  v = getenv("GRUB_CRYPTODISK_ATTEMPTS");
> +  if (v)
> +  {
> +      char *end = NULL;
> +      long attempts = grub_strtol(v, &end, 10);
> +      if (attempts > 0 && attempts <= 256)
> +      {
> +          cfg->cryptodisk_attempts = (unsigned) attempts;
> +      }
> +      else
> +      {
> +          grub_util_warn (_("grub_util_load_config:
> GRUB_CRYPTODISK_ATTEMPTS must be postive and less than 256"));
> +      }
> +  }
> +
>    v = getenv ("GRUB_DISTRIBUTOR");
>    if (v)
>      cfg->grub_distributor = xstrdup (v);
> diff --git a/include/grub/emu/config.h b/include/grub/emu/config.h
> index 875d5896c..fd4cb9e33 100644
> --- a/include/grub/emu/config.h
> +++ b/include/grub/emu/config.h
> @@ -36,6 +36,7 @@ grub_util_get_localedir (void);
>  struct grub_util_config
>  {
>    int is_cryptodisk_enabled;
> +  unsigned cryptodisk_attempts;
>    char *grub_distributor;
>  };
>
> diff --git a/util/config.c b/util/config.c
> index ebcdd8f5e..9d460712c 100644
> --- a/util/config.c
> +++ b/util/config.c
> @@ -32,6 +32,20 @@ grub_util_parse_config (FILE *f, struct
> grub_util_config *cfg, int simple)
>      {
>        const char *ptr;
>        for (ptr = buffer; *ptr && grub_isspace (*ptr); ptr++);
> +        if (grub_strncmp (ptr, "GRUB_CRYPTODISK_ATTEMPTS=",
> +            sizeof ("GRUB_CRYPTODISK_ATTEMPTS=") - 1) == 0)
> +          {
> +            ptr += sizeof ("GRUB_CRYPTODISK_ATTEMPTS=") - 1;
> +            char *end = NULL;
> +            long tmpl = strtol(ptr, &end, 10);
> +            if (!tmpl || tmpl > 256) {
> +                grub_util_warn (_("grub_util_parse_config:
> GRUB_CRYPTODISK_ATTEMPTS was out of range=%ld, defaulting to 1"), tmpl);
> +                cfg->cryptodisk_attempts = 1;
> +            }
> +            cfg->cryptodisk_attempts = tmpl;
> +            continue;
> +          }
> +
>        if (grub_strncmp (ptr, "GRUB_ENABLE_CRYPTODISK=",
>   sizeof ("GRUB_ENABLE_CRYPTODISK=") - 1) == 0)
>   {
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 8a55ad4b8..081fcc446 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -509,7 +509,7 @@ have_bootdev (enum grub_install_plat pl)
>  }
>
>  static void
> -probe_cryptodisk_uuid (grub_disk_t disk)
> +probe_cryptodisk_uuid (grub_disk_t disk, unsigned attempts)
>  {
>    grub_disk_memberlist_t list = NULL, tmp;
>
> @@ -520,7 +520,7 @@ probe_cryptodisk_uuid (grub_disk_t disk)
>      }
>    while (list)
>      {
> -      probe_cryptodisk_uuid (list->disk);
> +      probe_cryptodisk_uuid (list->disk, attempts);
>        tmp = list->next;
>        free (list);
>        list = tmp;
> @@ -532,8 +532,8 @@ probe_cryptodisk_uuid (grub_disk_t disk)
>   load_cfg_f = grub_util_fopen (load_cfg, "wb");
>        have_load_cfg = 1;
>
> -      fprintf (load_cfg_f, "cryptomount -u %s\n",
> -      uuid);
> +      fprintf (load_cfg_f, "cryptomount -u %s -t %u\n",
> +               uuid, attempts);
>      }
>  }
>
> @@ -1531,7 +1531,7 @@ main (int argc, char *argv[])
>        if (config.is_cryptodisk_enabled)
>   {
>    if (grub_dev->disk)
> -    probe_cryptodisk_uuid (grub_dev->disk);
> +    probe_cryptodisk_uuid (grub_dev->disk, config.cryptodisk_attempts);
>
>    for (curdrive = grub_drives + 1; *curdrive; curdrive++)
>      {
> @@ -1539,7 +1539,7 @@ main (int argc, char *argv[])
>        if (!dev)
>   continue;
>        if (dev->disk)
> - probe_cryptodisk_uuid (dev->disk);
> + probe_cryptodisk_uuid (dev->disk, config.cryptodisk_attempts);
>        grub_device_close (dev);
>      }
>   }
> --
> 2.20.1
>

--000000000000692366058cf7d979
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi,</div><div><br></div><div>This is a pretty simple =
patch - I was hoping someone could review and consider this patch, as well =
as provide me feedback if I&#39;ve submitted it to the list incorrectly or =
missed something in my patch.</div><div><br></div><div>This is my first con=
tribution to grub so it&#39;s quite likely I missed something you may requi=
re.</div><div><br></div><div>Jason<br></div></div><br><div class=3D"gmail_q=
uote"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Jun 29, 2019 at 9:44 PM=
 Jason Kushmaul &lt;<a href=3D"mailto:jasonkushmaul@gmail.com" target=3D"_b=
lank">jasonkushmaul@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex"><div dir=3D"ltr">Add a configurable option for=
 luks key recovery.=C2=A0 Existing<br>users will continue to have the defau=
lt of 1 attempt.<br><br>Cryptodisk is not accessible to motor impaired indi=
viduals<br>who may need the extra attempts without having to reboot or<br>m=
anually rescue only to be asked again.<br><br>Reported-by: Jason J. Kushmau=
l &lt;<a href=3D"mailto:jasonkushmaul@gmail.com" target=3D"_blank">jasonkus=
hmaul@gmail.com</a>&gt;<br>---<br>=C2=A0docs/grub.texi =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 10 +++++++--<br>=C2=A0grub-cor=
e/disk/cryptodisk.c =C2=A0 =C2=A0 =C2=A0| 24 +++++++++++++++++++---<br>=C2=
=A0grub-core/disk/luks.c =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 35 ++++=
+++++++++++++++++++++-------<br>=C2=A0grub-core/osdep/aros/config.c =C2=A0 =
=C2=A0| 16 +++++++++++++++<br>=C2=A0grub-core/osdep/unix/config.c =C2=A0 =
=C2=A0| 20 ++++++++++++++++--<br>=C2=A0grub-core/osdep/windows/config.c | 1=
6 +++++++++++++++<br>=C2=A0include/grub/emu/config.h =C2=A0 =C2=A0 =C2=A0 =
=C2=A0| =C2=A01 +<br>=C2=A0util/config.c =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 14 +++++++++++++<br>=C2=A0util/grub-in=
stall.c =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 12 +++++------<br=
>=C2=A09 files changed, 128 insertions(+), 20 deletions(-)<br><br>diff --gi=
t a/docs/grub.texi b/docs/grub.texi<br>index 308b25074..00df49fa1 100644<br=
>--- a/docs/grub.texi<br>+++ b/docs/grub.texi<br>@@ -1508,6 +1508,11 @@ che=
ck for encrypted disks and generate additional commands needed to access<br=
>=C2=A0them during boot.=C2=A0 Note that in this case unattended boot is no=
t possible<br>=C2=A0because GRUB will wait for passphrase to unlock encrypt=
ed container.<br>=C2=A0<br>+@item GRUB_CRYPTODISK_ATTEMPTS<br>+If set, @com=
mand{grub-install} will allow the provided number of attempts<br>+on key re=
covery.=C2=A0 The default if not present, or outside of [1,256] is 1.<br>+C=
urrently only supported for LUKS.<br>+<br>=C2=A0@item GRUB_INIT_TUNE<br>=C2=
=A0Play a tune on the speaker when GRUB starts.=C2=A0 This is particularly =
useful<br>=C2=A0for users unable to see the screen.=C2=A0 The value of this=
 option is passed<br>@@ -4194,12 +4199,13 @@ Alias for @code{hashsum --hash=
 crc32 arg @dots{}}. See command @command{hashsum}<br>=C2=A0@node cryptomou=
nt<br>=C2=A0@subsection cryptomount<br>=C2=A0<br>-@deffn Command cryptomoun=
t device|@option{-u} uuid|@option{-a}|@option{-b}<br>+@deffn Command crypto=
mount [@option{-t} tries] device|@option{-u} uuid|@option{-a}|@option{-b}<b=
r>=C2=A0Setup access to encrypted device. If necessary, passphrase<br>=C2=
=A0is requested interactively. Option @var{device} configures specific grub=
 device<br>=C2=A0(@pxref{Naming convention}); option @option{-u} @var{uuid}=
 configures device<br>=C2=A0with specified @var{uuid}; option @option{-a} c=
onfigures all detected encrypted<br>-devices; option @option{-b} configures=
 all geli containers that have boot flag set.<br>+devices; option @option{-=
b} configures all geli containers that have boot flag set;<br>+option @opti=
on{-t}, luks only, configures passphrase retry attempts, defaulting to 1.<b=
r>=C2=A0<br>=C2=A0GRUB suports devices encrypted using LUKS and geli. Note =
that necessary modules (@var{luks} and @var{geli}) have to be loaded manual=
ly before this command can<br>=C2=A0be used.<br>diff --git a/grub-core/disk=
/cryptodisk.c b/grub-core/disk/cryptodisk.c<br>index 5037768fc..3b90e550e 1=
00644<br>--- a/grub-core/disk/cryptodisk.c<br>+++ b/grub-core/disk/cryptodi=
sk.c<br>@@ -41,6 +41,7 @@ static const struct grub_arg_option options[] =3D=
<br>=C2=A0 =C2=A0 =C2=A0/* TRANSLATORS: It&#39;s still restricted to crypto=
disks only. =C2=A0*/<br>=C2=A0 =C2=A0 =C2=A0{&quot;all&quot;, &#39;a&#39;, =
0, N_(&quot;Mount all.&quot;), 0, 0},<br>=C2=A0 =C2=A0 =C2=A0{&quot;boot&qu=
ot;, &#39;b&#39;, 0, N_(&quot;Mount all volumes with `boot&#39; flag set.&q=
uot;), 0, 0},<br>+ =C2=A0 =C2=A0{&quot;tries&quot;, &#39;t&#39;, 0, N_(&quo=
t;Max passphrase attempts.&quot;), 0, GRUB_KEY_ARG},<br>=C2=A0 =C2=A0 =C2=
=A0{0, 0, 0, 0, 0, 0}<br>=C2=A0 =C2=A0};<br>=C2=A0<br>@@ -807,6 +808,7 @@ g=
rub_util_cryptodisk_get_uuid (grub_disk_t disk)<br>=C2=A0<br>=C2=A0#endif<b=
r>=C2=A0<br>+unsigned max_attempts;<br>=C2=A0static int check_boot, have_it=
;<br>=C2=A0static char *search_uuid;<br>=C2=A0<br>@@ -820,7 +822,7 @@ crypt=
odisk_close (grub_cryptodisk_t dev)<br>=C2=A0}<br>=C2=A0<br>=C2=A0static gr=
ub_err_t<br>-grub_cryptodisk_scan_device_real (const char *name, grub_disk_=
t source)<br>+grub_cryptodisk_scan_device_real(const char *name, grub_disk_=
t source)<br>=C2=A0{<br>=C2=A0 =C2=A0grub_err_t err;<br>=C2=A0 =C2=A0grub_c=
ryptodisk_t dev;<br>@@ -933,7 +935,23 @@ grub_cmd_cryptomount (grub_extcmd_=
context_t ctxt, int argc, char **args)<br>=C2=A0<br>=C2=A0 =C2=A0if (argc &=
lt; 1 &amp;&amp; !state[1].set &amp;&amp; !state[2].set)<br>=C2=A0 =C2=A0 =
=C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;device name required&=
quot;);<br>-<br>+ =C2=A0<br>+ =C2=A0/* Default to original behavior of 1 at=
tempt */<br>+ =C2=A0max_attempts =3D 1;<br>+ =C2=A0if (state[3].set)<br>+ =
=C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0const char *max_attempts_str =3D state[3].=
arg;<br>+ =C2=A0 =C2=A0 =C2=A0if (max_attempts_str)<br>+ =C2=A0 =C2=A0 =C2=
=A0{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>+ =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0long =C2=A0tmpl =3D grub_strtol (max_attempts_s=
tr, &amp;end, 10);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (tmpl &gt; 0 &=
amp;&amp; tmpl &lt;=3D 256) <br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>+ =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0max_attempts =3D (unsigned)=
 tmpl;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>+ =C2=A0 =C2=A0 =C2=A0}<=
br>+ =C2=A0}<br>+ =C2=A0<br>=C2=A0 =C2=A0have_it =3D 0;<br>=C2=A0 =C2=A0if =
(state[0].set)<br>=C2=A0 =C2=A0 =C2=A0{<br>@@ -1141,7 +1159,7 @@ GRUB_MOD_I=
NIT (cryptodisk)<br>=C2=A0{<br>=C2=A0 =C2=A0grub_disk_dev_register (&amp;gr=
ub_cryptodisk_dev);<br>=C2=A0 =C2=A0cmd =3D grub_register_extcmd (&quot;cry=
ptomount&quot;, grub_cmd_cryptomount, 0,<br>-			 =C2=A0 =C2=A0 =C2=A0N_(&qu=
ot;SOURCE|-u UUID|-a|-b&quot;),<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;[-t] S=
OURCE|-u UUID|-a|-b&quot;),<br>=C2=A0			 =C2=A0 =C2=A0 =C2=A0N_(&quot;Mount=
 a crypto device.&quot;), options);<br>=C2=A0 =C2=A0grub_procfs_register (&=
quot;luks_script&quot;, &amp;luks_script);<br>=C2=A0}<br>diff --git a/grub-=
core/disk/luks.c b/grub-core/disk/luks.c<br>index 86c50c612..02b999f07 1006=
44<br>--- a/grub-core/disk/luks.c<br>+++ b/grub-core/disk/luks.c<br>@@ -308=
,10 +308,10 @@ configure_ciphers (grub_disk_t disk, const char *check_uuid,=
<br>=C2=A0}<br>=C2=A0<br>=C2=A0static grub_err_t<br>-luks_recover_key (grub=
_disk_t source,<br>-		 =C2=A0grub_cryptodisk_t dev)<br>+luks_recover_key_at=
tempt (grub_disk_t source,<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cryptodisk_t dev,<br>+=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0struct grub_luks_phdr header)<br>=C2=A0{<br>- =C2=A0struct=
 grub_luks_phdr header;<br>=C2=A0 =C2=A0grub_size_t keysize;<br>=C2=A0 =C2=
=A0grub_uint8_t *split_key =3D NULL;<br>=C2=A0 =C2=A0char passphrase[MAX_PA=
SSPHRASE] =3D &quot;&quot;;<br>@@ -322,10 +322,6 @@ luks_recover_key (grub_=
disk_t source,<br>=C2=A0 =C2=A0grub_size_t max_stripes =3D 1;<br>=C2=A0 =C2=
=A0char *tmp;<br>=C2=A0<br>- =C2=A0err =3D grub_disk_read (source, 0, 0, si=
zeof (header), &amp;header);<br>- =C2=A0if (err)<br>- =C2=A0 =C2=A0return e=
rr;<br>-<br>=C2=A0 =C2=A0grub_puts_ (N_(&quot;Attempting to decrypt master =
key...&quot;));<br>=C2=A0 =C2=A0keysize =3D grub_be_to_cpu32 (header.keyByt=
es);<br>=C2=A0 =C2=A0if (keysize &gt; GRUB_CRYPTODISK_MAX_KEYLEN)<br>@@ -46=
7,6 +463,31 @@ luks_recover_key (grub_disk_t source,<br>=C2=A0 =C2=A0return=
 GRUB_ACCESS_DENIED;<br>=C2=A0}<br>=C2=A0<br>+<br>+extern unsigned max_atte=
mpts;<br>+static grub_err_t<br>+luks_recover_key (grub_disk_t source,<br>+ =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_cryptodi=
sk_t dev)<br>+{<br>+ =C2=A0 =C2=A0grub_err_t err;<br>+ =C2=A0 =C2=A0struct =
grub_luks_phdr header;<br>+ =C2=A0 =C2=A0err =3D grub_disk_read (source, 0,=
 0, sizeof (header), &amp;header);<br>+ =C2=A0 =C2=A0if (err)<br>+ =C2=A0 =
=C2=A0 =C2=A0 =C2=A0return err;<br>+ =C2=A0 =C2=A0<br>+ =C2=A0 =C2=A0if (!m=
ax_attempts || max_attempts &gt; 256)<br>+ =C2=A0 =C2=A0 =C2=A0max_attempts=
 =3D 1;<br>+ =C2=A0 =C2=A0err =3D GRUB_ERR_FILE_NOT_FOUND;<br>+ =C2=A0 =C2=
=A0for (unsigned attempt =3D 0; attempt &lt; max_attempts; attempt++)<br>+ =
=C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE=
;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D luks_recover_key_attempt(source, =
dev, header);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err !=3D GRUB_ERR_ACCESS_=
DENIED)<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>+ =C2=A0 =
=C2=A0}<br>+ =C2=A0 =C2=A0return err;<br>+}<br>+<br>=C2=A0struct grub_crypt=
odisk_dev luks_crypto =3D {<br>=C2=A0 =C2=A0.scan =3D configure_ciphers,<br=
>=C2=A0 =C2=A0.recover_key =3D luks_recover_key<br>diff --git a/grub-core/o=
sdep/aros/config.c b/grub-core/osdep/aros/config.c<br>index c82d0ea8e..6838=
23233 100644<br>--- a/grub-core/osdep/aros/config.c<br>+++ b/grub-core/osde=
p/aros/config.c<br>@@ -73,6 +73,22 @@ grub_util_load_config (struct grub_ut=
il_config *cfg)<br>=C2=A0 =C2=A0v =3D getenv (&quot;GRUB_ENABLE_CRYPTODISK&=
quot;);<br>=C2=A0 =C2=A0if (v &amp;&amp; v[0] =3D=3D &#39;y&#39; &amp;&amp;=
 v[1] =3D=3D &#39;\0&#39;)<br>=C2=A0 =C2=A0 =C2=A0cfg-&gt;is_cryptodisk_ena=
bled =3D 1;<br>+ =C2=A0<br>+ =C2=A0cfg-&gt;cryptodisk_attempts =3D 1;<br>+ =
=C2=A0v =3D getenv(&quot;GRUB_CRYPTODISK_ATTEMPTS&quot;);<br>+ =C2=A0if (v)=
<br>+ =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>+ =C2=
=A0 =C2=A0 =C2=A0long attempts =3D grub_strtol(v, &amp;end, 10);<br>+ =C2=
=A0 =C2=A0 =C2=A0if (attempts &gt; 0 &amp;&amp; attempts &lt;=3D 256)<br>+ =
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cfg-&gt=
;cryptodisk_attempts =3D (unsigned) attempts;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=
=A0}<br>+ =C2=A0 =C2=A0 =C2=A0else<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>+ =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_warn (_(&quot;grub_util_load_co=
nfig: GRUB_CRYPTODISK_ATTEMPTS must be postive and less than 256&quot;));<b=
r>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>+ =C2=A0 =C2=A0}<br>=C2=A0<br>=C2=A0 =
=C2=A0v =3D getenv (&quot;GRUB_DISTRIBUTOR&quot;);<br>=C2=A0 =C2=A0if (v)<b=
r>diff --git a/grub-core/osdep/unix/config.c b/grub-core/osdep/unix/config.=
c<br>index 65effa9f3..3cf0f21c6 100644<br>--- a/grub-core/osdep/unix/config=
.c<br>+++ b/grub-core/osdep/unix/config.c<br>@@ -78,6 +78,22 @@ grub_util_l=
oad_config (struct grub_util_config *cfg)<br>=C2=A0 =C2=A0if (v &amp;&amp; =
v[0] =3D=3D &#39;y&#39; &amp;&amp; v[1] =3D=3D &#39;\0&#39;)<br>=C2=A0 =C2=
=A0 =C2=A0cfg-&gt;is_cryptodisk_enabled =3D 1;<br>=C2=A0<br>+ =C2=A0cfg-&gt=
;cryptodisk_attempts =3D 1;<br>+ =C2=A0v =3D getenv(&quot;GRUB_CRYPTODISK_A=
TTEMPTS&quot;);<br>+ =C2=A0if (v)<br>+ =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0cha=
r *end =3D NULL;<br>+ =C2=A0 =C2=A0 =C2=A0long attempts =3D grub_strtol(v, =
&amp;end, 10);<br>+ =C2=A0 =C2=A0 =C2=A0if (attempts &gt; 0 &amp;&amp; atte=
mpts &lt;=3D 256)<br>+ =C2=A0 =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0cfg-&gt;cryptodisk_attempts =3D (unsigned) attempts;<br>+ =C2=A0 =
=C2=A0 =C2=A0}<br>+ =C2=A0 =C2=A0 =C2=A0else<br>+ =C2=A0 =C2=A0 =C2=A0{<br>=
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_warn (_(&quot;grub_util_load_=
config: GRUB_CRYPTODISK_ATTEMPTS must be postive and less than 256&quot;));=
<br>+ =C2=A0 =C2=A0 =C2=A0}<br>+ =C2=A0}<br>+<br>=C2=A0 =C2=A0v =3D getenv =
(&quot;GRUB_DISTRIBUTOR&quot;);<br>=C2=A0 =C2=A0if (v)<br>=C2=A0 =C2=A0 =C2=
=A0cfg-&gt;grub_distributor =3D xstrdup (v);<br>@@ -105,8 +121,8 @@ grub_ut=
il_load_config (struct grub_util_config *cfg)<br>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0*ptr++ =3D *iptr;<br>=C2=A0 =C2=A0 =C2=A0}<br>=C2=A0<br>- =C2=A0strcpy (=
ptr, &quot;&#39;; printf \&quot;GRUB_ENABLE_CRYPTODISK=3D%s\\nGRUB_DISTRIBU=
TOR=3D%s\\n\&quot; &quot;<br>-	 =C2=A0&quot;\&quot;$GRUB_ENABLE_CRYPTODISK\=
&quot; \&quot;$GRUB_DISTRIBUTOR\&quot;&quot;);<br>+ =C2=A0strcpy (ptr, &quo=
t;&#39;; printf \&quot;GRUB_CRYPTODISK_ATTEMPTS=3D%s\\nGRUB_ENABLE_CRYPTODI=
SK=3D%s\\nGRUB_DISTRIBUTOR=3D%s\\n\&quot; &quot;<br>+ =C2=A0&quot;\&quot;$G=
RUB_CRYPTODISK_ATTEMPTS\&quot; \&quot;$GRUB_ENABLE_CRYPTODISK\&quot; \&quot=
;$GRUB_DISTRIBUTOR\&quot;&quot;);<br>=C2=A0<br>=C2=A0 =C2=A0argv[2] =3D scr=
ipt;<br>=C2=A0 =C2=A0argv[3] =3D &#39;\0&#39;;<br>diff --git a/grub-core/os=
dep/windows/config.c b/grub-core/osdep/windows/config.c<br>index 928ab1a49.=
.2e3808f22 100644<br>--- a/grub-core/osdep/windows/config.c<br>+++ b/grub-c=
ore/osdep/windows/config.c<br>@@ -41,6 +41,22 @@ grub_util_load_config (str=
uct grub_util_config *cfg)<br>=C2=A0 =C2=A0if (v &amp;&amp; v[0] =3D=3D &#3=
9;y&#39; &amp;&amp; v[1] =3D=3D &#39;\0&#39;)<br>=C2=A0 =C2=A0 =C2=A0cfg-&g=
t;is_cryptodisk_enabled =3D 1;<br>=C2=A0<br>+ =C2=A0cfg-&gt;cryptodisk_atte=
mpts =3D 1;<br>+ =C2=A0v =3D getenv(&quot;GRUB_CRYPTODISK_ATTEMPTS&quot;);<=
br>+ =C2=A0if (v)<br>+ =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;=
<br>+ =C2=A0 =C2=A0 =C2=A0long attempts =3D grub_strtol(v, &amp;end, 10);<b=
r>+ =C2=A0 =C2=A0 =C2=A0if (attempts &gt; 0 &amp;&amp; attempts &lt;=3D 256=
)<br>+ =C2=A0 =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cfg-&gt=
;cryptodisk_attempts =3D (unsigned) attempts;<br>+ =C2=A0 =C2=A0 =C2=A0}<br=
>+ =C2=A0 =C2=A0 =C2=A0else<br>+ =C2=A0 =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0grub_util_warn (_(&quot;grub_util_load_config: GRUB_CRY=
PTODISK_ATTEMPTS must be postive and less than 256&quot;));<br>+ =C2=A0 =C2=
=A0 =C2=A0}<br>+ =C2=A0}<br>+<br>=C2=A0 =C2=A0v =3D getenv (&quot;GRUB_DIST=
RIBUTOR&quot;);<br>=C2=A0 =C2=A0if (v)<br>=C2=A0 =C2=A0 =C2=A0cfg-&gt;grub_=
distributor =3D xstrdup (v);<br>diff --git a/include/grub/emu/config.h b/in=
clude/grub/emu/config.h<br>index 875d5896c..fd4cb9e33 100644<br>--- a/inclu=
de/grub/emu/config.h<br>+++ b/include/grub/emu/config.h<br>@@ -36,6 +36,7 @=
@ grub_util_get_localedir (void);<br>=C2=A0struct grub_util_config<br>=C2=
=A0{<br>=C2=A0 =C2=A0int is_cryptodisk_enabled;<br>+ =C2=A0unsigned cryptod=
isk_attempts;<br>=C2=A0 =C2=A0char *grub_distributor;<br>=C2=A0};<br>=C2=A0=
<br>diff --git a/util/config.c b/util/config.c<br>index ebcdd8f5e..9d460712=
c 100644<br>--- a/util/config.c<br>+++ b/util/config.c<br>@@ -32,6 +32,20 @=
@ grub_util_parse_config (FILE *f, struct grub_util_config *cfg, int simple=
)<br>=C2=A0 =C2=A0 =C2=A0{<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0const char *ptr;<b=
r>=C2=A0 =C2=A0 =C2=A0 =C2=A0for (ptr =3D buffer; *ptr &amp;&amp; grub_issp=
ace (*ptr); ptr++);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strncmp (ptr, =
&quot;GRUB_CRYPTODISK_ATTEMPTS=3D&quot;,<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0sizeof (&quot;GRUB_CRYPTODISK_ATTEMPTS=3D&quot;) - 1) =3D=3D 0=
)<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0ptr +=3D sizeof (&quot;GRUB_CRYPTODISK_ATTEMPTS=3D&quot;) - 1=
;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *end =3D NULL;<br>+ =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0long tmpl =3D strtol(ptr, &amp;end=
, 10);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!tmpl || tmpl &gt;=
 256) {<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_ut=
il_warn (_(&quot;grub_util_parse_config: GRUB_CRYPTODISK_ATTEMPTS was out o=
f range=3D%ld, defaulting to 1&quot;), tmpl);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cfg-&gt;cryptodisk_attempts =3D 1;<br>+ =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0cfg-&gt;cryptodisk_attempts =3D tmpl;<br>+ =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<=
br>+<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strncmp (ptr, &quot;GRUB_ENABLE=
_CRYPTODISK=3D&quot;,<br>=C2=A0			sizeof (&quot;GRUB_ENABLE_CRYPTODISK=3D&q=
uot;) - 1) =3D=3D 0)<br>=C2=A0	{<br>diff --git a/util/grub-install.c b/util=
/grub-install.c<br>index 8a55ad4b8..081fcc446 100644<br>--- a/util/grub-ins=
tall.c<br>+++ b/util/grub-install.c<br>@@ -509,7 +509,7 @@ have_bootdev (en=
um grub_install_plat pl)<br>=C2=A0}<br>=C2=A0<br>=C2=A0static void<br>-prob=
e_cryptodisk_uuid (grub_disk_t disk)<br>+probe_cryptodisk_uuid (grub_disk_t=
 disk, unsigned attempts)<br>=C2=A0{<br>=C2=A0 =C2=A0grub_disk_memberlist_t=
 list =3D NULL, tmp;<br>=C2=A0<br>@@ -520,7 +520,7 @@ probe_cryptodisk_uuid=
 (grub_disk_t disk)<br>=C2=A0 =C2=A0 =C2=A0}<br>=C2=A0 =C2=A0while (list)<b=
r>=C2=A0 =C2=A0 =C2=A0{<br>- =C2=A0 =C2=A0 =C2=A0probe_cryptodisk_uuid (lis=
t-&gt;disk);<br>+ =C2=A0 =C2=A0 =C2=A0probe_cryptodisk_uuid (list-&gt;disk,=
 attempts);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0tmp =3D list-&gt;next;<br>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0free (list);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0list =3D tmp=
;<br>@@ -532,8 +532,8 @@ probe_cryptodisk_uuid (grub_disk_t disk)<br>=C2=A0=
	load_cfg_f =3D grub_util_fopen (load_cfg, &quot;wb&quot;);<br>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0have_load_cfg =3D 1;<br>=C2=A0<br>- =C2=A0 =C2=A0 =C2=A0fp=
rintf (load_cfg_f, &quot;cryptomount -u %s\n&quot;,<br>-	 =C2=A0 =C2=A0 =C2=
=A0uuid);<br>+ =C2=A0 =C2=A0 =C2=A0fprintf (load_cfg_f, &quot;cryptomount -=
u %s -t %u\n&quot;,<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 u=
uid, attempts);<br>=C2=A0 =C2=A0 =C2=A0}<br>=C2=A0}<br>=C2=A0<br>@@ -1531,7=
 +1531,7 @@ main (int argc, char *argv[])<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0if =
(config.is_cryptodisk_enabled)<br>=C2=A0	{<br>=C2=A0	 =C2=A0if (grub_dev-&g=
t;disk)<br>-	 =C2=A0 =C2=A0probe_cryptodisk_uuid (grub_dev-&gt;disk);<br>+	=
 =C2=A0 =C2=A0probe_cryptodisk_uuid (grub_dev-&gt;disk, config.cryptodisk_a=
ttempts);<br>=C2=A0<br>=C2=A0	 =C2=A0for (curdrive =3D grub_drives + 1; *cu=
rdrive; curdrive++)<br>=C2=A0	 =C2=A0 =C2=A0{<br>@@ -1539,7 +1539,7 @@ main=
 (int argc, char *argv[])<br>=C2=A0	 =C2=A0 =C2=A0 =C2=A0if (!dev)<br>=C2=
=A0		continue;<br>=C2=A0	 =C2=A0 =C2=A0 =C2=A0if (dev-&gt;disk)<br>-		probe=
_cryptodisk_uuid (dev-&gt;disk);<br>+		probe_cryptodisk_uuid (dev-&gt;disk,=
 config.cryptodisk_attempts);<br>=C2=A0	 =C2=A0 =C2=A0 =C2=A0grub_device_cl=
ose (dev);<br>=C2=A0	 =C2=A0 =C2=A0}<br>=C2=A0	}<br>-- <br>2.20.1<br></div>
</blockquote></div>

--000000000000692366058cf7d979--

