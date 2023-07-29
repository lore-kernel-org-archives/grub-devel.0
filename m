Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qPcVf-0007mk-1p
	for mharc-grub-devel@gnu.org; Sat, 29 Jul 2023 01:28:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qPcVc-0007mb-6C
 for grub-devel@gnu.org; Sat, 29 Jul 2023 01:28:56 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1qPcVZ-0006pK-OG
 for grub-devel@gnu.org; Sat, 29 Jul 2023 01:28:55 -0400
Received: from [192.168.0.185] (ip5f5ae835.dynamic.kabel-deutschland.de
 [95.90.232.53])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 30C7E61E5FE01;
 Sat, 29 Jul 2023 07:28:41 +0200 (CEST)
Message-ID: <b8892604-fc7a-73fd-1497-6e156d5eca8b@molgen.mpg.de>
Date: Sat, 29 Jul 2023 07:28:40 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.13.1
Subject: Re: [PATCH] docs: Improve initrd documentation
Content-Language: en-US
To: Glenn Washburn <development@efficientek.com>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
References: <20230628101204.570808-1-development@efficientek.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20230628101204.570808-1-development@efficientek.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx3.molgen.mpg.de
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.094,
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
X-List-Received-Date: Sat, 29 Jul 2023 05:28:56 -0000

Dear Glenn,


Thank you for all your work on GRUB.

Am 28.06.23 um 12:12 schrieb Glenn Washburn:
> Remove reference to "initial ramdisk" and replace with "initrd". This then
> covers the case of ramdisk and ramfs, which is the usual method with kernels
> 2.6 and greater. Add sentence with URL to initrd documentation Linux kernel.
> Also, add a section documenting how to have the initrd command generate a
> new-style initrd via a specially crafted argument and include an example.

(I’d format this as a list.)

> 
> Update initrd16 to refer to the initrd section and make note that initrd16
> is only on the pc platform.
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>   docs/grub.texi | 46 ++++++++++++++++++++++++++++++++++++++++------
>   1 file changed, 40 insertions(+), 6 deletions(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index b39b72230c6f..bea86669191b 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4076,10 +4076,43 @@ load a defective boot loader, such as SCO UnixWare 7.1.
>   @subsection initrd
>   
>   @deffn Command initrd file [file @dots{}]
> -Load, in order, all initial ramdisks for a Linux kernel image, and set
> -the appropriate parameters in the Linux setup area in memory.  This may only
> -be used after the @command{linux} command (@pxref{linux}) has been run.  See
> -also @ref{GNU/Linux}.
> +Load, in order, all initrds for a Linux kernel image, and set the
> +appropriate parameters in the Linux setup area in memory.  This may only
> +be used after the @command{linux} command (@pxref{linux}) has been run.
> +See @ref{GNU/Linux} for more info on booting GNU/Linux.  For more
> +information on initrds see the GNU/Linux kernel
> +@uref{https://docs.kernel.org/filesystems/ramfs-rootfs-initramfs.html,
> +documentation} on them.

The “on them” at the end sounds like a leftover. But I am no native speaker.

> +
> +A new-style initrd (for kernels greater than 2.6) containing one file
> +with leading path components can also be generated at run time. This
> +can be done by prefixing an argument with @code{newc:} followed by the
> +path of the file in the new initrd, a @code{:}, and then the GRUB file
> +path to the file data to be be included.
> +
> +For example:
> +@example
> +initrd newc:/etc/ssh/config:(hd0,2)/home/user/.ssh/config \
> +       newc:/etc/ssh/ssh_host_rsa_key:/etc/ssh/ssh_host_rsa_key \
> +       /boot/initrd.gz \
> +       newc:/init:/home/user/init.fixed
> +@end example
> +
> +This command will generate two new-style initrds on the fly. The first
> +contains the path @samp{/etc/ssh/config} with the contents of
> +@samp{(hd0,2)/home/user/.ssh/config} and the path
> +@samp{/etc/ssh/ssh_host_rsa_key} with the contents of
> +@samp{/etc/ssh/ssh_host_rsa_key} on the @var{root} device. Parent directory
> +paths will automatically be generated as needed. This first generated initrd
> +will then have @samp{/boot/initrd.gz} concatenated after it. Next, another
> +new-style archive will be generated with the contents of @samp{/home/user/init.fixed}
> +in the path @samp{/init} and appended to the previous concatenation. Finally,
> +the result will be sent to the kernel when booted.
> +
> +Keep in mind that paths that comes later will take precendence. So in the

1.  come later
2.  precedence

> +example above, the generated path @samp{/init} will overwrite any @samp{/init}
> +in @samp{/boot/initrd.gz}. This can be useful when changing the main initrd
> +is undesirable or difficult.
>   @end deffn

(Today I learned something new. Nice feature.)

>   
>   
> @@ -4090,9 +4123,10 @@ also @ref{GNU/Linux}.
>   Load, in order, all initial ramdisks for a Linux kernel image to be booted in
>   16-bit mode, and set the appropriate parameters in the Linux setup area in
>   memory.  This may only be used after the @command{linux16} command
> -(@pxref{linux16}) has been run.  See also @ref{GNU/Linux}.
> +(@pxref{linux16}) has been run.  See also @ref{GNU/Linux} and the @command{initrd}
> +(@pxref{initrd}) for more details.
>   
> -This command is only available on x86 systems.
> +This command is only available on the pc platform for x86 systems.
>   @end deffn

Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>


Kind regards,

Paul

