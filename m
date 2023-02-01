Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pNMZU-0001JS-6g
	for mharc-grub-devel@gnu.org; Wed, 01 Feb 2023 18:31:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pNMZS-0001IT-Ae
 for grub-devel@gnu.org; Wed, 01 Feb 2023 18:31:19 -0500
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pNMZP-0006gz-27
 for grub-devel@gnu.org; Wed, 01 Feb 2023 18:31:17 -0500
Received: by mail-qt1-x82d.google.com with SMTP id v17so224910qto.3
 for <grub-devel@gnu.org>; Wed, 01 Feb 2023 15:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=4mrpFvT4IJ3cLFqm7lPjjnOJIb8SarHVQYA5h1NSsn8=;
 b=FUtr5m5RIVJWlDi+/MDN+/uOUemsuJENg6lr3jun1pMztyvhR0It8IQ3ewaupNZSK/
 wywD0nsz7PonnSTCkW9gRNp1CkyKucvbfcBJRlfHs4h20uGOcPo5CZOKRrSK1E7umgKY
 P7momJW6t7l0CDr/Dyb6JETasuRSTypSoL3h2Gmj98fG5B/8OK+l2PiD5G9+zkESwIlL
 54bC6SjnFLHSN8zerwuCXk3TKSUuuazrcyJfVh+IGi0Dduk7/JetCsqM77WGr51L+Lve
 mkvVY+UHed6w5B1LiyfrmESsaM7LO7fK7ntPAnmqjc50vEFG6AUM+4GKud2cPRqrTaVf
 SXHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=4mrpFvT4IJ3cLFqm7lPjjnOJIb8SarHVQYA5h1NSsn8=;
 b=bsSsg9LEupxrq15nPito/3GeZF14+gV/9JK7WNXQhH1xuEp+VLABpIWbrMXQeKwUpm
 es9V4VvsuAioUr+MBuk8CxwH+eJ4JZ2F0sXqWRayQKAV+bgqyjlxeavsnFD/fXnfPsyh
 NZu0FF8S8/y6Okef3sc3EzUXvJnPMPOB4uLbgrMLVNbmJbvKo4+oTL/tWnuI8KXfcm02
 hFVOf36JHvc9VcsPn0arL/emCJ6OFVkxn99WfkB89mQu/thqbHyJ7+k1/+ALqOruL1NP
 QGj0mMBrsFpScEvrR6Xvbc0wYNqNyRjKBRgFOMVCpsikzA4HOzqP13hv/wkCEskPHXfO
 9hwg==
X-Gm-Message-State: AO0yUKV9T32tohqJp83gyokNu92EP3ADqOmpCBJIGLPLJ+/RhbfzVjFS
 Ets17NJBURfzXhmv+6ueFjGToQ==
X-Google-Smtp-Source: AK7set97OmvHGubgLfmdLa2QQAhc5qyJQu5Q6pyWBX1QV+faR6ZFgrq679uY+oU6zBn1YX73UTlBuQ==
X-Received: by 2002:ac8:4e47:0:b0:3b9:b817:e9a8 with SMTP id
 e7-20020ac84e47000000b003b9b817e9a8mr7915685qtw.27.1675294273447; 
 Wed, 01 Feb 2023 15:31:13 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 c131-20020ae9ed89000000b0071f97a571e7sm6931419qkg.65.2023.02.01.15.31.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Feb 2023 15:31:13 -0800 (PST)
Date: Wed, 1 Feb 2023 17:31:04 -0600
From: Glenn Washburn <development@efficientek.com>
To: Stefan Berger <stefanb@linux.ibm.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl, diegodo@linux.vnet.ibm.com,
 dja@axtens.net, sudhakar@linux.ibm.com, nasastry@in.ibm.com, Daniel Kiper
 <daniel.kiper@oracle.com>
Subject: Re: [PATCH v3 5/6] Add memtool module with memory allocation
 stress-test
Message-ID: <20230201161125.755e7b78@crass-HP-ZBook-15-G2>
In-Reply-To: <20230130191621.3518274-6-stefanb@linux.ibm.com>
References: <20230130191621.3518274-1-stefanb@linux.ibm.com>
 <20230130191621.3518274-6-stefanb@linux.ibm.com>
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
X-List-Received-Date: Wed, 01 Feb 2023 23:31:19 -0000
Message-ID: <20230201233104.xZxiRM4Acw0VE8j8slexLGc_zk2aK2rfFG3g1DA1Lrg@z>

On Mon, 30 Jan 2023 14:16:20 -0500
Stefan Berger <stefanb@linux.ibm.com> wrote:

> From: Daniel Axtens <dja@axtens.net>
> 
> When working on memory, it's nice to be able to test your work.
> 
> Add a memtest module. When compiled with --enable-mm-debug, it exposes
> 3 commands:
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
> Signed-off-by: Stefan Berger <stefanb@linux.ibm.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  configure.ac                  |   1 +
>  grub-core/Makefile.core.def   |   6 ++
>  grub-core/commands/memtools.c | 160
> ++++++++++++++++++++++++++++++++++ grub-core/kern/mm.c           |
> 4 + 4 files changed, 171 insertions(+)
>  create mode 100644 grub-core/commands/memtools.c
> 
> diff --git a/configure.ac b/configure.ac
> index 93626b798..ca42ff8f7 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1520,6 +1520,7 @@ else
>    MM_DEBUG=0
>  fi
>  AC_SUBST([MM_DEBUG])
> +AM_CONDITIONAL([COND_MM_DEBUG], [test x$MM_DEBUG = x1])
>  
>  AC_ARG_ENABLE([cache-stats],
>  	      AS_HELP_STRING([--enable-cache-stats],
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 71093a100..6d30fd11f 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2548,3 +2548,9 @@ module = {
>    common = commands/i386/wrmsr.c;
>    enable = x86;
>  };
> +
> +module = {
> +  name = memtools;
> +  common = commands/memtools.c;
> +  condition = COND_MM_DEBUG;
> +};
> diff --git a/grub-core/commands/memtools.c
> b/grub-core/commands/memtools.c new file mode 100644
> index 000000000..3471e5941
> --- /dev/null
> +++ b/grub-core/commands/memtools.c
> @@ -0,0 +1,160 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2022 Free Software Foundation, Inc.
> + *  Copyright (C) 2022 IBM Corporation
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as
> published by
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

Since you added the line "condition = COND_MM_DEBUG;" to
grub-core/Makefile.core.def above. Are these "#ifdef MM_DEBUG" lines in
this file needed? And if they still are needed, why? I think we should
try to get rid of them.

Glenn

> +
> +static grub_err_t
> +grub_cmd_lsmem (grub_command_t cmd __attribute__ ((unused)),
> +		 int argc __attribute__ ((unused)),
> +		 char **args __attribute__ ((unused)))
> +
> +{
> +#ifndef GRUB_MACHINE_EMU
> +  grub_mm_dump (0);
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
> +  grub_mm_dump_free ();
> +#endif
> +
> +  return 0;
> +}
> +
> +
> +static grub_err_t
> +grub_cmd_stress_big_allocs (grub_command_t cmd __attribute__
> ((unused)),
> +			    int argc __attribute__ ((unused)),
> +			    char **args __attribute__ ((unused)))
> +{
> +  int i, max_mb, blocks_alloced;
> +  void *mem;
> +  void **blocklist;
> +
> +  grub_printf ("Test 1: increasingly sized allocs to 1GB block\n");
> +  for (i = 1; i < 1024; i++)
> +    {
> +      grub_printf ("%4d MB . ", i);
> +      mem = grub_malloc (i * 1024 * 1024);
> +      if (mem == NULL)
> +	{
> +	  grub_printf ("failed\n");
> +	  break;
> +	}
> +      else
> +	grub_free (mem);
> +
> +      if (i % 7 == 0)
> +	grub_printf ("\n");
> +    }
> +
> +  max_mb = i - 1;
> +  grub_printf ("\nMax sized allocation we did was %d MB\n", max_mb);
> +
> +  grub_printf ("\nTest 2: 1MB at a time, max 4GB\n");
> +  blocklist = grub_calloc (4096, sizeof (void *));
> +  for (i = 0; i < 4096; i++)
> +    {
> +      blocklist[i] = grub_malloc (1024 * 1024);
> +      if (blocklist[i] == NULL)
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
> +  /* grub_mm_debug=1;*/
> +  for (i = 0; i < 4096; i += 2)
> +    {
> +      blocklist[i] = grub_memalign (1024 * 1024, 900 * 1024);
> +      if (blocklist[i] == NULL)
> +	{
> +	  grub_printf ("Failed big allocation, iteration %d\n", i);
> +	  blocks_alloced = i;
> +	  break;
> +	}
> +
> +      blocklist[i + 1] = grub_malloc (100 * 1024);
> +      if (blocklist[i + 1] == NULL)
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
> +#if defined(__powerpc__)
> +  grub_printf ("\nA reboot may now be required.\n");
> +#endif
> +
> +  grub_errno = GRUB_ERR_NONE;
> +  return GRUB_ERR_NONE;
> +}
> +
> +static grub_command_t cmd_lsmem, cmd_lsfreemem, cmd_sba;
> +
> +#endif /* MM_DEBUG */
> +
> +GRUB_MOD_INIT (memtools)
> +{
> +#ifdef MM_DEBUG
> +  cmd_lsmem = grub_register_command ("lsmem", grub_cmd_lsmem,
> +				     0, N_("List free and allocated
> memory blocks."));
> +  cmd_lsfreemem = grub_register_command ("lsfreemem",
> grub_cmd_lsfreemem,
> +					 0, N_("List free memory
> blocks."));
> +  cmd_sba = grub_register_command ("stress_big_allocs",
> grub_cmd_stress_big_allocs,
> +				   0, N_("Stress test large
> allocations.")); +#endif
> +}
> +
> +GRUB_MOD_FINI (memtools)
> +{
> +#ifdef MM_DEBUG
> +  grub_unregister_command (cmd_lsmem);
> +  grub_unregister_command (cmd_lsfreemem);
> +  grub_unregister_command (cmd_sba);
> +#endif
> +}
> diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> index 94eb29108..792ab0a83 100644
> --- a/grub-core/kern/mm.c
> +++ b/grub-core/kern/mm.c
> @@ -734,6 +734,8 @@ grub_mm_dump_free (void)
>      {
>        grub_mm_header_t p;
>  
> +      grub_printf ("Region %p (size %" PRIuGRUB_SIZE ")\n\n", r,
> r->size); +
>        /* Follow the free list.  */
>        p = r->first;
>        do
> @@ -761,6 +763,8 @@ grub_mm_dump (unsigned lineno)
>      {
>        grub_mm_header_t p;
>  
> +      grub_printf ("Region %p (size %" PRIuGRUB_SIZE ")\n\n", r,
> r->size); +
>        for (p = (grub_mm_header_t) ALIGN_UP ((grub_addr_t) (r + 1),
>  					    GRUB_MM_ALIGN);
>  	   (grub_addr_t) p < (grub_addr_t) (r+1) + r->size;

