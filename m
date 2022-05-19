Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nraiL-0004bZ-NI
	for mharc-grub-devel@gnu.org; Thu, 19 May 2022 03:36:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50670)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1nraiI-0004Yv-0F
 for grub-devel@gnu.org; Thu, 19 May 2022 03:36:50 -0400
Received: from mail.kmu-office.ch ([2a02:418:6a02::a2]:43752)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1nraiD-00085h-IR
 for grub-devel@gnu.org; Thu, 19 May 2022 03:36:48 -0400
Received: from webmail.kmu-office.ch (unknown [IPv6:2a02:418:6a02::a3])
 by mail.kmu-office.ch (Postfix) with ESMTPSA id C15405C4F71;
 Thu, 19 May 2022 09:36:41 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=agner.ch; s=dkim;
 t=1652945801;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HTR5ryXwgdsupyqI+VaMZnYJFbB4Jp/xjQ2rHbkMbJc=;
 b=eEFE3F0M0JbtD7I+JUBnl/3Sh1Ocgg25UGy8ERGteOcBh+snzvc/yZVIAm75cAMk+Yp+gG
 csXm46urEn5cjcE8HJEw2ygqqpeZudhc+GR4d5PcvS+D3VnLlGvkFowKMCvEY4fuMkJbjp
 Lcj3NmzrtxxwXKYkrSQmK7hmyBcnvgg=
MIME-Version: 1.0
Date: Thu, 19 May 2022 09:36:41 +0200
From: Stefan Agner <stefan@agner.ch>
To: grub-devel@gnu.org, xypron.glpk@gmx.de, dkiper@net-space.pl
Cc: leif@nuviainc.com
Subject: Re: [PATCH v3] efidisk: pass buffers with higher alignment
In-Reply-To: <a1824bf4790962bb3ff820fac95bf38611637cc6.1652864329.git.stefan@agner.ch>
References: <a1824bf4790962bb3ff820fac95bf38611637cc6.1652864329.git.stefan@agner.ch>
User-Agent: Roundcube Webmail/1.4.9
Message-ID: <c0965e06f4a5503b40f596dc2244dbdb@agner.ch>
X-Sender: stefan@agner.ch
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a02:418:6a02::a2; envelope-from=stefan@agner.ch;
 helo=mail.kmu-office.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Thu, 19 May 2022 07:36:50 -0000

On 2022-05-18 10:59, Stefan Agner wrote:
> Some devices report a IoAlign value of 2, however seem to require a
> buffer with higher alignment.

After releasing Home Assistant OS 8.0 publicly, some systems still
refuse to boot even with this patch applied. See bug reports collected
in this issue:
https://github.com/home-assistant/operating-system/issues/1912

At least in one instance using block size alignment helped. I am going
to change to block size aligned unconditionally, and see how that
behaves in wider deployment.

--
Stefan

> 
> The UEFI specification is saying: "IoAlign values of 0 and 1 mean that
> the buffer can be placed anywhere in memory. Otherwise, IoAlign must
> be a power of 2, and the requirement is that the start address of a
> buffer must be evenly divisible by IoAlign with no remainder."
> 
> It seems that this got misinterpreted by some vendors assuming IoAlign
> is 2^IoAlign. There is also such a hint in an example in earlier
> versions of the Driver Writer's Guide:
> ScsiPassThruMode.IoAlign = 2; // Data must be alligned on 4-byte boundary
> 
> However, it is unsafe to just blindly align buffers by 2^IoAlign, as
> this would lead to an overflow for systems which use block size
> alignment (e.g. 512 bytes, for example U-Boot).
> 
> Work around by using an alignment of at least BlockSize (typically 512
> bytes) in case alignment is requested. Also make sure that IoAlign is
> still respected as per UEFI specification if a higher alignment than
> block size is requested.
> 
> Note: The problem has only noticed with compressed squashfs. It seems
> that ext4 (and presumably other file system drivers) pass buffers with
> a higher alignment already.
> 
> Acked-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
> Signed-off-by: Stefan Agner <stefan@agner.ch>
> ---
>  grub-core/disk/efi/efidisk.c | 18 ++++++++++++++++--
>  1 file changed, 16 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> index 9e20af70e..c4eb4f4e7 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -553,8 +553,22 @@ grub_efidisk_readwrite (struct grub_disk *disk,
> grub_disk_addr_t sector,
>    d = disk->data;
>    bio = d->block_io;
>  
> -  /* Set alignment to 1 if 0 specified */
> -  io_align = bio->media->io_align ? bio->media->io_align : 1;
> +  /*
> +   * If IoAlign is > 1, it should represent the required alignment. However,
> +   * some UEFI implementation on Intel NUC systems seem to use IoAlign=2 but
> +   * require 2^IoAlign.
> +   * Make sure to align to at least block size if IO alignment is required.
> +   */
> +  if (bio->media->io_align > 1)
> +    {
> +      if (bio->media->io_align < bio->media->block_size)
> +        io_align = bio->media->block_size;
> +      else
> +        io_align = bio->media->io_align;
> +    }
> +  else
> +    io_align = 1;
> +
>    num_bytes = size << disk->log_sector_size;
>  
>    if ((grub_addr_t) buf & (io_align - 1))

