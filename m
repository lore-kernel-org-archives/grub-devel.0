Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1khKKn-0008PM-36
	for mharc-grub-devel@gnu.org; Mon, 23 Nov 2020 17:29:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:51400)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <reagentoo@gmail.com>)
 id 1khKKh-0008Ou-UL
 for grub-devel@gnu.org; Mon, 23 Nov 2020 17:29:15 -0500
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:39879)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <reagentoo@gmail.com>)
 id 1khKKa-0003pU-Ep
 for grub-devel@gnu.org; Mon, 23 Nov 2020 17:29:15 -0500
Received: by mail-ed1-x541.google.com with SMTP id r22so10136939edw.6
 for <grub-devel@gnu.org>; Mon, 23 Nov 2020 14:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=YJfVDN6uJYkkKiNAVk4LUzM3wzsA7y8Hac5FEw2picA=;
 b=UBRsq41+7a8Y1bmP83vj2JW3gdIJTC4UlxIsG/sqPWKFRCd+D65jBUNZF57+exdOkq
 yljZkr5gLFF3qaHjVTDpe42iMruPLL/gnxL6o/HlSDonm6ePTiNJJhokG9OCsNPbMiMf
 xO17PpVJoGhjy1YcStdBFoO/aKJaF/BcwZRQfLVBVSH7Pj2rSv5RfZZjnYfoxilRWOud
 HmNZi76UtfJ06yCoVpYjg+8og+gsVjr8cGyDd6Fy0YIQcpTKXq4iNzXa1Y210v58wmv5
 Z+USuAEbV5wXK2ZJHTQqiB/vWTnpf8yfhFj1pkE0s+KBz2BUeJV5J4VvLhuONlZ3Z7Z4
 r2Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=YJfVDN6uJYkkKiNAVk4LUzM3wzsA7y8Hac5FEw2picA=;
 b=XsJwwjbwQSur4iQVsceRG1g77pRr44Qz/G+t+MQXzUTbtBObCPcOKOFIor76BkQ6N9
 e3qGTaF2UJLpL6qR3BUL4MZzgPR6OF9gFb6T9FYnVeAsJ6x2dUVhWkQUDgctcQagKTbP
 TaGHduw0WzFl7ZuV1AvwHX2M7Ik636LzNj6tBPduj5+BY+b4b7MwgneV7VOXIOrtHQYx
 2F4CL9IdssPifnzfJdX8dnRfyubRtQRckXJuWRmRt8U+Oi8CspgvO6cNpCfJXxeKzsMy
 PV59wmHvya2OaZR5UHSy2WslC6fJeE2GMAuS2zoT/CoXqVuIpv4W3wej0MeNNn50Zcl5
 dVvw==
X-Gm-Message-State: AOAM533KZgaRw9HaJ5VZstbnv+G9pIBLqUBbwliBQcUz/oqD+MrHqNkX
 l9bORsJKvSJ4mdWsNxoatoRPH9Ra6I+w94WX/mxW2CWDmSpALQ==
X-Google-Smtp-Source: ABdhPJxJx8VCr5WtERr/aZmLDJAngb13oUbovf9gDe/1ngFKHscb6qkFyPFc7OqQ79FtBnoDQ1wd6ItITHRQarcqSpo=
X-Received: by 2002:a50:d5c4:: with SMTP id g4mr1315422edj.334.1606170545098; 
 Mon, 23 Nov 2020 14:29:05 -0800 (PST)
MIME-Version: 1.0
References: <20201123210405.97249-1-dwagenknecht@emlix.com>
In-Reply-To: <20201123210405.97249-1-dwagenknecht@emlix.com>
From: Dmitry <reagentoo@gmail.com>
Date: Tue, 24 Nov 2020 01:29:53 +0300
Message-ID: <CABqXoSfft-Zfo2vrGzJrPu+TWtuXHGKdxG4xWYECW+RZ1tz8Wg@mail.gmail.com>
Subject: Re: [PATCH] search: Support searching for GPT partition label with
 --part-label
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Wagenknecht <dwagenknecht@emlix.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::541;
 envelope-from=reagentoo@gmail.com; helo=mail-ed1-x541.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 23 Nov 2020 22:29:16 -0000

FYI
Previous related/similar patch
https://lists.gnu.org/archive/html/grub-devel/2020-11/msg00011.html

Thanks,

Dmitry

=D0=B2=D1=82, 24 =D0=BD=D0=BE=D1=8F=D0=B1. 2020 =D0=B3. =D0=B2 01:08, Danie=
l Wagenknecht <dwagenknecht@emlix.com>:
>
> GPT partitions have a name property that is useable for identifying the
> partition in Linux via root=3DPARTLABEL=3D<partlabel> boot argument or vi=
a
> /dev/disk/by-partlabel/<partlabel>. Add support for searching for it in
> GRUB. Compared to the fs label, the partition label does not change when
> reformatting a partition.
>
> Signed-off-by: Daniel Wagenknecht <dwagenknecht@emlix.com>
> ---
>  grub-core/Makefile.core.def           |  5 +++
>  grub-core/commands/search.c           | 57 +++++++++++++++++++++++++++
>  grub-core/commands/search_partlabel.c |  5 +++
>  grub-core/commands/search_wrap.c      | 10 ++++-
>  include/grub/search.h                 |  2 +
>  5 files changed, 77 insertions(+), 2 deletions(-)
>  create mode 100644 grub-core/commands/search_partlabel.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index b5f47fc41..6e858d0f0 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1080,6 +1080,11 @@ module =3D {
>    common =3D commands/search_label.c;
>  };
>
> +module =3D {
> +  name =3D search_part_label;
> +  common =3D commands/search_partlabel.c;
> +};
> +
>  module =3D {
>    name =3D setpci;
>    common =3D commands/setpci.c;
> diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
> index ed090b3af..eb048886f 100644
> --- a/grub-core/commands/search.c
> +++ b/grub-core/commands/search.c
> @@ -30,6 +30,8 @@
>  #include <grub/i18n.h>
>  #include <grub/disk.h>
>  #include <grub/partition.h>
> +#include <grub/gpt_partition.h>
> +#include <grub/charset.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -54,6 +56,29 @@ struct search_ctx
>    int is_cache;
>  };
>
> +/* helper for grub_search_part_label */
> +static char *
> +get_utf8 (grub_uint8_t *in, grub_size_t len)
> +{
> +  grub_uint8_t *buf;
> +  grub_uint16_t *tmp;
> +  grub_size_t i;
> +
> +  buf =3D grub_calloc (len, GRUB_MAX_UTF8_PER_UTF16 + 1);
> +  tmp =3D grub_calloc (len, sizeof (tmp[0]));
> +  if (!buf || !tmp)
> +    {
> +      grub_free (buf);
> +      grub_free (tmp);
> +      return NULL;
> +    }
> +  for (i =3D 0; i < len; i++)
> +    tmp[i] =3D grub_le_to_cpu16 (grub_get_unaligned16 (in + 2 * i));
> +  *grub_utf16_to_utf8 (buf, tmp, len) =3D '\0';
> +  grub_free (tmp);
> +  return (char *) buf;
> +}
> +
>  /* Helper for FUNC_NAME.  */
>  static int
>  iterate_device (const char *name, void *data)
> @@ -90,6 +115,34 @@ iterate_device (const char *name, void *data)
>         }
>        grub_free (buf);
>      }
> +#elif defined (DO_SEARCH_PART_LABEL)
> +    {
> +      grub_device_t dev;
> +      char *buf;
> +
> +      dev =3D grub_device_open (name);
> +      if (dev && dev->disk && dev->disk->partition)
> +       {
> +         grub_partition_t p =3D dev->disk->partition;
> +         grub_disk_t disk =3D grub_disk_open(dev->disk->name);
> +
> +         if (!disk)
> +           return 1;
> +         if (grub_strcmp (p->partmap->name, "gpt") =3D=3D 0)
> +           {
> +             struct grub_gpt_partentry gptdata;
> +
> +             if (grub_disk_read (disk, p->offset, p->index, sizeof (gptd=
ata), &gptdata))
> +               return 1;
> +             buf =3D get_utf8(gptdata.name, 36);
> +             if (compare_fn (buf, ctx->key) =3D=3D 0)
> +               found =3D 1;
> +             grub_free (buf);
> +           }
> +         grub_disk_close(disk);
> +         grub_device_close (dev);
> +       }
> +    }
>  #else
>      {
>        /* SEARCH_FS_UUID or SEARCH_LABEL */
> @@ -313,6 +366,8 @@ static grub_command_t cmd;
>
>  #ifdef DO_SEARCH_FILE
>  GRUB_MOD_INIT(search_fs_file)
> +#elif defined (DO_SEARCH_PART_LABEL)
> +GRUB_MOD_INIT(search_part_label)
>  #elif defined (DO_SEARCH_FS_UUID)
>  GRUB_MOD_INIT(search_fs_uuid)
>  #else
> @@ -327,6 +382,8 @@ GRUB_MOD_INIT(search_label)
>
>  #ifdef DO_SEARCH_FILE
>  GRUB_MOD_FINI(search_fs_file)
> +#elif defined (DO_SEARCH_PART_LABEL)
> +GRUB_MOD_FINI(search_part_label)
>  #elif defined (DO_SEARCH_FS_UUID)
>  GRUB_MOD_FINI(search_fs_uuid)
>  #else
> diff --git a/grub-core/commands/search_partlabel.c b/grub-core/commands/s=
earch_partlabel.c
> new file mode 100644
> index 000000000..8784d909e
> --- /dev/null
> +++ b/grub-core/commands/search_partlabel.c
> @@ -0,0 +1,5 @@
> +#define DO_SEARCH_PART_LABEL 1
> +#define FUNC_NAME grub_search_part_label
> +#define COMMAND_NAME "search.part_label"
> +#define HELP_MESSAGE N_("Search devices by GPT partition label. If VARIA=
BLE is specified, the first device found is set to a variable.")
> +#include "search.c"
> diff --git a/grub-core/commands/search_wrap.c b/grub-core/commands/search=
_wrap.c
> index 47fc8eb99..3344e78c0 100644
> --- a/grub-core/commands/search_wrap.c
> +++ b/grub-core/commands/search_wrap.c
> @@ -34,6 +34,8 @@ static const struct grub_arg_option options[] =3D
>      {"file",           'f', 0, N_("Search devices by a file."), 0, 0},
>      {"label",          'l', 0, N_("Search devices by a filesystem label.=
"),
>       0, 0},
> +    {"part-label",     0,   0, N_("Search devices by a GPT partition lab=
el."),
> +     0, 0},
>      {"fs-uuid",                'u', 0, N_("Search devices by a filesyste=
m UUID."),
>       0, 0},
>      {"set",            's', GRUB_ARG_OPTION_OPTIONAL,
> @@ -70,6 +72,7 @@ enum options
>    {
>      SEARCH_FILE,
>      SEARCH_LABEL,
> +    SEARCH_PART_LABEL,
>      SEARCH_FS_UUID,
>      SEARCH_SET,
>      SEARCH_NO_FLOPPY,
> @@ -183,6 +186,9 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc=
, char **args)
>    if (state[SEARCH_LABEL].set)
>      grub_search_label (id, var, state[SEARCH_NO_FLOPPY].set,
>                        hints, nhints);
> +  else if (state[SEARCH_PART_LABEL].set)
> +    grub_search_part_label (id, var, state[SEARCH_NO_FLOPPY].set,
> +                      hints, nhints);
>    else if (state[SEARCH_FS_UUID].set)
>      grub_search_fs_uuid (id, var, state[SEARCH_NO_FLOPPY].set,
>                          hints, nhints);
> @@ -206,8 +212,8 @@ GRUB_MOD_INIT(search)
>                           GRUB_COMMAND_FLAG_EXTRACTOR | GRUB_COMMAND_ACCE=
PT_DASH,
>                           N_("[-f|-l|-u|-s|-n] [--hint HINT [--hint HINT]=
 ...]"
>                              " NAME"),
> -                         N_("Search devices by file, filesystem label"
> -                            " or filesystem UUID."
> +                         N_("Search devices by file, filesystem label,"
> +                            " GPT partition label or filesystem UUID."
>                              " If --set is specified, the first device fo=
und is"
>                              " set to a variable. If no variable name is"
>                              " specified, `root' is used."),
> diff --git a/include/grub/search.h b/include/grub/search.h
> index d80347df3..4ae723bb2 100644
> --- a/include/grub/search.h
> +++ b/include/grub/search.h
> @@ -25,5 +25,7 @@ void grub_search_fs_uuid (const char *key, const char *=
var, int no_floppy,
>                           char **hints, unsigned nhints);
>  void grub_search_label (const char *key, const char *var, int no_floppy,
>                         char **hints, unsigned nhints);
> +void grub_search_part_label (const char *key, const char *var, int no_fl=
oppy,
> +                       char **hints, unsigned nhints);
>
>  #endif
> --
> 2.25.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

