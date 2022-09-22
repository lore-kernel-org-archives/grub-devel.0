Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1obTAL-0007G4-Vx
	for mharc-grub-devel@gnu.org; Thu, 22 Sep 2022 16:51:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35310)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1obTAI-0007Fu-DD
 for grub-devel@gnu.org; Thu, 22 Sep 2022 16:51:23 -0400
Received: from mail-oa1-x36.google.com ([2001:4860:4864:20::36]:33495)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1obTAB-0005Nl-T7
 for grub-devel@gnu.org; Thu, 22 Sep 2022 16:51:19 -0400
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-1274ec87ad5so15745574fac.0
 for <grub-devel@gnu.org>; Thu, 22 Sep 2022 13:51:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date; bh=LYgbovJdVL8wKLj/71Wo02xcwcHkYVGaskx2uwGMyL8=;
 b=qHcP0BhQA/mf6lfPtaC+fGRsZZ14HuGZwb0NuXYMlocfUpFM0FoyrXyyHGl0Y3obcE
 VgyL4+CbOGGuGjQxMG8iEX60S/xSuUhFG8GuM3GZzwwhqBJVRutEx5YOcHmIw9Bz++r1
 dlenVd8iEzAp+Jv/0yt7Y4iJG+Td9UHu7/Ctg2mpWkvlDXkZ+/U7/8lDIMWEsIvJ3NSJ
 eySD5hRhW60sIEmyZr/v1/pi2xf46WFXa55FsZby14meIcjWOfKTJR3X/Bm40hSHDIE6
 uERE1mo/P4d7IgvcSuLcoeN8tcHnG68Jge8gEyA5IcsQX6ancJo/RyEnOU/erTtD29GU
 l4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date;
 bh=LYgbovJdVL8wKLj/71Wo02xcwcHkYVGaskx2uwGMyL8=;
 b=cOVqsk4n0xG8coUR8mQd4Vidzt4R+4Y/bInbcWDeylm168esFfUZasff8+1dzL9wTe
 aB+sPgPPrWFjczh0De0tapMx9O3mu9UCBwHP+ILRkROjpeJp5VnD/SeSeiMiGEv+HCMy
 0XnDUC31r1RfqNpBwlrE6+J6o2YleSLxJhPuiuj4Gjzde1Lj9HAv+LdAMv2Kl5mGUehb
 TUMDDmt4BKqQ1wXijXI3aJuv7xFhKv8OfhJoUd+0BJjDtpCw93+fVqZUmCisIvguWuux
 JmvhC2kZYoOEbr8uZ9z0Th/wBq9RVdstlmHK/vXl7IlmxfwLzPE9mBX3YuUExZAM2Hly
 ov4A==
X-Gm-Message-State: ACrzQf28T7TIRgVyMP7ZHPlk1WqsOe7jwBKudI/1S4u5K8o/iSdojSB6
 j3+Um9g5V0pwGv99FQ2gMmRgDglF4IJ+XQ==
X-Google-Smtp-Source: AMsMyM6w65HYznZTa7dA1G8UcdRlwsh/Hsv824rwAgXfThxy/I140xPtAa+Yn69HiYegx9Dr2TIicQ==
X-Received: by 2002:a05:6870:b494:b0:126:b7fa:f235 with SMTP id
 y20-20020a056870b49400b00126b7faf235mr9434430oap.266.1663879873746; 
 Thu, 22 Sep 2022 13:51:13 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 q43-20020a056830442b00b006561d30cdc2sm3300203otv.23.2022.09.22.13.51.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 22 Sep 2022 13:51:13 -0700 (PDT)
Date: Thu, 22 Sep 2022 15:50:26 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Wagenknecht <dwagenknecht@emlix.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl, sean@geanix.com,
 mainlining@emlix.com
Subject: Re: [PATCH v2] search: Support searching for GPT partition label
Message-ID: <20220922155026.54ca77d7@crass-HP-ZBook-15-G2>
In-Reply-To: <20220909094913.2963273-1-dwagenknecht@emlix.com>
References: <20201123205157.87281-1-dwagenknecht@emlix.com>
 <20220909094913.2963273-1-dwagenknecht@emlix.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2001:4860:4864:20::36;
 envelope-from=development@efficientek.com; helo=mail-oa1-x36.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 22 Sep 2022 20:51:24 -0000

On Fri,  9 Sep 2022 11:49:13 +0200
Daniel Wagenknecht <dwagenknecht@emlix.com> wrote:

> GPT partitions have a name property that is useable for identifying the
> partition in Linux via root=PARTLABEL=<partlabel> boot argument or via
> /dev/disk/by-partlabel/<partlabel>. Add support for searching for it in
> GRUB. Compared to the fs label, the partition label does not change when
> reformatting a partition.
> 
> Signed-off-by: Daniel Wagenknecht <dwagenknecht@emlix.com>
> ---
> 
> This is a resend of a patch from 2020. Glenn Washburn suggested to rebase and
> resend with Daniel Kiper explicitely added to the recipients.

Thanks Daniel. Following are some suggestions.

> 
> The rebase required some changes to adapt to the changes in no_floppy search
> flags but is otherwise unchanged.
> 
> Tested by manually searching for a partition by GPT partition label in grub in
> qemu.
> 
> Cheers
> Daniel Wagenknecht
> 
> 
>  grub-core/Makefile.core.def           |  5 +++
>  grub-core/commands/search.c           | 57 +++++++++++++++++++++++++++
>  grub-core/commands/search_partlabel.c |  5 +++
>  grub-core/commands/search_wrap.c      |  9 ++++-
>  include/grub/search.h                 |  3 ++
>  5 files changed, 77 insertions(+), 2 deletions(-)
>  create mode 100644 grub-core/commands/search_partlabel.c
> 
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 5212dfab1..d76c47113 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1084,6 +1084,11 @@ module = {
>    common = commands/search_label.c;
>  };
>  
> +module = {
> +  name = search_part_label;
> +  common = commands/search_partlabel.c;
> +};
> +
>  module = {
>    name = setpci;
>    common = commands/setpci.c;
> diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
> index 263f1501c..56aa97278 100644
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
> +  buf = grub_malloc (len *  GRUB_MAX_UTF8_PER_UTF16 + 1);

Use explicit parenthesis here and remove the extra space. I also don't
like the use of GRUB_MAX_UTF8_PER_UTF16 because its wasteful. It should
be half of what it is. But I'll let it pass because that code should be
fixed as part of a different series addressing this.

> +  tmp = grub_malloc (len * sizeof (tmp[0]));
> +  if (!buf || !tmp)
> +    {
> +      grub_free (buf);
> +      grub_free (tmp);
> +      return NULL;
> +    }
> +  for (i = 0; i < len; i++)
> +    tmp[i] = grub_le_to_cpu16 (grub_get_unaligned16 (in + 2 * i));

I think this should be wrapped in an inline function in charset.h,
perhaps called grub_utf16le_to_utf16be. If you can think of a better
name, let me know.

> +  *grub_utf16_to_utf8 (buf, tmp, len) = '\0';
> +  grub_free (tmp);
> +  return (char *) buf;
> +}
> +
>  /* Helper for FUNC_NAME.  */
>  static int
>  iterate_device (const char *name, void *data)
> @@ -110,6 +135,34 @@ iterate_device (const char *name, void *data)
>  	}
>        grub_free (buf);
>      }
> +#elif defined (DO_SEARCH_PART_LABEL)
> +    {
> +      grub_device_t dev;
> +      char *buf;
> +
> +      dev = grub_device_open (name);
> +      if (dev && dev->disk && dev->disk->partition)
> +	{
> +	  grub_partition_t p = dev->disk->partition;
> +	  grub_disk_t disk = grub_disk_open(dev->disk->name);
> +
> +	  if (!disk)
> +	    return 1;
> +	  if (grub_strcmp (p->partmap->name, "gpt") == 0)
> +	    {
> +	      struct grub_gpt_partentry gptdata;
> +
> +	      if (grub_disk_read (disk, p->offset, p->index, sizeof (gptdata), &gptdata))

This should probably be using partition entry size from the GPT header
instead of "sizeof (gptdata)" [1]. It looks like you probably took this
code from other places in GRUB that do exactly this. The reason that it
works there and not here (at least in the 3 places that I found) is
that those other uses do not use the name field.

According to the UEFI 2.9 spec section 5.3.3 page 125, the partition
name field is a "Null-terminated string containing a human-readable
name of the partition." So I can accept the code as is, if we only read
the name up to the lower of first wide NULL byte (2 NULLs in a row) or
72 bytes.

[1] https://wiki.osdev.org/GPT#LBA_2:_Partition_Entries

> +		return 1;
> +	      buf = get_utf8(gptdata.name, 36);

So the literal 36 should instead be something like "grub_min
(grub_utf16_strlen (gptdata.name), sizeof (gptdata.name) / 2)". And an
inline function grub_utf16_strlen should be created in
include/grub/charset.h.

> +	      if (compare_fn (buf, ctx->key) == 0)
> +		found = 1;
> +	      grub_free (buf);
> +	    }
> +	  grub_disk_close(disk);
> +	  grub_device_close (dev);
> +	}
> +    }
>  #else
>      {
>        /* SEARCH_FS_UUID or SEARCH_LABEL */
> @@ -333,6 +386,8 @@ static grub_command_t cmd;
>  
>  #ifdef DO_SEARCH_FILE
>  GRUB_MOD_INIT(search_fs_file)
> +#elif defined (DO_SEARCH_PART_LABEL)
> +GRUB_MOD_INIT(search_part_label)
>  #elif defined (DO_SEARCH_FS_UUID)
>  GRUB_MOD_INIT(search_fs_uuid)
>  #else
> @@ -347,6 +402,8 @@ GRUB_MOD_INIT(search_label)
>  
>  #ifdef DO_SEARCH_FILE
>  GRUB_MOD_FINI(search_fs_file)
> +#elif defined (DO_SEARCH_PART_LABEL)
> +GRUB_MOD_FINI(search_part_label)
>  #elif defined (DO_SEARCH_FS_UUID)
>  GRUB_MOD_FINI(search_fs_uuid)
>  #else
> diff --git a/grub-core/commands/search_partlabel.c b/grub-core/commands/search_partlabel.c
> new file mode 100644
> index 000000000..8784d909e
> --- /dev/null
> +++ b/grub-core/commands/search_partlabel.c
> @@ -0,0 +1,5 @@
> +#define DO_SEARCH_PART_LABEL 1
> +#define FUNC_NAME grub_search_part_label
> +#define COMMAND_NAME "search.part_label"
> +#define HELP_MESSAGE N_("Search devices by GPT partition label. If VARIABLE is specified, the first device found is set to a variable.")
> +#include "search.c"
> diff --git a/grub-core/commands/search_wrap.c b/grub-core/commands/search_wrap.c
> index 318581f3b..6d1935bed 100644
> --- a/grub-core/commands/search_wrap.c
> +++ b/grub-core/commands/search_wrap.c
> @@ -34,6 +34,8 @@ static const struct grub_arg_option options[] =
>      {"file",		'f', 0, N_("Search devices by a file."), 0, 0},
>      {"label",		'l', 0, N_("Search devices by a filesystem label."),
>       0, 0},
> +    {"part-label",	0,   0, N_("Search devices by a GPT partition label."),
> +     0, 0},
>      {"fs-uuid",		'u', 0, N_("Search devices by a filesystem UUID."),
>       0, 0},
>      {"set",		's', GRUB_ARG_OPTION_OPTIONAL,
> @@ -71,6 +73,7 @@ enum options
>    {
>      SEARCH_FILE,
>      SEARCH_LABEL,
> +    SEARCH_PART_LABEL,
>      SEARCH_FS_UUID,
>      SEARCH_SET,
>      SEARCH_NO_FLOPPY,
> @@ -191,6 +194,8 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc, char **args)
>  
>    if (state[SEARCH_LABEL].set)
>      grub_search_label (id, var, flags, hints, nhints);
> +  else if (state[SEARCH_PART_LABEL].set)
> +    grub_search_part_label (id, var, flags, hints, nhints);
>    else if (state[SEARCH_FS_UUID].set)
>      grub_search_fs_uuid (id, var, flags, hints, nhints);
>    else if (state[SEARCH_FILE].set)
> @@ -212,8 +217,8 @@ GRUB_MOD_INIT(search)
>  			  GRUB_COMMAND_FLAG_EXTRACTOR | GRUB_COMMAND_ACCEPT_DASH,
>  			  N_("[-f|-l|-u|-s|-n] [--hint HINT [--hint HINT] ...]"
>  			     " NAME"),
> -			  N_("Search devices by file, filesystem label"
> -			     " or filesystem UUID."
> +			  N_("Search devices by file, filesystem label,"
> +			     " GPT partition label or filesystem UUID."
>  			     " If --set is specified, the first device found is"
>  			     " set to a variable. If no variable name is"
>  			     " specified, `root' is used."),
> diff --git a/include/grub/search.h b/include/grub/search.h
> index ffd2411ca..ce61078a0 100644
> --- a/include/grub/search.h
> +++ b/include/grub/search.h
> @@ -35,5 +35,8 @@ void grub_search_fs_uuid (const char *key, const char *var,
>  void grub_search_label (const char *key, const char *var,
>  			enum search_flags flags,
>  			char **hints, unsigned nhints);
> +void grub_search_part_label (const char *key, const char *var,
> +			enum search_flags flags,
> +			char **hints, unsigned nhints);

The indention of the above two lines should be aligned to the first
const in the 3rd line up, using GRUB's spacing policy.

With a little more work this will be ready for Daniel to take a look at.

Glenn

>  
>  #endif

