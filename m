Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1np22Q-00060s-Ty
	for mharc-grub-devel@gnu.org; Thu, 12 May 2022 02:11:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59298)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1np22P-0005zc-Hr
 for grub-devel@gnu.org; Thu, 12 May 2022 02:11:01 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:35829 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1np22N-00026I-9i
 for grub-devel@gnu.org; Thu, 12 May 2022 02:11:01 -0400
Received: from [192.168.0.2] (ip5f5aeace.dynamic.kabel-deutschland.de
 [95.90.234.206])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 58CD761EA1928;
 Thu, 12 May 2022 08:10:57 +0200 (CEST)
Message-ID: <8c89240a-29d5-10f4-6b9c-0707c17dc0d4@molgen.mpg.de>
Date: Thu, 12 May 2022 08:10:56 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.1
Subject: Re: [PATCH 1/2] efi: Add efitextmode command for getting/setting the
 text mode resolution
Content-Language: en-US
To: Glenn Washburn <development@efficientek.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Daniel Kiper <dkiper@net-space.pl>
References: <cover.1652324591.git.development@efficientek.com>
 <5a8f63684863512d4604cf70fd8e846eae2b1e9b.1652324591.git.development@efficientek.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <5a8f63684863512d4604cf70fd8e846eae2b1e9b.1652324591.git.development@efficientek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 12 May 2022 06:11:02 -0000

Dear Glenn,


Thank you for the patch.

Am 12.05.22 um 05:07 schrieb Glenn Washburn:
> This command is meant to behave similarly to the 'mode' command of the EFI
> Shell application. One difference is that to set the mode the mode number
> is given, not the rows and columns of the desired mode. Also supported are
> the arguments "min" and "max", which set the mode to the minimum and
> maximum mode respectively as calculated by the columns * rows of that mode.

Did you test this also with QEMU and OVMF?


Kind regards,

Paul


> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>   grub-core/Makefile.core.def          |   6 ++
>   grub-core/commands/efi/efitextmode.c | 118 +++++++++++++++++++++++++++
>   2 files changed, 124 insertions(+)
>   create mode 100644 grub-core/commands/efi/efitextmode.c
> 
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 726f51be7..b22e48f0f 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -813,6 +813,12 @@ module = {
>     enable = efi;
>   };
>   
> +module = {
> +  name = efitextmode;
> +  efi = commands/efi/efitextmode.c;
> +  enable = efi;
> +};
> +
>   module = {
>     name = blocklist;
>     common = commands/blocklist.c;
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
> +
> +  if (argc == 1)
> +    {
> +      if (grub_strcmp (args[0], "min") == 0)
> +	mode = 0;
> +      else if (grub_strcmp (args[0], "max") == 0)
> +	mode = o->mode->max_mode - 1;
> +      else
> +	{
> +	  mode = grub_strtoul (args[0], &p, 0);
> +
> +	  if (grub_errno != GRUB_ERR_NONE)
> +	    return grub_errno;
> +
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
> +			   mode, (unsigned long) o->mode->max_mode);
> +    }
> +
> +  if (argc == 0)
> +    {
> +      grub_printf_ (N_("Available modes for console output device.\n"));
> +
> +      for (i=0; i < o->mode->max_mode; i++)
> +	if (GRUB_EFI_SUCCESS == efi_call_4 (o->query_mode, o, i,
> +					    &columns, &rows))
> +	  grub_printf_ (N_(" [%lu]  Col %5u Row %5u %c\n"),
> +			(unsigned long) i, (unsigned) columns, (unsigned) rows,
> +			(i == o->mode->mode) ? '*' : ' ');
> +    }
> +
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_command_t cmd;
> +
> +GRUB_MOD_INIT(cmp)
> +{
> +  cmd = grub_register_command ("efitextmode", grub_cmd_efitextmode,
> +			       N_("[min|max|mode_num]"), N_("Get or set EFI text mode."));
> +}
> +
> +GRUB_MOD_FINI(cmp)
> +{
> +  grub_unregister_command (cmd);
> +}

