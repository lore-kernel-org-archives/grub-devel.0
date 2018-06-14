Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTXOp-0002Z1-MV
	for mharc-grub-devel@gnu.org; Thu, 14 Jun 2018 14:55:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41499)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fTXOm-0002Uy-SW
	for grub-devel@gnu.org; Thu, 14 Jun 2018 14:55:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fTXOj-00058Q-MP
	for grub-devel@gnu.org; Thu, 14 Jun 2018 14:55:08 -0400
Received: from mail-wr0-x242.google.com ([2a00:1450:400c:c0c::242]:46742)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fTXOj-00056E-8v
	for grub-devel@gnu.org; Thu, 14 Jun 2018 14:55:05 -0400
Received: by mail-wr0-x242.google.com with SMTP id v13-v6so7480940wrp.13
	for <grub-devel@gnu.org>; Thu, 14 Jun 2018 11:55:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=reply-to:subject:to:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=vM4X7eBNMbmK6iP5fyc7wqEyCVMmzP8cVEDPALQWeSM=;
	b=iY2DJAyprf5cU6eT+MmLVGBPSiBkvvgMFCmPMjr2PhRv+c1L0K90pgTKEn8l8GumrQ
	Y6gUDRpzuHzFKwjkbiDpNVGglqC6ggx5BUeWxFhiFkypI1fGLDYvy+8FlljUACO+l0Ip
	R+uSAjASctLiuoGzDY7aszIzuxgpKuOAFpcGAJjG7K5iMKzplwKgKg7WL6VoxnLT2nwV
	zN2FPy3GVrPnRQv4/5DquVw1i6JhNyaH6JJ/yJHX2hQkISjlmZ440Pas96Hma2zP9Ao6
	NamN88f3UcehGZk0xH90DkgGrOATRiw3ldAMAX2dwA9LfcwFpT53nVpWgFMrj+zO7w4I
	gWdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:reply-to:subject:to:references:from:message-id
	:date:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=vM4X7eBNMbmK6iP5fyc7wqEyCVMmzP8cVEDPALQWeSM=;
	b=YW+SSR42KBVTKmkdN3b25e01LMTKlLf/+d0YBrs3Ofylnf7thmambHQrOK17sQvyU+
	p5j6nGFSETZlpp9go6xpRJhUgA6JiajmsanHr9yZ6taKu3gjtoIZHhiQYRUVg3Qe+uR2
	hm4sRSdg5Azfdo3jlJvOQto/+sUeU+Ed22rcgt0kDuvx7Lr9zXpYcvwIKkSjYvoUcBFd
	4xCs4A7jldJ55MQAjouQx5fEpoMpobOat9YxAcv5XDaBlCzLWjCjeXd8nSnEavuEfUhb
	d1LHkSC8uS90E49TWH8mROTtgn/ehCJ4MTp/zzeL7EF6Z6mtZrWDKAM0898NFVzyfeRg
	Q3qA==
X-Gm-Message-State: APt69E06ZDbUCoKgxlUipt6c1aHqwsLJZeSYGs7OquKoY0aPUVIOrGoS
	Xxwh2K/SUUZyUC47HkENfnBiLw==
X-Google-Smtp-Source: ADUXVKJJtw09+i2jI+FU/qgf4jea7Y0RYd5b9AFxReRGyrilLxlQ1hi7tHrhvMiwXz+nIhyfGhZQjQ==
X-Received: by 2002:adf:91e5:: with SMTP id
	92-v6mr3397467wri.124.1529002503433; 
	Thu, 14 Jun 2018 11:55:03 -0700 (PDT)
Received: from venice.bhome (84-223-211-60.adsl-wholesale.clienti.tiscali.it.
	[84.223.211.60]) by smtp.googlemail.com with ESMTPSA id
	l67-v6sm6611311wmb.22.2018.06.14.11.55.01 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 14 Jun 2018 11:55:02 -0700 (PDT)
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 1/9] btrfs: Add support for reading a filesystem with a
	RAID 5 or RAID 6 profile.
To: grub-devel@gnu.org
References: <20180603185348.1780-1-kreijack@inwind.it>
	<20180603185348.1780-2-kreijack@inwind.it>
	<20180614111753.GA6436@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@gmail.com>
Message-ID: <680f897a-c0d1-f61e-65a3-78e1483e15a8@gmail.com>
Date: Thu, 14 Jun 2018 20:55:00 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.8.0
MIME-Version: 1.0
In-Reply-To: <20180614111753.GA6436@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::242
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Jun 2018 18:55:10 -0000

On 06/14/2018 01:17 PM, Daniel Kiper wrote:
> On Sun, Jun 03, 2018 at 08:53:40PM +0200, Goffredo Baroncelli wrote:
>> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
>> ---
>>  grub-core/fs/btrfs.c | 70 ++++++++++++++++++++++++++++++++++++++++++++
>>  1 file changed, 70 insertions(+)
>>
>> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
>> index be195448d..4d418859b 100644
>> --- a/grub-core/fs/btrfs.c
>> +++ b/grub-core/fs/btrfs.c
>> @@ -119,6 +119,8 @@ struct grub_btrfs_chunk_item
>>  #define GRUB_BTRFS_CHUNK_TYPE_RAID1         0x10
>>  #define GRUB_BTRFS_CHUNK_TYPE_DUPLICATED    0x20
>>  #define GRUB_BTRFS_CHUNK_TYPE_RAID10        0x40
>> +#define GRUB_BTRFS_CHUNK_TYPE_RAID5         0x80
>> +#define GRUB_BTRFS_CHUNK_TYPE_RAID6         0x100
>>    grub_uint8_t dummy2[0xc];
>>    grub_uint16_t nstripes;
>>    grub_uint16_t nsubstripes;
>> @@ -764,6 +766,74 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>>  	      stripe_offset = low + chunk_stripe_length
>>  		* high;
>>  	      csize = chunk_stripe_length - low;
>> +	      break;
>> +	    }
>> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID5:
>> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID6:
>> +	    {
>> +	      grub_uint64_t nparities, stripe_nr, high, low;
>> +
>> +	      redundancy = 1;	/* no redundancy for now */
>> +
>> +	      if (grub_le_to_cpu64 (chunk->type) & GRUB_BTRFS_CHUNK_TYPE_RAID5)
>> +		{
>> +		  grub_dprintf ("btrfs", "RAID5\n");
>> +		  nparities = 1;
>> +		}
>> +	      else
>> +		{
>> +		  grub_dprintf ("btrfs", "RAID6\n");
>> +		  nparities = 2;
>> +		}
>> +
>> +	      /*
>> +	       * Below is an example of a RAID 6 layout and the meaning of the
>> +	       * variables. The same applies to RAID 5. The only differences is
>> +	       * that there is only one parity disk instead of two.
>> +	       *
>> +	       * A RAID 6 layout consists of several stripes spread
>> +	       * on the disks, following a layout like the one below
>> +	       *
>> +	       *   Disk1  Disk2  Disk3  Ddisk4
> 
> Numbering seems confusing to me. I think that it should be
>                    Disk0  Disk1  Disk2  Disk3
> 
>> +	       *
>> +	       *    A1     B1     P1     Q1
>> +	       *    Q2     A2     B2     P2
>> +	       *    P3     Q3     A3     B3
>> +	       *  [...]
>> +	       *
>> +	       *  Note that the placement of the parities depends on row index.
>> +	       *  In the code below:
>> +	       *  - stripe_nr is the stripe number not considering the parities
>> +	       *    (A1=0, B1=1, A2 = 2, B2 = 3, ...),
> 
> Please be consistent. A1 = 0, B1 = 1, A2 = 2, B2 = 3, ...
> 
>> +	       *  - high is the row number (0 for A1...Q1, 1 for Q2..P2, ...),
> 
> Ditto. Please always use "..." not "..".
> 
>> +	       *  - stripen is the column number (or disk number),
> 
> AIUI starting from 0. Right? If yes then I think that
> drawing above requires disks/columns renumbering.
right
> 
>> +	       *  - off is the logical address to read (from the beginning of
>> +	       *    the chunk space),
> 
> s/chunk space/chunk/?
> 
>> +	       *  - chunk_stripe_length is the size of a stripe (typically 64k),
>> +	       *  - nstripes is the number of disks,
>> +	       *  - low is the offset of the data inside a stripe,
>> +	       *  - stripe_offset is the offset from the beginning of the chunk
>> +	       *    disks physical address,
> 
> I am not sure that I understand. Could clarify this?
- stripe_offset is the offset (in bytes) from the beginning of the chunk portion 
  stored on disk.

You can think "stripe_offset" as the "row" in the drawing, but measured in bytes.

> 
>> +	       *  - csize is the "potential" data to read. It will be reduced to
>> +	       *    size if the latter is smaller.
>> +	       */
>> +	      stripe_nr = grub_divmod64 (off, chunk_stripe_length, &low);
> 
> OK.
> 
>> +	      /*
>> +	       * stripen is evaluated without considering
>> +	       * the parities (0 for A1, A2, A3... 1 for B1, B2...).
>> +	       */
>> +	      high = grub_divmod64 (stripe_nr, nstripes - nparities, &stripen);
> 
> OK.
> 
>> +	      /*
>> +	       * stripen now considers also the parities (0 for A1, 1 for A2,
>> +	       * 2 for A3....). The math is performed modulo number of disks.
>> +	       */
>> +	      grub_divmod64 (high + stripen, nstripes, &stripen);
> 
> OK.
> 
>> +	      stripe_offset = low + chunk_stripe_length * high;
> 
> Hmmm... I am confused. What does it mean?
> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

