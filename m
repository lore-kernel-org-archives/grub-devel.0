Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMCRA-0002kf-Id
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 13:57:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50684)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMCR9-0002j1-I3
 for grub-devel@gnu.org; Thu, 11 Aug 2022 13:57:39 -0400
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d]:35671)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMCR6-0007KC-Sk
 for grub-devel@gnu.org; Thu, 11 Aug 2022 13:57:39 -0400
Received: by mail-qt1-x82d.google.com with SMTP id h22so8607689qtu.2
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 10:57:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=Ha6/C0CSQ0Vn/OK4LoOYQ3heBaJkGjOBuG4LagRMWUU=;
 b=7TFOdBiiEP/cSwY7KqNZWvyfl0Bo6esIzcGwSbz2WVt6XZYWozENfWZ9Q1sWPxNUu9
 z5UKSXam5yhJHFVXz08v0ILpmv846DSvKAi3za+vJ3I3domdJ2KyRX6IQuL39jhLxbwF
 vv3qETUjGgt0nhBrr+3jvvfS6y7i3pN5oFydQ8LsTD3USkIqvxm7L1H8yIu50XkEVWkw
 Mft22rpcZdBDKbu2JgrUk0zSOx4v7rV+d9zC91PacAyTUbaohCLTm9SZySURDDmeDEBb
 lU7xnihrkjIYO31ttS75ftF8EzjRIfNHN3jL2lJQqEsMRFgLZtu8xUtyTYTi727gd5g8
 aMcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=Ha6/C0CSQ0Vn/OK4LoOYQ3heBaJkGjOBuG4LagRMWUU=;
 b=eUGtYzi/PF2dG3MnAIM9JHsuc/BaAeWy6d66MW0W1BCUtEzcDqceTqEYia/KIkZ4DB
 lWbtukmMTOSskrvROb3LCyJKZEtsartjALpxH6Kl06dDBqZCjowRtIsyGw2SD67U2u1x
 UbTZgDT2vPBwCHDNlJpcotZ31ePvcn34evoH4kPJJu/b5uVeVz6n49HrGxi5kCyoSff3
 NC1RzGA/8d3TDWNHZOTcU8ZM3PjwynX2N7r/NTQb35KKx9VpbfkOWluGEXjkNI27m8YI
 cU43/VLJr1DlsIcVtDYfw/3uiMoPlv2ipmO15fAHJbP2yrLHnZEfy69YKIdkUGuO7UHy
 M3jg==
X-Gm-Message-State: ACgBeo06YvdFT7ho83NTNZTetuGQUm7iKrTp+AZjo49s4XgRaY5yOK2E
 cnW6svaRceq8zkVQvseMU4JKK/WnJyn/vwe7
X-Google-Smtp-Source: AA6agR6L3+8COJyd+L4xCF7kTKJdDlXhxuZwqDI4fQ58uy5lFi9G8OmFl15J6M1QcA4x9WBxmZdXVw==
X-Received: by 2002:ac8:5942:0:b0:343:6663:8b33 with SMTP id
 2-20020ac85942000000b0034366638b33mr225697qtz.519.1660240655021; 
 Thu, 11 Aug 2022 10:57:35 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 h13-20020a05620a284d00b006b872b606b1sm2208523qkp.128.2022.08.11.10.57.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Aug 2022 10:57:34 -0700 (PDT)
Date: Thu, 11 Aug 2022 12:57:29 -0500
From: Glenn Washburn <development@efficientek.com>
To: Diego Domingos <diegodo@linux.vnet.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, stefanb@linux.ibm.com,
 dja@axtens.net
Subject: Re: [PATCH 4/6] Add memtool module with memory allocation stress-test
Message-ID: <20220811125729.6289c29b@crass-HP-ZBook-15-G2>
In-Reply-To: <20220811174104.1148447-5-diegodo@linux.vnet.ibm.com>
References: <20220811174104.1148447-1-diegodo@linux.vnet.ibm.com>
 <20220811174104.1148447-5-diegodo@linux.vnet.ibm.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 11 Aug 2022 17:57:39 -0000

On Thu, 11 Aug 2022 14:41:02 -0300
Diego Domingos <diegodo@linux.vnet.ibm.com> wrote:

> From: Daniel Axtens <dja@axtens.net>
> 
> When working on memory, it's nice to be able to test your work.
> 
> Add a memtest module. When compiled with --enable-mm-debug, it exposes
> 3 commands:

Does this build without giving --enable-mm-debug to configure? Last
time I checked it did not. It would be nice to include this patch if it
allows building without --enable-mm-debug.

Glenn

> 
>  * lsmem - print all allocations and free space in all regions
>  * lsfreemem - print free space in all regions
> 
>  * stress_big_allocs - stress test large allocations:
>   - how much memory can we allocate in one chunk?
>   - how many 1MB chunks can we allocate?
>   - check that gap-filling works with a 1MB aligned 900kB alloc + a
>      100kB alloc.
> 
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> ---
>  grub-core/Makefile.core.def   |   5 ++
>  grub-core/commands/memtools.c | 155 ++++++++++++++++++++++++++++++++++
>  grub-core/kern/mm.c           |   4 +
>  3 files changed, 164 insertions(+)
>  create mode 100644 grub-core/commands/memtools.c
> 
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 5212dfab1..485169d53 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2538,3 +2538,8 @@ module = {
>    common = commands/i386/wrmsr.c;
>    enable = x86;
>  };
> +
> +module = {
> +  name = memtools;
> +  common = commands/memtools.c;
> +};
> diff --git a/grub-core/commands/memtools.c b/grub-core/commands/memtools.c
> new file mode 100644
> index 000000000..bb4ad359e
> --- /dev/null
> +++ b/grub-core/commands/memtools.c
> @@ -0,0 +1,155 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2021 Free Software Foundation, Inc.
> + *  Copyright (C) 2021 IBM Corporation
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
> +#include <config.h>
> +#include <grub/dl.h>
> +#include <grub/misc.h>
> +#include <grub/command.h>
> +#include <grub/i18n.h>
> +#include <grub/memory.h>
> +#include <grub/mm.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +#ifdef MM_DEBUG
> +
> +static grub_err_t
> +grub_cmd_lsmem (grub_command_t cmd __attribute__ ((unused)),
> +		 int argc __attribute__ ((unused)),
> +		 char **args __attribute__ ((unused)))
> +
> +{
> +#ifndef GRUB_MACHINE_EMU
> +  grub_mm_dump(0);
> +#endif
> +
> +  return 0;
> +}
> +
> +static grub_err_t
> +grub_cmd_lsfreemem (grub_command_t cmd __attribute__ ((unused)),
> +		    int argc __attribute__ ((unused)),
> +		    char **args __attribute__ ((unused)))
> +
> +{
> +#ifndef GRUB_MACHINE_EMU
> +  grub_mm_dump_free();
> +#endif
> +
> +  return 0;
> +}
> +
> +
> +static grub_err_t
> +grub_cmd_stress_big_allocs (grub_command_t cmd __attribute__ ((unused)),
> +			    int argc __attribute__ ((unused)),
> +			    char **args __attribute__ ((unused)))
> +{
> +  int i, max_mb, blocks_alloced;
> +  void *mem;
> +  void **blocklist;
> +
> +  grub_printf ("Test 1: increasingly sized allocs to 1GB block\n");
> +  for (i = 1; i < 1024; i++) {
> +    grub_printf ("%d MB . ", i);
> +    mem = grub_malloc (i * 1024 * 1024);
> +    if (mem == NULL)
> +      {
> +	grub_printf ("failed\n");
> +	break;
> +      }
> +    else
> +      grub_free (mem);
> +
> +    if (i % 10 == 0)
> +      grub_printf ("\n");
> +  }
> +
> +  max_mb = i - 1;
> +  grub_printf ("Max sized allocation we did was %d MB\n", max_mb);
> +  
> +  grub_printf ("Test 2: 1MB at a time, max 4GB\n");
> +  blocklist = grub_calloc (4096, sizeof (void *));
> +  for (i = 0; i < 4096; i++)
> +    {
> +      blocklist[i] = grub_malloc (1024 * 1024);
> +      if (!blocklist[i])
> +	{
> +	  grub_printf ("Ran out of memory at iteration %d\n", i);
> +	  break;
> +	}
> +    }
> +  blocks_alloced = i;
> +  for (i = 0; i < blocks_alloced; i++)
> +    grub_free (blocklist[i]);
> +
> +  grub_printf ("\nTest 3: 1MB aligned 900kB + 100kB\n");
> +  //grub_mm_debug=1;
> +  for (i = 0; i < 4096; i += 2)
> +    {
> +      blocklist[i] = grub_memalign (1024 * 1024, 900 * 1024);
> +      if (!blocklist[i])
> +	{
> +	  grub_printf ("Failed big allocation, iteration %d\n", i);
> +	  blocks_alloced = i;
> +	  break;
> +	}
> +
> +      blocklist[i + 1] = grub_malloc (100 * 1024);
> +      if (!blocklist[i + 1])
> +	{
> +	  grub_printf ("Failed small allocation, iteration %d\n", i);
> +	  blocks_alloced = i + 1;
> +	  break;
> +	}
> +      grub_printf (".");
> +    }
> +  for (i = 0; i < blocks_alloced; i++)
> +    grub_free (blocklist[i]);
> +
> +  grub_free (blocklist);
> +
> +  grub_errno = GRUB_ERR_NONE;
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_command_t cmd_lsmem, cmd_lsfreemem, cmd_sba;
> +
> +#endif /* MM_DEBUG */
> +
> +GRUB_MOD_INIT(memtools)
> +{
> +#ifdef MM_DEBUG
> +  cmd_lsmem = grub_register_command ("lsmem", grub_cmd_lsmem,
> +				     0, N_("List free and allocated memory blocks."));
> +  cmd_lsfreemem = grub_register_command ("lsfreemem", grub_cmd_lsfreemem,
> +					 0, N_("List free memory blocks."));
> +  cmd_sba = grub_register_command ("stress_big_allocs", grub_cmd_stress_big_allocs,
> +  				   0, N_("Stress test large allocations."));
> +#endif
> +}
> +
> +GRUB_MOD_FINI(memtools)
> +{
> +#ifdef MM_DEBUG
> +  grub_unregister_command (cmd_lsmem);
> +  grub_unregister_command (cmd_lsfreemem);
> +  grub_unregister_command (cmd_sba);
> +#endif
> +}
> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> index 75f6eacbe..c341d4f60 100644
> --- a/grub-core/kern/mm.c
> +++ b/grub-core/kern/mm.c
> @@ -664,6 +664,8 @@ grub_mm_dump_free (void)
>      {
>        grub_mm_header_t p;
>  
> +      grub_printf ("Region %p (size %" PRIuGRUB_SIZE ")\n\n", r, r->size);
> +
>        /* Follow the free list.  */
>        p = r->first;
>        do
> @@ -691,6 +693,8 @@ grub_mm_dump (unsigned lineno)
>      {
>        grub_mm_header_t p;
>  
> +      grub_printf ("Region %p (size %" PRIuGRUB_SIZE ")\n\n", r, r->size);
> +
>        for (p = (grub_mm_header_t) ALIGN_UP ((grub_addr_t) (r + 1),
>  					    GRUB_MM_ALIGN);
>  	   (grub_addr_t) p < (grub_addr_t) (r+1) + r->size;

