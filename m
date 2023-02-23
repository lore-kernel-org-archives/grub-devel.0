Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pVCHj-0002BS-IV
	for mharc-grub-devel@gnu.org; Thu, 23 Feb 2023 09:09:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pVCHi-0002AF-Cn
 for grub-devel@gnu.org; Thu, 23 Feb 2023 09:09:22 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pVCHg-0000CO-Eb
 for grub-devel@gnu.org; Thu, 23 Feb 2023 09:09:22 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49256 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2175973AbjBWOJO (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 23 Feb 2023 15:09:14 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 23 Feb 2023 15:09:12 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Jeremy Szu <jeremy.szu@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3] loader/i386/linux.c Correct wrong initrd address for
 debug
Message-ID: <20230223140912.qeemglvt7bkeppa4@tomti.i.net-space.pl>
References: <20230220234251.6103-1-jeremy.szu@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230220234251.6103-1-jeremy.szu@canonical.com>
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
X-List-Received-Date: Thu, 23 Feb 2023 14:09:23 -0000

On Tue, Feb 21, 2023 at 07:42:51AM +0800, Jeremy Szu wrote:
> The 'addr' is used to request the memory with specific ranges but the
> real loadable address come from the relocator.
> Thus, print the final retrieved addresses (virtual and physical) for
> initrd.
>
> v2: append SOB
>
> v3: fix wrong code base
>
> Signed-off-by: Jeremy Szu <jeremy.szu@canonical.com>
> ---
>  grub-core/loader/i386/linux.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
> index 10a367629..cbe975318 100644
> --- a/grub-core/loader/i386/linux.c
> +++ b/grub-core/loader/i386/linux.c
> @@ -1123,8 +1123,8 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
>    if (grub_initrd_load (&initrd_ctx, initrd_mem))
>      goto fail;
>
> -  grub_dprintf ("linux", "Initrd, addr=0x%x, size=0x%x\n",
> -		(unsigned) addr, (unsigned) size);
> +  grub_dprintf ("linux", "Initrd (%p) at 0x%" PRIxGRUB_ADDR ", size=0x%x\n",
> +		initrd_mem, initrd_mem_target, (unsigned) size);

I am not sure why you stopped in changing format specifiers half way.
The size argument deserves similar change to PRIxGRUB_SIZE. I can do it
for you before push...

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

