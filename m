Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nqZjp-0000DB-1P
	for mharc-grub-devel@gnu.org; Mon, 16 May 2022 08:22:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41966)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1nqZjn-0008WP-12
 for grub-devel@gnu.org; Mon, 16 May 2022 08:22:11 -0400
Received: from mail.kmu-office.ch ([2a02:418:6a02::a2]:47044)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1nqZjk-0006fM-6d
 for grub-devel@gnu.org; Mon, 16 May 2022 08:22:10 -0400
Received: from webmail.kmu-office.ch (unknown [IPv6:2a02:418:6a02::a3])
 by mail.kmu-office.ch (Postfix) with ESMTPSA id 99AF25C0081;
 Mon, 16 May 2022 14:22:04 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=agner.ch; s=dkim;
 t=1652703724;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=uzGmrnfqkIzjvuDHZGbutDJfcJtLTt5RLPtXhNlz3Oo=;
 b=x6NO3Tq7JFdooBGgwMXSUNcfXwODDW6TnqGiF1QAxk4Ls/6qrAm+EnALSsaEtiR7RnvO87
 Wh/H2R0nB3D0gCMI/YCS1VnvRgFqu+LnpuPyewo0JKWYouB+wvRPgmcSFXSWd5EKM7IIw1
 BSOI3xf0CpRGQdADtU9J42emlsWeHpQ=
MIME-Version: 1.0
Date: Mon, 16 May 2022 14:22:04 +0200
From: Stefan Agner <stefan@agner.ch>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: leif@nuviainc.com, grub-devel@gnu.org
Subject: Re: [PATCH v2] efidisk: pass buffers with higher alignment
In-Reply-To: <fdc9357212df40772d4b3d453f1f56d1@agner.ch>
References: <af22b6a914c4aba9cce1e2d210804fcebd6d28e6.1652212718.git.stefan@agner.ch>
 <14a949fc-a96e-852c-a93f-2e84daf9dbab@gmx.de>
 <fdc9357212df40772d4b3d453f1f56d1@agner.ch>
User-Agent: Roundcube Webmail/1.4.9
Message-ID: <3138bd6d0e49e418b25ecbe9c5bd79f3@agner.ch>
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
X-List-Received-Date: Mon, 16 May 2022 12:22:11 -0000

Hi Heinrich,

On 2022-05-10 22:40, Stefan Agner wrote:
> On 2022-05-10 22:26, Heinrich Schuchardt wrote:
>> On 5/10/22 21:59, Stefan Agner wrote:
>>> Despite the UEFI specification saying "the requirement is that the
>>> start address of a buffer must be evenly divisible by IoAlign with
>>> no remainder.", it seems that a higher alignment requirement is
>>> neecssary on some system (e.g. a Intel NUC system with NVMe SSD).
>>> That particular system has IoAlign set to 2, and sometimes returns
>>> status 7 when buffers with alignment of 2 are passed. Things seem
>>> to work fine with buffers aligned to 4 bytes.
>>>
>>> It seems that some system interpret IoAlign > 1 to mean 2 ^ IoAlign.
>>> There is also such a hint in an example printed in the Driver Writer's
>>> Guide:
>>> ScsiPassThruMode.IoAlign = 2; // Data must be alligned on 4-byte boundary
>>>
>>> However, some systems (e.g. U-Boot and some drivers in EDK II) do follow
>>> the UEFI specification.
>>>
>>> Work around by using an alignment of at least 512 bytes in case
>>> alignment is requested. Also make sure that IoAlign is still respected
>>> as per UEFI specification if a higher alignment than block size is
>>> requested.
>>>
>>> Note: The problem has only noticed with compressed squashfs. It seems
>>> that ext4 (and presumably other file system drivers) pass buffers with
>>> a higher alignment already.
>>>
>>> Signed-off-by: Stefan Agner <stefan@agner.ch>
>>> ---
>>>   grub-core/disk/efi/efidisk.c | 18 ++++++++++++++++--
>>>   1 file changed, 16 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
>>> index 562543b35..dec4e2e8f 100644
>>> --- a/grub-core/disk/efi/efidisk.c
>>> +++ b/grub-core/disk/efi/efidisk.c
>>> @@ -553,8 +553,22 @@ grub_efidisk_readwrite (struct grub_disk *disk, grub_disk_addr_t sector,
>>>     d = disk->data;
>>>     bio = d->block_io;
>>>
>>> -  /* Set alignment to 1 if 0 specified */
>>> -  io_align = bio->media->io_align ? bio->media->io_align : 1;
>>> +  /*
>>> +   * If IoAlign is > 1, it should represent the required alignment. However,
>>> +   * some UEFI implementation on Intel NUC systems seem to use IoAlign=2 but
>>> +   * require 2^IoAlign.
>>> +   * Make sure to align to at least block size if IO alignment is required.
>>> +   */
>>> +  if (bio->media->io_align > 1)
>>> +    {
>>> +      if (bio->media->io_align < bio->media->block_size)
>>
>> block_size is not required to be a power of two (though it typically
>> is). But io_align should be a power of two. So here some logic is
>> missing. E.g.
>>
>> if (bio->media->io_align < bio->media->block_size &&
>>     !(bio->media->block_size & (bio->media->block_size - 1))
>>
>> Or simply use a fixed value 512 as lower limit.
> 
> This code in grub_efidisk_open should take care of that:
> 
>   if (m->block_size & (m->block_size - 1) || !m->block_size)
>     return grub_error (GRUB_ERR_IO, "invalid sector size %d",
> 		       m->block_size);

Do you agree with the patch as its stands?

I do have to return a test system which showed the issue. If more
changes are required I'd like to get them still tested as long as I have
access to it.

--
Stefan

> 
> --
> Stefan
> 
>>
>> Best regards
>>
>> Heinrich
>>
>>> +        io_align = bio->media->block_size;
>>> +      else
>>> +        io_align = bio->media->io_align;
>>> +    }
>>> +  else
>>> +    io_align = 1;
>>> +
>>>     num_bytes = size << disk->log_sector_size;
>>>
>>>     if ((grub_addr_t) buf & (io_align - 1))

