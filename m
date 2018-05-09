Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fGVr5-0003Dh-RN
	for mharc-grub-devel@gnu.org; Wed, 09 May 2018 16:38:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52845)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fGUu8-0006bn-Ql
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@inwind.it>) id 1fGUu7-0002Me-Kd
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:36 -0400
Received: from smtp-36-i6.italiaonline.it ([213.209.14.36]:36883
	helo=libero.it)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <kreijack@inwind.it>) id 1fGUu7-00027H-8J
	for grub-devel@gnu.org; Wed, 09 May 2018 15:37:35 -0400
Received: from venice.bhome ([84.223.216.156]) by smtp-36.iol.local with SMTP
	id GUu6fOF9vxK79GUu6f6VPU; Wed, 09 May 2018 21:37:34 +0200
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=inwind.it; s=s2014;
	t=1525894654; bh=0oOHIseaBMhrEv4b3Z7zN9NcVqb5HO48zvpxdywE9Gw=;
	h=Reply-To:Subject:To:References:Cc:From:Date:In-Reply-To;
	b=oEPfk1iePzjlS9uMIMZTBKPIkxyLwG4GjfDuSOobp3hms2ALCUz7RI7cSojzVknDL
	tYPPaHpfMMlZKkozer8t3UI6A4hi2uwEJ1buMtTRW/CH+dJBdkebZkhPiTwrt+6srl
	Si42eRrxjQYHlqGJGAcXZ6K6RUuU9UxEx0mgbBdCREVjABa6Wm8ZyhcQ658iLjTuU+
	M8pCgWtQwODkSSFrbo8GlBimChmUKfup7bZmP3GiX/ALE1CvY5kZ6JM/+icq9XfNqf
	w/VGtrmnJEcnuQhO11GXZe+12A1NbPfln5DL6gUN4y6zwbIv4K2nhj0tQe9OmRXxKm
	n5IE805N+tAvw==
X-CNFS-Analysis: v=2.2 cv=WJIPZjkR c=1 sm=1 tr=0
	a=aJCR3EiSKf4gI6xYJITVbg==:117 a=aJCR3EiSKf4gI6xYJITVbg==:17
	a=IkcTkHD0fZMA:10 a=4oZJOQl6AZpVAGQkZqAA:9 a=AZuDRkZvc8fhzjve:21
	a=67NIQy1tf60pH5pI:21 a=QEXdDO2ut3YA:10
Reply-To: kreijack@inwind.it
Subject: Re: [PATCH 1/7] Add support for reading a filesystem with a raid5 or
	raid6 profile.
To: Daniel Kiper <dkiper@net-space.pl>
References: <20180424191316.11031-1-kreijack@inwind.it>
	<20180424191316.11031-2-kreijack@inwind.it>
	<20180509134626.GB25320@router-fw-old.local.net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: Goffredo Baroncelli <kreijack@inwind.it>
Message-ID: <99987ec1-8ce4-6b9f-5ef2-f31ba522ebb7@inwind.it>
Date: Wed, 9 May 2018 21:37:34 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
In-Reply-To: <20180509134626.GB25320@router-fw-old.local.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4wfB1gHAzD+Cwfc8FpIAWI5L618WJRoHT9CX/k+d+uE9qSTPdIf0KXSq041b5OOFrUyIXyNkGJetciVeCoAoVbYmbR17fAaxLKxoRsMKsCWETrcTTXj9o1
	lxvh8/6ToVcSkCxSalXxG1GO3wgpfjxgLe45aPvDvjZYbVnkAobmfP4hdKjaWW1Sb1BcIRTHi0luVRAwQ9XmKjkOTmEE2GNTzEs=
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
X-List-Received-Date: Wed, 09 May 2018 19:37:38 -0000

On 05/09/2018 03:46 PM, Daniel Kiper wrote:
> On Tue, Apr 24, 2018 at 09:13:10PM +0200, Goffredo Baroncelli wrote:
>> Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
>> ---
>>  grub-core/fs/btrfs.c | 32 ++++++++++++++++++++++++++++++++
>>  1 file changed, 32 insertions(+)
>>
>> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
>> index be195448d..b0032ea46 100644
>> --- a/grub-core/fs/btrfs.c
>> +++ b/grub-core/fs/btrfs.c
>> @@ -119,6 +119,8 @@ struct grub_btrfs_chunk_item
>>  #define GRUB_BTRFS_CHUNK_TYPE_RAID1         0x10
>>  #define GRUB_BTRFS_CHUNK_TYPE_DUPLICATED    0x20
>>  #define GRUB_BTRFS_CHUNK_TYPE_RAID10        0x40
>> +#define GRUB_BTRFS_CHUNK_TYPE_RAID5         0x80
>> +#define GRUB_BTRFS_CHUNK_TYPE_RAID6        0x100
> 
> #define GRUB_BTRFS_CHUNK_TYPE_RAID5         0x80
> #define GRUB_BTRFS_CHUNK_TYPE_RAID6         0x100
>  Please start in one column...     ---->    ^^^^^
OK
> 
>>    grub_uint8_t dummy2[0xc];
>>    grub_uint16_t nstripes;
>>    grub_uint16_t nsubstripes;
>> @@ -764,6 +766,36 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
>>  	      stripe_offset = low + chunk_stripe_length
>>  		* high;
>>  	      csize = chunk_stripe_length - low;
>> +	      break;
>> +	    }
>> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID5:
>> +	  case GRUB_BTRFS_CHUNK_TYPE_RAID6:
>> +	    {
>> +	      grub_uint64_t nparities;
>> +	      grub_uint64_t stripe_nr, high;
>> +	      grub_uint64_t low;
> 
> Could you define all in one line?
Ok
> 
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
> 
> This is clear for me...
I want to put this comment before the line above
	      /*
	       * A raid 6 layout consists in several stripes spread
	       * on the disks, following a layout like the one below
	       *
	       *   Disk1  Disk2  Disk3  Ddisk4
	       *
	       *    A1     B1     P1     Q1
	       *    Q2     A2     B2     P2  
	       *    P3     Q3     A3     B3
	       *  [...]
	       *
	       *  Note that the placement of the parities depends by the row
	       *  In the code below:
	       *  stripe_nr -> is the stripe number not considering the parities
	       *               (A1=0, B1=1, A2 = 2, B2 = 3, ...)
	       *  high -> is the row number (0 for A1...Q1, 1 for Q2..P2, ...)
	       *  stripen -> is the column number (or number of disk)
	       *  off -> logical address to read (from teh beginning of the 
	       *         chunk space)
	       *  chunk_stripe_length -> size of a stripe (typically 64k)
	       *  nstripes -> number of disks
	       * 
	       */

> 
>> +	      high = grub_divmod64 (stripe_nr, nstripes - nparities, &stripen);
then I want to put here

	      /*
	       * until now stripen is evaluated without the parities (0 for A1,
	       * A2, A3... 1 for B1, B2...); now consider also the parities (0
	       * for A1, 1 for A2, 2 for A3....); the math is done "modulo"
	       * number of disk
	       */


>> +	      grub_divmod64 (high + stripen, nstripes, &stripen);
> 
> ... but not these two. Could you enlighten me?

It is more clear ? To understand this I spent a lot of time dumping the raw data on the disks; this because in wikipedia there is another stripe layout (A1, B1, B2 always on the first column; however btrfs does this different)
>> +	      stripe_offset = low + chunk_stripe_length * high;
> 
> ???
This is like the other RAID profile: high is the "row number" of the stripe matrix; so stripe_offset is the start of the data from the begin of the chunk (on the disk)
> 
>> +	      csize = chunk_stripe_length - low;
> 
> Chunk size to read?
This is like the other code. We can read until the end of the stripe. Then the disks will change.
> 
> Daniel
> 


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

