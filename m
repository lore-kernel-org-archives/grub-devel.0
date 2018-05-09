Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fGVrB-0003H3-KI
	for mharc-grub-devel@gnu.org; Wed, 09 May 2018 16:38:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52553)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fGUtg-000666-Vh
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fGUtf-00028t-63
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:08 -0400
Received: from smtp-36-i6.italiaonline.it ([213.209.14.36]:36883
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fGUte-00027H-Sb
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:07 -0400
Received: from venice.bhome ([84.223.216.156]) by smtp-36.iol.local with SMTP
	id GUtefOEs0xK79GUtef6VIq; Wed, 09 May 2018 21:37:06 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1525894626; bh=xyr+en5bW56HkTkyTJwAHJGVZMX7YacRQXtGVMBDjW8=;
	h=Reply-To:Subject:To:References:From:Cc:Date:In-Reply-To;
	b=dtuzAg60in0kajUB/qDwLcWNU18gb1s7Px8Y0cOgP7XWfRM9TsJnjQZw7RkRcndzh
	wWwhBUMfpksAySIO6cVx/paFndQ8xdRwc7NjEPHqpvvTXHmuKGI1xr7JwpgvRRdiML
	HWzVkXEw8JhvhfWYJYwAvE4wbQY+Fw9t0dGcgkJ/npHAbE/akVkZZcWz6xyF8sSx0C
	5M+I+zcIAUlE4XAWMpaVJvVMn4tbef1lw+fOLCxomCCLAGYiwOY/XPyq//AGfOF3Ke
	tO+bosZJUe6C5vB1aDOXrppI4dKCNPrgMoYSUCi28oSiS+TYwf+iaJDb6BIWg0bF3m
	Rnbh+WbzBbyDQ==
X-CNFS-Analysis: v=2.2 cv=WJIPZjkR c=1 sm=1 tr=0
	a=aJCR3EiSKf4gI6xYJITVbg==:117 a=aJCR3EiSKf4gI6xYJITVbg==:17
	a=IkcTkHD0fZMA:10 a=xfQKHaE16hmAYtcBtbcA:9 a=hm-2nwfnNe_oKp26:21
	a=X8QDJT-2OaSWqFlv:21 a=QEXdDO2ut3YA:10
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 5/7] Refactor the code of read from disk
To: Daniel Kiper <dkiper@net-space.pl>
References: <20180424191316.11031-1-kreijack@inwind.it>
	<20180424191316.11031-6-kreijack@inwind.it>
	<20180509142633.GF25320@router-fw-old.local.net-space.pl>
From: Goffredo Baroncelli <kreijack@inwind.it>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <4c7a3634-a280-82cc-1f22-c7bd4ba063f7@inwind.it>
Date: Wed, 9 May 2018 21:37:05 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180509142633.GF25320@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfAhfE5LUFtirGVuIetDK82FQ6ogMQ1udowjzTCWJnvDPrYSL+jowDrPUSD4Lcx96pfCxl9ypLo9FRQbRcIG3bpCycOETWOv9dMsNsGdFOLNFzI3RkR24
	kvjIK9m2PTzqMxgaQWUv4Hq9rqAL44hMSL0FoV8ehdiRhHmIXSp2ilWtLzUGcMDPByR8tLqBXr5u02yYTLXKi7/2EBVkRuH7e4E=
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 213.209.14.36
X-Mailman-Approved-At: Wed, 09 May 2018 16:38:30 -0400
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
X-List-Received-Date: Wed, 09 May 2018 19:37:10 -0000

On 05/09/2018 04:26 PM, Daniel Kiper wrote:
> On Tue, Apr 24, 2018 at 09:13:14PM +0200, Goffredo Baroncelli wrote:
>> This is a preparatory patch, to help the adding of the raid5/6 recovery code
> 
> OK, but please tell us why this patch is needed?

I will put this commit message:

  Refactor the code that read from disk

  This is a preparatory patch, to help the adding of the raid5/6 recovery code.
  In case of availability of all disks, this code is good for all the RAID
  profiles. However in case of failure, the error handling is quite different.
  Refactoring this code increases the general readability.

> 
>> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
>> ---
>>  grub-core/fs/btrfs.c | 111 ++++++++++++++++++++++++-------------------
>>  1 file changed, 62 insertions(+), 49 deletions(-)
>>
>> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
>> index d6c3adbe4..697322125 100644
>> --- a/grub-core/fs/btrfs.c
>> +++ b/grub-core/fs/btrfs.c
>> @@ -623,6 +623,47 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id)
>>    return ctx.dev_found;
>>  }
>>
>> +static grub_err_t
>> +btrfs_read_from_chunk (struct grub_btrfs_data *data,
>> +		       struct grub_btrfs_chunk_item *chunk,
>> +		       grub_uint64_t stripen, grub_uint64_t stripe_offset,
>> +		       int redundancy, grub_uint64_t csize,
>> +		       void *buf)
>> +{
>> +
>> +    struct grub_btrfs_chunk_stripe *stripe;
>> +    grub_disk_addr_t paddr;
>> +    grub_device_t dev;
>> +    grub_err_t err;
>> +
>> +    stripe = (struct grub_btrfs_chunk_stripe *) (chunk + 1);
>> +    /* Right now the redundancy handling is easy.
>> +       With RAID5-like it will be more difficult.  */
>> +    stripe += stripen + redundancy;
>> +
>> +    paddr = grub_le_to_cpu64 (stripe->offset) + stripe_offset;
>> +
>> +    grub_dprintf ("btrfs", "stripe %" PRIxGRUB_UINT64_T
>> +		  " maps to 0x%" PRIxGRUB_UINT64_T "\n",
>> +		  stripen, stripe->offset);
>> +    grub_dprintf ("btrfs", "reading paddr 0x%" PRIxGRUB_UINT64_T "\n", paddr);
>> +
>> +    dev = find_device (data, stripe->device_id);
>> +    if (!dev)
>> +      {
>> +	grub_dprintf ("btrfs",
>> +		      "couldn't find a necessary member device "
>> +		      "of multi-device filesystem\n");
>> +	grub_errno = GRUB_ERR_NONE;
>> +	return GRUB_ERR_READ_ERROR;
>> +      }
>> +
>> +    err = grub_disk_read (dev->disk, paddr >> GRUB_DISK_SECTOR_BITS,
>> +			  paddr & (GRUB_DISK_SECTOR_SIZE - 1),
>> +			  csize, buf);
>> +    return err;
>> +}
>> +
>>  static grub_err_t
>>  grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>>  			 void *buf, grub_size_t size, int recursion_depth)
>> @@ -636,7 +677,6 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>>        grub_err_t err = 0;
>>        struct grub_btrfs_key key_out;
>>        int challoc = 0;
>> -      grub_device_t dev;
>>        struct grub_btrfs_key key_in;
>>        grub_size_t chsize;
>>        grub_disk_addr_t chaddr;
>> @@ -825,55 +865,28 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>>  	if (csize > (grub_uint64_t) size)
>>  	  csize = size;
>>
>> -	for (j = 0; j < 2; j++)
>> +	err = GRUB_ERR_NONE + 1;
>> +
>> +	for (j = 0; j < 2 && err != GRUB_ERR_NONE; j++)
>>  	  {
>> -	    for (i = 0; i < redundancy; i++)
>> -	      {
>> -		struct grub_btrfs_chunk_stripe *stripe;
>> -		grub_disk_addr_t paddr;
>> -
>> -		stripe = (struct grub_btrfs_chunk_stripe *) (chunk + 1);
>> -		/* Right now the redundancy handling is easy.
>> -		   With RAID5-like it will be more difficult.  */
>> -		stripe += stripen + i;
>> -
>> -		paddr = grub_le_to_cpu64 (stripe->offset) + stripe_offset;
>> -
>> -		grub_dprintf ("btrfs", "chunk 0x%" PRIxGRUB_UINT64_T
>> -			      "+0x%" PRIxGRUB_UINT64_T
>> -			      " (%d stripes (%d substripes) of %"
>> -			      PRIxGRUB_UINT64_T ") stripe %" PRIxGRUB_UINT64_T
>> -			      " maps to 0x%" PRIxGRUB_UINT64_T "\n",
>> -			      grub_le_to_cpu64 (key->offset),
>> -			      grub_le_to_cpu64 (chunk->size),
>> -			      grub_le_to_cpu16 (chunk->nstripes),
>> -			      grub_le_to_cpu16 (chunk->nsubstripes),
>> -			      grub_le_to_cpu64 (chunk->stripe_length),
>> -			      stripen, stripe->offset);
>> -		grub_dprintf ("btrfs", "reading paddr 0x%" PRIxGRUB_UINT64_T
>> -			      " for laddr 0x%" PRIxGRUB_UINT64_T "\n", paddr,
>> -			      addr);
>> -
>> -		dev = find_device (data, stripe->device_id);
>> -		if (!dev)
>> -		  {
>> -		    grub_dprintf ("btrfs",
>> -				  "couldn't find a necessary member device "
>> -				  "of multi-device filesystem\n");
>> -		    err = grub_errno;
>> -		    grub_errno = GRUB_ERR_NONE;
>> -		    continue;
>> -		  }
>> -
>> -		err = grub_disk_read (dev->disk, paddr >> GRUB_DISK_SECTOR_BITS,
>> -				      paddr & (GRUB_DISK_SECTOR_SIZE - 1),
>> -				      csize, buf);
>> -		if (!err)
>> -		  break;
>> -		grub_errno = GRUB_ERR_NONE;
>> -	      }
>> -	    if (i != redundancy)
>> -	      break;
>> +	    grub_dprintf ("btrfs", "chunk 0x%" PRIxGRUB_UINT64_T
>> +			  "+0x%" PRIxGRUB_UINT64_T
>> +			  " (%d stripes (%d substripes) of %"
>> +			  PRIxGRUB_UINT64_T ") \n",
>> +			  grub_le_to_cpu64 (key->offset),
>> +			  grub_le_to_cpu64 (chunk->size),
>> +			  grub_le_to_cpu16 (chunk->nstripes),
>> +			  grub_le_to_cpu16 (chunk->nsubstripes),
>> +			  grub_le_to_cpu64 (chunk->stripe_length));
>> +	    grub_dprintf ("btrfs", "reading laddr 0x%" PRIxGRUB_UINT64_T "\n",
>> +			  addr);
>> +
>> +	    err = GRUB_ERR_NONE + 1;
>> +	    for (i = 0; i < redundancy && err != GRUB_ERR_NONE; i++)
>> +		 err = btrfs_read_from_chunk (data, chunk, stripen,
>> +					      stripe_offset,
>> +					      i,     /* redundancy */
>> +					      csize, buf);
> 
> It seems to me that this patch does more than it is told in commit message.
> At least it plays some games with debug messages? Could you split this
> patch into logical parts or if it is not possible could you say in the
> commit message why are you doing this and that?

I had some trouble in understanding the original code, because the mixing of
the "retry" logic and the "reading logic". So I refactored the "reading logic",
which helped also to implement the retry logic for the RAID5/6.

The log is the same, however the caller and the called doesn't have the
same information (the caller has access to the "key" variable, and the
called has access to the "stripe" variable). So I split the log depending
by the information available.

> 
> Daniel
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

