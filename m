Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oaCpH-0007oI-Ga
	for mharc-grub-devel@gnu.org; Mon, 19 Sep 2022 05:12:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43272)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sean@geanix.com>) id 1oaCpF-0007kn-Of
 for grub-devel@gnu.org; Mon, 19 Sep 2022 05:12:25 -0400
Received: from first.geanix.com ([116.203.34.67]:58710)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sean@geanix.com>) id 1oaCpB-0001Ks-Ah
 for grub-devel@gnu.org; Mon, 19 Sep 2022 05:12:25 -0400
Received: from Seans-MBP.hadsten (_gateway [172.25.0.1])
 by first.geanix.com (Postfix) with ESMTPSA id D9D58E495B;
 Mon, 19 Sep 2022 09:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=geanix.com; s=first;
 t=1663578736; bh=ShUZCRcKhgttY34BYvB+138qGcFG8mcMb3Z4jjlb2dA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=TFPTX6m3Y0Uoik9MX0g8cQW179I8ASRC99fo0XB5FxRYQ5+deF9LMidshPljL5P5n
 jSlX0cvbxBAFX1EVUBGjRZuj2hK3kGXodewHIP4TJ2zs75rb7eKymtmSZwB2PpS3oI
 2QE8nICELPQX5fY9wZ08mydLrXqsta+KhmGIu/xKi4ABUgeigxsrM/z7FJocpnsYaq
 WKpdSs6C1l7ixTDUWTnJqI+AqxA+zHSdHz+88MFdBFgOfKvpDEeK7CxmYacsLXvt9m
 e3nKB7vU/4sbS3eAYw68PTQygr5f5UmcdE8ngS783Cf1obAZTCZtkPYf3oR5XQql08
 pR6n2+ExYUmmA==
Date: Mon, 19 Sep 2022 11:12:15 +0200
From: Sean Nyekjaer <sean@geanix.com>
To: Daniel Wagenknecht <dwagenknecht@emlix.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl, development@efficientek.com,
 mainlining@emlix.com
Subject: Re: [PATCH v2] search: Support searching for GPT partition label
Message-ID: <20220919091215.6yycja3szclujeaz@Seans-MBP.hadsten>
References: <20201123205157.87281-1-dwagenknecht@emlix.com>
 <20220909094913.2963273-1-dwagenknecht@emlix.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220909094913.2963273-1-dwagenknecht@emlix.com>
Received-SPF: pass client-ip=116.203.34.67; envelope-from=sean@geanix.com;
 helo=first.geanix.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 19 Sep 2022 09:12:26 -0000

On Fri, Sep 09, 2022 at 11:49:13AM +0200, Daniel Wagenknecht wrote:
> GPT partitions have a name property that is useable for identifying the
> partition in Linux via root=PARTLABEL=<partlabel> boot argument or via
> /dev/disk/by-partlabel/<partlabel>. Add support for searching for it in
> GRUB. Compared to the fs label, the partition label does not change when
> reformatting a partition.
> 
> Signed-off-by: Daniel Wagenknecht <dwagenknecht@emlix.com>
Tested-by: Sean Nyekjaer <sean@geanix.com>
> ---
> 
> This is a resend of a patch from 2020. Glenn Washburn suggested to rebase and
> resend with Daniel Kiper explicitely added to the recipients.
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
> +  tmp = grub_malloc (len * sizeof (tmp[0]));
> +  if (!buf || !tmp)
> +    {
> +      grub_free (buf);
> +      grub_free (tmp);
> +      return NULL;
> +    }
> +  for (i = 0; i < len; i++)
> +    tmp[i] = grub_le_to_cpu16 (grub_get_unaligned16 (in + 2 * i));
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
> +		return 1;
> +	      buf = get_utf8(gptdata.name, 36);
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
>  
>  #endif
> -- 
> 2.36.0
> 

-- 
Best regards
Sean Nyekjær
Embedded Linux Consultant

+45 42427326
sean@geanix.com

Geanix ApS
https://geanix.com
DK39600706

