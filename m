Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lFikf-0006Tu-Jz
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2021 14:26:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38928)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFike-0006SS-Dz
 for grub-devel@gnu.org; Fri, 26 Feb 2021 14:26:12 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43089)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lFikc-0000pF-On
 for grub-devel@gnu.org; Fri, 26 Feb 2021 14:26:12 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58946 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2091616AbhBZT0I (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Feb 2021 20:26:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Feb 2021 20:26:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Subject: Re: [PATCH] loader/linux: Remove redundant code from in
 grub_cmd_linux()
Message-ID: <20210226192605.uxuc2sbrwrrc3kxl@tomti.i.net-space.pl>
References: <20210111030451.118762-1-tianjia.zhang@linux.alibaba.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210111030451.118762-1-tianjia.zhang@linux.alibaba.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Feb 2021 19:26:12 -0000

On Mon, Jan 11, 2021 at 11:04:51AM +0800, Tianjia Zhang wrote:
> `preferred_address` has been assigned to GRUB_LINUX_BZIMAGE_ADDR
> during initialization in grub_cmd_linux(). The assignment here
> is redundant and should be removed.
>
> Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

> ---
>  grub-core/loader/i386/linux.c | 3 ---
>  1 file changed, 3 deletions(-)
>
> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
> index 3a06785b2..9f74a96b1 100644
> --- a/grub-core/loader/i386/linux.c
> +++ b/grub-core/loader/i386/linux.c
> @@ -751,14 +751,11 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
>        prot_init_space = page_align (prot_size);
>        if (relocatable)
>  	preferred_address = grub_le_to_cpu64 (lh.pref_address);
> -      else
> -	preferred_address = GRUB_LINUX_BZIMAGE_ADDR;
>      }
>    else
>      {
>        min_align = align;
>        prot_size = prot_file_size;
> -      preferred_address = GRUB_LINUX_BZIMAGE_ADDR;
>        /* Usually, the compression ratio is about 50%.  */
>        prot_init_space = page_align (prot_size) * 3;
>      }
> --
> 2.19.1.3.ge56e4f7

