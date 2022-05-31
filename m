Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nw4SQ-0006S4-Pp
	for mharc-grub-devel@gnu.org; Tue, 31 May 2022 12:10:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43264)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1nw4SN-0006Qd-14
 for grub-devel@gnu.org; Tue, 31 May 2022 12:10:55 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:40968)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1nw4SK-0002hN-RY
 for grub-devel@gnu.org; Tue, 31 May 2022 12:10:54 -0400
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 4E5E23F1A0
 for <grub-devel@gnu.org>; Tue, 31 May 2022 16:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1654013444;
 bh=Ojsjw15LS2QMK9DiFA74fJS57m31mLLmi0Hy9twdwhU=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=ANftC2C0ixqPSyiI/9KSKKX2l1ppfs8jRAhLXgMKUA7rlL5vnSbwqqpUZIeRFncMa
 7cFLyE+h0MnHL6Kqtjcui6DDJoIaUCv3nSIgbab6jyuoXfHIQBl7MQMNXGfC+LCK7Y
 UMpa96ULekDjNTpmmuFT4pfuSrL69ETdqpcrpAJmt9aKKOQhvdDoiSVZBUWrxTRAL8
 c5RZuSUITxkSZzzBSNqjzE1K42ToG6plF+57PRe/LbSCdRqrRNncICOIieirrZ7+Ib
 kOzeYU1a6+deLVZ32VDzl+gsce/mMmgiOZeo9R+hpulbrJqukUnmInHxkT38WCzPYn
 DfGCZbUuSjXoA==
Received: by mail-ed1-f71.google.com with SMTP id
 g3-20020a056402320300b0042dc956d80eso5766441eda.14
 for <grub-devel@gnu.org>; Tue, 31 May 2022 09:10:44 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=Ojsjw15LS2QMK9DiFA74fJS57m31mLLmi0Hy9twdwhU=;
 b=pZaxQE9UbTy1rl9428wW9RJAwquMF8dVJHRXFqoKa0OJLZahq6+LErOeVRNpUXaoxi
 ifdXslZlUnD/ukPRtp8+qdYpuAhCKizo/zfUSVJSDGvij8x/e6a5iSK6mzDPnr+KFhCD
 GvF/IIqj01aCRofz17wcqqaVD2e1W1jl8J58OlPZ//KzrWfuGmz9hNtLeHBzNhibfR8l
 9qvpMiuIQe1gYADKScYCMuIEq0b5RbZFPxzMA627jgiPHMyf/v06+E2RMDFJ5lTAWl6t
 s5hshuRd22E3RoRiPaRaexzn57n/ssFd5vE//OTSq8c/peqNgRQQuZsP0m+BwE4JGJtl
 jJSw==
X-Gm-Message-State: AOAM53017i4AjGIzqHq2PsnEUmI05esM+PNthl/VshxDdQ01U68D7mMh
 rauYBc9H4SJXEyPocetoQZtVZNVhYMCeNzs3OIMlgu7YBYbkGyKc0L5yBS5gTxlsLEOuEH8So4N
 6rVJ8nnmOsuBTWhq96bhxC6aFG+/c
X-Received: by 2002:a17:907:a0ca:b0:6f8:5bef:b9c with SMTP id
 hw10-20020a170907a0ca00b006f85bef0b9cmr54715022ejc.630.1654013443889; 
 Tue, 31 May 2022 09:10:43 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJz+yAChJ0movofDLzVXNYU83NE+mCb7nTC2B8CGTb4+1TIKxLBXW1I6iP07ZQCnIBI/hyrfLw==
X-Received: by 2002:a17:907:a0ca:b0:6f8:5bef:b9c with SMTP id
 hw10-20020a170907a0ca00b006f85bef0b9cmr54715002ejc.630.1654013443629; 
 Tue, 31 May 2022 09:10:43 -0700 (PDT)
Received: from [192.168.123.67] (ip-062-143-094-109.um16.pools.vodafone-ip.de.
 [62.143.94.109]) by smtp.gmail.com with ESMTPSA id
 o3-20020a170906774300b006f3ef214db7sm5141726ejn.29.2022.05.31.09.10.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 31 May 2022 09:10:43 -0700 (PDT)
Message-ID: <377cfb96-d9ca-f4ec-3463-acd1a2d02d07@canonical.com>
Date: Tue, 31 May 2022 18:10:42 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.0
Subject: Re: [PATCH v4] efidisk: pass buffers with higher alignment
Content-Language: en-US
To: Stefan Agner <stefan@agner.ch>, grub-devel@gnu.org, dkiper@net-space.pl
Cc: leif@nuviainc.com
References: <2503b892c747111e78f06fd76f2b1351140ca24b.1654012409.git.stefan@agner.ch>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <2503b892c747111e78f06fd76f2b1351140ca24b.1654012409.git.stefan@agner.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 31 May 2022 16:10:56 -0000

On 5/31/22 17:53, Stefan Agner wrote:
> Some devices report IoAlign values but seem to require buffers with
> higher alignment.
> 
> The UEFI specification is saying: "IoAlign values of 0 and 1 mean that
> the buffer can be placed anywhere in memory. Otherwise, IoAlign must
> be a power of 2, and the requirement is that the start address of a
> buffer must be evenly divisible by IoAlign with no remainder."
> 
> Some devices report IoAlign of 2, however seem to require 4 bytes
> aligned buffers. It seems that this got misinterpreted by some vendors
> assuming IoAlign is 2^IoAlign. There is also such a hint in an example
> in earlier versions of the Driver Writer's Guide:
> ScsiPassThruMode.IoAlign = 2; // Data must be alligned on 4-byte boundary
> 
> Some devices report no alignment requirements at all but seem to read
> corrupted data or report read errors when passing unaligned buffers.
> 
> Work around by using an alignment of at least BlockSize (typically 512
> bytes) in any case. If IoAlign (interpreted as per UEFI specification)
> requests a higher alignment than BlockSize, follow IoAlign still.
> 
> Note: The problem has only noticed with compressed squashfs. It seems
> that ext4 (and presumably other file system drivers) pass buffers with
> a higher alignment already.
> 
> Signed-off-by: Stefan Agner <stefan@agner.ch>

Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canaonical.com>

> ---
> This latest revision seems to work fine for Home Assistant OS 8.1.
> 
> Heinrich, since the logic changed a bit, I removed your Acked-by again.
> 
> --
> Stefan
> 
>   grub-core/disk/efi/efidisk.c | 15 +++++++++++++--
>   1 file changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> index 562543b35..8ada2c45a 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -553,8 +553,19 @@ grub_efidisk_readwrite (struct grub_disk *disk, grub_disk_addr_t sector,
>     d = disk->data;
>     bio = d->block_io;
>   
> -  /* Set alignment to 1 if 0 specified */
> -  io_align = bio->media->io_align ? bio->media->io_align : 1;
> +  /*
> +   * If IoAlign is > 1, it should represent the required alignment. However,
> +   * some UEFI implementations seem to report IoAlign=2 but require 2^IoAlign.
> +   * Some implementation seem to require alignment despite not reporting any
> +   * specific requirements.
> +   *
> +   * Make sure to use buffers which are at least aligned to block size.
> +   */
> +  if (bio->media->io_align < bio->media->block_size)
> +    io_align = bio->media->block_size;
> +  else
> +    io_align = bio->media->io_align;
> +
>     num_bytes = size << disk->log_sector_size;
>   
>     if ((grub_addr_t) buf & (io_align - 1))


