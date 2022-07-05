Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o8ixI-0005Q7-MT
	for mharc-grub-devel@gnu.org; Tue, 05 Jul 2022 09:51:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50358)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o8ixG-0005Kt-0C
 for grub-devel@gnu.org; Tue, 05 Jul 2022 09:51:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:60472)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o8ixB-0006d1-3u
 for grub-devel@gnu.org; Tue, 05 Jul 2022 09:51:05 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37118 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1964064AbiGENuz (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 5 Jul 2022 15:50:55 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 5 Jul 2022 15:50:51 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Paul Menzel <pmenzel@molgen.mpg.de>,
 Gerd Hoffmann <kraxel@redhat.com>
Subject: Re: [PATCH v2 1/2] efi: Add efitextmode command for getting/setting
 the text mode resolution
Message-ID: <20220705135051.6nwxbxmohsyn4vjj@tomti.i.net-space.pl>
References: <cover.1652464320.git.development@efficientek.com>
 <a89e364681ea85f112c37ac479189cfabf1dfe36.1652464320.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a89e364681ea85f112c37ac479189cfabf1dfe36.1652464320.git.development@efficientek.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 05 Jul 2022 13:51:06 -0000

On Fri, May 13, 2022 at 12:54:11PM -0500, Glenn Washburn wrote:
> This command is meant to behave similarly to the 'mode' command of the EFI
> Shell application. One difference is that to set the mode the mode number
> is given, not the rows and columns of the desired mode. Also supported are
> the arguments "min" and "max", which set the mode to the minimum and
> maximum mode respectively as calculated by the columns * rows of that mode.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> Reviewed-by: Gerd Hoffmann <kraxel@redhat.com>
> Tested-by: Gerd Hoffmann <kraxel@redhat.com>
> ---
>  grub-core/Makefile.core.def          |   6 ++
>  grub-core/commands/efi/efitextmode.c | 118 +++++++++++++++++++++++++++
>  2 files changed, 124 insertions(+)
>  create mode 100644 grub-core/commands/efi/efitextmode.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 726f51be7..b22e48f0f 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -813,6 +813,12 @@ module = {
>    enable = efi;
>  };
>
> +module = {
> +  name = efitextmode;
> +  efi = commands/efi/efitextmode.c;
> +  enable = efi;
> +};
> +
>  module = {
>    name = blocklist;
>    common = commands/blocklist.c;
> diff --git a/grub-core/commands/efi/efitextmode.c b/grub-core/commands/efi/efitextmode.c
> new file mode 100644
> index 000000000..fb72aa6f3
> --- /dev/null
> +++ b/grub-core/commands/efi/efitextmode.c
> @@ -0,0 +1,118 @@
> +/* efitextmode.c - command to get/set text mode resolution */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2003,2005,2006,2007,2009  Free Software Foundation, Inc.

s/2003,2005,2006,2007,2009/2022/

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

Please add one line here describing what this module does. Good example
is in grub-core/kern/efi/sb.c.

> + */
> +
> +#include <grub/dl.h>
> +#include <grub/misc.h>
> +#include <grub/mm.h>
> +#include <grub/command.h>
> +#include <grub/i18n.h>
> +#include <grub/efi/efi.h>
> +#include <grub/efi/api.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +static grub_err_t
> +grub_cmd_efitextmode (grub_command_t cmd __attribute__ ((unused)),
> +		      int argc, char **args)
> +{
> +  grub_efi_simple_text_output_interface_t *o;
> +  unsigned long mode;
> +  const char *p = NULL;
> +  grub_efi_status_t status;
> +  grub_efi_uintn_t columns, rows;
> +  grub_efi_int32_t i;
> +
> +  if (argc > 1)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("at most one argument expected"));
> +
> +  o = grub_efi_system_table->con_out;

I think you can do it in definition above.

> +
> +  if (argc == 1)
> +    {
> +      if (grub_strcmp (args[0], "min") == 0)
> +	mode = 0;
> +      else if (grub_strcmp (args[0], "max") == 0)
> +	mode = o->mode->max_mode - 1;

Are your sure "o" and "o->mode" are always not NULL?

> +      else
> +	{
> +	  mode = grub_strtoul (args[0], &p, 0);
> +
> +	  if (grub_errno != GRUB_ERR_NONE)
> +	    return grub_errno;

Please drop this check. It is redundant as we chatted earlier.

> +	  if (*args[0] == '\0' || *p != '\0')
> +	    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +			       N_("non-numeric or invalid mode `%s'"),
> +			       args[0]);
> +	}
> +
> +      if (mode < (unsigned long) o->mode->max_mode)
> +	{
> +	  if (mode != (unsigned long) o->mode->mode)
> +	    {
> +	      status = efi_call_2 (o->set_mode, o, (grub_efi_int32_t) mode);
> +	      if (status == GRUB_EFI_SUCCESS)
> +		;
> +	      else if (status == GRUB_EFI_DEVICE_ERROR)
> +		return grub_error (GRUB_ERR_BAD_DEVICE,
> +				   N_("device error: could not set requested"
> +				      " mode"));

Please do not wrap error msg here. I am OK with lines a bit longer than
80 chars. And I think you can put args[0] in one line with error msg
above too.

> +	      else if (status == GRUB_EFI_UNSUPPORTED)
> +		return grub_error (GRUB_ERR_OUT_OF_RANGE,
> +				   N_("invalid mode: number not valid"));
> +	      else
> +		return grub_error (GRUB_ERR_BAD_OS,
> +				   N_("unexpected EFI error number: `%u'"),
> +				   (unsigned) status);
> +	    }
> +	}
> +      else
> +	return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +			   N_("invalid mode: `%lu' is greater than maximum"
> +			      " mode `%lu'"),

Ditto.

> +			   mode, (unsigned long) o->mode->max_mode);
> +    }
> +
> +  if (argc == 0)
> +    {
> +      grub_printf_ (N_("Available modes for console output device.\n"));
> +
> +      for (i=0; i < o->mode->max_mode; i++)

i = 0; Missing spaces...

> +	if (GRUB_EFI_SUCCESS == efi_call_4 (o->query_mode, o, i,
> +					    &columns, &rows))
> +	  grub_printf_ (N_(" [%lu]  Col %5u Row %5u %c\n"),
> +			(unsigned long) i, (unsigned) columns, (unsigned) rows,

Could we avoid this casts? Same above. I think we can introduce
PRIxGRUB_EFI_UINT32_T, etc. They should land in include/grub/efi/api.h
somewhere around grub_efi_uint*_t typedefs.

> +			(i == o->mode->mode) ? '*' : ' ');
> +    }
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_command_t cmd;
> +

Please drop this ^L.

> +GRUB_MOD_INIT(cmp)

GRUB_MOD_INIT (cmp)
> +{
> +  cmd = grub_register_command ("efitextmode", grub_cmd_efitextmode,
> +			       N_("[min|max|mode_num]"), N_("Get or set EFI text mode."));
> +}
> +
> +GRUB_MOD_FINI(cmp)

GRUB_MOD_FINI (cmp)

> +{
> +  grub_unregister_command (cmd);
> +}

Daniel

