Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1no9KQ-0004gM-RF
	for mharc-grub-devel@gnu.org; Mon, 09 May 2022 15:45:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41076)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1no9KO-0004f0-Gg
 for grub-devel@gnu.org; Mon, 09 May 2022 15:45:56 -0400
Received: from mail.kmu-office.ch ([2a02:418:6a02::a2]:46024)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1no9KL-0003Qu-Sm
 for grub-devel@gnu.org; Mon, 09 May 2022 15:45:56 -0400
Received: from webmail.kmu-office.ch (unknown [IPv6:2a02:418:6a02::a3])
 by mail.kmu-office.ch (Postfix) with ESMTPSA id 3F71B5C3D3B;
 Mon,  9 May 2022 21:45:51 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=agner.ch; s=dkim;
 t=1652125551;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=E5xwQ2+x3GG8ob/9UUjJ8Lm+EgEAe7oZq2HBPtcehLA=;
 b=0R91R3PCKYjVaqTvh+rS/J8Ht260juTygWtCB9n3M9XBNj8ZkYmAtZJzz7lB1aMJqHeLAt
 HiBWK8xUh9kMLw0+pwEcQNy/37+MntggFbSu4+ULwopIgyn57JvbZId06P7aqj8/70JUhR
 /yO4VS3PJWVqpUeCSEePXaNFElnQKVQ=
MIME-Version: 1.0
Date: Mon, 09 May 2022 21:45:51 +0200
From: Stefan Agner <stefan@agner.ch>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: leif@nuviainc.com, The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efidisk: pass buffers with higher alignment
In-Reply-To: <28588620-7141-eeaa-4fc7-a871143d1431@gmx.de>
References: <a1f9fe773450de25258e1e3aa3d2625d85a929b9.1651758823.git.stefan@agner.ch>
 <28588620-7141-eeaa-4fc7-a871143d1431@gmx.de>
User-Agent: Roundcube Webmail/1.4.9
Message-ID: <a83accf3990296cb4bcd1bfbbb455ebc@agner.ch>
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
X-List-Received-Date: Mon, 09 May 2022 19:45:56 -0000

On 2022-05-09 21:19, Heinrich Schuchardt wrote:
> On 5/5/22 15:54, Stefan Agner wrote:
>> Despite the UEFI specification saying "the requirement is that the
>> start address of a buffer must be evenly divisible by IoAlign with
>> no remainder.", it seems that a higher alignment requirement is
>> neecssary on some system (e.g. a Intel NUC system with NVMe SSD).
>> That particular system has IoAlign set to 2, and sometimes returns
>> status 7 when buffers with alignment of 2 are passed. Things seem
>> to work fine with buffers aligned to 4 bytes.
>>
>> It seems that IoAlign > 1 means 2 ^ IoAlign. There is also such a hint
>> in an example printed in the Driver Writer's Guide:
>> ScsiPassThruMode.IoAlign = 2; // Data must be alligned on 4-byte boundary
>>
>> Pass 2 ^ IoAlign aligned buffers to make sure GRUB2 works properly on
>> all systems.
>>
>> Note: The problem has only noticed with compressed squashfs. It seems
>> that ext4 (and presumably other file system drivers) pass buffers with
>> a higher alignment already.
>>
>> Signed-off-by: Stefan Agner <stefan@agner.ch>
>> ---
>>   grub-core/disk/efi/efidisk.c | 12 ++++++++++--
>>   1 file changed, 10 insertions(+), 2 deletions(-)
>>
>> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
>> index f077b5f55..0fc2f0826 100644
>> --- a/grub-core/disk/efi/efidisk.c
>> +++ b/grub-core/disk/efi/efidisk.c
>> @@ -553,8 +553,16 @@ grub_efidisk_readwrite (struct grub_disk *disk, grub_disk_addr_t sector,
>>     d = disk->data;
>>     bio = d->block_io;
>>
>> -  /* Set alignment to 1 if 0 specified */
>> -  io_align = bio->media->io_align ? bio->media->io_align : 1;
>> +  /*
>> +   * If IoAlign is > 1, it means alignment by 2^IoAlign
> 
> The UEFI specification unambiguously says:
> 
> "IoAlign must be a power of 2, and the requirement is that the start
> address of a buffer must be evenly divisible by IoAlign with no remainder."

I know.

What are your thoughts about the comment in the UEFI Driver Writer's
Guide?

> 
> For instance U-Boot will set this value to the sector size (typically
> 512). As
> 
>   0 == (int)(1 << 512)
> 
> with your code below you would set the alignment to 0 for U-Boot which
> is obviously wrong.

Ugh I see. I wonder if there are other system which have such high
alignment requirement. The systems I looked at had it set to 0 or 2.

> There may be UEFI implementations that are broken. To support these you
> might want to set the alignment value to the maximum of sector size and
> media->io_align.

Hm, how can we detect those implementations?

Maybe we could just add a work around for the number 2 (as this is what
the drivers writing guide was claiming to cause an alignment of 4, and
seems to be the actual problematic value in practice).

It seems that multiple Intel system are affected, but also Hyper-V based
virtual machines. This came up when we switched to GRUB2 with Home
Assistant OS during rc phase.
https://github.com/home-assistant/operating-system/issues/1830

--
Stefan

> 
> Best regards
> 
> Heinrich
> 
>> +   * Note: UEFI spec claims alignment by IoAlign. But there are systems
>> +   * with IoAlign=2 which return status 7 if 2 bytes aligned buffers are
>> +   * passed.
>> +   */
>> +  if (bio->media->io_align > 1)
>> +    io_align = 1 << bio->media->io_align;
>> +  else
>> +    io_align = 1;
>>     num_bytes = size << disk->log_sector_size;
>>
>>     if ((grub_addr_t) buf & (io_align - 1))

