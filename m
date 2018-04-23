Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fAgy2-0007M3-LW
	for mharc-grub-devel@gnu.org; Mon, 23 Apr 2018 15:17:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57389)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fAgy0-0007Lw-MO
	for grub-devel@gnu.org; Mon, 23 Apr 2018 15:17:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fAgxw-0008C4-Ks
	for grub-devel@gnu.org; Mon, 23 Apr 2018 15:17:36 -0400
Received: from mail-wr0-x22d.google.com ([2a00:1450:400c:c0c::22d]:44862)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fAgxw-0008Bl-DM
	for grub-devel@gnu.org; Mon, 23 Apr 2018 15:17:32 -0400
Received: by mail-wr0-x22d.google.com with SMTP id o15-v6so44233000wro.11
	for <grub-devel@gnu.org>; Mon, 23 Apr 2018 12:17:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=reply-to:subject:to:cc:references:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-language:content-transfer-encoding;
	bh=d8qmls2sUgLfo3wDxC0JybZrGxFi10DRpeg+hbaFs5c=;
	b=Ty6nEhkg7anie7D9jMRkiowYVzMKIDKlyzhHdiW5hoxChuURpyw4mkcARadibj7Joe
	sbot4VyVtcR5EfPCxh4pBl+tEtM1c6cjIczb5wtjZ0WEG9n9gc6nl8UW/JPBCXfVind/
	0qkA6UEBVlaUXRnbQrY1sOBbdQJRokFrEsOSJ5vY4nxAPPsaXSiH2xhb0lSlEUEBY4gs
	ayv+DFWSCJGi+2SklnePbioeBmu6CV+cztcqbxXkSZ0uwCNnQkbRAA9r3hO+ygmtEl0x
	GXu7nNw8jYxRaUgDsqqhcnZ/WHf7CwB/GwD+BOHuWWTJ+ez+8Qhg7HK5wPiRIFIYEEmE
	7qIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:reply-to:subject:to:cc:references:from
	:message-id:date:user-agent:mime-version:in-reply-to
	:content-language:content-transfer-encoding;
	bh=d8qmls2sUgLfo3wDxC0JybZrGxFi10DRpeg+hbaFs5c=;
	b=RF1gw9tH4e5nBDT1qDQzoheTut9LNlaZ4Cv5y3SiuGvZeatKyh/8xyKtJAV1iRW0yX
	3+zpm7yocCgvjORpNzbCXQO31C4IYiPddVCLKQmSf/0n7R2gRHGKMxiX9vro/BUeII+t
	c19SbphYZRgZ/+BcDuAIqISHECr+VD5lqbekTx/TJ/oHl3iQJlwXt256mw9T2YloK3gN
	SizWVus7ltqEYU4t+26s1Dk36jGI3Rz+U9+7p4Tx6tJ/aLyuWxXUNJORU9RMZzxObrzv
	vXMdqd53fA3oGRHF/i4j/s1rjVZW56OLI/c9pUqhjJms8xOzhmJTCdsNzLsa9yGh2Sp1
	wVhg==
X-Gm-Message-State: ALQs6tDYJNtaKOX/nic6juvXkV5mxp0DqEh/iPcu9v3/CrZ8kKZev4hn
	sgqyLrlSuEEreEO30G+IR1I=
X-Google-Smtp-Source: AIpwx48gCrMKOggjYpGEyvWaoCzW2O7AYo+8vhy9YBCrzIf1sEpITwxASttdoQr1C7OUgZ6n7/zd9Q==
X-Received: by 2002:adf:9814:: with SMTP id
	v20-v6mr18196558wrb.93.1524511050897; 
	Mon, 23 Apr 2018 12:17:30 -0700 (PDT)
Received: from venice.bhome (94-38-18-113.adsl-ull.clienti.tiscali.it.
	[94.38.18.113]) by smtp.googlemail.com with ESMTPSA id
	d12-v6sm924208wrg.2.2018.04.23.12.17.29
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 23 Apr 2018 12:17:30 -0700 (PDT)
Reply-To: kreijack@inwind.it
Subject: Re: [RFC] Add support for BTRFS raid5/6 to GRUB
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, linux-btrfs@vger.kernel.org
References: <2708f56e-1dac-481e-af8a-d81066df8b42@gmail.com>
	<20180423115043.GA4061@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@gmail.com>
Message-ID: <b1679eb9-569d-9b84-1d48-02219a7b6657@gmail.com>
Date: Mon, 23 Apr 2018 21:17:27 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180423115043.GA4061@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22d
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
X-List-Received-Date: Mon, 23 Apr 2018 19:17:38 -0000

On 04/23/2018 01:50 PM, Daniel Kiper wrote:
> On Tue, Apr 17, 2018 at 09:57:40PM +0200, Goffredo Baroncelli wrote:
>> Hi All,
>>
>> Below you can find a patch to add support for accessing files from
>> grub in a RAID5/6 btrfs filesystem. This is a RFC because it is
>> missing the support for recovery (i.e. if some devices are missed). In
>> the next days (weeks ?) I will extend this patch to support also this
>> case.
>>
>> Comments are welcome.
> 
> More or less LGTM. Just a nitpick below... I am happy to take full blown
> patch into GRUB if it is ready.

Thanks for the comments; however now I implemented also the recovery. It is under testing. Let me few days and I will resubmit the patches.

> 
>> BR
>> G.Baroncelli
>>
>>
>> ---
>>
>> commit 8c80a1b7c913faf50f95c5c76b4666ed17685666
>> Author: Goffredo Baroncelli <kreijack@inwind.it>
>> Date:   Tue Apr 17 21:40:31 2018 +0200
>>
>>     Add initial support for btrfs raid5/6 chunk
>>
>> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
>> index be195448d..4c5632acb 100644
>> --- a/grub-core/fs/btrfs.c
>> +++ b/grub-core/fs/btrfs.c
>> @@ -119,6 +119,8 @@ struct grub_btrfs_chunk_item
>>  #define GRUB_BTRFS_CHUNK_TYPE_RAID1         0x10
>>  #define GRUB_BTRFS_CHUNK_TYPE_DUPLICATED    0x20
>>  #define GRUB_BTRFS_CHUNK_TYPE_RAID10        0x40
>> +#define GRUB_BTRFS_CHUNK_TYPE_RAID5         0x80
>> +#define GRUB_BTRFS_CHUNK_TYPE_RAID6        0x100
>>    grub_uint8_t dummy2[0xc];
>>    grub_uint16_t nstripes;
>>    grub_uint16_t nsubstripes;
>> @@ -764,6 +766,39 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>>  	      stripe_offset = low + chunk_stripe_length
>>  		* high;
>>  	      csize = chunk_stripe_length - low;
>> +	      break;
>> +	    }
>> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID5:
>> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID6:
>> +	    {
>> +	      grub_uint64_t nparities;
>> +	      grub_uint64_t parity_pos;
>> +	      grub_uint64_t stripe_nr, high;
>> +	      grub_uint64_t low;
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
>> +	      stripe_nr = grub_divmod64 (off, chunk_stripe_length, &low);
>> +
>> +	      high = grub_divmod64 (stripe_nr, nstripes - nparities, &stripen);
>> +	      grub_divmod64 (high+nstripes-nparities, nstripes, &parity_pos);
>> +	      grub_divmod64 (parity_pos+nparities+stripen, nstripes, &stripen);
> 
> Missing spaces around "+" and "-".
> 
> Daniel
> --
> To unsubscribe from this list: send the line "unsubscribe linux-btrfs" in
> the body of a message to majordomo@vger.kernel.org
> More majordomo info at  http://vger.kernel.org/majordomo-info.html
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

