Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHpDa-0007Xs-H6
	for mharc-grub-devel@gnu.org; Wed, 09 Feb 2022 10:49:18 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43174)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHpDZ-0007UL-4J
 for grub-devel@gnu.org; Wed, 09 Feb 2022 10:49:17 -0500
Received: from [2607:f8b0:4864:20::735] (port=42724
 helo=mail-qk1-x735.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nHpDV-0005rD-K0
 for grub-devel@gnu.org; Wed, 09 Feb 2022 10:49:16 -0500
Received: by mail-qk1-x735.google.com with SMTP id m25so1919429qka.9
 for <grub-devel@gnu.org>; Wed, 09 Feb 2022 07:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=qBoVzyySKYhM6MwNGmpUjzmY2yYWtCVckF+0v5VsCCs=;
 b=aw07xzhCn9Bx5rw7CIuEF5PC1pSUaV5u7efl4X4H6SBgAgIjIXZz4YkWCml0drxu36
 KWBMhgfJ002w5qAWcq/DIF+FBSazMQ8eNuUEsjy+eFFgTilVMBhZs3IGZavuzhCiX7Ko
 gopswzgg3vdEzCyMNz9nrhMrNPQcqvHYxKT7GdJPsVJDU7LFShuGGTi4LzFAXKkxC7aX
 /6vlT3iABxvFtnKnqPIWxaWlrvfqyIKcaD+A71w0WgxDie4l9axk5x4oE8NIAkbLs/Yo
 /6NNK85HmUweoFKIOs8yhcXFqI7rLvRU/vgBLKK0Mw9KahIFmEc6gPG3XoIp/Ulli6nx
 BmOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=qBoVzyySKYhM6MwNGmpUjzmY2yYWtCVckF+0v5VsCCs=;
 b=jvtl9o2xAKkkqBUhxdu4e7s8ngjXA/jzPVJFxZ+JIsTvsfG9tuBeVkEHC8GykeVQl8
 5PVf5COZxZxjgXt7/0x6zCp0U20GyBzqzD52zcv1LsymHH+XJHzR8di8kedm7Z4Euvf4
 iWaClgLDzS8kMxAtmdSJ7eOHHslWrBsLOjOOcBKJH+qsKi2WpUfJiMmQ4n0k69gqs7M9
 A2sQNSd7+oQikUIBpTu+30xoSBSOziet/2DH4y1WWsz0R103cIvLWIY1xHJCZjxAPNd4
 Z/AXp8XW2Vp9EuH2ehOCCa2XPS/Fo2O0rIvrPvtnf+kuQY77OE01P7N1N4T/2sZdMXx6
 9chQ==
X-Gm-Message-State: AOAM532NCg79c9MYgTWqIfdu1SXeYMsu/ldB5IavDTecyIis7DOpuU49
 UW8DNoJ0zd25Xwiawrec3uAfXuPP/N2ZaQ==
X-Google-Smtp-Source: ABdhPJwRNfDIGMP0uIRhdN7wsjI9bbF4eYoVe0D4a1ElrvHyriFSGxmWniSu3eVVqtXkcPledqsQrg==
X-Received: by 2002:a05:620a:4311:: with SMTP id
 u17mr1384368qko.63.1644421739889; 
 Wed, 09 Feb 2022 07:48:59 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id u21sm9076065qtw.80.2022.02.09.07.48.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Feb 2022 07:48:59 -0800 (PST)
Date: Wed, 9 Feb 2022 09:48:30 -0600
From: Glenn Washburn <development@efficientek.com>
To: Vitaly Kuzmichev via Grub-devel <grub-devel@gnu.org>
Cc: Vitaly Kuzmichev <vkuzmichev@dev.rtsoft.ru>, daniel.kiper@oracle.com
Subject: Re: [PATCH v4] commands/search: Add support to search by PARTUUID
Message-ID: <20220209094830.407c2d04@crass-HP-ZBook-15-G2>
In-Reply-To: <20220209100851.62104-1-vkuzmichev@dev.rtsoft.ru>
References: <20210415135907.18557-1-vkuzmichev@dev.rtsoft.ru>
 <20220209100851.62104-1-vkuzmichev@dev.rtsoft.ru>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::735
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::735;
 envelope-from=development@efficientek.com; helo=mail-qk1-x735.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 09 Feb 2022 15:49:17 -0000

On Wed,  9 Feb 2022 13:08:51 +0300
Vitaly Kuzmichev via Grub-devel <grub-devel@gnu.org> wrote:

> Improve 'search' grub-shell command with functionality to search for
> a partition by PARTUUID string. This is useful for embedded systems
> where FSUUID is not guaranteed to be constant, e.g. it is not preserved
> between system updates, and modifying grub.cfg is undesired.
> 
> V2:
> This patch is based on Michael Grzeschik version from 27 May 2019 [1]
> with the following changes:
> 
> 1. Addressed review feedback from Daniel Kiper [2] and Nick Vinson [3].
> 
> 2. Added support for GPT PARTUUID.
> 
> 3. Moved MBR disk signature reading from partmap/msdos.c to
> commands/search.c to read it only when it is needed.
> 
> [1] https://lists.gnu.org/archive/html/grub-devel/2019-05/msg00124.html
> [2] https://lists.gnu.org/archive/html/grub-devel/2019-05/msg00131.html
> [3] https://lists.gnu.org/archive/html/grub-devel/2019-05/msg00134.html
> 
> V3, V4:
> Coding style and spelling fixes.

As far as I can tell, this doesn't address any of my concerns. Is this
correct? You might want to use the --interdiff or --range-diff options
to git format-patch so its easier to see what actually changed between
patch versions.

Glenn

> 
> Signed-off-by: Vitaly Kuzmichev <vkuzmichev@dev.rtsoft.ru>
> ---
>  grub-core/Makefile.core.def          |  5 ++
>  grub-core/commands/search.c          | 80 +++++++++++++++++++++++++++-
>  grub-core/commands/search_partuuid.c |  5 ++
>  grub-core/commands/search_wrap.c     | 10 +++-
>  include/grub/search.h                |  2 +
>  5 files changed, 98 insertions(+), 4 deletions(-)
>  create mode 100644 grub-core/commands/search_partuuid.c
> 
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 8022e1c0a..4568943e3 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1063,6 +1063,11 @@ module = {
>    common = commands/search_file.c;
>  };
>  
> +module = {
> +  name = search_partuuid;
> +  common = commands/search_partuuid.c;
> +};
> +
>  module = {
>    name = search_fs_uuid;
>    common = commands/search_uuid.c;
> diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
> index ed090b3af..9b690ba85 100644
> --- a/grub-core/commands/search.c
> +++ b/grub-core/commands/search.c
> @@ -54,6 +54,28 @@ struct search_ctx
>    int is_cache;
>  };
>  
> +#ifdef DO_SEARCH_PARTUUID
> +#include <grub/gpt_partition.h>
> +#include <grub/i386/pc/boot.h>
> +
> +/* Helper for iterate_device. */
> +static char *
> +convert_gpt_guid_to_str (grub_gpt_part_guid_t *gpt_guid)
> +{
> +  /* Convert mixed-endian UUID from bytes to string */
> +  return
> +    grub_xasprintf (
> +      "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> +	grub_le_to_cpu32 (gpt_guid->data1),
> +	grub_le_to_cpu16 (gpt_guid->data2),
> +	grub_le_to_cpu16 (gpt_guid->data3),
> +	gpt_guid->data4[0], gpt_guid->data4[1],
> +	gpt_guid->data4[2], gpt_guid->data4[3],
> +	gpt_guid->data4[4], gpt_guid->data4[5],
> +	gpt_guid->data4[6], gpt_guid->data4[7]);
> +}
> +#endif
> +
>  /* Helper for FUNC_NAME.  */
>  static int
>  iterate_device (const char *name, void *data)
> @@ -66,13 +88,63 @@ iterate_device (const char *name, void *data)
>        name[0] == 'f' && name[1] == 'd' && name[2] >= '0' && name[2] <= '9')
>      return 1;
>  
> -#ifdef DO_SEARCH_FS_UUID
> +#if defined (DO_SEARCH_FS_UUID) || defined (DO_SEARCH_PARTUUID)
>  #define compare_fn grub_strcasecmp
>  #else
>  #define compare_fn grub_strcmp
>  #endif
>  
> -#ifdef DO_SEARCH_FILE
> +#ifdef DO_SEARCH_PARTUUID
> +    {
> +      struct grub_gpt_partentry gptdata;
> +      grub_uint32_t disk_sig;
> +      grub_disk_t ptdisk;
> +      grub_disk_t disk;
> +      char *part_uuid;
> +
> +      ptdisk = grub_disk_open (name);
> +      if (ptdisk && ptdisk->partition && ptdisk->partition->partmap)
> +	{
> +	  if (grub_strcmp (ptdisk->partition->partmap->name, "gpt") == 0)
> +	    {
> +	      disk = grub_disk_open (ptdisk->name);
> +	      if (disk && grub_disk_read (disk, ptdisk->partition->offset,
> +					  ptdisk->partition->index,
> +					  sizeof (gptdata), &gptdata) == 0)
> +		{
> +		  part_uuid = convert_gpt_guid_to_str (&gptdata.guid);
> +
> +		  if (part_uuid && compare_fn (part_uuid, ctx->key) == 0)
> +		    found = 1;
> +		  if (part_uuid)
> +		    grub_free (part_uuid);
> +		}
> +	      if (disk)
> +		grub_disk_close (disk);
> +	    }
> +	  else if (grub_strcmp (ptdisk->partition->partmap->name, "msdos") == 0)
> +	    {
> +	      disk = grub_disk_open (ptdisk->name);
> +	      if (disk && grub_disk_read (disk, 0,
> +					  GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
> +					  sizeof (disk_sig), &disk_sig) == 0)
> +		{
> +		  part_uuid = grub_xasprintf ("%08x-%02x",
> +					      grub_le_to_cpu32 (disk_sig),
> +					      ptdisk->partition->index + 1);
> +		  if (part_uuid && compare_fn (part_uuid, ctx->key) == 0)
> +		    found = 1;
> +		  if (part_uuid)
> +		    grub_free (part_uuid);
> +		}
> +	      if (disk)
> +		grub_disk_close (disk);
> +	    }
> +	}
> +      if (ptdisk)
> +	grub_disk_close (ptdisk);
> +    }
> +#elif defined (DO_SEARCH_FILE)
>      {
>        char *buf;
>        grub_file_t file;
> @@ -313,6 +385,8 @@ static grub_command_t cmd;
>  
>  #ifdef DO_SEARCH_FILE
>  GRUB_MOD_INIT(search_fs_file)
> +#elif defined (DO_SEARCH_PARTUUID)
> +GRUB_MOD_INIT(search_partuuid)
>  #elif defined (DO_SEARCH_FS_UUID)
>  GRUB_MOD_INIT(search_fs_uuid)
>  #else
> @@ -327,6 +401,8 @@ GRUB_MOD_INIT(search_label)
>  
>  #ifdef DO_SEARCH_FILE
>  GRUB_MOD_FINI(search_fs_file)
> +#elif defined (DO_SEARCH_PARTUUID)
> +GRUB_MOD_FINI(search_partuuid)
>  #elif defined (DO_SEARCH_FS_UUID)
>  GRUB_MOD_FINI(search_fs_uuid)
>  #else
> diff --git a/grub-core/commands/search_partuuid.c b/grub-core/commands/search_partuuid.c
> new file mode 100644
> index 000000000..e4aa20b5f
> --- /dev/null
> +++ b/grub-core/commands/search_partuuid.c
> @@ -0,0 +1,5 @@
> +#define DO_SEARCH_PARTUUID 1
> +#define FUNC_NAME grub_search_partuuid
> +#define COMMAND_NAME "search.partuuid"
> +#define HELP_MESSAGE N_("Search devices by PARTUUID. If VARIABLE is specified, the first device found is set to a variable.")
> +#include "search.c"
> diff --git a/grub-core/commands/search_wrap.c b/grub-core/commands/search_wrap.c
> index 47fc8eb99..f516b584e 100644
> --- a/grub-core/commands/search_wrap.c
> +++ b/grub-core/commands/search_wrap.c
> @@ -36,6 +36,8 @@ static const struct grub_arg_option options[] =
>       0, 0},
>      {"fs-uuid",		'u', 0, N_("Search devices by a filesystem UUID."),
>       0, 0},
> +    {"partuuid",	'p', 0, N_("Search devices by a PARTUUID."),
> +     0, 0},
>      {"set",		's', GRUB_ARG_OPTION_OPTIONAL,
>       N_("Set a variable to the first device found."), N_("VARNAME"),
>       ARG_TYPE_STRING},
> @@ -71,6 +73,7 @@ enum options
>      SEARCH_FILE,
>      SEARCH_LABEL,
>      SEARCH_FS_UUID,
> +    SEARCH_PARTUUID,
>      SEARCH_SET,
>      SEARCH_NO_FLOPPY,
>      SEARCH_HINT,
> @@ -186,6 +189,9 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc, char **args)
>    else if (state[SEARCH_FS_UUID].set)
>      grub_search_fs_uuid (id, var, state[SEARCH_NO_FLOPPY].set,
>  			 hints, nhints);
> +  else if (state[SEARCH_PARTUUID].set)
> +    grub_search_partuuid (id, var, state[SEARCH_NO_FLOPPY].set,
> +			  hints, nhints);
>    else if (state[SEARCH_FILE].set)
>      grub_search_fs_file (id, var, state[SEARCH_NO_FLOPPY].set, 
>  			 hints, nhints);
> @@ -206,8 +212,8 @@ GRUB_MOD_INIT(search)
>  			  GRUB_COMMAND_FLAG_EXTRACTOR | GRUB_COMMAND_ACCEPT_DASH,
>  			  N_("[-f|-l|-u|-s|-n] [--hint HINT [--hint HINT] ...]"
>  			     " NAME"),
> -			  N_("Search devices by file, filesystem label"
> -			     " or filesystem UUID."
> +			  N_("Search devices by file, filesystem label,"
> +			     " PARTUUID or filesystem UUID."
>  			     " If --set is specified, the first device found is"
>  			     " set to a variable. If no variable name is"
>  			     " specified, `root' is used."),
> diff --git a/include/grub/search.h b/include/grub/search.h
> index d80347df3..7755645f6 100644
> --- a/include/grub/search.h
> +++ b/include/grub/search.h
> @@ -25,5 +25,7 @@ void grub_search_fs_uuid (const char *key, const char *var, int no_floppy,
>  			  char **hints, unsigned nhints);
>  void grub_search_label (const char *key, const char *var, int no_floppy,
>  			char **hints, unsigned nhints);
> +void grub_search_partuuid (const char *key, const char *var, int no_floppy,
> +			   char **hints, unsigned nhints);
>  
>  #endif

