Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cWRwu-0000bR-1R
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2017 13:05:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51316)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cWRwq-0000Ya-NZ
	for grub-devel@gnu.org; Wed, 25 Jan 2017 13:05:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cWRwn-0005X6-GB
	for grub-devel@gnu.org; Wed, 25 Jan 2017 13:05:32 -0500
Received: from mail-lf0-x242.google.com ([2a00:1450:4010:c07::242]:33907)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cWRwn-0005Wk-4u
	for grub-devel@gnu.org; Wed, 25 Jan 2017 13:05:29 -0500
Received: by mail-lf0-x242.google.com with SMTP id q89so21841818lfi.1
	for <grub-devel@gnu.org>; Wed, 25 Jan 2017 10:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=/2G8Ug67Y6ciZMEmriOSB0TvFyWXmPrTjRez0hmYLic=;
	b=qqtzjLGYZT6X0rGV3Qx3m7/T240ViLxn7ZmgCWq/xjQ9Pf2Mfp5ORTcTC/5Y64Z0Mv
	xGCV2NN+MBB7nDyCDq5+wy5HoQpJSeqmnawqr8mewjG2YkklQTbEAel6Ki8nIGBWM8gy
	0soX8YztraFNEr6Og1kRuru0emO91oTLlPOus8XIh5vAJlnIdqAyZJs3OdjiGCvMq8io
	jkRLJlq8af5l/1rGizL9St5NtaDhLTWSk/xpC1LMpzffVoXPcfNuuT6M/vE9WKiPOYGh
	fsjgXuJxD0Xhy04PkPewndHgn30nZVSlM6x76eb5RVBF051Z5/QyZydYdMqH/CRN3Fku
	7Hfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=/2G8Ug67Y6ciZMEmriOSB0TvFyWXmPrTjRez0hmYLic=;
	b=Hf93Q4TRM9aO/ihU8i09kvIbt+OcWL0Y7sXsoqNv3uewxasqW7WeRFxq91FLR+4imC
	4aj7aR7NvN0zw9zdvA14mdZfZO3bSk+r54x83RIawlaHDrZL3HbJrTip6zAIFM7cGASN
	ST0PcHkYkHIIMG3WG1pCW8IC8DJQUmLhBPDoHQeq+ignGRxVcqQ4S8wifLyqHlhmAmlL
	UgztXqNWn9XaWt8MtXovEq/1iCNMRUmRVjcaqCpK/QA5kYngKb5OGGhd9YOxvv5utvKs
	56bkKv2C8UvGc7PvqwsQbJC8gO90UKAxkzzWoUcHlY7dpXYT7FLfO0aCK1yWWWUE59Y6
	UmbA==
X-Gm-Message-State: AIkVDXKorHg6TjHCG1kXftEX0/KtLs/kFPLDHR2ZcY014gobGJND6IOJ6/kxAij8TwooRA==
X-Received: by 10.25.159.144 with SMTP id i138mr12120123lfe.148.1485367527651; 
	Wed, 25 Jan 2017 10:05:27 -0800 (PST)
Received: from [192.168.1.3] (ppp109-252-90-129.pppoe.spdop.ru.
	[109.252.90.129])
	by smtp.gmail.com with ESMTPSA id s6sm7870885ljd.6.2017.01.25.10.05.26
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 25 Jan 2017 10:05:26 -0800 (PST)
Subject: Re: [PATCH] Add fwconfig command
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20170123234332.22379-1-mjg59@coreos.com>
Cc: Matthew Garrett <mjg59@coreos.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <b22ebfa9-875d-8d8f-3d19-708386fa09a1@gmail.com>
Date: Wed, 25 Jan 2017 21:05:25 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.5.1
MIME-Version: 1.0
In-Reply-To: <20170123234332.22379-1-mjg59@coreos.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::242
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
X-List-Received-Date: Wed, 25 Jan 2017 18:05:34 -0000

24.01.2017 02:43, Matthew Garrett пишет:
> Add a command to read values from the qemu fwcfg store. This allows data
> to be passed from the qemu command line to grub.
> 
> Example use:
> 
> echo '(hd0,1)' >rootdev
> qemu -fw_cfg opt/rootdev,file=rootdev
> 
> fwconfig opt/rootdev root

The name sounds way too generic. Unless we have plans to unify such
interface on multiple platforms, I would expect something like fw_cfg
(to match QEMU documentation) or even qemu_fw_cfg to make it pretty obvious.

> ---
>  docs/grub.texi                |   6 +++
>  grub-core/Makefile.core.def   |   6 +++
>  grub-core/commands/fwconfig.c | 121 ++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 133 insertions(+)
>  create mode 100644 grub-core/commands/fwconfig.c
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 4469638..4f8a378 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3818,6 +3818,7 @@ you forget a command, you can run the command @command{help}
>  * eval::                        Evaluate agruments as GRUB commands
>  * export::                      Export an environment variable
>  * false::                       Do nothing, unsuccessfully
> +* fwconfig::                    Retrieves a value from the qemu fwcfg store
>  * getenv::                      Retrieve an EFI firmware variable
>  * gettext::                     Translate a string
>  * gptsync::                     Fill an MBR based on GPT entries
> @@ -4259,6 +4260,11 @@ Do nothing, unsuccessfully.  This is mainly useful in control constructs
>  such as @code{if} and @code{while} (@pxref{Shell-like scripting}).
>  @end deffn
>  
> +@node fwconfig
> +@subsection fwconig
> +@deffn Command fwconfig fwpath envvar
> +Retrieves @var{fwpath} from the qemu fwcfg store and stores it in @var{envvar}
> +

Your patch adds "-v" option that is not documented here

>  @node getenv
>  @subsection getenv
>  
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index db77a7f..f6b6f38 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2362,3 +2362,9 @@ module = {
>    common = loader/i386/xen_file64.c;
>    extra_dist = loader/i386/xen_fileXX.c;
>  };
> +
> +module = {
> +  name = fwconfig;
> +  common = commands/fwconfig.c;
> +  enable = x86;

QEMU supports fw_cfg at least on ARM (according to documentation), but I
guess this can be done later if needed.

> +};
> diff --git a/grub-core/commands/fwconfig.c b/grub-core/commands/fwconfig.c
> new file mode 100644
> index 0000000..289d167
> --- /dev/null
> +++ b/grub-core/commands/fwconfig.c
> @@ -0,0 +1,121 @@
> +/* fwconfig.c - command to read config from qemu fwconfig  */
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2015  CoreOS, Inc.
> + *

I agree with other comments that at least does not align with copyrights
of other sources.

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
> +#include <grub/extcmd.h>
> +#include <grub/env.h>
> +#include <grub/cpu/io.h>
> +#include <grub/i18n.h>
> +#include <grub/mm.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +#define SELECTOR 0x510
> +#define DATA 0x511
> +
> +#define SIGNATURE_INDEX 0x00
> +#define DIRECTORY_INDEX 0x19
> +

QEMU also provdes MMIO interface, but again, can be added later. I
wonder if we could use ACPI interface to discover them here?

> +static grub_extcmd_t cmd_read_fwconfig;
> +
> +struct grub_qemu_fwcfgfile {
> +  grub_uint32_t size;
> +  grub_uint16_t select;
> +  grub_uint16_t reserved;
> +  char name[56];
> +};
> +
> +static const struct grub_arg_option options[] =
> +  {
> +    {0, 'v', 0, N_("Save read value into variable VARNAME."),
> +     N_("VARNAME"), ARG_TYPE_STRING},

This option is not used anywhere. Also long options, please!

> +    {0, 0, 0, 0, 0, 0}
> +  };
> +
> +static grub_err_t
> +grub_cmd_fwconfig (grub_extcmd_context_t ctxt, int argc, char **argv)
> +{
> +  grub_uint32_t i, j, value = 0;
> +  struct grub_qemu_fwcfgfile file;
> +  char fwsig[4], signature[4] = { 'Q', 'E', 'M', 'U' };
> +
> +  if (argc != 2)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("two arguments expected"));
> +

I would really prefer using options over positional parameters to make
it more extensible. One obvious extension would be --list to see
available files and --test to be able to verify in script whether file
exists.

> +  /* Verify that we have meaningful hardware here */
> +  grub_outw(SIGNATURE_INDEX, SELECTOR);
> +  for (i=0; i<sizeof(fwsig); i++)
> +      fwsig[i] = grub_inb(DATA);
> +
> +  if (grub_memcmp(fwsig, signature, sizeof(signature)) != 0)
> +    return grub_error (GRUB_ERR_BAD_DEVICE, N_("invalid fwconfig hardware signature: got 0x%x%x%x%x"), fwsig[0], fwsig[1], fwsig[2], fwsig[3]);
> +
> +  /* Find out how many file entries we have */
> +  grub_outw(DIRECTORY_INDEX, SELECTOR);

QEMU documentation says that IOport selector register is little endian,
so this probably needs to be grub_cpu_to_le16_compile_time
(DIRECTORY_INDEX).

> +  value = grub_inb(DATA) | grub_inb(DATA) << 8 | grub_inb(DATA) << 16 | grub_inb(DATA) << 24;
> +  value = grub_be_to_cpu32(value);
> +  /* Read the file description for each file */
> +  for (i=0; i<value; i++)
> +    {
> +      for (j=0; j<sizeof(file); j++)
> +	{
> +	  ((char *)&file)[j] = grub_inb(DATA);
> +	}
> +      /* Check whether it matches what we're looking for, and if so read the file */
> +      if (grub_strncmp(file.name, argv[0], sizeof(file.name)) == 0)
> +	{
> +	  grub_uint32_t filesize = grub_be_to_cpu32(file.size);
> +	  grub_uint16_t location = grub_be_to_cpu16(file.select);
> +	  char *data = grub_malloc(filesize+1);
> +
> +	  if (!data)
> +	      return grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("can't allocate buffer for data"));
> +
> +	  grub_outw(location, SELECTOR);

grub_cpu_to_le16 again.

> +	  for (j=0; j<filesize; j++)
> +	    {
> +	      data[j] = grub_inb(DATA);
> +	    }
> +
> +	  data[filesize] = '\0';
> +
> +	  grub_env_set (argv[1], data);
> +
> +	  grub_free(data);
> +	  return 0;
> +	}
> +    }
> +
> +  return grub_error (GRUB_ERR_FILE_NOT_FOUND, N_("couldn't find entry %s"), argv[0]);
> +}
> +
> +GRUB_MOD_INIT(fwconfig)
> +{
> +  cmd_read_fwconfig =
> +    grub_register_extcmd ("fwconfig", grub_cmd_fwconfig, 0,
> +			  N_("PATH VAR"),
> +			  N_("Set VAR to the contents of fwconfig PATH"),
> +			  options);
> +}
> +
> +GRUB_MOD_FINI(fwconfig)
> +{
> +  grub_unregister_extcmd (cmd_read_fwconfig);
> +}
> 



