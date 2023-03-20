Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1peMP3-0006UW-32
	for mharc-grub-devel@gnu.org; Mon, 20 Mar 2023 16:46:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1peMP1-0006Tz-K5
 for grub-devel@gnu.org; Mon, 20 Mar 2023 16:46:47 -0400
Received: from smtp-out1.suse.de ([195.135.220.28])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <msuchanek@suse.de>) id 1peMP0-0002gN-3N
 for grub-devel@gnu.org; Mon, 20 Mar 2023 16:46:47 -0400
Received: from relay2.suse.de (relay2.suse.de [149.44.160.134])
 by smtp-out1.suse.de (Postfix) with ESMTP id 68FA3219C0;
 Mon, 20 Mar 2023 20:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1679345202; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Poy4l+jycdBAF+MhA6TVnMuAEKHDIuPCqVOD543IsfY=;
 b=VhJKycnEqHTuSpib6gtXgEt0qI6ziocTxrWyr0AAfJbtxLJ2yJjtx1gqFgdMOeKfN8R0Ns
 QnWMKAPxXCXdOLuQrQ6fWIjTGUsGEnnfJT4pjqRJgZDWv31iyYJhTrfhAe2NaDxr3bda6F
 MgR+p2d1Fluj9Uxca3hS+L5geymUTYo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1679345202;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Poy4l+jycdBAF+MhA6TVnMuAEKHDIuPCqVOD543IsfY=;
 b=h4S8p/50tjS6C5RbqRlnSnBKNsdF0SIqmGH5u6d5K4dgWexBus/l+4eSCH8SKpRVybdSpv
 +oKd4cZRSUBUPYBQ==
Received: from kitsune.suse.cz (kitsune.suse.cz [10.100.12.127])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by relay2.suse.de (Postfix) with ESMTPS id C91262C141;
 Mon, 20 Mar 2023 20:46:41 +0000 (UTC)
Date: Mon, 20 Mar 2023 21:46:40 +0100
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: Avnish Chouhan <avnish@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, brking@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 meghanaprakash@in.ibm.com, rharwood@redhat.com, mlewando@redhat.com,
 mchang@suse.com
Subject: Re: [PATCH] ieee1275 : extended support in options vector5
Message-ID: <20230320204640.GE3132@kitsune.suse.cz>
References: <20230317093811.23906-1-avnish@linux.vnet.ibm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230317093811.23906-1-avnish@linux.vnet.ibm.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: pass client-ip=195.135.220.28; envelope-from=msuchanek@suse.de;
 helo=smtp-out1.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 20 Mar 2023 20:46:47 -0000

Hello,

On Fri, Mar 17, 2023 at 03:08:11PM +0530, Avnish Chouhan wrote:
> This patch enables the multiple options in Options Vector5.
> 
> Signed-off-by: Avnish Chouhan <avnish@linux.vnet.ibm.com>
> Reviewed-by: Brian King <brking@linux.vnet.ibm.com>
> ---
>  grub-core/kern/ieee1275/init.c | 43 ++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 42 insertions(+), 1 deletion(-)
> 
> diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/init.c
> index 7337e28..6f0eeee 100644
> --- a/grub-core/kern/ieee1275/init.c
> +++ b/grub-core/kern/ieee1275/init.c
> @@ -72,6 +72,42 @@ extern char _end[];
>  grub_addr_t grub_ieee1275_original_stack;
>  #endif
>  
> +/* Options vector5 properties */
> +
> +#define LPAR                0x80
> +#define SPLPAR              0x40
> +#define DYN_RCON_MEM        0x20
> +#define LARGE_PAGES         0x10
> +#define DONATE_DCPU_CLS     0x2
> +#define PCI_EXP             0x1
> +#define BYTE2               (LPAR | SPLPAR | DYN_RCON_MEM | LARGE_PAGES | DONATE_DCPU_CLS | PCI_EXP)
> +
> +#define CMOC                0x80
> +#define EXT_CMO             0x40
> +#define CMO                 (CMOC | EXT_CMO)
> +
> +#define ASSOC_REF           0x80
> +#define AFFINITY            0x40
> +#define NUMA                0x20
> +#define ASSOCIATIVITY       (ASSOC_REF | AFFINITY | NUMA)
> +
> +#define HOTPLUG_INTRPT      0x4
> +#define HPT_RESIZE          0x1
> +#define BIN_OPTS            (HOTPLUG_INTRPT | HPT_RESIZE)
> +
> +#define MAX_CPU             256
> +
> +#define PFO_HWRNG           0x80000000
> +#define PFO_HW_COMP         0x40000000
> +#define PFO_ENCRYPT         0x20000000
> +#define PLATFORM_FACILITIES (PFO_HWRNG | PFO_HW_COMP | PFO_ENCRYPT)
> +
> +#define SUB_PROCESSORS      1
> +
> +#define DY_MEM_V2           0x80
> +#define DRC_INFO            0x40
> +#define BYTE22              (DY_MEM_V2 | DRC_INFO)
> +
>  void
>  grub_exit (void)
>  {
> @@ -511,6 +547,11 @@ struct option_vector5
>    grub_uint8_t micro_checkpoint;
>    grub_uint8_t reserved0;
>    grub_uint32_t max_cpus;
> +  grub_uint16_t base_PAPR;
> +  grub_uint16_t mem_reference;
> +  grub_uint32_t platform_facilities;
> +  grub_uint8_t sub_processors;
> +  grub_uint8_t byte22;
>  } GRUB_PACKED;
>  
>  struct pvr_entry
> @@ -573,7 +614,7 @@ grub_ieee1275_ibm_cas (void)
>      .vec4 = 0x0001, /* set required minimum capacity % to the lowest value */
>      .vec5_size = 1 + sizeof (struct option_vector5) - 2,
>      .vec5 = {
> -      0, 192, 0, 128, 0, 0, 0, 0, 256
> +      0, BYTE2, 0, CMO, ASSOCIATIVITY, BIN_OPTS, 0, 0, MAX_CPU, 0, 0, PLATFORM_FACILITIES, SUB_PROCESSORS, BYTE22

Thanks for adding the named constants, that makes the initialization
much more readable.

Thanks

Michal

>      }
>    };
>  
> -- 
> 2.31.1
> 

