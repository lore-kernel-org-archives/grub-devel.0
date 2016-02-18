Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aWRrD-0008OB-J5
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2016 11:55:11 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34634)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aWRrB-0008It-26
	for grub-devel@gnu.org; Thu, 18 Feb 2016 11:55:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aWRr7-0000c9-2K
	for grub-devel@gnu.org; Thu, 18 Feb 2016 11:55:09 -0500
Received: from mail-lf0-x231.google.com ([2a00:1450:4010:c07::231]:34494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aWRr6-0000ZK-Mw
	for grub-devel@gnu.org; Thu, 18 Feb 2016 11:55:05 -0500
Received: by mail-lf0-x231.google.com with SMTP id j78so36783877lfb.1
	for <grub-devel@gnu.org>; Thu, 18 Feb 2016 08:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type:content-transfer-encoding;
	bh=3AZhZI8JSFtx7uBlzbSRxFCL6Nctqtvd0guMaX4PrQE=;
	b=Kw7n77PQ7aTE0BV9Zt/JVlt4buno9wO49iozNb7NrDMRPAAs1SHXUAYWFkST7ecvaG
	UfpdNDSS3YSvItjcNEOWULN0inpwSVXDk3z2wN6Zk5Qmc8/l3MuF0hE5MNKrq7yJq6ns
	z2rLU/+bpnYJKl1SxMSVJrC33+df73fliinwhrTfvqk7DF3FwghaZ2kBGsluQDMRwajd
	oX1mvdsOttbTEmCMGnw1WvaQifBmP20MH9z6Wpj/nPzolbtnUhNF+P1V9BJUOoSIgEvy
	sIajWOZCWfFmItSjI84FkiFU8xteQOmqbDiiGW8vCG51QmaSD2iABeJjrpEif4XWIcAg
	ttvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-type
	:content-transfer-encoding;
	bh=3AZhZI8JSFtx7uBlzbSRxFCL6Nctqtvd0guMaX4PrQE=;
	b=iPDtNcsFt/nDtsUy7F1wYN6lG0fAHZICYUpZYeWM5pfALXUbwwCg+mOT9yzzO2w+XG
	MtVpbfFIeBLnHugBSKyb7GeeTVPSYpg1CCDDU1tbKhESwYFQkcOzloRjF6c1Lecc0fLK
	HLnlIjDZepEuzRWBIGsqFNajh8+ggETJx/Oqk+hvRQ6gwmnQ6puOO1oyVZXl+2XiAJOV
	zzulS6zxo/rqhD+8kz1D4KC2ptaRdfIlHUCCXUUVdbSlcPrfQ/teYlb1BWU5v6Tyds2r
	7xA6lHaCA0LZHMbMun58E0+VBOie7eTRNdoakvLge77t73Rm1/TZyvBpw8m0kbYrbnoz
	MOQw==
X-Gm-Message-State: AG10YOTCk6DFPlqjLHKYI5BRuTUN4ojcWSnzU9PsKQUScWTNu0RokuosXuXN087ohLA2AQ==
X-Received: by 10.25.163.73 with SMTP id m70mr3782198lfe.20.1455814501240;
	Thu, 18 Feb 2016 08:55:01 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id i2sm1018829lfd.43.2016.02.18.08.54.59
	for <grub-devel@gnu.org> (version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 18 Feb 2016 08:55:00 -0800 (PST)
Subject: Re: [PATCH] efidisk: Respect block_io_protocol buffer alignment
To: grub-devel@gnu.org
References: <1455807659-21474-1-git-send-email-leif.lindholm@linaro.org>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56C5F763.2020008@gmail.com>
Date: Thu, 18 Feb 2016 19:54:59 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <1455807659-21474-1-git-send-email-leif.lindholm@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Feb 2016 16:55:10 -0000

18.02.2016 18:00, Leif Lindholm пишет:
> Returned from the OpenProtocol operation, the grub_efi_block_io_media
> structure contains the io_align field, specifying the minimum alignment
> required for buffers used in any data transfers with the device.
> 
> Make grub_efidisk_readwrite() allocate a temporary buffer, aligned to
> this boundary, if the buffer passed to it does not already meet the
> requirements.
> 
> Also sanity check the io_align field in grub_efidisk_open() for
> power-of-two-ness and bail if invalid.
> 
> Reported-by: Jeremy Linton <jeremy.linton@arm.com>
> ---
> 
> v3 - Fixed up types and added a check on the io_align field, as per
>      Andrei's comments.
> 
>  grub-core/disk/efi/efidisk.c | 53 ++++++++++++++++++++++++++++++++++++++------
>  1 file changed, 46 insertions(+), 7 deletions(-)
> 
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> index 1c00e3e..c1afbe4 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -463,6 +463,7 @@ grub_efidisk_open (const char *name, struct grub_disk *disk)
>    int num;
>    struct grub_efidisk_data *d = 0;
>    grub_efi_block_io_media_t *m;
> +  unsigned long i = 0;
>  
>    grub_dprintf ("efidisk", "opening %s\n", name);
>  
> @@ -491,10 +492,21 @@ grub_efidisk_open (const char *name, struct grub_disk *disk)
>  
>    disk->id = ((num << GRUB_CHAR_BIT) | name[0]);
>    m = d->block_io->media;
> +  /* Ensure required buffer alignment is a power of two (or is zero). */
> +  do
> +    {
> +      if ((m->io_align & (1UL << i)) && (m->io_align & ~(1UL << i)))
> +	return grub_error (GRUB_ERR_IO, "invalid buffer alignment %d",
> +			   m->io_align);
> +    }

Please move check and error return after grub_dprintf together with
other checks so we can see what values cause failure.

> +  while (++i < (sizeof (grub_addr_t) * 8));
> +
>    /* FIXME: Probably it is better to store the block size in the disk,
>       and total sectors should be replaced with total blocks.  */
> -  grub_dprintf ("efidisk", "m = %p, last block = %llx, block size = %x\n",
> -		m, (unsigned long long) m->last_block, m->block_size);
> +  grub_dprintf ("efidisk",
> +		"m = %p, last block = %llx, block size = %x, io align = %x\n",
> +		m, (unsigned long long) m->last_block, m->block_size,
> +		m->io_align);
>    disk->total_sectors = m->last_block + 1;
>    /* Don't increase this value due to bug in some EFI.  */
>    disk->max_agglomerate = 0xa0000 >> (GRUB_DISK_CACHE_BITS + GRUB_DISK_SECTOR_BITS);
> @@ -524,15 +536,42 @@ grub_efidisk_readwrite (struct grub_disk *disk, grub_disk_addr_t sector,
>  {
>    struct grub_efidisk_data *d;
>    grub_efi_block_io_t *bio;
> +  grub_efi_status_t status;
> +  grub_size_t io_align, num_bytes;
> +  char *aligned_buf;
>  
>    d = disk->data;
>    bio = d->block_io;
>  
> -  return efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks), bio,
> -		     bio->media->media_id,
> -		     (grub_efi_uint64_t) sector,
> -		     (grub_efi_uintn_t) size << disk->log_sector_size,
> -		     buf);
> +  /* Set alignment to 1 if 0 specified */
> +  io_align = bio->media->io_align ? bio->media->io_align : 1;
> +  num_bytes = size << disk->log_sector_size;
> +
> +  if ((grub_addr_t) buf & (io_align - 1))
> +    {
> +      aligned_buf = grub_memalign (io_align, num_bytes);
> +      if (! aligned_buf)
> +	return GRUB_EFI_OUT_OF_RESOURCES;
> +      if (wr)
> +	grub_memcpy (aligned_buf, buf, num_bytes);
> +    }
> +  else
> +    {
> +      aligned_buf = buf;
> +    }
> +
> +  status =  efi_call_5 ((wr ? bio->write_blocks : bio->read_blocks), bio,
> +			bio->media->media_id, (grub_efi_uint64_t) sector,
> +			(grub_efi_uintn_t) num_bytes, aligned_buf);
> +
> +  if ((grub_addr_t) buf & (io_align - 1))
> +    {
> +      if (!wr)
> +	grub_memcpy (buf, aligned_buf, num_bytes);
> +      grub_free (aligned_buf);
> +    }
> +
> +  return status;
>  }
>  
>  static grub_err_t
> 


