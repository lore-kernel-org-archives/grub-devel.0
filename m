Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVZPq-00050T-M5
	for mharc-grub-devel@gnu.org; Tue, 28 May 2019 06:33:10 -0400
Received: from eggs.gnu.org ([209.51.188.92]:55508)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVZPo-00050N-NE
	for grub-devel@gnu.org; Tue, 28 May 2019 06:33:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVZL5-0000D8-HB
	for grub-devel@gnu.org; Tue, 28 May 2019 06:28:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50858)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hVZL2-0008BL-T3
	for grub-devel@gnu.org; Tue, 28 May 2019 06:28:13 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41370 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000201AbfE1K1q (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 28 May 2019 12:27:46 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 28 May 2019 12:27:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Grzeschik <m.grzeschik@pengutronix.de>
Cc: grub-devel@gnu.org, kernel@pengutronix.de, phcoder@gmail.com
Subject: Re: [PATCH] grub2: add support to search for partuuid
Message-ID: <20190528102742.hvgpsdguqzyxevnr@tomti.i.net-space.pl>
References: <20190527080739.13208-1-m.grzeschik@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190527080739.13208-1-m.grzeschik@pengutronix.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 May 2019 10:33:10 -0000

CC-ing Vladimir.

On Mon, May 27, 2019 at 10:07:39AM +0200, Michael Grzeschik wrote:
> With this feature the grub-shell is able to search for partuuid strings.
> This reduces the complexity to find the correct boot partition on
> systems with unspecified device connectivity.

What is an usage case for this feature?

> Signed-off-by: Michael Grzeschik <m.grzeschik@pengutronix.de>
> ---
>  grub-core/Makefile.core.def          |  5 +++++
>  grub-core/commands/search.c          | 25 ++++++++++++++++++++++++-
>  grub-core/commands/search_partuuid.c |  5 +++++
>  grub-core/commands/search_wrap.c     |  8 +++++++-
>  grub-core/partmap/msdos.c            |  9 +++++++++
>  include/grub/disk.h                  |  2 ++
>  6 files changed, 52 insertions(+), 2 deletions(-)
>  create mode 100644 grub-core/commands/search_partuuid.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 474a63e68..208feb934 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1070,6 +1070,11 @@ module = {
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
> index ed090b3af..3ac93943b 100644
> --- a/grub-core/commands/search.c
> +++ b/grub-core/commands/search.c
> @@ -72,7 +72,26 @@ iterate_device (const char *name, void *data)
>  #define compare_fn grub_strcmp
>  #endif

Should not you "#define compare_fn grub_strcasecmp" a few lines above?

Otherwise LGTM.

Daniel

> -#ifdef DO_SEARCH_FILE
> +#ifdef (DO_SEARCH_PARTUUID)
> +    {
> +      grub_disk_t disk;
> +      char *part_uuid;
> +      char *uuid;
> +
> +      disk = grub_disk_open (name);
> +      if (disk && disk->partition)
> +	{
> +          part_uuid = grub_xasprintf ("%08x-%02x", disk->nt_disk_sig,
> +                                      disk->partition->index + 1);
> +          if (compare_fn (part_uuid, ctx->key) == 0)
> +		    found = 1;
> +          if (part_uuid)
> +            grub_free (part_uuid);
> +        }
> +      if (disk)
> +        grub_disk_close (disk);
> +    }
> +#elif defined (DO_SEARCH_FILE)
>      {
>        char *buf;
>        grub_file_t file;
> @@ -313,6 +332,8 @@ static grub_command_t cmd;
>
>  #ifdef DO_SEARCH_FILE
>  GRUB_MOD_INIT(search_fs_file)
> +#elif defined (DO_SEARCH_PARTUUID)
> +GRUB_MOD_INIT(search_partuuid)
>  #elif defined (DO_SEARCH_FS_UUID)
>  GRUB_MOD_INIT(search_fs_uuid)
>  #else
> @@ -327,6 +348,8 @@ GRUB_MOD_INIT(search_label)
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
> index d7fd26b94..ba36dbac2 100644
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
> +			 hints, nhints);
>    else if (state[SEARCH_FILE].set)
>      grub_search_fs_file (id, var, state[SEARCH_NO_FLOPPY].set,
>  			 hints, nhints);
> @@ -207,7 +213,7 @@ GRUB_MOD_INIT(search)
>  			  N_("[-f|-l|-u|-s|-n] [--hint HINT [--hint HINT] ...]"
>  			     " NAME"),
>  			  N_("Search devices by file, filesystem label"
> -			     " or filesystem UUID."
> +			     " PARTUUID or filesystem UUID."
>  			     " If --set is specified, the first device found is"
>  			     " set to a variable. If no variable name is"
>  			     " specified, `root' is used."),
> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> index 7b8e45076..8a4af5931 100644
> --- a/grub-core/partmap/msdos.c
> +++ b/grub-core/partmap/msdos.c
> @@ -19,6 +19,7 @@
>
>  #include <grub/partition.h>
>  #include <grub/msdos_partition.h>
> +#include <grub/i386/pc/boot.h>
>  #include <grub/disk.h>
>  #include <grub/mm.h>
>  #include <grub/misc.h>
> @@ -134,6 +135,14 @@ grub_partition_msdos_iterate (grub_disk_t disk,
>       first loop.  */
>    lastaddr = !p.offset;
>
> +  if (!disk->nt_disk_sig) {
> +    grub_uint32_t nt_disk_sig;
> +
> +    if (grub_disk_read (disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
> +                     sizeof(nt_disk_sig), &nt_disk_sig) == 0)
> +      disk->nt_disk_sig = grub_le_to_cpu32(nt_disk_sig);
> +  }
> +
>    while (1)
>      {
>        int i;
> diff --git a/include/grub/disk.h b/include/grub/disk.h
> index 316659fee..b489f957b 100644
> --- a/include/grub/disk.h
> +++ b/include/grub/disk.h
> @@ -133,6 +133,8 @@ struct grub_disk
>    /* The id used by the disk cache manager.  */
>    unsigned long id;
>
> +  grub_uint32_t nt_disk_sig;
> +
>    /* The partition information. This is machine-specific.  */
>    struct grub_partition *partition;
>
> --
> 2.20.1

