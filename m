Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1no8XZ-00035q-TL
	for mharc-grub-devel@gnu.org; Mon, 09 May 2022 14:55:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59998)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1no8XX-00035c-EB
 for grub-devel@gnu.org; Mon, 09 May 2022 14:55:27 -0400
Received: from mail.kmu-office.ch ([2a02:418:6a02::a2]:44610)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefan@agner.ch>) id 1no8XU-0004UO-Ub
 for grub-devel@gnu.org; Mon, 09 May 2022 14:55:27 -0400
Received: from webmail.kmu-office.ch (unknown [IPv6:2a02:418:6a02::a3])
 by mail.kmu-office.ch (Postfix) with ESMTPSA id 36A025C2096;
 Mon,  9 May 2022 20:55:21 +0200 (CEST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=agner.ch; s=dkim;
 t=1652122521;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bOP9jp5eqaroP6WRZ1Sl0RLVqGulmqwzILsruizTETg=;
 b=mY5IsZVUshbqEIjAR9D+CFB84ChqSuM1En41aMx4ji/i4Q7bZw7ag3se/a97UbA2l3mNkg
 OClNFWIw0oUsOy1UCqcZ4yuUByuQjvz8h18keRUDKDCpqJ8+rZBsCnhp8iDT2qyCNC0eh0
 9gOCo53wx/l1ELbVWUzABbO7MgnGZYA=
MIME-Version: 1.0
Date: Mon, 09 May 2022 20:55:21 +0200
From: Stefan Agner <stefan@agner.ch>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] efidisk: pass buffers with higher alignment
In-Reply-To: <CAEaD8JPXb8EZpioePXMJJvY36BaxxB5_rZc-TVmspxuNEUR9HQ@mail.gmail.com>
References: <a1f9fe773450de25258e1e3aa3d2625d85a929b9.1651758823.git.stefan@agner.ch>
 <CAEaD8JPXb8EZpioePXMJJvY36BaxxB5_rZc-TVmspxuNEUR9HQ@mail.gmail.com>
User-Agent: Roundcube Webmail/1.4.9
Message-ID: <46ce9a55d7dc0534b8eb375e53d8d153@agner.ch>
X-Sender: stefan@agner.ch
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-List-Received-Date: Mon, 09 May 2022 18:55:27 -0000

On 2022-05-05 17:42, Vladimir 'phcoder' Serbinenko wrote:

> Le jeu. 5 mai 2022, 15:55, Stefan Agner <stefan@agner.ch> a écrit : 
> 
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
>> grub-core/disk/efi/efidisk.c | 12 ++++++++++--
>> 1 file changed, 10 insertions(+), 2 deletions(-)
>> 
>> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
>> index f077b5f55..0fc2f0826 100644
>> --- a/grub-core/disk/efi/efidisk.c
>> +++ b/grub-core/disk/efi/efidisk.c
>> @@ -553,8 +553,16 @@ grub_efidisk_readwrite (struct grub_disk *disk, grub_disk_addr_t sector,
>> d = disk->data;
>> bio = d->block_io;
>> 
>> -  /* Set alignment to 1 if 0 specified */
>> -  io_align = bio->media->io_align ? bio->media->io_align : 1;
>> +  /*
>> +   * If IoAlign is > 1, it means alignment by 2^IoAlign
>> +   * Note: UEFI spec claims alignment by IoAlign. But there are systems
>> +   * with IoAlign=2 which return status 7 if 2 bytes aligned buffers are
>> +   * passed.
>> +   */
>> +  if (bio->media->io_align > 1)
>> +    io_align = 1 << bio->media->io_align;
>> +  else
>> +    io_align = 1;
> 
> May be it should be >=1 rather than > 1? 
> 

No, 1 is explicitly defined to mean no alignment, hence io_align needs
to be set to 1.

--
Stefan

>> num_bytes = size << disk->log_sector_size;
>> 
>> if ((grub_addr_t) buf & (io_align - 1))
>> -- 
>> 2.36.0
>> 
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

